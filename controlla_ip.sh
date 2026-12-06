#!/bin/bash

IP="$1"
FILE="$2"

if [ -z "$IP" ] || [ -z "$FILE" ]; then
	echo "Uso: $0 <IP> <file.log>"
	exit 1
fi

if [ ! -f "$FILE" ]; then
	echo "Errore, file inesistente"
	exit 1
fi

CONTEGGIO=$(grep -w "$IP" "$FILE" | awk '{print $2}' | wc -l)
echo "$CONTEGGIO"

if [ "$CONTEGGIO" -eq 0 ]; then
	echo "Attenzione: IP non trovato nel log"
fi 

