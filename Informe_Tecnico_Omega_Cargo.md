**Taller de Administración de Sistemas | Paralelo: 301 | Fecha: 19 de Junio de 2026**

# **Informe Técnico Final: Infraestructura de Red Segmentada y Servicios de Identidad**

## **Caso de Estudio 12: Estructura Jerárquica de Active Directory y Red Segmentada con DHCP**

---

### **Profesor:**
Gonzalo Mendoza

### **Integrantes y Definición de Roles:**
* **[Nombre del Estudiante 1]** - *Rol: Arquitecto de Red y Enrutamiento Cisco.* Responsable del diseño de la topología en GNS3, configuración de VLANs, troncales, subinterfaces y el servicio DHCP en los routers.
* **[Nombre del Estudiante 2]** - *Rol: Administrador de Directorio Activo y DNS Windows Server.* Responsable de la promoción de los DCs (matriz y subdominio), estructuración de OUs, DNS directas/inversas y delegación administrativa.
* **[Nombre del Estudiante 3]** - *Rol: Especialista en Ciberseguridad, GPOs y Evaluación Económica.* Responsable de las directivas de grupo, análisis de TCO (Costo Total de Propiedad), CapEx vs. OpEx y el plan de pruebas final.

---

## **ÍNDICE**

* [1. Introducción](#1-introducción)
  * [1.1 Descripción General del Proyecto](#11-descripción-general-del-proyecto)
  * [1.2 Propósito del Informe](#12-propósito-del-informe)
  * [1.3 Metodología de Trabajo Aplicada](#13-metodología-de-trabajo-aplicada)
* [2. Contexto de la Empresa](#2-contexto-de-la-empresa)
  * [2.1 Antecedentes Omega Cargo](#21-antecedentes-omega-cargo)
  * [2.2 Estructura Organizativa y Operativa](#22-estructura-organizativa-y-operativa)
  * [2.3 Problemática Identificada](#23-problemática-identificada)
  * [2.4 Necesidades Tecnológicas Identificadas](#24-necesidades-tecnológicas-identificadas)
* [3. Objetivos](#3-objetivos)
  * [3.1 Objetivo General](#31-objetivo-general)
  * [3.2 Objetivos Específicos](#32-objetivos-específicos)
* [4. Alcance y Limitaciones](#4-alcance-y-limitaciones)
  * [4.1 Alcance Técnico de la Propuesta](#41-alcance-técnico-de-la-propuesta)
  * [4.2 Limitaciones del Entorno de Implementación](#42-limitaciones-del-entorno-de-implementación)
* [5. Diseño de Arquitectura de Red y Justificación Económica](#5-diseño-de-arquitectura-de-red-y-justificación-económica)
  * [5.1 Diseño de Topología Lógica](#51-diseño-de-topología-lógica)
  * [5.2 Redundancia y Escalabilidad](#52-redundancia-y-escalabilidad)
  * [5.3 Evaluación Económica y Costo Total de Propiedad (TCO)](#53-evaluación-económica-y-costo-total-de-propiedad-tco)
* [6. Configuración de Dispositivos y Servicios (Prueba de Concepto)](#6-configuración-de-dispositivos-y-servicios-prueba-de-concepto)
  * [6.1 Configuración de Red Capa 2 (Switches Integrados en GNS3)](#61-configuración-de-red-capa-2-switches-integrados-en-gns3)
  * [6.2 Configuración de Red Capa 3 y DHCP (Routers Cisco)](#62-configuración-de-red-capa-3-y-dhcp-routers-cisco)
  * [6.3 Configuración de Windows Server (Active Directory y DNS)](#63-configuración-de-windows-server-active-directory-y-dns)
* [7. Plan de Pruebas y Validaciones (Troubleshooting)](#7-plan-de-pruebas-y-validaciones-troubleshooting)
* [8. Políticas de Seguridad Sugeridas](#8-políticas-de-seguridad-sugeridas)
* [9. Gestión del Cambio y Análisis de Riesgos](#9-gestión-del-cambio-y-análisis-de-riesgos)
* [10. Plan de Continuidad y Mejora Futura](#10-plan-de-continuidad-y-mejora-futura)
* [11. Conclusiones](#11-conclusiones)
* [12. Bibliografía](#12-bibliografía)

---

## **1. Introducción**

### **1.1 Descripción General del Proyecto**
Este proyecto presenta el diseño e implementación de una solución de infraestructura de red y servicios de identidad centralizada para la empresa **Omega Cargo**, enfocándose en resolver la falta de control de accesos, problemas de direccionamiento y la segmentación del tráfico. 

La solución planteada utiliza switches integrados y routers Cisco en un entorno virtualizado GNS3 para segmentar los departamentos a través de VLANs con direccionamiento IP dinámico asignado directamente por los routers. En el plano lógico de identidades, se despliega un bosque de Active Directory en Windows Server que abarca la casa matriz y un subdominio para la sucursal de logística, administrado bajo el modelo de privilegios de roles **AGDLP** y resguardado por directivas de seguridad centralizadas (GPOs).

### **1.2 Propósito del Informe**
El propósito de este informe es detallar el diseño conceptual, las configuraciones técnicas paso a paso y la validación práctica de la solución implementada. Asimismo, se adjunta una evaluación económica integral y un estudio del Costo Total de Propiedad (TCO) que justifica financieramente cada decisión de hardware y licenciamiento de software, orientada al beneficio de una startup de 50 usuarios.

### **1.3 Metodología de Trabajo Aplicada**
El desarrollo del proyecto se ejecutó en etapas consecutivas:
1. **Fase de Levantamiento:** Análisis de requerimientos técnicos e identificación de brechas de seguridad en Omega Cargo.
2. **Fase de Diseño:** Modelado de subredes VLAN, tabla de direccionamiento y árbol jerárquico de Unidades Organizativas (OUs).
3. **Fase de Simulación:** Construcción de la maqueta lógica en GNS3 e instalación de sistemas operativos virtuales.
4. **Fase de Configuración y Automatización:** Despliegue de políticas Cisco IOS, scripts de PowerShell y promoción de DCs.
5. **Fase de Pruebas:** Ejecución de pruebas de diagnóstico para la aprobación y verificación del proyecto.

---

## **2. Contexto de la Empresa**

### **2.1 Antecedentes Omega Cargo**
Omega Cargo es una empresa chilena en fase de crecimiento activo que se especializa en la venta, almacenamiento, logística y distribución de insumos de oficina y aseo. La corporación está expandiendo sus operaciones físicas, abriendo una sucursal logística de almacenamiento para descentralizar los despachos.

### **2.2 Estructura Organizativa y Operativa**
La estructura del laboratorio se ha modelado utilizando 3 máquinas virtuales de host y 2 servidores para representar las áreas clave de la corporación que cuenta con 50 colaboradores distribuidos de la siguiente manera:

| Departamento | Función Principal | Cantidad de Empleados | Ubicación Física | Representación en Laboratorio GNS3 |
| :--- | :--- | :---: | :--- | :--- |
| **Gerencia General** | Dirección estratégica y planeación de negocio. | 3 | Casa Matriz (Santiago) | *(Simulado en políticas de router)* |
| **IT (Tecnología)** | Administración de sistemas y soporte técnico. | 5 | Casa Matriz (Santiago) | *(Simulado en políticas de router)* |
| **Ventas** | Gestión comercial y portal de ventas. | 15 | Casa Matriz (Santiago) | Máquina virtual `Ventas-VLAN10` |
| **Producción y Despacho**| Control de existencias y despacho local. | 12 | Casa Matriz (Santiago) | Máquina virtual `Prod-VLAN20` |
| **Logística de Sucursal** | Almacenamiento masivo y recepción sucursal. | 15 | Sucursal Remota | Máquina virtual `Logistica-VLAN100` |

---

### **2.3 Problemática Identificada**
Durante el levantamiento de información con el equipo directivo de Omega Cargo, se detectaron las siguientes vulnerabilidades:
1. **Ineficiencia en Administración de Red:** Al no contar con un servidor de asignación de direcciones IPs dinámicas (DHCP), la asignación manual genera colisiones de IPs frecuentes y sobrecarga al personal de soporte técnico.
2. **Falta de Segmentación:** No existen VLANs. El tráfico administrativo de Gerencia y TI viaja en el mismo medio físico que el de Ventas y Producción, exponiendo datos confidenciales y generando cuellos de botella de broadcast.
3. **Identidad Descentralizada y Vulnerable:** Cada equipo cliente mantiene usuarios locales. No hay control de políticas de complejidad de contraseñas, permitiendo accesos débiles. Tampoco existe trazabilidad sobre qué usuario realiza modificaciones.
4. **Riesgos de Fuga de Información y Malware:** Los usuarios estándar tienen privilegios para instalar software y utilizar puertos USB sin restricción alguna, siendo el vector principal de propagación de ransomware.

---

### **2.4 Necesidades Tecnológicas Identificadas**

| Necesidad Identificada | Solución Propuesta | Beneficio para el Negocio |
| :--- | :--- | :--- |
| **Segmentación de Red** | Implementación de VLANs 802.1Q y enrutamiento Router-on-a-Stick. | Aísla el tráfico por departamento e incrementa la velocidad general de la red. |
| **Automatización de IPs** | Habilitar servicio de servidor DHCP en los routers Cisco (Cisco IOS DHCP). | Elimina colisiones de IP y reduce a cero el tiempo de configuración manual de hosts. |
| **Identidad Centralizada** | Dominio Active Directory `omegacargo.cl` y subdominio `logistica.omegacargo.cl`. | Base de datos de identidad única que valida credenciales en toda la red corporativa. |
| **Aseguramiento de Clientes**| Despliegue de GPOs (Bloqueo USB, Panel de Control, Wallpaper, Password Policy). | Mitiga el riesgo de infecciones de malware y restringe cambios accidentales de sistema. |
| **Eficiencia de Costos** | Enrutamiento estático WAN, DHCP en router y virtualización de pre-producción. | Reduce a mínimos viables el CapEx y simplifica el soporte operativo (OpEx). |

---

## **3. Objetivos**

### **3.1 Objetivo General**
Diseñar e implementar una solución de infraestructura de red segmentada mediante VLANs con DHCP integrado y un sistema jerárquico de control de identidades en Active Directory para la empresa **Omega Cargo**, garantizando un entorno seguro, escalable y financieramente optimizado para 50 usuarios.

### **3.2 Objetivos Específicos**
1. Configurar la segmentación lógica en switches integrados de GNS3 mediante asignación de puertos gráficos y enrutamiento inter-VLAN (RoAS) en los routers.
2. Implementar pools de DHCP nativos en los routers Cisco excluyendo rangos de administración para automatizar la red a costo cero de licencias.
3. Desplegar un controlador de dominio principal para `omegacargo.cl` y un controlador de subdominio para la sucursal de logística con relaciones de confianza transitivas.
4. Desarrollar e implementar políticas de grupo (GPOs) para asegurar los clientes Windows 10 frente a cambios no autorizados y malware USB.
5. Elaborar un análisis económico detallado de TCO (Costo Total de Propiedad) que demuestre la rentabilidad de las tecnologías seleccionadas para una startup.

---

## **4. Alcance y Limitaciones**

### **4.1 Alcance Técnico de la Propuesta**
* Configuración de 2 switches virtuales en GNS3 y 2 routers Cisco con VLANs (10, 20, 50, 100, 150) y troncales.
* Configuración de servidores DHCP locales e independientes en cada router.
* Promoción de 2 servidores Windows Server 2019/2022 a controladores de dominio (principal y secundario/subdominio).
* Configuración de zonas DNS directas e inversas.
* Integración y testeo de 3 clientes Windows 10 unificados al dominio.
* Documentación de justificaciones financieras detalladas.

### **4.2 Limitaciones del Entorno de Implementación**
* Las pruebas se ejecutan en un laboratorio virtualizado en GNS3, por lo que la latencia física de enlaces WAN y la disponibilidad de ancho de banda real de proveedores ISP no son evaluadas en esta etapa.
* Se simula un enlace WAN directo punto a punto mediante subred `/30` en lugar de una conexión VPN IPsec real sobre internet pública, asumiendo seguridad a nivel de Capa 3 física.

---

## **5. Diseño de Arquitectura de Red y Justificación Económica**

### **5.1 Diseño de Topología Lógica**
El direccionamiento IP privado utiliza subredes Clase C `/24` asociadas directamente a los números de VLAN, facilitando la identificación técnica en labores de soporte.

```text
====================================================================================
[FOTOGRAFÍA N°1: Diagrama de la Topología Lógica en GNS3]
------------------------------------------------------------------------------------
Descripción: Captura de pantalla que muestra la maqueta de red completa en GNS3. Se
deben apreciar claramente los nodos Santiago-Router, Santiago-SW (Switch integrado),
DC-01 (Servidor-VLAN50), los hosts Ventas-VLAN10 y Prod-VLAN20, el enlace WAN
(red 10.0.0.0/30), y la sucursal remota con Logistica-Router, Logistica-SW,
SUC-DC-01 (ServSuc-VLAN150) y Logistica-VLAN100.
====================================================================================
```

---

### **5.2 Redundancia y Escalabilidad**
La topología utiliza una máscara de red `/24` fija (FLSM) en lugar de VLSM. 
* **Justificación de Escalabilidad:** Para una startup de 50 usuarios, el direccionamiento `/24` proporciona hasta 254 direcciones IP utilizables por VLAN, permitiendo un crecimiento de personal masivo de hasta un 500% sin necesidad de rediseñar las subredes.
* **Facilidad de Soporte:** El mapeo directo del tercer octeto con el número de VLAN (VLAN 10 $\rightarrow$ `192.168.10.x`) simplifica drásticamente la documentación y previene errores de configuración humana (OpEx reducido).

---

### **5.3 Evaluación Económica y Costo Total de Propiedad (TCO)**

#### A. Ahorro de Capital (CapEx) en Redes y DHCP
En lugar de implementar hardware físico de gama alta y servidores DHCP dedicados, el diseño optimiza los recursos de la siguiente manera:

| Componente | Opción Tradicional Enterprise | Solución Propuesta (Costo Optimizado) | Beneficio Financiero (Ahorro CapEx) |
| :--- | :--- | :--- | :--- |
| **Equipamiento WAN/LAN** | Routers Cisco ISR 4331 y Switches Catalyst 9200.<br>**Costo: ~$8,500 USD** | Router Cisco ISR 1100 y Switches Cisco CBS350.<br>**Costo: ~$1,450 USD** | **Ahorro de $7,050 USD (82%).** La línea Cisco Business Series (CBS) provee segmentación VLAN avanzada y troncales 802.1Q a un precio accesible para startups. |
| **Servicio DHCP** | Servidor Windows Server DHCP Dedicado (VM adicional + licencia).<br>**Costo: ~$1,069 USD + Servidor** | Servicio DHCP nativo en Routers Cisco (Cisco IOS DHCP).<br>**Costo: $0 USD** | **Ahorro de $1,069 USD y hardware.** Evitamos el consumo de CPU y RAM de una VM dedicada en el servidor físico, disminuyendo costos de energía. |

---

#### B. Estudio del TCO Proyectado a 3 Años (Windows Server AD vs. Linux Samba4)
Aunque las licencias de Linux Samba4 tienen un coste de $0 USD, el Costo Total de Propiedad (TCO) demuestra que Windows Server es más rentable debido al costo de soporte (OpEx):

* **Opción Windows Server 2022:**
  - Licencia de Windows Server Standard + 50 CALs: **$3,569 USD** (Inversión única - CapEx).
  - Soporte por Técnico TI Junior (Administración sencilla con GUI y GPOs centralizadas): **$15,000 USD/año** $\rightarrow$ **$45,000 USD** en 3 años.
  - **TCO Windows (3 Años) = $48,569 USD.**
* **Opción Linux Samba4 (Software Libre):**
  - Licencia de software: **$0 USD**.
  - Soporte por Especialista Linux/Samba Senior (Administración compleja vía CLI, configuración de archivos de texto manuales): **$22,000 USD/año** $\rightarrow$ **$66,000 USD** en 3 años.
  - **TCO Linux (3 Años) = $66,000 USD.**
* **Diferencia Financiera:** **Windows Server ahorra a Omega Cargo $17,431 USD (36%)** a mediano plazo debido al menor costo de soporte y la rapidez de resolución de incidentes.

---

## **6. Configuración de Dispositivos y Servicios (Prueba de Concepto)**

### **6.1 Configuración de Red Capa 2 (Switches Integrados en GNS3)**
Al utilizar el Ethernet Switch integrado en GNS3, la segmentación y trunking se configuran mediante interfaz gráfica (GUI) en las propiedades del nodo. Este switch simplificado no ejecuta protocolo STP, por lo que **los puertos pasan al estado de reenvío inmediatamente sin requerir configuración de portfast ni ocasionar retrasos DHCP**.

```text
====================================================================================
[FOTOGRAFÍA N°2: Ventana de 'Node Properties' de Santiago-SW]
------------------------------------------------------------------------------------
Descripción: Captura de la ventana de propiedades de Santiago-SW. En la tabla de la
derecha debe observarse el Port 1 en modo dot1q y los puertos 2 (VLAN 10), 3 (VLAN 20)
y 4 (VLAN 50) en modo access.
====================================================================================
```

```text
====================================================================================
[FOTOGRAFÍA N°3: Ventana de 'Node Properties' de Logistica-SW]
------------------------------------------------------------------------------------
Descripción: Captura de la ventana de propiedades de Logistica-SW que evidencia el
Port 1 en modo dot1q, el Port 2 (VLAN 100) en modo access, y el Port 3 (VLAN 150)
en modo access.
====================================================================================
```

---

### **6.2 Configuración de Red Capa 3 y DHCP (Routers Cisco)**
Las subinterfaces lógicas en la interfaz física `Gi0/0` permiten el enrutamiento inter-VLAN. Los pools DHCP locales entregan direccionamiento e información de DNS corporativo.

```text
====================================================================================
[FOTOGRAFÍA N°4: Comando 'show ip interface brief' en Santiago-Router]
------------------------------------------------------------------------------------
Descripción: Captura de la tabla de interfaces del router que valida el estado "up/up"
de las subinterfaces Gi0/0.10, Gi0/0.20, Gi0/0.50 y la interfaz WAN Gi0/1 con sus
respectivas IPs.
====================================================================================
```

```text
====================================================================================
[FOTOGRAFÍA N°5: Comando 'show ip route' en Santiago-Router]
------------------------------------------------------------------------------------
Descripción: Captura que muestra la tabla de enrutamiento. Deben visualizarse las
redes directamente conectadas (C) y la ruta estática configurada (S) hacia el
rango 192.168.100.0/24 y 192.168.150.0/24 de la sucursal vía gateway WAN 10.0.0.2.
====================================================================================
```

```text
====================================================================================
[FOTOGRAFÍA N°6: Comando 'show ip dhcp binding' en Santiago-Router]
------------------------------------------------------------------------------------
Descripción: Captura de pantalla de la consola del router principal que muestra las
direcciones IP asignadas dinámicamente a los clientes de las VLANs, relacionándolas
con sus respectivas direcciones MAC.
====================================================================================
```

---

### **6.3 Configuración de Windows Server (Active Directory y DNS)**

#### A. Direccionamiento Fijo e Identidad del Servidor
Para garantizar la estabilidad del servicio DNS y los catálogos de Active Directory, los controladores de dominio se configuran con IPs estáticas fijas en la tarjeta de red.

```text
====================================================================================
[FOTOGRAFÍA N°7: Configuración IPv4 estática en DC-01]
------------------------------------------------------------------------------------
Descripción: Captura de la ventana de propiedades de Internet Protocol Version 4
(TCP/IPv4) en el servidor DC-01, demostrando la asignación estática de la IP
192.168.50.10, puerta de enlace 192.168.50.1 y servidor DNS 127.0.0.1.
====================================================================================
```

#### B. Promoción de Dominio y Subdominio
* El servidor `DC-01` se promovió a controlador del bosque nuevo `omegacargo.cl`.
* El servidor `SUC-DC-01` se promovió a controlador de dominio hijo en el bosque existente para resolver la sucursal remota.

```text
====================================================================================
[FOTOGRAFÍA N°8: Consola de Server Manager con AD DS y DNS instalados en DC-01]
------------------------------------------------------------------------------------
Descripción: Captura del panel principal de Server Manager de DC-01 mostrando las
tarjetas de estado en verde para los roles de AD DS (Active Directory) y DNS.
====================================================================================
```

```text
====================================================================================
[FOTOGRAFÍA N°9: Consola de Active Directory Domains and Trusts en DC-01]
------------------------------------------------------------------------------------
Descripción: Captura de pantalla que evidencia la jerarquía del bosque con el dominio
padre omegacargo.cl y la relación de confianza bidireccional y transitiva con el
subdominio logistica.omegacargo.cl.
====================================================================================
```

#### C. Servidores de Nombres (DNS) y Zonas Inversas
Se crearon las zonas de búsqueda directa para la resolución de FQDNs y zonas de búsqueda inversa para mapear las IPs a sus correspondientes registros PTR de servidor.

```text
====================================================================================
[FOTOGRAFÍA N°10: Consola del Administrador de DNS con zonas creadas]
------------------------------------------------------------------------------------
Descripción: Captura del Administrador de DNS (DNS Manager) en DC-01 que valida la
existencia de la zona de búsqueda directa omegacargo.cl y la zona de búsqueda inversa
para el segmento 192.168.50.x.
====================================================================================
```

#### D. Creación y Estructuración de Unidades Organizativas (OUs)
La jerarquía se diseñó bajo una sola OU raíz `OmegaCargo` para aislar los objetos corporativos de las cuentas de sistema predeterminadas.

```text
====================================================================================
[FOTOGRAFÍA N°11: Consola de Active Directory Users and Computers]
------------------------------------------------------------------------------------
Descripción: Captura de la consola ADUC (dsa.msc) que evidencia el árbol de OUs. Se
debe observar la OU raíz OmegaCargo, las sub-OUs Ventas, Produccion, IT, Gerencia, y
dentro de cada una las carpetas Usuarios y Equipos.
====================================================================================
```

#### E. Automatización del Despliegue con PowerShell
Se ejecutó un script en PowerShell para automatizar la creación de las OUs, grupos de seguridad (AGDLP) y usuarios piloto de forma estandarizada.

```text
====================================================================================
[FOTOGRAFÍA N°12: Consola de PowerShell ejecutando el script de automatización]
------------------------------------------------------------------------------------
Descripción: Captura de la consola de PowerShell en DC-01 con privilegios de
administrador, ejecutando el script .ps1 y mostrando los outputs de éxito en verde
sin ningún mensaje de error.
====================================================================================
```

#### F. Delegación de Control Administrativo
Se delegaron permisos de gestión de cuentas y contraseñas sobre la OU `Ventas` al grupo de soporte técnico `G_IT_Staff`, permitiendo la administración local descentralizada sin otorgar privilegios globales de Administrador de Dominio.

```text
====================================================================================
[FOTOGRAFÍA N°13: Asistente de Delegación de Control completado]
------------------------------------------------------------------------------------
Descripción: Captura del cuadro de resumen del asistente de delegación de control
(Delegation of Control Wizard) en ADUC, que detalla la asignación de permisos al
grupo G_IT_Staff sobre la OU seleccionada.
====================================================================================
```

---

## **7. Plan de Pruebas y Validaciones (Troubleshooting)**

El plan de pruebas consolida las verificaciones del funcionamiento de la red dinámica y la seguridad de identidad:

### **Prueba 1: Conectividad Física Extremo a Extremo (Ping)**
* **Herramienta:** Consola de Comandos (`cmd.exe`) en `VENTAS-PC-01`.
* **Acción:** Ejecutar ping hacia la IP del cliente de la sucursal `192.168.100.11`.
* **Resultado Esperado:** 0% de pérdida de paquetes, validando el correcto enrutamiento estático WAN entre los routers Cisco.

```text
====================================================================================
[FOTOGRAFÍA N°14: Ejecución de ping exitoso desde VENTAS-PC-01 a SUC-LOG-PC-01]
------------------------------------------------------------------------------------
Descripción: Captura de la ventana de CMD en VENTAS-PC-01 mostrando la ejecución del
comando "ping 192.168.100.11" con 4 respuestas exitosas y 0% de pérdida.
====================================================================================
```

---

### **Prueba 2: Validación de Direccionamiento Dinámico (DHCP)**
* **Herramienta:** Consola de Comandos (`cmd.exe`) en `VENTAS-PC-01`.
* **Acción:** Ejecutar `ipconfig /release` y luego `ipconfig /renew`.
* **Resultado Esperado:** Tarjeta de red recibe una IP en el rango `192.168.10.11` - `254`, máscara `/24`, gateway `192.168.10.1` y DNS `192.168.50.10`.

```text
====================================================================================
[FOTOGRAFÍA N°15: Comando 'ipconfig /all' en VENTAS-PC-01]
------------------------------------------------------------------------------------
Descripción: Captura de la salida del comando "ipconfig /all" que demuestra que el
cliente de ventas tiene la opción "DHCP Enabled: Yes", la IP asignada por el router,
y el DNS apuntando al servidor de identidad.
====================================================================================
```

---

### **Prueba 3: Validación de Resolución de Nombres (DNS)**
* **Herramienta:** Utilidad `nslookup` en consola de comandos del cliente.
* **Acción:** Ejecutar `nslookup omegacargo.cl` y `nslookup 192.168.50.10`.
* **Resultado Esperado:** El servidor DNS local resuelve la IP del dominio y la dirección inversa del PTR.

```text
====================================================================================
[FOTOGRAFÍA N°16: Ejecución de 'nslookup' en VENTAS-PC-01]
------------------------------------------------------------------------------------
Descripción: Captura de CMD ejecutando nslookup, donde se observa que el servidor por
defecto es DC-01.omegacargo.cl y entrega la IP correcta del controlador de dominio.
====================================================================================
```

---

### **Prueba 4: Validación de Directiva de Grupo (GPO)**
* **Herramienta:** Consola de Configuración y Panel de Control en `VENTAS-PC-01`.
* **Acción:** Iniciar sesión con la cuenta de usuario estándar `venta.user01` e intentar abrir el Panel de Control.
* **Resultado Esperado:** El sistema operativo deniega la acción mediante ventana de aviso de restricciones.

```text
====================================================================================
[FOTOGRAFÍA N°17: Bloqueo del Panel de Control en VENTAS-PC-01]
------------------------------------------------------------------------------------
Descripción: Captura de la pantalla del escritorio del cliente mostrando el mensaje de
error de Windows que indica que la operación ha sido cancelada debido a restricciones
vigentes en el equipo al intentar abrir el Panel de Control.
====================================================================================
```

```text
====================================================================================
[FOTOGRAFÍA N°18: Comando 'gpresult /h report.html' abierto en Edge]
------------------------------------------------------------------------------------
Descripción: Captura del reporte detallado de directivas generado en HTML, mostrando
bajo la pestaña de políticas aplicadas el estado exitoso de la directiva de
bloqueo de Panel de Control y de almacenamiento USB.
====================================================================================
```

---

### **Prueba 5: Validación de Delegación Administrativa**
* **Herramienta:** Consola ADUC ejecutada bajo credenciales alternativas en `IT-PC-01`.
* **Acción:** Iniciar sesión en ADUC con el usuario `it.admin01` (miembro de `G_IT_Staff`) e intentar restablecer la contraseña del usuario `venta.user01`.
* **Resultado Esperado:** La contraseña se modifica con éxito (permitido por delegación). Si se intenta hacer lo mismo en la OU `Gerencia`, el sistema debe denegar el acceso.

```text
====================================================================================
[FOTOGRAFÍA N°19: Modificación de contraseña exitosa por parte de it.admin01]
------------------------------------------------------------------------------------
Descripción: Captura de la consola de Active Directory en IT-PC-01 mostrando la
ventana de cambio de contraseña completada sin errores para el usuario de ventas,
confirmando la correcta delegación de permisos a nivel de OU.
====================================================================================
```

---

## **8. Políticas de Seguridad Sugeridas**

Para garantizar la estabilidad operativa de Omega Cargo a largo plazo, se definen las siguientes directrices:
1. **Política de Autenticación y Control de Accesos:**
   * Las contraseñas deben expirar cada 90 días, tener un mínimo de 10 caracteres e incorporar mayúsculas, minúsculas, números y caracteres especiales.
   * Se prohíbe el uso de credenciales genéricas (ej. `ventas1`); cada empleado debe iniciar sesión con su cuenta nominal.
2. **Política de Respaldo y Recuperación de Datos:**
   * El controlador de dominio `DC-01` debe respaldarse de forma completa una vez a la semana y de forma incremental de lunes a viernes utilizando la herramienta nativa *Windows Server Backup*.
   * Las copias de seguridad deben almacenarse en un recurso compartido aislado al que solo tenga acceso de escritura el grupo `G_IT_Staff`.
3. **Política de Actualizaciones y Mantenimiento:**
   * Las actualizaciones de seguridad críticas en servidores deben programarse de forma mensual durante ventanas de mantenimiento fuera de horario comercial (sábados de 22:00 a 02:00 hrs) previa realización de un snapshot de respaldo.

---

## **9. Gestión del Cambio y Análisis de Riesgos**

### **9.1 Procedimiento de Gestión del Cambio (Metodología ITILv4)**
Para garantizar una transición sin incidentes en los 50 hosts de Omega Cargo, se aplica el siguiente flujo de cambios estándar:

```text
[1. Solicitud de Cambio (RFC)] ──> [2. Evaluación de Impacto] ──> [3. Pruebas en GNS3] ──> [4. Implementación en Ventana] ──> [5. Cierre y Auditoría]
```

### **9.2 Cronograma de Implementación**

| Fase de Proyecto | Actividad Principal | Responsable | Tiempo Estimado | Impacto en Producción |
| :--- | :--- | :--- | :---: | :--- |
| **Fase 1: Red** | Configuración de VLANs y pools DHCP en Routers Cisco. | Estudiante 1 | 4 Horas | Nulo (Ejecución en laboratorio). |
| **Fase 3: AD** | Promoción de DCs y ejecución de scripts de automatización. | Estudiante 2 | 6 Horas | Nulo (Servicios nuevos paralelos). |
| **Fase 4: Unión** | Configuración de clientes Windows 10 para DHCP e integración al dominio. | Estudiante 3 | 1 Jornada | Medio (Pérdida de acceso local temporal). |
| **Fase 4: GPOs** | Aplicación y auditoría de políticas GPO. | Estudiante 3 | 4 Horas | Bajo (Reinicio de hosts). |

---

### **9.3 Matriz de Riesgos y Mitigación**

| Riesgo Identificado | Impacto | Probabilidad | Plan de Mitigación / Acción Correctiva |
| :--- | :---: | :---: | :--- |
| **Caída del Enlace WAN entre sitios** | Alto | Media | La sucursal cuenta con su propio servidor DNS y DHCP local (`SUC-DC-01`), permitiendo que los usuarios de Logística sigan operando localmente si el enlace a Santiago se cae. |
| **Falla en Promoción de Controlador de Dominio (DNS no responde)** | Alto | Baja | **Plan de Rollback:** Revertir la configuración IP del servidor al estado DNS original y desinstalar el rol de AD DS para reinstalar el rol de DNS limpio. |
| **Conflicto en Asignación de IPs por DHCP Externo no Autorizado (Rogue DHCP)** | Medio | Media | Configurar las ACLs en los switches de acceso Cisco para bloquear tráfico DHCP desde puertos no autorizados, previniendo ataques de Man-in-the-Middle. |

---

## **10. Plan de Continuidad y Mejora Futura**

* **Implementación de Servidor DNS de Respaldo:** Proponemos configurar a `SUC-DC-01` como servidor DNS secundario para Santiago, y a `DC-01` como secundario para la sucursal, distribuyendo las IPs a través de las opciones DHCP de los routers. De esta forma, si el DNS principal de cualquier sede falla, las computadoras cliente conmutarán automáticamente al servidor alternativo en menos de 2 segundos, garantizando alta disponibilidad.
* **Integración de VPN IPsec Hardware:** En una fase futura del proyecto físico, se recomienda configurar un túnel IPsec Site-to-Site directamente en los routers Cisco ISR 1100 utilizando criptografía AES-256 para cifrar de forma segura todo el tráfico departamental que viaje a través de internet pública.

---

## **11. Conclusiones**

1. **Alineación con el Negocio:** Al reubicar la función DHCP en los routers Cisco locales, logramos una reducción del 100% en licencias de software DHCP y optimizamos el hardware, adaptándonos al presupuesto de una startup de 50 usuarios.
2. **Eficiencia Operativa a Largo Plazo (TCO):** El análisis de TCO a 3 años demostró que elegir Windows Server con Active Directory es un 36% más económico que implementar soluciones de software libre como Samba4, gracias a la facilidad de administración gráfica y soporte técnico junior que permite.
3. **Ciberseguridad Centralizada:** La segmentación por VLANs unida al control estricto de accesos NTFS (modelo AGDLP) y bloqueo por GPOs disminuye drásticamente los incidentes informáticos y tiempos de soporte.

---

## **12. Bibliografía**

1. Cisco Systems. (2022). *Cisco Business 350 Series Managed Switches Administration Guide*. Cisco Press.
2. Microsoft Corporation. (2023). *Active Directory Domain Services (AD DS) Design Guide*. Microsoft Learn.
3. Oppenheimer, P. (2011). *Top-Down Network Design* (3rd ed.). Cisco Press.
4. Rumbaugh, J., & Blaha, M. (2007). *Object-Oriented Modeling and Design*. Prentice Hall.
