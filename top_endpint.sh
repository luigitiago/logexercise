#!/bin/bash

FILE="$1"

if [ -z "$FILE" ]; then
	echo "Uso: $0 <file_log>"
	exit 1
fi


if [ ! -f "$FILE" ]; then
	echo "Errore: file inesistente."
	exit 1
fi


awk '{print $4}' "$FILE" | sort | uniq -c | sort -nr | head -n 1
