# Fase 1: Diseño e Interconexión de Red (GNS3, Configuración de Switch GUI y Servidor DHCP)

Esta guía técnica detalla la configuración a nivel físico y lógico de los equipos de red de **Omega Cargo** adaptada para la simulación en GNS3 utilizando el **Ethernet Switch integrado** de la plataforma (que se administra mediante entorno gráfico y no posee consola de comandos). 

---

## 1. Diseño y Diagrama de la Topología en GNS3

El diseño consta de dos ubicaciones físicas interconectadas a nivel de Capa 3 mediante un enlace punto a punto `/30` y enrutamiento estático. 

```text
                           [Enlace WAN: 10.0.0.0/30]
              (Gi0/1) .1                               .2 (Gi0/1)
        [Santiago-Router] <=========================> [Logistica-Router]
              (Gi0/0)                                       (Gi0/0)
                 |                                             |
           (Trunk dot1q)                                 (Trunk dot1q)
                 |                                             |
              (Port 1)                                      (Port 1)
         [Santiago-SW]                                  [Logistica-SW]
         (Port 2 - 4)                                    (Port 2 - 3)
        /      |     \                                   /          \
    (Port 2) (Port 3) (Port 4)                       (Port 2)     (Port 3)
     VLAN10   VLAN20   VLAN50                         VLAN100      VLAN150
     Ventas   Prod.  Servidor AD                      Logística   Serv. Suc.
```

### Tabla de Puertos del Switch Integrado (GNS3 GUI)

#### Santiago-SW (Sede Principal)
* **Port 1:** Tipo: **`dot1q`** | VLAN: `1` (Troncal hacia `Santiago-Router` interfaz `Gi0/0`).
* **Port 2:** Tipo: **`access`** | VLAN: `10` (Conectado a la VM `Ventas-VLAN10`).
* **Port 3:** Tipo: **`access`** | VLAN: `20` (Conectado a la VM `Prod-VLAN20`).
* **Port 4:** Tipo: **`access`** | VLAN: `50` (Conectado al Servidor `DC-01` / `Servidor-VLAN50`).
* *Nota: Los puertos 0, 5, 6, 7 quedan en VLAN 1 por defecto sin utilizar.*

#### Logistica-SW (Sucursal Logística)
* **Port 1:** Tipo: **`dot1q`** | VLAN: `1` (Troncal hacia `Logistica-Router` interfaz `Gi0/0`).
* **Port 2:** Tipo: **`access`** | VLAN: `100` (Conectado a la VM `Logistica-VLAN100`).
* **Port 3:** Tipo: **`access`** | VLAN: `150` (Conectado al Servidor `SUC-DC-01` / `ServSuc-VLAN150`).
* *Nota: Los puertos 0, 4, 5, 6, 7 quedan en VLAN 1 por defecto sin utilizar.*

---

## 2. Configuración Gráfica (GUI) de los Switches en GNS3

Dado que se utilizan los switches Ethernet integrados de GNS3, **estos no disponen de sistema operativo Cisco IOS ni de consola de comandos CLI**. Por lo tanto, no es necesario (ni posible) configurar comandos como `spanning-tree portfast` o `switchport mode trunk`. El switch integrado no corre protocolo STP, por lo que **las interfaces pasan al estado de reenvío inmediatamente sin generar retrasos en el DHCP**.

### A. Configuración de Santiago-SW (GUI)
1. En GNS3, haz clic derecho sobre el nodo **Santiago-SW** y selecciona **Configure**.
2. En la ventana de *Node Properties*, haz clic en la pestaña **Santiago-SW configuration**.
3. **Configurar el Troncal (Port 1):**
   * En la tabla de puertos, haz clic sobre el **Port 1**.
   * A la izquierda, en *Settings*:
     - **VLAN:** `1`
     - **Type:** Selecciona **`dot1q`** en el menú desplegable.
   * Haz clic en el botón **Add** para aplicar el cambio a la tabla de la derecha.
4. **Configurar Puerto de Ventas (Port 2):**
   * En la tabla de puertos, selecciona **Port 2**.
   * A la izquierda, en *Settings*:
     - **VLAN:** Cambia el valor a **`10`**.
     - **Type:** Selecciona **`access`**.
   * Haz clic en **Add**.
5. **Configurar Puerto de Producción (Port 3):**
   * En la tabla de puertos, selecciona **Port 3**.
   * A la izquierda, en *Settings*:
     - **VLAN:** Cambia el valor a **`20`**.
     - **Type:** Selecciona **`access`**.
   * Haz clic en **Add**.
6. **Configurar Puerto de Servidores (Port 4):**
   * En la tabla de puertos, selecciona **Port 4**.
   * A la izquierda, en *Settings*:
     - **VLAN:** Cambia el valor a **`50`**.
     - **Type:** Selecciona **`access`**.
   * Haz clic en **Add**.
7. Haz clic en **Apply** y luego en **OK**.

---

### B. Configuración de Logistica-SW (GUI)
1. En GNS3, haz clic derecho sobre **Logistica-SW** $\rightarrow$ selecciona **Configure**.
2. **Configurar el Troncal (Port 1):**
   * Selecciona **Port 1** en la tabla.
   * A la izquierda: **VLAN** = `1`, **Type** = **`dot1q`**.
   * Haz clic en **Add**.
3. **Configurar Puerto de Logística (Port 2):**
   * Selecciona **Port 2** en la tabla.
   * A la izquierda: **VLAN** = **`100`**, **Type** = **`access`**.
   * Haz clic en **Add**.
4. **Configurar Puerto de Servidor de Sucursal (Port 3):**
   * Selecciona **Port 3** en la tabla.
   * A la izquierda: **VLAN** = **`150`**, **Type** = **`access`**.
   * Haz clic en **Add**.
5. Haz clic en **Apply** y luego en **OK**.

---

## 3. Configuración Detallada de los Routers (Capa 3 y Servidor DHCP)

### A. Configuración de Santiago-Router (Matriz)

Abre la consola de `Santiago-Router` (doble clic o clic derecho $\rightarrow$ Console) e ingresa:

```ios
enable
configure terminal

! 1. Encender la interfaz física
interface GigabitEthernet0/0
 no shutdown
exit

! 2. Crear las subinterfaces lógicas y asignar IP (Gateways)
interface GigabitEthernet0/0.10
 encapsulation dot1Q 10
 ip address 192.168.10.1 255.255.255.0
exit

interface GigabitEthernet0/0.20
 encapsulation dot1Q 20
 ip address 192.168.20.1 255.255.255.0
exit

interface GigabitEthernet0/0.50
 encapsulation dot1Q 50
 ip address 192.168.50.1 255.255.255.0
exit

! 3. Configurar interfaz WAN hacia sucursal
interface GigabitEthernet0/1
 description Enlace WAN hacia Sucursal Logistica
 ip address 10.0.0.1 255.255.255.252
 no shutdown
exit

! 4. CONFIGURAR EL SERVICIO DHCP LOCAL EN EL ROUTER SANTIAGO
! Excluir las primeras 10 IPs (Gateways, Direccionamiento de control)
ip dhcp excluded-address 192.168.10.1 192.168.10.10
ip dhcp excluded-address 192.168.20.1 192.168.20.10

! Pool DHCP para VLAN 10 (Ventas)
ip dhcp pool POOL_Ventas
 network 192.168.10.0 255.255.255.0
 default-router 192.168.10.1
 dns-server 192.168.50.10
 lease 7
exit

! Pool DHCP para VLAN 20 (Producción y Despacho)
ip dhcp pool POOL_Produccion
 network 192.168.20.0 255.255.255.0
 default-router 192.168.20.1
 dns-server 192.168.50.10
 lease 7
exit

! 5. Enrutamiento Estático hacia las redes de la Sucursal
ip route 192.168.100.0 255.255.255.0 10.0.0.2
ip route 192.168.150.0 255.255.255.0 10.0.0.2
```

---

### B. Configuración de Logistica-Router (Sucursal)

Abre la consola de `Logistica-Router` e ingresa:

```ios
enable
configure terminal

! 1. Encender la interfaz física
interface GigabitEthernet0/0
 no shutdown
exit

! 2. Crear las subinterfaces lógicas
interface GigabitEthernet0/0.100
 encapsulation dot1Q 100
 ip address 192.168.100.1 255.255.255.0
exit

interface GigabitEthernet0/0.150
 encapsulation dot1Q 150
 ip address 192.168.150.1 255.255.255.0
exit

! 3. Configurar interfaz WAN hacia Santiago
interface GigabitEthernet0/1
 description Enlace WAN hacia Santiago (Matriz)
 ip address 10.0.0.2 255.255.255.252
 no shutdown
exit

! 4. CONFIGURAR EL SERVICIO DHCP LOCAL EN LA SUCURSAL
ip dhcp excluded-address 192.168.100.1 192.168.100.10

! Pool DHCP para la VLAN 100 (Logística)
ip dhcp pool POOL_Logistica
 network 192.168.100.0 255.255.255.0
 default-router 192.168.100.1
 dns-server 192.168.150.10
 lease 7
exit

! 5. Enrutamiento Estático (Ruta por Defecto)
ip route 0.0.0.0 0.0.0.0 10.0.0.1
```

---

## 4. ¿Cómo saber si funcionó? (Diagnóstico de Red y DHCP)

### Prueba 1: Comprobar la Tabla de Concesiones DHCP (Leases)
En `Santiago-Router` o `Logistica-Router`, ingresa:
```ios
show ip dhcp binding
```
* **Qué buscar:** Debe aparecer una lista con las direcciones IP asignadas a los clientes dinámicos de GNS3.

### Prueba 2: Comprobar el Estado de los Pools DHCP
```ios
show ip dhcp pool
```
* **Qué buscar:** Debe mostrar cada pool configurado y el contador de IPs arrendadas (`Leased addresses`).
