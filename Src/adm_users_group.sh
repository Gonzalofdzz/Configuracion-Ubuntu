    echo "==== ¿QUE QUIERES GESTIONAR? ===="
	echo ""
	echo "=== USUARIOS ==="
	echo "1. QUIERO CREAR UN NUEVO USUARIO"
	echo "2. QUIERO CREAR MULTIPLES USUARIOS"
	echo "3. QUIERO ELIMINAR UN USUARIO EXISTENTE"
	echo "4. QUIERO CONSULTAR LOS USUARIOS CREADOS"
	echo "5. QUIERO TENER LA LISTA DE USUARIOS"
	echo ""
	echo "=== GRUPOS ==="
	echo "6. QUIERO CREAR UN GRUPO"
	echo "7. QUIERO ELIMINAR UN GRUPO"
	echo "8. QUIERO PONER UN USUARIO EN UN GRUPO"
	echo "9. QUIERO QUITAR UN USUARIO DE UN GRUPO"
	echo "10. QUIERO TENER LA LISTA DE GRUPOS"

	read -p "ELIGE DEL 1 AL 10 LO QUE QUIERES GESTIONAR:" opcion

	if [ "$opcion" -eq 1 ]; then

		read -p "NOMBRE DEL USUARIO: " usuario
		sudo adduser "$usuario"

	elif [ "$opcion" -eq 2 ]; then

		read -p "NOMBRE DEL USUARIO : " usuario
		read -p "¿QUIERES ELIMINAR LA CARPETA DEL USUARIO? (s/n): " respuesta

		if [ "$respuesta" = "s" ]; then
			sudo deluser --remove-home "$usuario"

		elif [ "$respuesta" = "n" ]; then
			sudo deluser "$usuario"

		else
			echo "OPCION INCORRECTA"
		fi

	elif [ "$opcion" -eq 3 ]; then

		read -p "NOMBRE DEL GURPO: " grupo
		sudo groupadd "$grupo"

	elif [ "$opcion" = "4" ]; then

		read -p "NOMBRE DEL USUARIO: " usuario
		read -p "NOMBRE DEL GRUPO: " grupo
		sudo usermod -aG "$grupo" "$usuario"

	elif [ "$opcion" = "5" ]; then

		read -p "NOMBRE DEL USUARIO: " usuario
		read -p "NOMBRE DEL GRUPO: " grupo
		sudo gpasswd -d "$usuario" "$grupo"

	elif [ "$opcion" = "6" ]; then

		read -p "NOMBRE DE USUARIO: " usuario
		id "$usuario"

	elif [ "$opcion" = "7" ]; then

		echo "===== USUARIOS ====="
		cat /etc/passwd

		echo "===== GRUPOS ====="
		cat /etc/group

	elif [ "$opcion" = "8" ]; then

		read -p "¿CUANTOS USUARIOS QUIERE CREAR?: " cantidad

		if [[ "$cantidad" =~ ^[1-9][0-9]*$ ]]; then

			for ((i=1; i<=cantidad; i++)); do
				echo "CREANDO NUEVO USUARIO $i"
				read -p "NOMBRE DEL USUARIO: " usuario
				sudo adduser "$usuario"
			done

		else
			echo " PORFAVOR, INTRODUZCA UN NUMERO ENTERO POSITIVO."
		fi

	else
		echo "OPCION INCORRECTA"

	fi