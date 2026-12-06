#!/bin/bash

FILELOG="$1"
FILE="$2"

if [ -z "$FILELOG" ] || [ -z "$FILE" ]; then
	echo "Uso: $0 <file.log> <file.txt>"
	exit 1
fi

if [ ! -f "$FILELOG" ]; then
	echo "Errore: file inesistente"
	exit 1
fi

echo "Righe totali: $(wc -l < "$FILELOG")"
echo "Log $FILELOG: $(wc -l < "$FILELOG") righe" >> "$FILE"
echo "Copiato su $FILE"
