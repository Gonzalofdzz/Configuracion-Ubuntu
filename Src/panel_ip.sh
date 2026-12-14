#!/bin/bash
while true; do
echo "====== GESTOR DE IP ======="
echo "1. CONSULTAR TU IP"
echo "2. GESTIONAR TU IP"
echo "3. COMPROBAR CONECTIVIDAD"
echo "4. RESOLUCION LOCAL"
echo "5. DNS"
echo "6. IP ESTATICA"
echo "7. DHCP"
echo "8. CERRAR PROGRAMA"

read -p "¿CON QUE QUIERES EMPEZAR? (1-8): " opcion

if [ "$opcion" -eq 1 ]; then
    ip address
    fi

elif [ "$opcion" -eq 2 ]; then

    echo "====== ¿QUE QUIERES HACER? ======"
    echo "1. ACTIVAR EL FIREWALL"
    echo "2. DESACTIVAR EL FIREWALL"

    read -p "¿QUE QUIERES HACER? (1-2): " opcion

    if [ "$opcion" -eq 1 ]; then
    sudo ufw enable
     
    elif [ "$opcion" -eq 2 ]; then
    sudo ufw disable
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
	
elif [ "$opcion" -eq 8 ]; then

break

else
	echo "Opción inválida. Por favor, seleccione una opción del 1 al 8."
fi 

done

# Cambio 1 rama2
# Cambio 2 rama2