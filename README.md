RESUMEN - DUPLICAR PANTALLAS EN LOGIN (MAC STUDIO) HECHO POR DANIEL PASCUAL Y PEDRO DE CABO SIN LA SUPERVISIÓN DE UN ADULTO COMO MANUEL LOPEZ.


Problema

--> Nuestro login se imprime en otra pantalla (ej. una BlackMagic, una Virtual o una Física) que no podemos ver, por lo que el inicio de sesión se dificulta.




Objetivo

- Duplicar pantallas antes de login (pantalla de autenticación visible).




Contras encontradas

- Desde el login no se pueden llamar ciertas aplicaciones como DisplayPlacer.

- El login o GPOs son muy agresivos y no deja llamar a osascript hasta que no haya una Interfaz gráfica para el usuario.

- El teclado windows no acepta atajos como Command + F1. 




Solución aplicada

- Se usa un LaunchDaemon de sistema: /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

- El daemon ejecuta un binario compilado: /usr/local/scripts/mirror-displays

- El binario envía la combinación Cmd+F1 a nivel HID (root), sin depender de GUI/Accesibilidad.


Ficheros de deploy


- mirror-displays (binario)
- com.Hogarthww.mirror-boot.plist



Nota


- mirror-displays.swift NO es necesario en cliente; solo sirve para recompilar el binario.

Pasos de deploy en cliente
1) Copiar archivos al cliente (por ejemplo a /tmp):
   - /tmp/mirror-displays
   - /tmp/com.Hogarthww.mirror-boot.plist

2) Instalar binario:
   sudo mkdir -p /usr/local/scripts
   sudo mv /tmp/mirror-displays /usr/local/scripts/mirror-displays
   sudo chmod 755 /usr/local/scripts/mirror-displays

3) Instalar daemon:
   sudo mv /tmp/com.Hogarthww.mirror-boot.plist /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist
   sudo chown root:wheel /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist
   sudo chmod 644 /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

4) Cargar/reiniciar servicio:
   sudo launchctl bootout system /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist 2>/dev/null || true
   sudo launchctl bootstrap system /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

5) Verificar:
   sudo launchctl print system/com.Hogarthww.mirror-boot | head -n 40
   sudo tail -n 50 /var/log/com.Hogarthww.mirror-boot.stderr.log
   sudo tail -n 50 /var/log/com.Hogarthww.mirror-boot.stdout.log

6) Prueba final:
   sudo reboot

Resultado esperado
- Al arrancar el equipo, la salida de video se duplica en pantalla de login.
