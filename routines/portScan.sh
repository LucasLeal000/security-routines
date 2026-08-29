#!/bin/bash
# Script de Port Scan:

clear

echo "Insira o Host que deseja escanear"
read alvo

echo "Insira a porta inicial"
read inicial

echo "Insira a porta final"
read final

echo "....Escaneando $alvo...."

for porta in $(seq $inicial $final); do
	if timeout .5 bash -c "</dev/tcp/$alvo/$porta &>/dev/null*"; then
		echo "Porta $porta aberta"
	else
		echo "Porta $porta possivelmente fechada"
	fi
done
