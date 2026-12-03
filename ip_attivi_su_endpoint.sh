#!/bin/bash

FILE="$1"
ENDPOINT="$2"

if [ -z "$FILE" ] || [ -z "$ENDPOINT" ]; then
	echo "Uso: $0 <file.log> <login/api>"
	exit 1
fi


if [ ! -f "$FILE" ]; then
	echo "Errore file inesistente"
	exit 1
fi


grep "$ENDPOINT" "$FILE" | awk '{print $2}' | sort -u | wc -l
