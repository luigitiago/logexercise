#!/bin/bash

CODICE="$1"
FILE="$2"

if [ -z "$CODICE" ] || [ -z "$FILE" ]; then
	echo "Uso: $0 <codice_http> <file_log>"
	exit 1
fi


if [ ! -f "$FILE" ]; then
	echo "Errore il 'FILE' non esiste."
	exit 1
fi


grep "$CODICE" "$FILE" | awk '{print $2}' | sort -u  | wc -l
