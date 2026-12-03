#!/bin/bash

FILE="$1"

if [ -z "$FILE" ]; then
	echo "Uso: $0 <file.log>"
	exit 1
fi

if [ ! -f "$FILE" ]; then
	echo "File inesistente"
	exit 1
fi
echo "Righe totali: $(wc -l < "$FILE")"
echo "IP piú frequente:"
awk '{print $2}' "$FILE" | sort | uniq -c | sort -nr | head -1
