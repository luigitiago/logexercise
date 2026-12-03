#!/bin/bash

CODICE="$1"
FILE="$2"
REPORT="$3"

if [ -z "$CODICE" ] || [ -z "$FILE" ] || [ -z "$REPORT" ]; then
	echo "Uso: $0 <codice> <file.log> <file.txt>"
	exit 1
fi

if [ ! -f "$FILE" ]; then
	echo "Errore, file inesistente"
	exit 1
fi

grep "$CODICE" "$FILE" | wc -l > "$REPORT"

echo "Report salvato in $REPORT"
