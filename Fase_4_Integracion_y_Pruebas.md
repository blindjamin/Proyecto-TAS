# Fase 4: Integración de Clientes (Windows 10) y Pruebas (Troubleshooting y DHCP)

Esta fase describe paso a paso cómo integrar las máquinas virtuales Windows 10 al dominio corporativo obteniendo su direccionamiento IP de forma dinámica a través del servicio DHCP de Cisco. Utilizaremos las denominaciones exactas de tus nodos de GNS3 para evitar confusiones de red.

* **Cliente de Ventas (Matriz):** Nodo GNS3 **`Ventas-VLAN10`**
* **Cliente de Producción (Matriz):** Nodo GNS3 **`Prod-VLAN20`**
* **Cliente de Logística (Sucursal):** Nodo GNS3 **`Logisitica-VLAN100`**
* **Servidor DNS Principal:** Nodo GNS3 **`Servidor-VLAN50`** (IP: `192.168.50.10`)
* **Servidor DNS Sucursal:** Nodo GNS3 **`ServSuc-VLAN150`** (IP: `192.168.150.10`)

---

## 1. Configuración de Red en el Cliente (Modo DHCP)

En este diseño optimizado, las tarjetas de red de las máquinas virtuales de Windows 10 se configuran para adquirir direccionamiento de forma automática.

### Configuración del Adaptador de Red (GUI)
1. En GNS3, haz doble clic sobre el nodo cliente respectivo (ej. **`Ventas-VLAN10`**) para abrir su consola.
2. Presiona las teclas `Windows + R` $\rightarrow$ escribe `ncpa.cpl` $\rightarrow$ presiona **Enter** o haz clic en **OK**. *(Abre directamente la ventana de adaptadores de red).*
3. Haz derecho sobre el adaptador de red principal (ej. `Ethernet`) $\rightarrow$ selecciona **Properties**.
4. Haz doble clic en **Internet Protocol Version 4 (TCP/IPv4)**.
5. Selecciona la opción **Obtain an IP address automatically** (Obtener una dirección IP automáticamente).
6. Selecciona la opción **Obtain DNS server address automatically** (Obtener la dirección del servidor DNS automáticamente).
7. Haz clic en **OK** $\rightarrow$ **Close**.

*(Repite este procedimiento en **`Prod-VLAN20`** y en **`Logisitica-VLAN100`**).*

---

## 2. Unión al Dominio Corporativo (Windows 10)

Una vez que la red está configurada en modo automático, el cliente recibirá los parámetros IP y la dirección DNS del controlador de dominio.

1. En la consola del cliente Windows 10, haz clic en **Inicio** $\rightarrow$ haz clic en el icono de **Settings** (engranaje).
2. Haz clic en **System** $\rightarrow$ desplázate hacia abajo en el panel izquierdo y selecciona **About**.
3. En la sección *Related settings* en el extremo derecho, haz clic en **Rename this PC (advanced)**.
4. En la ventana emergente *System Properties*, en la pestaña *Computer Name*, haz clic en el botón **Change...**.
5. En el campo **Computer name**, renombra tu cliente de forma ordenada (ej. `VENTAS-PC-01` o `LOG-PC-01`).
6. En la sección **Member of**, selecciona **Domain** e introduce el dominio:
   * Para clientes de Santiago (`Ventas-VLAN10` y `Prod-VLAN20`): `omegacargo.cl`
   * Para clientes de la Sucursal (`Logisitica-VLAN100`): `logistica.omegacargo.cl`
7. Haz clic en **OK**.
8. Introduce las credenciales de administrador autorizadas:
   * **Username:** `OMEGACARGO\Administrador` (o `LOGISTICA\Administrador` según el dominio).
   * **Password:** La contraseña del administrador.
9. Al ver el mensaje de bienvenida al dominio, haz clic en **OK** $\rightarrow$ **Close** $\rightarrow$ **Restart Now**.

---

## 3. Despliegue y Validación de las GPOs

Inicia sesión con un usuario del dominio (ej. `venta.user01` en `Ventas-VLAN10`). Para forzar la aplicación de políticas del Active Directory, abre una consola de comandos (`cmd`) y ejecuta:
```cmd
gpupdate /force
```

### ¿Cómo verificar que cada política se aplicó correctamente?
* **GPO 1: Política de Contraseñas:** Intenta cambiar la contraseña de tu usuario por una muy sencilla (ej. `123`). Debe arrojar un error de complejidad.
* **GPO 2: Restricción del Panel de Control:** Abre Inicio $\rightarrow$ escribe `Control Panel`. Al intentar abrirlo, el sistema debe bloquear el acceso indicando restricciones administrativas.
* **GPO 3: Bloqueo de Almacenamiento USB:** Conecta un pendrive virtual e intenta escribir o leer archivos. Debe mostrar el error: *"Access is Denied"*.
* **GPO 4: Fondo de Pantalla Corporativo:** El fondo del escritorio debe mostrar la imagen institucional de Omega Cargo sin permitir su modificación.

---

## 4. Bloques de Diagnóstico Activos (Troubleshooting y DHCP)

### Diagnóstico 1: Liberar y Renovar la Concesión DHCP
Si un cliente no está recibiendo IP o tiene una IP de autoconfiguración inválida (rango APIPA `169.254.x.x`):
```cmd
ipconfig /release
ipconfig /renew
```
* La terminal debe retornar la nueva IP asignada por el router (ej. `192.168.10.11` en `Ventas-VLAN10`).

### Diagnóstico 2: Comprobación de Configuración IP, DNS y DHCP
Para verificar de qué servidor DHCP y DNS proviene la configuración de red:
```cmd
ipconfig /all
```
* El campo **DHCP Enabled** debe ser `Yes`, **DHCP Server** debe ser la IP del router (ej. `192.168.10.1`) y **DNS Servers** debe ser el DC (`192.168.50.10` o `192.168.150.10`).

### Diagnóstico 3: Validación de la Resolución de Nombres
```cmd
nslookup omegacargo.cl
```
* Debe devolver la IP del controlador de dominio (`192.168.50.10`).

### Diagnóstico 4: Auditoría de Directivas de Grupo (GPOs)
```cmd
gpresult /r
```
* Debe listar bajo "Applied Group Policy Objects" las directivas corporativas configuradas.

### Diagnóstico 5: Reporte HTML Detallado para Auditoría
```cmd
gpresult /h C:\Users\Public\gpo_report.html
```
* Genera un reporte web para verificar el estado de todas las GPOs aplicadas.
