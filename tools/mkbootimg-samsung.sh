#!/bin/bash
#
# SPDX-License-Identifier: Apache-2.0
#
# Chama o mkbootimg do AOSP e acrescenta SEANDROIDENFORCE no fim da imagem,
# antes do rodape AVB, como a Samsung faz.
set -e

ARGS=("$@")
OUTPUT=
while [ $# -gt 0 ]; do
    case "$1" in
        --output|-o) OUTPUT="$2"; shift ;;
    esac
    shift
done

# Mesma versao do Android do cabecalho stock (o ultimo argumento prevalece)
python3 system/tools/mkbootimg/mkbootimg.py "${ARGS[@]}" --os_version 14.0.0

if [ -n "$OUTPUT" ]; then
    printf 'SEANDROIDENFORCE' >> "$OUTPUT"
fi
