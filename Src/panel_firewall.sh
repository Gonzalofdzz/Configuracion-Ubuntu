#!/bin/bash
while true; do
echo "====== GESTOR DE FIREWALL ======="
echo "1. CONSULTAR ESTADO"
echo "2. ACTIVAR O DESACTIVAR EL FIREWALL"
echo "3. HABILITAR O BLOQUEAR LOS PUERTOS (TCP/UDP)"
echo "4. HABILITAR DESDE UNA DIRECCIÓN IP CONEXIONES"
echo "5. CONFIGURA LAS POLITICAS PREDERTERMINADAS"
echo "6. REINICIAR EL FIREWALL"
echo "7. SALIR DEL PROGRAMA"

read -p "¿CON QUE QUIERES EMPEZAR? (1-7): " opcion

if [ "$opcion" -eq 1 ]; then
    ip address

elif [ "$opcion" -eq 2 ]; then

    echo "====== ¿QUE QUIERES HACER? ======"
    echo "1. ACTIVAR EL FIREWALL"
    echo "2. DESACTIVAR EL FIREWALL"

    read -p "¿QUE QUIERES HACER? (1-2): " opcion

    if [ "$opcion" -eq 1 ]; then
    sudo ufw enable
     
    elif [ "$opcion" -eq 2 ]; then
    sudo ufw disable

    else
    echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
    fi

elif [ "$opcion" -eq 3 ]; then

echo "====== ¿QUE QUIERES HACER? ======"
echo "1. QUIERO HABILITAR LOS PUERTOS"
echo "2. QUIERO BLOQUEAR LOS PUERTOS"

read -p "¿QUE QUIERES HACER? (1-2): "    opcion
read -p "¿QUE PUERTO QUIERES HABILITAR O BLOQUEAR?: " puerto
read -p "¿ES PUERTO TCP O UDP?: " formato

    if [ "$opcion" -eq 1 ]; then
    sudo ufw allow "$puerto"/"$formato"

    elif [ "$opcion" -eq 2 ]; then
    sudo ufw allow "$puerto"/"$formato"

    else
    echo "LOS PARAMETROS INGRESADOS GENERAN DISCREPANCIAS, PORFAVOR VUELVA A INTENTARLO."
    fi

elif [ "$opcion" -eq 4 ]; then
read -p "INTRODUZCA UNA IP PARA LA CONEXION (EJ. 192.168.1.20): " ip
sudo ufw allow from "$ip"

else
echo "ERROR EN EL INGRESO DE LA IP, PORFAVOR VUELVA A INTENTARLO"
fi
# elif [ "$opcion" -eq 5 ]; then
	
# elif [ "$opcion" -eq 6 ]; then
	
# elif [ "$opcion" -eq 7 ]; then
	
elif [ "$opcion" -eq 8 ]; then


break 
else
	
# Cambio 1 rama3
# Cambio 2 rama3