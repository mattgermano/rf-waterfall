build_dir := build
build_type := Release

SHELL := /bin/bash

all: build

$(build_dir)/build.ninja: conanfile.py
	$(MAKE) reconfigure

.PHONY: configure
configure: $(build_dir)/build.ninja

.PHONY: reconfigure
reconfigure:
	rm -r $(build_dir) &> /dev/null || true && \
	conan_cmd="conan" && \
	if ! command -v conan &> /dev/null; then \
		conan_cmd="uvx conan"; \
	fi && \
	conan_home=$(shell $${conan_cmd} config home) && \
	if [[ ! -f "$${conan_home}/profiles/default" ]]; then \
		$${conan_cmd} profile detect --force; \
	fi && \
	$${conan_cmd} install . --output-folder=$(build_dir) --build=missing -s '&:build_type=$(build_type)' -c tools.system.package_manager:mode=install -c tools.system.package_manager:sudo=True -s compiler.cppstd=23 && \
	. $(build_dir)/conanbuild.sh && \
	meson setup --native-file $(build_dir)/conan_meson_native.ini $(build_dir) . && \
	ninja -C $(build_dir) -t compdb > compile_commands.json

.PHONY: build
build: configure
	. $(build_dir)/conanbuild.sh && \
	ninja -C $(build_dir)

.PHONY: format
format:
	find src/ -type f -exec clang-format -i {} \;

.PHONY: tidy
tidy:
	run-clang-tidy -fix -format $(shell find src/ -type f)
