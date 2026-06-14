EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Informe Proyecto Final 

— Taller de Administración de Sistemas 

## **Integrantes:** 

- Nicolas Traslaviña 

- Javier Torres 

- Javier Mansilla 

**Paralelo:** 300 

**Profesor:** Gonzalo Mendoza 

**Fecha de entrega:** 26 de noviembre del 2025 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Índice 

**Índice.......................................................................................................................................2 Introducción........................................................................................................................... 3** Objetivo general................................................................................................................. 3 Objetivos específicos......................................................................................................... 3 Contexto / Alcance............................................................................................................. 3 **Desarrollo............................................................................................................................... 6** Diseño de la topología........................................................................................................6 Topología propuesta.....................................................................................................6 Hardware recomendado, montos estimados y tiempos............................................... 8 Prueba de concepto en ambiente de laboratorio GNS3...................................................10 1. Infraestructura de red............................................................................................. 11 2. Servicios Centralizados..........................................................................................17 3. Seguridad y Conectividad...................................................................................... 26 Implementación de seguridad en Firewall (VPN y tráfico)....................................26 Implementación de seguridad en routers (ACL)...................................................35 4. Politicas de Dominio GPOs.................................................................................... 38 Plan de pruebas y validación........................................................................................... 40 Alcance y componentes evaluados............................................................................40 Herramientas utilizadas..............................................................................................40 Pruebas de conectividad y segmentación [C-XX]...................................................... 41 Resultados y evidencias.............................................................................................41 Pruebas de servicios de red [S-XX]........................................................................... 47 Resultados y evidencias.............................................................................................47 Pruebas de rendimiento y disponibilidad [R-XX]........................................................ 48 Resultados y evidencias.............................................................................................48 Criterios de aceptación...............................................................................................49 Gestión del cambio...........................................................................................................51 Políticas de seguridad......................................................................................................55 Políticas de autenticación y control de acceso...........................................................55 Políticas de monitoreo y auditoría.............................................................................. 56 Política de respaldo y recuperación de datos............................................................ 56 Política de actualizaciones y mantenimiento..............................................................56 Política de seguridad de red.......................................................................................57 Política de capacitación y concienciación.................................................................. 57 Buenas prácticas recomendadas............................................................................... 57 Distribución de tareas, aportes individuales y roles......................................................... 58 **Conclusiones........................................................................................................................58 Bibliografía........................................................................................................................... 59** 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Introducción 

## Objetivo general 

En este documento se ayudará a la empresa _TechnoMarket Ltda_ . a generar su nueva infraestructura de red dada sus necesidades, esto con el propósito de asegurar las operaciones de forma estable, ordenada y replicable, contando también con las medidas de seguridad internas, perimetrales y generales necesarias dando las configuraciones requeridas y recomendaciones para aquello dándole así la importancia que requiere. 

## Objetivos específicos 

Así en este documento se detalla la situación actual seguido del diseño propuesto integrando un controlador de dominio para de solo lectura (RODC) a realizar junto al plan de pruebas correspondiente y realización de pruebas en ambiente local para demostración. 

Se anexará también el análisis del riesgo de la misma más una guía general de esto mismo y finalmente se detalla un procedimiento para el plan de gestión de cambio, comunicaciones acompañado de políticas de seguridad generales sugeridas para el establecimiento. 

## Contexto / Alcance 

La empresa _TechnoMarket Ltda._ es una empresa chilena enfocada a soporte técnico de equipamiento computacional y periféricos de oficina, cuenta con 2 sedes y 43 colaboradores, dado negocios y contratos se encuentra en crecimiento activo razón por la cual le es requerido estandarizar sus servicios internos con posibilidad de replicación. 

Profundizando en su esquema de trabajo actual, los lugares físicos actuales son: 

1. Su casa matriz ubicada en Santiago donde se encuentran las áreas de TI y comunicaciones, administración y finanzas más la gerencia general 

2. Su única sucursal actual ubicada en Valparaíso que alberga el departamento de Ventas, Soporte técnico y bodega y logística; estos departamentos serían los recurrentes en cada nueva sucursal. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

A continuación se presenta una tabla complementaria con esta información más detallada. 

|Sede|N°Empleados|Departamento|Funciones principales|N°Empleados|
|---|---|---|---|---|
|Casa matriz<br>(Santiago)|15|Gerencia<br>general|Dirección estratégica, control de<br>operaciones y toma de decisiones.|3|
|||TI y<br>comunicaciones|Administración de sistemas, soporte<br>interno, mantenimiento de servicios.|4|
|||Administración<br>y finanzas|Gestión contable, facturación,<br>recursos humanos.|8|
|Sucursal<br>(Valparaíso)|28|Ventas|Atención de clientes, gestión de<br>pedidos, ventas en línea.|12|
|||Soporte técnico|Diagnóstico y reparación de<br>equipos, asistencia remota.|10|
|||Bodega y<br>logística|Control de inventario, recepción y<br>despacho de productos.|6|



Tabla 1: Resumen de organización de sedes 

Adicionalmente la situación actual de su infraestructura de red es la siguiente: 

1. Cada sede tiene su propia red local única, esto sin segmentaciones adicionales, control de tráfico o acceso diferenciado. 

2. La conectividad entre sedes se realiza por medio de una VPN segura, no se indica el protocolo, pero en siguientes secciones se sugiere uno. 

Lo cual se puede visualizar con el siguiente diagrama de topología 

Diagrama 1: Topología actual [Anexo D1] 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Este diseño ha traído consigo varios problemas para la empresa, los principales: 

1. Limitaciones en el desempeño, demostradas por caídas de internet o congestión en red interna cuando usuarios transferian archivos grandes desde áreas en diferentes sucursales. 

2. Limitaciones de seguridad, debido a que todo se encuentra en la misma red local y sin filtrado adicional de conexiones, lo cual genera vulnerabilidades en el sistema interno. 

3. Limitaciones en escalabilidad, esto dado la nula planificación actual que omite direccionamiento IP de servicios específicos y segmentación (VLANs) para subredes que en conjunto pueden ser replicables para nuevas sucursales. 

Dado lo anterior _TechnoMarket Ltda._ solicita cumplir como mínimo con las siguientes requerimientos: 

1. Los distintos departamentos deben trabajar dentro de segmentos lógicos independientes, evitando que el tráfico interno afecte el rendimiento global. 

2. Aplicar controles de seguridad diferenciados por área, de manera que los accesos y privilegios de red correspondan al perfil de cada departamento. 

3. El nuevo diseño debe ser escalable y replicable, considerando la proyección de una nueva sede a corto plazo (próximos 12 meses). 

4. Entregar un procedimiento formal de gestión de cambio con etapas del proceso, los responsables, las medidas de mitigación y las pruebas de validación 

Así, estos puntos se abordarán en las siguientes secciones para satisfacer las necesidades requeridas por la empresa además de incorporar el controlador de dominio de solo lectura para las sucursales debido a la naturaleza de ellas las cuales solo requieren leer datos puntuales de acceso. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Desarrollo 

## Diseño de la topología 

## Topología propuesta 

La topología que se propone para solventar los requerimientos y problemas se compone de los siguientes elementos enfocados en en seguridad, escalabilidad y eficiencia: 

1. Mantención del router principal para gestionar el tráfico entre las nuevas redes. 

2. Segmentación de las áreas de trabajo en 5 VLANs sucursal incluyendo la nativa, es decir, una por departamento más un área adicional de servicio accesible solo por el área de TI de la casa matriz para su administración. 

3. Separación de las áreas físicamente por medio de switches independientes esto también como medida para que la empresa se encuentre preparada ante un eventual crecimiento de personal, de equipamiento conectado a la red o anexo de servicios internos además de ayudar a gestionar el tráfico de manera independiente y más estable para que en caso crítico no fallen todas las áreas. 

4. En la nueva área de servicio incorporamos un Windows Server sincronizados y autosustentables en cada sucursal ante pérdidas de conexión permitiendo una mayor independencia, con servicios de: 

   - a. Controlador de dominio más Active directory (AD DS) para registrar los equipos, asignar directivas privilegios por diferentes grupos de trabajo a crear por cada área. 

   - b. Adicionalmente planteamos que el mismo servidor sea Configurador dinámico de hosts (DHCP) para que administre la asignación de ips para las máquinas de la red interna para cada sucursal por separado. 

   - c. Finalmente para el caso de las sucursales este windows server tenga la característica de que sea de solo lectura (Read Only Domain Controller RODC) debido a que se serán parte del servidor principal (mismo árbol) de la sucursal matriz, esto también conlleva a que los requerimientos para la máquina de servicio para sucursales será menor ya que solo será de consulta. 

5. Firewall independiente al inicio de la red para mejorar la seguridad de la red añadiendo reglas de filtrado hacia las diferentes áreas de la red interna, sin entorpecer otros servicios de asistencia remota, como también ajustando la conexión VPN para que solo sea válida entre sucursales de la empresa. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

6. Mantención de ordenadores actuales, esto suponiendo que son compatibles con el ADDS a implementar; para el desarrollo posterior se considerarán como máquinas Windows. 

Ordenando todos estos elementos se genera la siguiente alternativa de topología: 

Diagrama 2: Topología propuesta 

Siendo completamente replicable y flexible para las sucursales que cuentan con departamentos, con la única diferencia del ajuste del Windows server en modo RODC en comparación a la casa matriz que es la administradora del AD DS base del árbol de la empresa. Esto permite la apertura de nuevas sucursales sin necesidad de rediseñar toda la red. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Hardware recomendado, montos estimados y tiempos 

Basado en la topología propuesta mencionada, a continuación se presenta una lista de hardware recomendado para el establecimiento de la topología modular (sucursal) adjuntando: cantidades, especificaciones mínimas, justificación y vida útil aproximada. Si bien las estimaciones son tentativas, pueden tomarse como una guía preliminar para cotizar oficialmente con más proveedores. 

|**Función /**<br>**Requerimiento**|**Hardware /**<br>**Software**|**Marca**|**Cantidad**|**Especificaciones**|**Vida útil**<br>**estimada**|**Precio un.**<br>**referencial**|
|---|---|---|---|---|---|---|
|Montaje de equipos<br>router, switch y<br>servidor|Rack 19''|-|1|Rack con 12 unidades de<br>espacio para tener<br>disponibilidad adicional en<br>caso de adaptadores, cables y<br>swaps de mantención|8-12<br>años|$80.000|
|Enrutamiento básico<br>necesario|Router|Cisco /<br>MikroTik /<br>FortiGate|1|1 x WAN, 1 x Trunk, soporte<br>VLAN, 1Gbps|4-6 años|$300.000 a<br>$400.000|
|Intermediario de<br>distribución de<br>troncales generales y<br>separación lógica de<br>áreas|Switch<br>principal|Cisco /<br>Ubiquiti|1|8 puertos Gigabit, idealmente<br>con PoE|5-7 años|$400.000 a<br>$1.200.000|
|Distribución final hacia<br>estaciones de trabajo,<br>servidores y otros<br>dispositivos|Switches<br>de acceso|Cisco /<br>Ubiquiti|4|24 puertos Gigabit (acceso), 2<br>x uplink SFP, soporte VLAN,<br>QoS|4-6 años|$100.000 a<br>$300.000|
|Seguridad perimetral,<br>VPN para sucursal,<br>filtrado y registro|Firewall|NetGate|1|Firewall con VPN, NAT,<br>1xWAN, 1xLAN con 1 Gbps<br>para no hacer cuello de<br>botella.|4 - 5<br>años|$350.000 a<br>$500.000|
|Equipo necesario para<br>independizar y<br>mantener 24/7 los<br>servicios de la<br>empresa ej: AD DS,<br>base de datos<br>adicionales, etc.|Servidor|Dell /<br>Hewlett<br>Packard<br>Enterprise<br>/ Lenovo|1|Para DC principal:<br>4+ cores, 16+ GB RAM, 256+<br>GB SSD, 1+ 1Gbps adaptador<br>Ethernet y TMP2.0<br>Para RO DC:<br>2+ cores, 8+ GB RAM, 120+<br>GB SSD, 1+ 1Gbps adaptador<br>Ethernet y TMP2.0<br>Estos consideran redundancia<br>y estabilidad ante situaciones<br>de carga para uso intermedio.|5-6 años|$900.000 a<br>$2.000.000|
|Software escogido<br>para la administración<br>de dominio, roles y<br>directivas, además de<br>proveer de<br>asignamiento de ip|Active<br>Directory<br>Domain<br>Controller<br>Services +<br>DHCP|Microsoft|1|LTSC. Licencia standard 2022<br>o 2025 y Clients Access<br>Licences (CAL) para cada<br>equipo ~ 30 por sucursal|9 años a<br>partir de<br>su año|$1.000.000<br>a<br>$1.800.000|
|Interconexiones físicas<br>y canalizaciones.|Cables y<br>canaletas|-|1|Cableado estructurado Cat6 y<br>canaletas guía|10+<br>años|$200.000 a<br>$400.000|
|Backup de energía<br>para equipos críticos<br>(opcional, sugerido)|UPS /<br>Generador|-|1|1000VA (900W) para 20 min.<br>de Servidor, Switch servicios,<br>Switch principal y firewall.|3 - 4<br>años|$300.000 a<br>$800.000|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Así, el presupuesto estimado necesario de materiales para la casa matriz ascendería a un promedio aproximado de $5.500.000 y para cada sucursal en torno a los $5.000.000 aproximadamente. Mencionar también, en forma global tendrían una vida útil aproximadamente de 5 años sin contar reemplazos. 

Las marcas sugeridas (Cisco / Ubiquiti / FortiGate / MikroTik) se basan en el soporte continuo que proveen además de la compatibilidad, documentación y facilidad de gestión que tienen disponibles lo que los hace más sencillo de mantener por especialistas. Para el caso de NetGate es el partner oficial de hardware Pfsense, finalmente DELL / HP Enterprise / Lenovo son sugeridos de igual forma dado el soporte empresarial disponible en la región 

Adicionalmente dependiendo de optimizaciones, futuros requerimientos, restricciones y espacios físicos será posible ajustar la topología, por ejemplo ante la incorporación de nuevos departamentos, personal, dispositivos sin conexiones físicas o relativamente lejanos adicionando por ejemplo Access Points o uniendo componentes separados en la topología presentada. 

Respecto a la mano de obra y tiempos por sucursal, se estima que el cambio (cableado, configuración de: router, switches, AD DS, DHCP, firewall) se puede realizar en aproximadamente 3 o 4 días por 3 técnicos y el paso a producción que involucra pérdida de servicio dado conexiones y pruebas finales sería de 1 jornada, aunque pudiendo priorizar los servicios críticos. Esto se encuentra sustentado por la prueba de concepto que se presenta a continuación. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Prueba de concepto en ambiente de laboratorio GNS3 

Esta sección detalla, paso a paso, las configuraciones específicas aplicadas a los componentes de hardware y software para materializar la solución de la propuesta. El objetivo de este apartado del informe es documentar con evidencia (capturas de pantalla y comandos) la configuración de los siguientes pilares de la infraestructura comentada: 

1. **Infraestructura de Red (Routers y Switches):** Incluyendo la creación de VLANs, enlaces troncales, puertos de accesos y el enrutamiento Inter-VLAN (ROAS). 

2. **Servicios centralizados (Active Directory):** Detallando la promoción de controladores de dominio (principal y RODC), la configuración de los servicios DNS y DHCP, y la estructuración de Unidades Organizativas (OUs). 

3. **Seguridad y Conectividad: (Firewall pfSense):** Cubriendo la configuración de interfaces de reglas de firewall, NAT, rutas estáticas y el despliegue del túnel VPN Ipsec Site-to-Site para conectar ambas sedes. 

4. **Políticas de Dominio (GPOs):** Mostrando la implementación de controles de seguridad diferenciados por departamento. 

Imagen de Topología Completa: 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## 1. Infraestructura de red 

## **Configuración de Red Capa 2 Switches** 

Objetivo: Crear los segmentos lógicos (VLANs) en el _Switch_Central_Matriz_ y asignar los puertos que conectan los switches de departamento a su VLAN correspondiente. Este proceso se hizo tanto en la Casa Matriz como en la Sucursal de Valparaíso 

Se crearon las VLANs 10,20,30,40 y 99 con sus respectivos nombres _(Servicios, Gerencia, TI, Admin_Finanzas)_ . 

Como se puede observar, las VLANs no muestran una secuencialidad directa de asignación, esto se plantea así por dos motivos principales: 

- Dejar espacios para crecimiento interno de los departamentos o separación más granular de equipos, por ejemplo cámaras de CCTV, telefonía IP, etc. para definir políticas de calidad más finas. 

- Ser más intuitivo y claro para realizar ajustes dado que se hace la equivalencia con el 3° octeto del segmento de red asignado a la misma VLAN 

Se adjunta imagen de Casa_Matriz 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Se crearon las VLANs 110,120,130,140 y 99 con sus respectivos nombres _(Bodega, Soporte, Ventas, Servidor RODC)_ . Estas siguen la misma nomenclatura que la mencionada anteriormente por los mismos motivos descritos. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 

26 de Noviembre 2025 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Configuración de Enlaces Troncales (Trunk)** 

Objetivo: Permitir que el tráfico de todas las VLANs viaje entre e _l Switch_Central_Matriz_ y el _Router_Matriz_ a través de un solo cable. 

Se configuró el puerto del switch (e0/0) que conecta el router y se asignó la vlan 99 como nativa se hizo para ambas sedes. Tal como aparece en la siguiente imagen: 

Trunk de Casa Matriz 

Trunk de Sucursal 

## **Configuración de Red Capa 3 (Routers)** 

Enrutamiento Inter-VLAN (Router-on-a-Stick) 

Objetivo: Crear las puertas de enlace (Gateways) para cada VLAN, permitiéndoles comunicarse entre ellas. 

Se crearon subinterfaces en el _Router_Matriz_ para cada VLAN a cada una se le asignó la encapsulación dot1q y la IP de gateway correspondiente. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Como se muestra en la siguiente imagen de configuración: 

También se incluye el _ip helper-address_ que es un comando crucial de Cisco que se configura en un router para solucionar el problema de DHCP en redes que están separadas por VLANs.  Esto se explica más detalladamente en el paso de configuración de DHCP Relay. 

## **Conectividad WAN  y Ruta por defecto** 

Objetivo: Conectar el router interno al firewall y darle una salida a Internet. 

Se configuró la interfaz WAN del router de Casa Matriz con la IP 172.16.0.2 y se creó una ruta estática por defecto apuntando al PfSense. En la siguiente imagen se muestra una captura de la configuración: 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

En esta imagen se muestra la configuración de todas las conexiones tanto VLANs como conexiones por defecto del _Router_Matriz._ 

En esta imagen se muestra la configuración de todas las conexiones tanto VLANs como conexiones por defecto del _Router_Sucursal._ En este caso la ip que apunta al PfSense es 172.17.0.2. 

La clasificación de las direcciones IP que usamos en el proyecto las define el documento RFC 1918. Ambas sedes están construidas usando direcciones de IP privadas. 

Las redes 10.10.0.0 y 10.20.0.0 son de Clase A, mientras que 172.16.0.0 y 172.17.0.0 son de Clase B. Ambas son privadas. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## 2. Servicios Centralizados 

## **Configuración de DHCP Relay** 

Objetivo: Permitir  que los PCs Clientes puedan contactar al servidor DHCP en VLANs correspondiente de cada servidor local de Casa matriz y/o Sucursal. 

Se añadió el comando _ip helper-address_ en cada subinterfaz de las VLANs de los usuarios. 

Esto se hace en cada router central de Casa Matriz que es _Router_Matriz_ y en la Sucursal Valparaíso donde el router es _Router_Sucursal._ 

La configuración DHCP se hizo en el _Servidor_Central_Matriz_ para la Casa Matriz, sin embargo, también en la sucursal de Valparaíso en el _Servidor_RODC._ Es decir, que cada sede cuenta con DHCP local. Esta es una decisión crucial para la tolerancia de fallos. 

## **Âmbitos DHCP Casa Matriz** 

## **Ámbitos DHCP Sucursal Valparaíso** 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Un ámbito DHCP es el conjunto completo de direcciones IP que un servidor DHCP tiene permiso para asignar o prestar a los dispositivos dentro de la red o VLAN específica. En nuestro caso separamos los ámbitos por departamento, es decir, por VLANs. A continuación se mostrará como fueron definidos los rangos y los ámbitos en cada sede. 

**Tabla de rutas de Casa Matriz** 

|Departamento|VLAN|Red/Mask|Gateway|Ips<br>Reservadas|Rango DHCP|
|---|---|---|---|---|---|
|Servicios|10|10.10.10.0/24<br>Servidor<br>Matriz/DNS:<br>10.10.10.10|10.10.10.1|.1 a .254|NA (Servicios<br>es estático)|
|Gerencia|20|10.10.20.0/24|10.10.20.1|.1 a .49|10.10.20.50-<br>10.10.20.254|
|Admin y<br>finanzas|30|10.10.30.0/24|10.10.30.1|.1 a .49|10.10.30.50-<br>10.10.30.254|
|TI|40|10.10.40.0/24|10.10.40.1|.1 a .49|10.10.40.50-<br>10.10.40.254|



**Tabla de rutas de Sucursal Valparaíso** 

|Departamento|VLAN|Red/Mask|Gateway|Ips<br>Reservad<br>as|Rango DHCP|
|---|---|---|---|---|---|
|Servicios|140|10.20.140.0/24<br>Servidor<br>RODC/DNS:<br>10.20.140.10|10.20.140.1|.1 a .254|NA (Servicios<br>es estático)|
|Ventas|120|10.20.120.0/24|10.20.120.1|.1 a .49|10.20.120.50-<br>10.20.120.254|
|Soporte|130|10.20.130.0/24|10.20.130.1|.1 a .49|10.20.130.50-<br>10.20.130.254|
|Bodega y<br>Logística|110|10.20.110.0/24|10.20.110.1|.1 a .49|10.20.110.50-<br>10.20.110.254|



## **¿Por qué no se usó VLSM?** 

Aunque VLSM sea más eficiente para ahorrar direcciones IP, se descartó por dos razones para este proyecto: 

**Escalabilidad Superior:** Uno de los requisitos del proyecto es la escalabilidad, si bien es cierto que con VLSM también se podría ejecutar esa escalabilidad, pero nos decidimos por FLSM. Así se puede permitir un crecimiento masivo si la empresa lo desea. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

**Facilidad de mantención:** Una estructura fija es mucho más simple de administrar, documentar y replicar; pudiendo reducir el costo operativo y la posibilidad de algún error humano. Así, en este caso la identificación va guiada por los octetos: el segundo indicando la sucursal y el tercero referente a la VLAN asociada. 

En la imagen de demostración, se muestra el rango de ip **DHCP** aplicado en la VLAN 20 que pertenece a Gerencia. Aclarar que el DNS de cada servidor es local también 

## **¿Qué pasa si tengo solo DHCP centralizado para cada sede?** 

Si solo se usa el servidor de Santiago, todos los PCs de Valparaíso dependen de la VPN para poder obtener una IP. Si la conexión a Internet o el túnel VPN se caen, cualquier PC en Valparaíso que se encienda o quiera renovar su IP, no podrá conectarse a la red. 

Por eso al tener el servidor **RODC** más el **DHCP** local la sucursal es autosuficiente y no depende cien por ciento de la Casa matriz. 

## **Servidor RODC de la sucursal Valparaíso.** 

## **¿Qué es el servidor RODC?** 

Un **RODC** (Read-Only Domain Controller), o Controlador de Dominio de Solo Lectura, es un tipo especial de servidor de Active Directory. 

El _Servidor_Matriz_Central_ funciona como el “Jefe maestro” de la empresa. Ese servidor es la única copia original y editable (Lectura/Escritura) de la base de datos de toda la empresa, todos los usuarios, contraseñas y equipos. 

En cambio el _Servidor_RODC_ en Valparaíso es como si fuera un “Subgerente de Confianza” de la empresa. Tiene solo una copia de solo lectura de esa base de datos. No puede crear 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

nuevos usuarios, no puede cambiar contraseñas y no puede modificar nada. El único trabajo que tiene ese servidor de sucursal apartando DHCP, es leer información del “Jefe Maestro”. 

Igualmente este servidor en total tiene tres funciones vitales, dos de esas son el RODC y DHCP local, la otra es el DNS local. La dirección DNS es la misma que el servidor, aplica para ambas sedes. 

Hay que aclarar que el RODC no tiene todas las contraseñas, son solo las que el administrador del domino permite. 

A continuación se muestra una imagen de la configuración: 

Se permite la replicación de contraseñas para los grupos: 

_GG_Bodega y logística_ 

_GG_RODC_Valparaiso y administradorRODC_ : Este grupo y usuario es para el administrador del servidor RODC que está en la sucursal, se explica con más detalle en el punto de **Usuario y equipos de Active Directory.** _GG_Soporte_ 

_GG_Ventas_ 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Servidores DNS locales de cada sede** 

Para los clientes de Casa matriz el servidor DNS es 10.10.10.10 que es el mismo servidor DHCP, sin embargo, en Sucursal, la dirección primaria de DNS es 10.20.140.10 y la secundaria es 10.10.10.10. 

El servidor DNS de casa matriz para la sucursal también funciona como respaldo, ya que si el servidor RODC local tiene algún problema, el PC cliente de la sucursal si no obtiene respuesta del servidor local “salta” a la dirección DNS secundaria. 

Se adjunta imágenes de demostración: 

Esta es la configuración del servidor DNS de uno de los ámbitos de Casa Matriz. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Esta es la configuración del servidor **DNS** de uno de los ámbitos de Sucursal. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Usuarios y equipos de Active Directory** 

Para poder cumplir con los requisitos de autenticación centralizada y aplicación de controles de seguridad diferenciados, se implementó un dominio de Active Directory technomarket.cl. La estructura de Unidades Organizativas OUs es un componente crítico de este diseño, ya que permite una buena administración y la aplicación de directivas de grupo GPO. 

A continuación se muestra imagen de la jerarquía realizada: 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **OU raíz (TECHNOMARKET)** 

En la  raíz del dominio se creó la OU principal TECHNOMARKET. Este actúa como el contenedor principal para todos los objetos (Usuarios, grupos y equipos) pertenecientes a la empresa. 

## **¿Cuál es el propósito?** 

Ejecutando esta práctica aísla los objetos de la organización de los contenedores predeterminados del sistema, esto permite aplicar GPOs globales a toda la empresa sin afectar las cuentas del servicio del sistema. 

## **OUs Ordenadas Geográficamente (Sedes)** 

Directamente bajo la raíz, la estructura se divide por ubicación física: 

Casa_Matriz: Contiene todos los objetos de la sede de Santiago 

. 

Sucursal_Valparaiso: Contiene todos los objetos de la sede de Valparaíso. 

Esta división geográfica permite delegar la administración por sede y aplicar las políticas GPOs que solo afectan a una ubicación. 

## **OUs funcionales (Tipo objeto)** 

Dentro de cada sede, la jerarquía se subdivide por el tipo de objeto a administrar: Equipos: Destinada a contener los objetos de computadora de esa sede. Usuarios: Destinada a contener las cuentas de usuario y los grupos de seguridad de esa sede. 

Esta separación es fundamental para aplicar GPOs de configuración de equipo de forma independiente a las GPOs de usuarios. 

## **OUs Departamentales** 

Finalmente, la OU Usuarios y equipos de cada sede se subdivide por departamento: 

Casa_Matriz: Administración y finanzas, Gerencia General, TI. Sucursal_Valparaiso: Bodega y Logística, Soporte, Ventas. 

Es la manera más “detallada” que permite la aplicación de políticas de seguridad específicas y la asignación de permisos a recursos. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Esta imagen de demostración muestra que cada usuario creado dentro de cada departamento se agrega a un grupo “GG” que significa grupo global y el nombre de departamento. 

Los usuarios de ejemplo de cada departamento son: Gerencia: mgallardo@technomarket.cl TI: cfuentes@technomarket.cl Admin Finanzas: mcanquil@technomarket.cl Ventas: egaldames@technomarket.cl Soporte: balvarez@technomarket.cl Bodega: fneira@technomarket.cl 

Para la Sucursal se creó otro usuario administrador el lugar de ocupar siempre la de administrador del dominio. 

## **¿Por qué se implementó esto?** 

El administrador del dominio tiene las “llaves maestras” de toda la empresa. Puede, crear y eliminar. Si esta cuenta se ve comprometida en la Sucursal, el atacante tiene el control total de toda la red. 

Se creó una cuenta de administrador de delegación para el servidor RODC. Este administrador solo tiene “llaves de mantenimiento”. Puede instalar software en ese servidor, revisar registros, reiniciar. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## 3. Seguridad y Conectividad 

Implementación de seguridad en Firewall (VPN y tráfico) 

En cuanto a la seguridad y conectividad para cumplir con los requisitos del proyecto Technomarket, fue fundamental un sistema de seguridad que permitiera la segmentación y el control del tráfico. Elegimos pfSense como nuestro firewall principal para esta tarea. 

La filosofía de pfSense es la de un firewall stateful (de estado), lo que significa que, por defecto bloquea todas las conexiones que no se han solicitado explícitamente. Nuestra configuración de reglas se centró en autorizar únicamente el tráfico legítimo y necesario. Aplicando el principio de “denegación por defecto”. 

La lógica de las reglas es simple: Se procesan de arriba hacia abajo, y la primera regla que coincide con un paquete de datos es la que se aplica. 

En la configuración del PfSense el nombre de cada firewall se definió FW-Matriz- para la matriz y FW-SUCURSAL-VAL para la sucursal de Valparaíso. 

Para empezar primero se tuvo que definir la interfaces del PfSense mediante la consola de cada sede. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Como se ve en la imagen las interfaces están configuradas, una WAN y otra LAN. La interfaz WAN es la que se conecta a _ISP_Internet_ donde es la IP pública simulada. Esta se ocupa para que el firewall pueda salir a Internet y para que el firewall matriz pueda encontrarla y poder construir el túnel IPsec (VPN). 

La interfaz LAN es la interfaz que se conecta a cada red interna de cada sede. El router de cada sede central tiene la otra IP para poder comunicarse. 

A continuación tabla de rutas de esas conexiones: 

## **FW_Sucursal** 

|Red de destino|Siguiente salto|Interfaz|Tipo|Propósito|
|---|---|---|---|---|
|0.0.0.0|190.1.1.1|WAN|Ruta por defecto Envía todo el tráfico|Ruta por defecto Envía todo el tráfico<br>de internet al router<br>ISP.|
|10.10.10.0/16|túnel VPN|IPsec|VPN|Envía todo el tráfico<br>de la Matriz por el<br>túnel seguro.|
|10.20.0.0/16|172.17.0.2|LAN|Estática|Le dice al Pfsense<br>como devolver el<br>tráfico a las VLANs|
|190.1.1.1/30|Directo|WAN|Conectada|Sabe cómo hablar<br>con el router ISP.|
|172.17.0.0/30|Directo|LAN|Conectada|Sabe cómo hablar<br>con el router|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Router_Sucursal** 

|Red de destino|Siguiente salto|Interfaz|Tipo|Propósito|
|---|---|---|---|---|
|0.0.0.0|172.17.0.1|em0<br>(pfsense)|Ruta por<br>defecto|Envía todo el tráfico que<br>desconoce de internet al<br>firewall de pfsense|
|10.20.110.0/24|Directo|VLAN 110|Conectada|Sabe dónde está la red de<br>la Bodega|
|10.20.130.0/24|Directo|VLAN 130|Conectada|Sabe dónde está la red de<br>ventas.|
|10.20.140.0/24|Directo|VLAN 140|Conectada|Sabe, dónde está la red de<br>Servidores|
|172.17.0.0/30|Directo|em0|Conectada|Sabe cómo hablar con el<br>firewall pfsense.|



## **FW-Matriz** 

|Red de destino|Siguiente salto|Interfaz|Tipo|Propósito|
|---|---|---|---|---|
|0.0.0.0|200.1.1.1|WAN|Ruta por<br>defecto|Envía todo el tráfico de<br>Internet al router del ISP.|
|10.20.0.0/16|Túnel VPN|Ipsec|VPN|Envía todo el tráfico de la<br>sucursal por el túnel<br>seguro|
|200.1.1.0/30|Directo|WAN|Conectada|Sabe cómo hablar con el<br>router ISP.|
|172.16.0.0/30|Directo|LAN|Conectada|Sabe cómo hablar con el<br>router Cisco local|



## **Router_Matriz** 

|Red de destino|Siguiente salto|Interfaz|Tipo|Propósito|
|---|---|---|---|---|
|0.0.0.0|172.16.0.1|em0|Ruta por<br>defecto|Envía todo el tráfico que<br>desconoce al firewall<br>pfSense|
|10.10.10.0/24|Directo|VLAN 10|Conectada|Sabe dónde está la red<br>de Servicios|
|10.10.20.0/24|Directo|VLAN 20|Conectada|Sabe dónde está la red<br>de Gerencia|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

|||||26 de Noviembre 2025|
|---|---|---|---|---|
|10.10.30.0/24|Directo|VLAN 40|Conectada|Sabe dónde está la red<br>de admin/finanzas|
|172.16.0.0/30|Directo|em0|Conectada|Sabe cómo hablar con el<br>firewall Pfsense|



El siguiente es el router ISP que está en la topología. Su función es la interfaz 1/0 convertir un gateway de internet y traductor de direcciones NAT para todo el laboratorio GNS3. 

## Las interfaces WAN definidas: 

|Las interfaces WAN definidas:|||
|---|---|---|
|Interfaz|Dirección|Función NAT|
|0/0|200.1.1.1/30|ip nat inside|
|0/1|190.1.1.1/30|ip nat inside|



## Interfaz a internet 

|Interfaz a internet|||
|---|---|---|
|Interfaz|Dirección|Función NAT|
|0/1|ip address dhcp|ip nat outside|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Todo el tráfico de los firewalls pfSense entra por las interfaces 0/0 y 0/1, es traducido, y enviado por 1/0 hacia el internet real. 

## **¿Por qué se hizo?** 

Porque el objetivo principal de la red es poder simular la red de un proveedor de internet real y poder proporcionar la traducción de direcciones necesarias para salir a Internet. 

Nosotros para generar el túnel VPN ocupamos IPsec. IPsec es un conjunto de reglas (protocolo) que se usa para crear conexiones seguras y encriptadas a través de una red que no es segura, en este caso Internet. 

Nuestro primer paso para poder crear la VPN es configurar el túnel de negociación de IPsec 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Como se ven en ambos firewalls el primer segmento que corresponde a P1 “Phase 1” que está establecido, es decir, que la negociación de reglas fue exitosa. Esto significa que ya creó el canal seguro para que los dos firewalls hablen en privado. Aclarar que esta fase no transporta ping o login de las máquinas clientes. 

## **¿Cómo se hizo?** 

Los dos firewalls se configuraron con las Ips públicas 200.1.1.2 y 190.1.1.2 para llamarse. Se autentican con una llave secreta que tiene que ser exactamente igual en las dos y negocian reglas de seguridad. 

Ahora en la P2 “Phase 2” que es el túnel de datos, nos indica que está conectada. El propósito de este túnel es el transporte de los datos de las máquinas clientes. Es como un camión blindado que transporta la carga. 

## **¿Cómo se hizo?** 

Se define el tráfico que se quiere transportar en “local” se coloca la red local de cada sede, ya que el tráfico de la VPN nosotros lo definimos que toda la red de cada sede pueda viajar a través de la sede. 

1. Interfaz Wan (Internet) : Es nuestro escudo principal contra el mundo exterior, Por defecto pfSense bloquear cualquier intento de conexión proveniente de internet, por lo que mantuvimos esta política estricta sin crear reglas de permiso (Port Forwarding), garantizando que ningún actor externo pueda iniciar una conexión hacia nuestra red. 

Se adjuntan imágenes de los dos firewalls: 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Si nos fijamos bien, el recuadro amarillo especifica que si no se crea ninguna regla pfSense bloqueara todo lo que venga desde WAN. 

2. Interfaz LAN (Tráfico saliente): En nuestra topología, esta interfaz recibe todo el tráfico de nuestra VLANs internas que ya ha sido enrutado por nuestro router Cisco. 

Antes de crear estas reglas, se definió “Aliases”. Al español significa “alias”, es decir, que esto sirve para agrupar muchas direcciones IP, redes o puertos. 

Nosotros usamos los alias Redes_Matriz y Redes_Sucursal_Valparaiso. Cada una contiene las VLANs dentro de cada red. Esto sirve para generar reglas más limpias, es decir, no ir VLAN por VLAN para completar toda la red. 

## **¿Por qué se hizo esto?** 

Porque si un dispositivo con una IP diferente a las VLANs intentara ocupar alguna regla que contiene esas VLANs queda fuera. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Se adjuntan imágenes de la configuración de cada Firewall: 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

También se creó una regla para cada firewall donde permite a cada sede salir a internet para que los usuarios clientes puedan conectarse a internet. Pero no se creó una regla de entrada de WAN para que no tengan acceso hacia las redes de la empresa. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Implementación de seguridad en routers (ACL) 

Dado que el enrutamiento entre las VLANs internas se realiza en los routers (Router_Matriz y Router_Sucursal) y no en el firewall perimetral (por motivos de incompatibilidad de versiones PfSense en ambiente de laboratorio), se implementaron Listas de Control de Acceso (ACLs extendidas). Esta estrategia permite filtrar el tráfico interno en desde la fuente o el destino antes que salga a otras redes, así garantizando el principio de menor privilegio. A continuación se detalla la lógica de cada regla implementada: 

## **1. ACL: PROTECCION_GERENCIA (Casa_Matriz)** 

El objetivo de esta regla creada es “blindar” el departamento de Gerencia General. Se aplicó una política de “Seguridad de Destino”, filtrando el tráfico justo antes de que sea entregado a la red de Gerencia. 

Se aplica en la VLAN correspondiente en direccion OUT (tráfico saliendo del router hacia la VLAN) 

Resumen de lógica de las reglas por orden de primera imágen 

- 1) Se autoriza explícitamente al departamento TI para realizar tareas de soporte y mantenimiento en los equipos de gerencia. 

- 2) Permite que el tráfico de retorno de conexiones ya iniciadas por los gerentes puedan entrar de vuelta, sin eso los gerentes tendrán internet bloqueado. 

- 3) Se deniega el acceso desde cualquier otra subred interna de la empresa. Esto impide que usuarios de Ventas, Bodega o Administración intenten acceder a los equipos de los gerentes. 

- 4) Se permite al resto del tráfico que corresponde principalmente a tráfico de internet. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **2. ACL: FILTRO_VENTAS (Sucursal)** 

El objetivo es poder restringir al departamento de ventas dado que es un área operativa con alta rotación, se les permite salir a Internet y trabajar, pero se les prohíbe tener acceso a otras redes internas. 

Se aplica en la VLAN correspondiente en dirección IN (tráfico entrando al router desde la VLAN) 

Resumen de lógica de las reglas por orden de primera imágen 

- 1) Se permite el tráfico hacia Soporte técnico. Esto es necesario para que, si Soporte les hace un ping o conexión remota, Ventas pueda enviar la respuesta de vuelta. 

- 2) Se garantiza acceso a la VLAN de Servidores para que puedan iniciar sesión en el dominio y obtener dirección IP. 

- 3) Se bloquea cualquier intento de conexión hacia el resto de la red privada. Esto aísla a Ventas de Bodega, Finanzas y Gerencia. 

- 4) Se permite la salida libre hacia Internet para que puedan operar sus ventas web y correo. 

## **3. ACL: FILTRO_SOPORTE (Sucursal)** 

El departamento de Soporte necesita libertad para arreglar problemas en otras áreas, pero se le restringe el acceso a la información financiera y estratégica sensible. 

Se aplica en la VLAN correspondiente en dirección IN (tráfico entrando al router desde la VLAN) 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Resumen de lógica de las reglas por orden de primera imágen 

- 1) Se prohíbe explícitamente el acceso a la red de Administración y Finanzas en Santiago. 

- 2) Se prohíbe el acceso a la red de Gerencia General 

- 3) Se permite todo lo demás. Esto habilita a Soporte para conectarse con Ventas, Bodega, servidores de Internet para realizar labores de mantenimiento. 

Con estas tres listas de control se puede lograr seguridad en capas. Esta implementación cumple cabalmente con el requerimiento de controles de seguridad diferenciados por área. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## 4.  Politicas de Dominio GPOs 

## **GPOs definidas en Active Directory de Technomarket** 

|Tipo|Casa Matriz (Santiago)|Sucursal Valparaíso|
|---|---|---|
|Usuarios|**Impedir el acceso al**<br>**símbolo del sistema**<br>**(CMD)**: Gerencia General,<br>Administración y finanzas.<br>**Prohibir el acceso a**<br>**Configuración de PC y a**<br>**Panel de Control:**Gerencia<br>General, Administración y<br>finanzas.|**Impedir el acceso al**<br>**símbolo del sistema**<br>**(CMD):**Bodega y Logistica,<br>Ventas.<br>**Prohibir el acceso a**<br>**Configuración de PC y a**<br>**Panel de Control:**Bodega<br>y Logistica, Ventas.|
|Equipos|**Desactivar restaurar**<br>**Sistema:**Gerencia<br>General,Administración y<br>finanzas, TI y<br>Comunicaciones|**Desactivar restaurar**<br>**Sistema:**Bodega y<br>Logística,Ventas,Soporte.|



A continuación se mostrarán imágenes de las reglas implementadas por el _Servidor_Matriz_Central_ . 

## **Reglas de los usuarios aplicadas y habilitadas.** 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Reglas de los equipos aplicadas y habilitadas.** 

Las reglas se separaron en USERPOLITICAS y EQUIPOSPOLITICAS para mejor administración de las reglas. 

## **¿Por qué esas reglas?** 

1. Para el CMD, evita comandos no autorizados por el usuario administrador o que alteren la configuración del dominio. 

2. Prevenir el uso de scripts o accesos a recursos del sistema sin control. 

3. Mantener la integridad de las políticas aplicadas. 

4. Desde el panel de control o configuración de Windows, los usuarios pueden manipular parámetros críticos como: red, firewall local, usuarios o aplicaciones instaladas). 

5. El restaurar sistema permite revertir configuraciones del sistema a un punto anterior, lo que puede eliminar políticas de seguridad, desinstalar software corporativo o deshacer actualizaciones críticas. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Plan de pruebas y validación 

El plan de pruebas tiene como finalidad validar el correcto funcionamiento, seguridad básica y disponibilidad operativa de la infraestructura propuesta para TechnoMarket Ltda., verificando que las configuraciones implementadas en la simulación de GNS3 reflejen de manera fiel el comportamiento esperado del entorno real. 

El enfoque de las pruebas se centra en los elementos esenciales del diseño, incluyendo: 

- Segmentación lógica mediante VLANs. 

- Conectividad controlada entre departamentos y entre sedes. 

- Autenticación centralizada mediante Active Directory. 

- Asignación dinámica de direcciones IP vía DHCP. 

- Operatividad del túnel VPN entre matriz y sucursal. 

- Continuidad operativa gracias al RODC en caso de caída del enlace VPN. 

Estas pruebas permiten confirmar que la infraestructura diseñada cumple con los requerimientos funcionales definidos, garantizando que cada componente crítico del sistema se comporte de acuerdo con los objetivos de seguridad, disponibilidad y aislación establecidos en el rediseño. 

## Alcance y componentes evaluados 

|Alcance y componentes evaluados||
|---|---|
|Componente|Descripción|
|Routers y Firewalls|Conectividad inter-sedes, ruteo y reglas<br>básicas de seguridad.|
|Switches de distribución y acceso|Segmentación mediante VLANs y<br>funcionamiento de los enlaces troncales.|
|Servidores|Active Directory, DNS, DHCP y RODC en<br>sucursal.|
|Servicios críticos|Asignación de IPs, autenticación de<br>dominio, resolución de nombres y<br>conectividad a través de VPN.|



## Herramientas utilizadas 

|Herramienta|Propósito|
|---|---|
|Ping / Traceroute|Verificación de conectividad entre VLANs,<br>sedes y servidores.|
|PowerShell / CMD|Pruebas de autenticación en dominio,<br>consulta de DNS y verificación de políticas<br>aplicadas.|
|GNS3|Simulación de topología y dispositivos.|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Pruebas de conectividad y segmentación [C-XX] 

|ID|Descripción|Método|Resultado Esperado|
|---|---|---|---|
|C-01|Verificar conexión<br>entre hosts de la<br>misma VLAN.|ping entre equipos<br>del mismo<br>departamento|Conexión estable<br>con baja latencia.|
|C-02|Comprobar<br>aislamiento entre<br>VLANs no<br>relacionadas.|ping cruzado entre<br>departamentos<br>distintos.|Comunicación<br>denegada según<br>políticas.|
|C-03|Verificar<br>conectividad entre<br>matriz y sucursal<br>por VPN.|ping entre<br>direcciones internas<br>(10.10.x.x)|Comunicación<br>estable y cifrada.|



Resultados y evidencias 

**C-01:** Verificar conexión entre hosts de la misma VLAN. 

La prueba se realizará en el área TI de Casa Matriz que se ve en la siguiente imagen. 

Se realiza ping desde el equipo TI WIN-10 al VPCS que sería el segundo equipo y viceversa 

Notar que el equipo TI WIN-10 tiene la ip 10.10.40.50 que es la primera ip que le entrega el **DHCP** configurado en casa matriz y por consiguiente el VPCS en este caso se le asignó la siguiente que es 10.10.40.51. 

Primero desde el equipo de **TI WIN-10** ping hacia el **VPCS** .  (imagen) 

y luego se prueba el ping desde el **VPCS** hacia el equipo TI. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

**C-02:** Comprobar aislamiento entre VLANs no relacionadas. 

Esta prueba se realizará en todos los PCs involucrados dado las definiciones de las reglas ACLs 

C-02.i. Desde PC  de Ventas a Ping exitoso desde el PC Ventas IP: 10.20.120.50 a Soporte PC Soporte IP: 10.20.130.50 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

C-02.ii. Desde PC Ventas a Servidor Matriz 

C-02.iii. Desde el PC de Ventas hacia Gerencia 

Ping exitoso desde el PC de Ventas IP: 10.20.120.50 hacia Servidor Matriz IP: 10.10.10.10 

Ping fallido desde PC Ventas IP: 10.20.120.50 a Gerencia 10.10.20.50. Bloqueo de seguridad por ACL desde la puerta de enlace de la VLAN 120. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

C-02.iv. Desde el PC  de Ventas Ping fallido desde PC Ventas IP: 10.20.120.50 hacia el hacia el PC de Bodega PC de Bodega IP: 10.20.110.50. Bloqueo de seguridad por ACL desde la puerta de enlace de la VLAN 120. 

C-02.v. Desde el PC de Soporte Ping exitoso desde el PC de Soporte IP: 10.20.130.50 hacia el PC de Ventas hacia el PC  de Ventas IP: 10.20.120.50. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

|C-02.vi. Desde el PC de Soporte|Ping fallido desde PC Soporte IP: 10.20.130.50 hacia|
|---|---|
|hacia el PC de Gerencia|PC de Gerencia IP: 10.10.20.50. Bloqueo de|
||seguridad por ACL desde la puerta de enlace de la|
||VLAN 130.|



|C-02.vii. Desde el PC de|Ping fallido desde PC de Soporte IP: 10.20.130.50|
|---|---|
|Soporte hacia el PC de Finanzas|hacia el PC de Finanzas IP: 10.10.30.50. Bloqueo de|
||seguridad por ACL desde la puerta de enlace de la|
||VLAN 130.|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

C-02.viii. Desde el PC de Soporte Ping exitoso desde PC de TI IP: 10.10.40.50 hacia hacia el PC de Finanzas PC de Gerencia IP: 10.10.20.50. Es el único PC  que puede hacerle ping a la Gerencia por reglas ACL. Se puede comprobar en las pruebas anteriores. 

**C-03** : Verificar conectividad entre matriz y sucursal por VPN. 

Ping entre sucursales Se realiza un ping exitoso entre los servidores de ambas Desde Casa Matriz hacia sucursales Sucursal de Valparaíso 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Pruebas de servicios de red [S-XX] 

|ID|Descripción|Método|Resultado Esperado|
|---|---|---|---|
|S-01|Validar asignación<br>automática de IP<br>según VLAN|ipconfig /all en<br>clientes|IP dentro del rango<br>asignado.|
|S-02|Probar autenticación<br>de usuarios en el<br>dominio.|Inicio de sesión con<br>credenciales<br>válidas.|Acceso permitido<br>solo a usuarios de<br>dominio.|



Resultados y evidencias 

**S-01** : Validar asignación automática de IP según VLAN 

**==> picture [119 x 142] intentionally omitted <==**

**----- Start of picture text -----**<br>
Se ocupará como<br>ejemplo la VLAN 40<br>para el caso de prueba<br>Así, se muestra la<br>asignación de IP dentro<br>del rango creado en el<br>servidor Active<br>Directory.<br>**----- End of picture text -----**<br>


**S-02** : Probar autenticación de usuarios en el dominio. 

Se ocupará como ejemplo la VLAN 20 para el caso de prueba y para mostrar las GPO 

PC de Gerencia Se inicia correctamente la sesión con sus respectivas reglas del dominio. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Pruebas de rendimiento y disponibilidad [R-XX] 

|ID|Descripción|Método|Resultado Esperado|
|---|---|---|---|
|R-01|Simular caída de<br>router o firewall.|Reinicio controlado<br>en GNS3.|Recuperación<br>automática o<br>manual verificada.|



Resultados y evidencias 

**R-01** : Simular caída de router o firewall. 

Desde el PC de Soporte de la sucursal se hizo ping hacia 10.10.10.10 que es el servidor matriz. No tiene conexión ya que se simuló corte de VPN. 

Topología completa mostrando corte en Firewall de sucursal 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

Se demuestra que, aunque se corte la VPN de Firewall Sucursal, el PC de soporte que está encendido en la sucursal, inicia sesión perfectamente. 

## Criterios de aceptación 

Los siguientes criterios de aceptación se establecen en base a las pruebas realizadas, asegurando que la infraestructura cumple los requerimientos funcionales y de seguridad planteados para TechnoMarket Ltda. 

1. Conectividad interna y segmentación 

   - a. Todas las VLANs deben operar de manera independiente, evitando comunicación no autorizada entre departamentos. 

   - b. Los dispositivos dentro de una misma VLAN deben comunicarse sin restricciones. 

   - c. La comunicación entre VLANs debe ocurrir únicamente cuando exista una regla explícita de ruteo o firewall que lo permita. 

2. Conectividad entre sedes 

   - a. El túnel VPN debe establecerse correctamente entre matriz y sucursal, manteniendo una conexión estable y cifrada. 

   - b. Las subredes de matriz y sucursal deben ser accesibles entre sí únicamente mediante la VPN. 

   - c. En caso de caída del túnel, los servicios locales de la sucursal deben seguir operando mediante el RODC. 

3. Servicios de red críticos 

## **DHCP** 

- a. Debe asignar direcciones IP dentro del rango correspondiente a cada VLAN. 

- b. El gateway, DNS y otros parámetros deben asignarse correctamente. 

## **DNS** 

- a. Debe resolver nombres internos de forma consistente desde matriz y sucursal. 

- b. Los clientes deben enviar consultas DNS a los servidores establecidos por el dominio. 

## **Active Directory (AD / RODC)** 

   - a. Los usuarios deben autenticarse correctamente en el dominio. 

   - b. El RODC debe permitir autenticación en sucursal si la VPN está caída. 

   - c. No deben existir errores de sincronización entre el controlador principal y el RODC. 

4.  Seguridad y control de acceso 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

   - a. El firewall debe bloquear tráfico no autorizado entre VLANs y entre sedes. 

   - b. Solo las VLANs y servicios permitidos deben tener acceso a los recursos definidos. 

5. Rendimiento y disponibilidad básica 

   - a. La latencia entre sedes debe mantenerse dentro de los valores normales del túnel VPN de la simulación. 

   - b. La red debe permanecer operativa tras la desconexión del enlace VPN, confirmando que el RODC mantiene la continuidad de autenticación y servicios. 

El cumplimiento de estos criterios confirma que la infraestructura implementada funciona de acuerdo con los requerimientos del proyecto, garantiza la segmentación por departamentos, mantiene conectividad segura entre sedes y asegura el funcionamiento óptimo de los servicios críticos de la red. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Gestión del cambio 

En esta sección el marco de gestión formal para el proyecto de rediseño de la infraestructura de red TechnoMarket Ltda. Su objetivo es garantizar que los cambios introducidos sean evaluados, autorizados, priorizados, probados, implementados, documentados y revisados de manera controlada, minimizando el riesgo operativo. 

El procedimiento de gestión de cambios propuestos sigue los lineamientos de la norma ISO 20000 para asegurar una transición controlada y minimizar el riesgo operativo. 

El diseño de seguridad se basa en los controles de la norma ISO 27001 para garantizar la confidencialidad, integridad y disponibilidad de los datos de Technomarket Ltda. 

## **Registro de la Solicitud de Cambio** 

|Solicitante|Gerencia<br>General<br>y<br>Gerencia<br>de<br>Operaciones, Technomarket Ltda.|
|---|---|
|Descripción del cambio|Implementación de una nueva arquitectura<br>de red basada en segmentación por<br>VLANs, incorporación de firewall perimetral<br>(pfSense),<br>centralización<br>de<br>servicios<br>mediante Active Directory y despliegue de<br>RODC en sucursal.|
|Justificación del Negocio|La<br>infraestructura<br>actual<br>carece<br>de<br>segmentación y controles de seguridad,<br>provocando<br>congestión<br>de<br>red,<br>vulnerabilidades críticas y lentitud operativa<br>que impacta directamente en las ventas y el<br>soporte al cliente. El cambio es un requisito<br>estratégico para habilitar la escalabilidad<br>proyectada.|



## **Clasificación y Evaluación de la Solicitud de Cambio** 

Se clasifica como un Requerimiento del negocio. La solicitud se origina directamente de la Gerencia para resolver problemas operativos que impactan el rendimiento y la seguridad así respondiendo una necesidad estratégica para la continuidad y la escalabilidad de la empresa. 

Se define como cambio normal. Dada la magnitud del rediseño que afecta ambas sedes, este cambio requiere una evaluación de impacto detallada, un análisis de riesgos, plan de mitigación y la aprobación formal del Comité de Cambios (CAB) antes de su implementación. 

Nivel de Impacto: Alto 

Este cambio afectará a todos los empleados y servicios de red en ambas sedes. Se requerirá una ventana de desconexión total programada para migrar la infraestructura de red. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Sistemas afectados y áreas Afectadas** 

Usuarios finales: Conectividad de todos los PC y dispositivos de usuario. 

Servidores corporativos: Conectividad y accesibilidad de los servidores de Active Directory (AD), DNS, DHCP, servidores de archivos y sistemas de facturación. 

Infraestructura de la red: Switches de acceso, routers. 

Conectividad Inter-Sede: Enlace VPN entre Santiago y Valparaíso. 

Perímetro de red: Acceso a Internet y reglas de Firewall. 

Servicios de Sucursal: Replicación del Read-Only Domain Controller (RODC) en Valparaíso. 

## **Aprobación y Priorización** 

|Riesgo Identificado|Impacto|Probabilidad|Medida de Mitigación|
|---|---|---|---|
|Pérdida<br>total<br>de<br>conectividad<br>durante la migración<br>de red.|Alto|Media|**Plan de rollback:**Tener un respaldo de<br>las<br>configuraciones<br>actuales<br>para<br>restaurar en caso de fallo catastrófico.<br>**Ventana de mantenimiento:**Realizar la<br>implementación fuera del horario laboral<br>para no afectar la operación<br>**Pruebas previas:**<br>Validar la configuración Inter-Vlan y<br>troncales en un entorno de simulación<br>antes de aplicar a producción|
|Asignación<br>incorrecta de VLANs<br>en los puertos de<br>los switches|Medio|Media|**Documentación clara:**Crear un mapeo<br>detallado<br>de puertos antes de la<br>implementación.<br>**Validación por pasos:**Migrar un solo<br>equipo por departamento, validar que<br>reciba la IP correcta y que tenga el<br>acceso esperado, luego migrar el resto<br>del departamento.|
|Bloqueo<br>de<br>servicios criticos|Alto|Alta|**Auditoría de reglas:**Analizar el tráfico<br>actual para identificar los puertos y<br>servicios críticos que deben permitirse.|
|Fallo de la VPN o<br>del RODC de la<br>sucursal<br>tras<br>el<br>cambio|Alto|Baja|**Validar**<br>**puertos**<br>**de**<br>**replicación:**<br>Asegurar que las nuevas reglas del<br>firewall entre Santiago y Valparaíso,<br>permitan a los puertos necesarios para<br>la replicación de Active Directory y la<br>conexión VPN.|



EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## **Comité de Aprobación de Cambios (CAB)** 

Para este proyecto, el CAB estaría formado por: 

- Gerencia General. 

- Encargado de TI. 

- Un representante por cada departamento. 

## **Plan de reversión Rollback** 

Este plan define los procedimientos técnicos y operativos para restaurar la infraestructura de red de Technomarket Ltda. a su estado original en caso de que la implementación del cambio falle críticamente o exceda la ventana de mantenimiento autorizada. 

## **Criterios Activación Plan Rollback** 

El plan de reversión se activará inmediatamente si se cumple cualquiera de las siguientes condiciones durante la ventana de cambio: 

Fallo crítico de hardware: Falla irrecuperable en uno o más equipos centrales sin repuesto disponible. 

Incompatibilidad Insuperable: Detección de una incompatibilidad de software o configuración que impide el funcionamiento de aplicaciones de negocio esenciales. 

Decisión responsable: El líder técnico o el Gerente de operaciones determina el riesgo de continuar supera el impacto de revertir. 

## **Procedimiento Técnico de Reversión** 

El proceso de rollback debe ejecutarse en el orden inverso a la implementación para garantizar la integridad de los servicios. 

**Fase 1:** Notificación Y Preparación 

Declarar formalmente el inicio de rollback al equipo de trabajo y a la gerencia involucrada. 

Detener cualquier configuración o migración de datos en curso. 

**Fase 2:** Restauración Física 

Apagar los nuevos equipos de red (Firewall PfSense, Routers, Switches Gestionables). 

Desconectar el cableado de los nuevos equipos. 

Reconectar los cables de red a los puertos correspondientes en los equipos antiguos, siguiendo el diagrama de cableado original previamente documentado. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

**Fase 3:** Restauración Lógica 

Servidores: Revertir los servidores a los snapshots tomados justo antes del inicio de la ventana de mantenimiento. Esto eliminará cualquier cambio de IP, dominio o configuración de DHCP realizado durante el intento de implementación 

Clientes: Si se aplicaron cambios de IP estática en PCs críticos, revertirlos a su configuración original. 

## **Fase 4:** Verificación de servicios 

Validar conectividad. 

Verificar acceso a internet y restablecimiento del túnel VPN antiguo. 

Confirmar acceso a aplicaciones críticas de negocio por parte de usuario piloto. 

## **Comunicación Post-Rollback** 

Notificar a la Gerencia General y a usuarios claves sobre la cancelación del cambio y la restauración exitosa de los servicios originales. 

Registrar el resultado fallido en el documento y agendar reunión para analizar las causas raíces de antes de planificar una reimplementación. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Políticas de seguridad 

TechnoMarket Ltda. requiere políticas de seguridad claras y definidas debido al crecimiento de su infraestructura y la interconexión entre la casa matriz en Santiago y la sucursal en Valparaíso, cómo también, su posterior crecimiento a otras sucursales. La ausencia de segmentación de red y control de accesos ha generado congestión, caídas de servicio y riesgos de seguridad interna. Las siguientes políticas de seguridad buscan establecer reglas y procedimientos para proteger la información y los recursos tecnológicos, asegurando que cada departamento opere dentro de un entorno controlado y seguro. 

Estas políticas se alinean con los principios de la norma internacional ISO/IEC 27001, que promueve la gestión sistemática de la seguridad de la información a través de controles sobre acceso, integridad, disponibilidad, auditoría y recuperación ante desastres. En este contexto, se definirán políticas de autenticación, monitoreo, respaldo y recuperación, mantenimiento de sistemas, seguridad de la red y capacitación del personal, adaptadas a los recursos actuales de la empresa y la topología propuesta, como Active Directory, firewalls con PfSense y VLANs. 

## Políticas de autenticación y control de acceso 

La autenticación y control de acceso son fundamentales para garantizar que los usuarios solo tengan acceso a los recursos necesarios según su rol y departamento, evitando accesos no autorizados y posibles filtraciones de información. Las siguientes políticas permiten mantener un entorno seguro, minimizar riesgos internos y facilitar la administración de permisos de manera centralizada. 

El acceso físico a los equipos y servidores debe ser controlado estrictamente para evitar manipulaciones no autorizadas, robos de información o daños al hardware. Lo anterior tiene el objetivo de proteger los activos tecnológicos de la empresa y asegurar la continuidad de los servicios críticos alojados en la casa matriz y cada sucursal. 

Se proponen entonces las siguientes políticas de autenticación y control de acceso: 

- Todos los usuarios deberán autenticarse con credenciales únicas administradas desde Active Directory. 

- Se requerirán contraseñas seguras: mínimo 10 caracteres, combinando letras, números y símbolos. 

- Se recomienda el cambio de contraseña obligatorio cada 90 días mediante Active Directory. 

- Está prohibido compartir contraseñas o almacenarlas en lugares no seguros. 

- Los accesos a recursos de red y servidores se asignan bajo el principio de mínimo privilegio, según rol y departamento. 

- Los privilegios administrativos estarán limitados al personal autorizado del área de TI. 

- El servidor principal y los equipos de red deben ubicarse en un espacio cerrado y exclusivo, preferentemente con llave o control de acceso restringido. 

- Solo el personal autorizado del área de TI puede ingresar a dicho espacio, registrando cada acceso cuando sea posible. 

- Está prohibido conectar dispositivos externos (pendrives, discos duros, cables de red no identificados) directamente a los servidores sin autorización del encargado de sistemas. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

- Se deben mantener condiciones adecuadas de temperatura y limpieza en el área donde se alojan los equipos. 

- Los visitantes o técnicos externos deben estar supervisados por personal interno del área de TI durante cualquier intervención en los equipos. 

## Políticas de monitoreo y auditoría 

Se busca registrar eventos críticos de la infraestructura y detectar actividades sospechosas o errores de configuración. Estas políticas facilitan la trazabilidad, el análisis de incidentes y la corrección temprana de problemas que puedan comprometer la seguridad o el rendimiento de la red. 

Se proponen las siguientes políticas de monitoreo y auditoría: 

- Se utilizarán registros nativos de Windows Server y del firewall para auditar accesos y cambios críticos. 

- Se registran los inicios de sesión fallidos, modificaciones de usuarios y cambios de configuración. 

- Las bitácoras se revisarán periódicamente (mensual o trimestral) por el área de TI para identificar posibles incidentes. 

- Se recomienda mantener los registros almacenados por al menos 6 meses para seguimiento de auditorías internas. 

## Política de respaldo y recuperación de datos 

Garantizar la disponibilidad de la información crítica ante fallos o incidentes es esencial para la continuidad operativa de la empresa. Las políticas de respaldo y recuperación aseguran que los datos puedan restaurarse rápidamente y que los procesos de recuperación estén documentados y probados. 

Se proponen las siguientes políticas de respaldo y recuperación de datos: 

- Los datos críticos se respaldan de manera manual o automatizada en servidores internos o en unidades externas seguras. 

- Se comprobará regularmente la integridad de los respaldos antes de cualquier restauración. 

- Se establecerá un procedimiento de recuperación ante fallos o pérdida de datos, documentando los pasos para restaurar servicios y usuarios. 

- Se realizan pruebas periódicas de restauración para garantizar la efectividad del procedimiento. 

## Política de actualizaciones y mantenimiento 

Mantener sistemas y dispositivos actualizados los protege frente a vulnerabilidades conocidas y asegura la estabilidad de la infraestructura tecnológica. Tener buenas políticas de actualización y mantenimiento ayuda a reducir riesgos de seguridad y fallas operativas. Se proponen las siguientes políticas de actualizaciones y mantenimiento: 

- Todos los servidores, estaciones de trabajo y dispositivos de red deberán mantenerse actualizados con los parches de seguridad y actualizaciones del sistema operativo. 

- Se mantendrá un registro actualizado de versiones de software y firmware de dispositivos críticos. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

- Antes de aplicar cambios significativos, se probarán en un entorno controlado o en horarios de baja actividad para minimizar interrupciones. 

## Política de seguridad de red 

La seguridad de la red busca proteger la comunicación entre departamentos y sedes, asegurando que el tráfico interno no comprometa la información ni el rendimiento de la infraestructura. 

Se proponen las siguientes políticas para proteger la red: 

- La red se segmenta mediante VLANs por departamento, limitando la comunicación entre áreas según necesidad. 

- El firewall corporativo aplicará reglas de acceso para filtrar tráfico no autorizado. 

- El acceso remoto se realiza únicamente a través de VPN corporativa. 

- Se restringirá el acceso a puertos y servicios innecesarios para reducir vectores de ataque. 

## Política de capacitación y concienciación 

El personal es un componente clave en la seguridad de la información. Estas políticas buscan fomentar la responsabilidad individual, la prevención de errores y la adopción de buenas prácticas en el uso de los sistemas. 

Se proponen las siguientes políticas de capacitación: 

- Todo el personal recibirá capacitación interna sobre seguridad informática, manejo de contraseñas y uso adecuado de recursos de red. 

- Se fomentará el reportar incidentes o comportamientos sospechosos al área de TI. 

- Se promoverá la responsabilidad individual en el manejo de la información y la infraestructura tecnológica. 

## Buenas prácticas recomendadas 

Dentro de las capacitaciones internas sobre seguridad informática, se recomiendan las siguientes buenas prácticas para el personal general y de TI. 

- Bloquear estaciones de trabajo al ausentarse. 

- No instalar software no autorizado ni conectar dispositivos externos desconocidos, de ser necesario, aplicar la política para esto en Active directory. 

- Mantener las cuentas y contraseñas seguras y no compartidas. 

- Guardar los respaldos de datos en ubicaciones seguras y verificarlas periódicamente. 

- Utilizar solo los recursos oficiales de la empresa para transferencias y comunicaciones, de ser necesario, configurar reglas adicionales del firewall. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Distribución de tareas, aportes individuales y roles 

|Integrante|Rol/Responsabilidad|Aporte Individual|
|---|---|---|
|Nicolas Traslaviña|Arquitecto de redes y<br>Gestor de infraestructura|Detallar la gestión de cambio y los<br>riesgos, prueba de concepto en<br>simulador.|
|Javier Torres|Arquitecto de redes y<br>Gestor de proyecto|Hacer la introducción, objetivo<br>general, específico más el<br>contexto/alcance. Definir el detalle<br>de la topología propuesta y<br>estimados de tiempo y costo.|
|Javier Mansilla|Arquitecto de redes y<br>Gestor de cambios/seguridad|Definir las políticas de seguridad<br>en base a ISO/IEC 27001. Hacer el<br>plan de pruebas.|



## Conclusiones 

Por medio del estudio y análisis del caso se pudo proponer un plan de gestión de cambio completo desde la propuesta replicable pasando por la implementación en ambiente de laboratorio más el plan de pruebas hasta las recomendaciones de políticas de seguridad para la infraestructura de red de TechnoMarket Ltda. mejorando la estabilidad, el orden y la replicabilidad de la arquitectura, respondiendo a las necesidades actuales dando también espacio a las ideas de expansión de la empresa. 

Adicionalmente, la adición del controlador de dominio de solo lectura (RODC) como factor diferencial es esencial para el funcionamiento mejorado de las sucursales, ya que provee independencia adicional a la casa matriz para funcionar ante emergencias, sin comprometer la seguridad ni administración, esto sumado a las definiciones realizadas de segmentos y VLANs generan un entorno intuitivo y fácil de gestionar para futuros administradores. 

Finalmente, el desarrollo de la topología en un ambiente acotado de laboratorio más las pruebas y las políticas de seguridad, autenticación, monitoreo, respaldo y mantenimiento establecen un marco robusto del concepto para la realización del cambio, protección y operación continua del sistema; las cuales acompañadas de las prácticas recomendadas fortalecen el objetivo inicial requerido por TechnoMarket Ltda. 

EIN090B - TALLER DE ADMINISTRACIÓN DE SISTEMAS PROYECTO FINAL - Infraestructura TechnoMarket Ltda. 26 de Noviembre 2025 

## Bibliografía 

1. https://www.nqa.com/medialibraries/NQA/NQA-Media-Library/PDFs/Spanish%20QR Fs%20and%20PDFs/NQA-ISO-27001-Guia-de-implantacion.pdf (Guía de implementación ISO 27001) 

2. Microsoft. (2025). Comparación de ediciones de Windows Server. Microsoft Learn. https://learn.microsoft.com/es-es/windows-server/get-started/editions-comparison 

3. Microsoft Q&A. (2025). Which server is best for my requirements? Microsoft Q&A. https://learn.microsoft.com/en-us/answers/questions/2187048/which-server-is-best-fo r-my-requirements 

4. Dell Chile. (2025). PowerEdge: Conceptos de licencias de Windows Server. Dell. https://www.dell.com/support/kbdoc/es-cl/000224397/poweredge-conceptos-de-licen cias-de-windows-server 

5. Google. (2025). Cotizaciones varias en Google Shopping. https://www.google.com/shopping 

