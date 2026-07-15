#!/bin/bash

usage() {
    echo "Usage: $(basename "$0") CONFIG_TOML SOURCE_ZIM" >&2
    echo "  CONFIG_TOML  e.g. finnish.toml" >&2
    echo "  SOURCE_ZIM   e.g. wiktionary_en_all_nopic_2026-05.zim" >&2
    exit 1
}

if [[ $# -ne 2 ]]; then
    usage
fi

CONFIG_TOML=$1
SOURCE_ZIM=$2

if [[ "$CONFIG_TOML" != *.toml ]]; then
    echo "Error: CONFIG_TOML must end in .toml" >&2
    PARAM_ERROR=1
else
    if [[ ! -f "$CONFIG_TOML" ]]; then
        echo "Error: ${CONFIG_TOML} does not exist" >&2
        PARAM_ERROR=1
    fi
fi
if [[ "$SOURCE_ZIM" != *.zim ]]; then
    echo "Error: SOURCE_ZIM must end in .zim" >&2
    PARAM_ERROR=1
else
    if [[ ! -f "$SOURCE_ZIM" ]]; then
        echo "Error: ${SOURCE_ZIM} does not exist" >&2
        PARAM_ERROR=1
    fi
fi

if [[ $PARAM_ERROR ]]; then
    usage
fi

LANGUAGE="${CONFIG_TOML%.toml}"
DESTINATION_BASE="${SOURCE_ZIM%.zim}-${LANGUAGE}"

wiktionary-zim-trimmer trim \
    --save-log ${LANGUAGE}.log \
    --trimmer-options-file ${CONFIG_TOML} \
    --input-archive ${SOURCE_ZIM} \
    --output-archive ${DESTINATION_BASE}-trimmed.zim

docker run -v $(pwd):/data ghcr.io/openzim/zim-tools:latest \
    zimrecreate \
    /data/${DESTINATION_BASE}-trimmed.zim \
    /data/${DESTINATION_BASE}.zim \
    -J 16

rm ${DESTINATION_BASE}-trimmed.zim