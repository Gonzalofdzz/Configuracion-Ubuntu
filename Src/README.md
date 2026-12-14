# Suite de Scripts de Administración de Sistemas en Linux (Bash)

Este repositorio contiene una colección de scripts en Bash diseñados para automatizar y facilitar tareas comunes de administración de sistemas en entornos Linux (principalmente distribuciones basadas en Debian/Ubuntu), incluyendo gestión de red, firewall, usuarios, grupos y contraseñas.

Requisitos Previos

Sistema Operativo: Linux (Debian, Ubuntu o derivados).

Intérprete: Bash (#!/bin/bash).

Privilegios: Acceso a sudo o ejecución como usuario root (necesario para modificar usuarios, contraseñas y reglas de firewall).

Herramientas necesarias:

iproute2 (comando ip).

ufw (Uncomplicated Firewall).

openssl (generación de contraseñas seguras).

passwd y chage (gestión de cuentas y caducidad).

Instrucciones de Ejecución

Otorgar permisos de ejecución a los archivos .sh:

chmod +x *.sh

Ejecutar el script deseado:

./nombre_del_script.sh

Descripción de los Scripts

1. adm_passwd.sh (Gestor Avanzado de Contraseñas)

Propósito: Administrar la seguridad, generación y políticas de caducidad de contraseñas de los usuarios del sistema.

Funciones implementadas:

Opción 1 y 2: Generación de una o múltiples contraseñas aleatorias en formato Hexadecimal o Base64 especificando la longitud en bytes mediante openssl.

Opción 3: Cambio de contraseña para un usuario existente (sudo passwd).

Opción 4: Consulta del estado actual de la contraseña (sudo passwd -S).

Opción 5: Bloqueo (passwd -l) o desbloqueo (passwd -u) de la cuenta de un usuario.

Opción 6 y 7: Consulta y configuración de políticas de caducidad (días máximos, mínimos y días de aviso) usando chage.

Opción 8: Obligar a un usuario a cambiar su contraseña en el próximo inicio de sesión (chage -d 0).

2. panel_contraseñas.sh (Gestor de Contraseñas - Versión Inicial)

Propósito: Versión preliminar o en desarrollo de adm_passwd.sh.

Funciones implementadas:

Opción 1 y 2: Generación de contraseñas en Base64 y Hexadecimal.

Opción 3 y 4: Cambio de contraseña y consulta de estado de un usuario.

Observaciones técnicas:

Las opciones de la 5 a la 8 aparecen en el menú, pero su código está comentado pendiente de implementación.

Contiene errores de sintaxis en los bucles de generación (variables no inicializadas en la opción 1 y argumentos extra en openssl en la opción 2).

3. adm_users_group.sh (Gestor de Usuarios y Grupos)

Propósito: Administrar cuentas locales y pertenencia a grupos en el sistema.

Funciones implementadas:

Creación de usuarios individuales (adduser).

Creación masiva de usuarios mediante un bucle validado con expresiones regulares.

Eliminación de usuarios con opción de borrar su directorio personal (deluser --remove-home).

Creación de nuevos grupos (groupadd).

Añadir (usermod -aG) y quitar (gpasswd -d) usuarios de un grupo.

Consulta de información de un usuario (id) y listado completo del sistema (/etc/passwd y /etc/group).

Observaciones técnicas:

Los números mostrados en el menú en pantalla (1 al 10) no coinciden con las acciones ejecutadas en el código (1 al 8). Por ejemplo, elegir la opción 2 ("Crear múltiples usuarios") ejecutará el bloque para eliminar un usuario.

4. panel_firewall.sh (Gestor de Firewall UFW)

Propósito: Proporcionar una interfaz de línea de comandos para administrar el cortafuegos ufw.

Funciones implementadas:

Opción 1: Muestra las interfaces de red mediante ip address (el menú indica "Consultar estado", que correspondería a sudo ufw status).

Opción 2: Activar (ufw enable) o desactivar (ufw disable) el firewall.

Opción 3: Configurar reglas para puertos específicos indicando protocolo (TCP o UDP).

Opción 4: Permitir conexiones entrantes desde una dirección IP específica (ufw allow from <IP>).

Observaciones técnicas:

En la opción 3, tanto habilitar como bloquear ejecutan ufw allow por un error de copiado (bloquear debería usar ufw deny).

Las opciones 5, 6 y 7 están comentadas y falta el cierre final done del bucle while al terminar el archivo.

5. panel_ip.sh (Gestor de IP - En Desarrollo)

Propósito: Plantilla base diseñada para la configuración y diagnóstico de red.

Funciones implementadas:

Opción 1: Consulta de direcciones IP mediante ip address.

Observaciones técnicas:

Las opciones 2, 3 y 4 contienen código reciclado de los scripts de firewall y contraseñas (activar UFW, cambiar contraseña y consultar estado de usuario).

Las opciones 5, 6 y 7 están comentadas esperando su desarrollo.

Contiene un cierre fi adicional en la línea 17 que provocará un error de sintaxis al ejecutarlo.

Recomendaciones de Mejora

Unificar scripts duplicados: Utilizar adm_passwd.sh como versión definitiva de contraseñas y descartar panel_contraseñas.sh.

Corregir índices de menú: Alinear las opciones impresas por echo con los bloques if/elif en adm_users_group.sh y panel_ip.sh.

Revisar sintaxis Bash: Añadir el done faltante en panel_firewall.sh y eliminar el fi sobrante en panel_ip.sh.

Encabezado Shebang: Agregar #!/bin/bash en la primera línea de adm_users_group.sh.

Cambio 1 realizado en rama1

PRUEBA RAMA1

Cambio 2 realizado en rama1