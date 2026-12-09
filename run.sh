#!/usr/bin/env bash

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

LTE_UPLINK_META="LTE_uplink_847MHz_2022-01-30_30720ksps.sigmf-meta"
LTE_UPLINK_DATA="LTE_uplink_847MHz_2022-01-30_30720ksps.sigmf-data"
OUTPUT_DIR="data"

if [[ ! -f "$OUTPUT_DIR/$LTE_UPLINK_META" ]]; then
  curl --output-dir "$OUTPUT_DIR" -O "http://nas.destevez.net/~daniel/LTE/$LTE_UPLINK_META"
fi

if [[ ! -f "$OUTPUT_DIR/$LTE_UPLINK_DATA" ]]; then
  curl --output-dir "$OUTPUT_DIR" -O "http://nas.destevez.net/~daniel/LTE/$LTE_UPLINK_DATA"
fi

source build/conanrun.sh
./build/rf-waterfall
