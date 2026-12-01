#!/bin/bash

echo "====== GESTOR DE CONTRASEÑAS ======="
echo "1. GENERA UNA NUEVA CONTRASEÑA"
echo "2. GENERA VARIAS CONTRASEÑAS"
echo "3. CAMBIAR CONTRASEÑA A UN USUARIO EXISTENTE"
echo "4. CONSULTAR EL ESTADO DE LA CONTRASEÑA DE UN USUARIO"
echo "5. BLOQUEAR Y DESBLOQUEAR LA CONTRASEÑA DE UN USUARIO"
echo "6. CONSULTAR POLITICA DE CADUCIDAD DE CONTRASEÑAS"
echo "7. CONFIGURAR POLITICA DE CADUCIDAD DE CONTRASEÑAS"
echo "8. OBLIGAR A CAMBIAR CONTRASEÑA A UN USUARIO"

read -p "SELECCIONE UNA OPCIÓN (1-8): " opcion

if [ "$opcion" -eq 1 ]; then
echo "ELIGE EL FORMATO DE LA CONTRASEÑA"
echo "1. Base64"
echo "2. Hex"

read -p "ELIJA EL FORMATO (1-2): " formato
read -p "CANTIDAD DE CARACTERES DE LA CONTRASEÑA: " bytes

if [ "$formato" -eq 1 ]; then
	for ((i=1; i<=cantidad; i++)); do
		contraseña=$(openssl rand -base64 $bytes)
		echo "Contraseña $i: $contraseña"
	done
elif [ "$formato" -eq 2 ]; then
	for ((i=1; i<=cantidad; i++)); do
		contraseña=$(openssl rand -hex $bytes)
		echo "Contraseña $i: $contraseña"
	done
else
	echo "FORMATO INCORRECTO PORFAVOR PRUEBE DE FORMA CORRECTA."
fi

elif [ "$opcion" -eq 2 ]; then
	read -p "¿CUANTAS CONTRASEÑAS QUIERES GENERAR? " cantidad
	read -p "CANTIDAD DE CARACTERES POR CONTRASEÑA:" bytes

	echo "ELIGE EL FORMATO DE LA CONTRASEÑA"
echo "1. Base64"
echo "2. Hex"
read -p "ELIJA EL FORMATO (1-2): " formato

if [ "$formato" -eq 1 ]; then
	for ((i=1; i<=cantidad; i++)); do
		contraseña=$(openssl rand -base64 "$bytes") "$cantidad"
		echo "Contraseña $i: $contraseña"
	done
elif [ "$formato" -eq 2 ]; then
	for ((i=1; i<=cantidad; i++)); do
		contraseña=$(openssl rand -hex "$bytes") "$cantidad"
		echo "Contraseña $i: $contraseña"
	done
else
	echo "Formato inválido. Por favor, seleccione 1 o 2."
fi


elif [ "$opcion" -eq 3 ]; then
read -p "ESCRIBA EL USUARIO QUE QUIERES CAMBIAR LA CONTRASEÑA: " usuario

if id "$usuario"; then
sudo passwd $usuario
else
echo "USUARIO INTRODUCIDO NO EXISTENTE, PORFAVOR VUELVA A INTENTAR"
fi
	
elif [ "$opcion" -eq 4 ]; then
read -p "INTRODUCE EL USUARIO AL QUE QUIERAS CONSULTAR: " usuario

if id "$usuario"; then
sudo passwd -S $usuario
else
echo "USUARIO INTRODUCIDO NO EXISTENTE, PORFAVOR VUELVA A INTENTAR"
fi 	

# elif [ "$opcion" -eq 5 ]; then
	
# elif [ "$opcion" -eq 6 ]; then
	
# elif [ "$opcion" -eq 7 ]; then
	
# elif [ "$opcion" -eq 8 ]; then
	
else
	echo "Opción inválida. Por favor, seleccione una opción del 1 al 8."
fi