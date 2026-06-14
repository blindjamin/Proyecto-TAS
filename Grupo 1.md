**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **Informe Proyecto Taller Administración de Sistemas** 

## **Profesor:** 

Gonzalo Mendoza 

## **Integrantes:** 

Marco Canquil Esteban Galdames Martin Gallardo 

1 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **ÍNDICE** 

|**1.  Introducción .................................................................................................................... 5**|**1.  Introducción .................................................................................................................... 5**|
|---|---|
||1.1.Descripción General del Proyecto .............................................................................. 5|
||1.2. Propósito del Informe ................................................................................................ 5|
||1.3 Metodología de trabajo aplicada ................................................................................ 6|
||1.4 Definición de Roles. ................................................................................................... 6|
|**2. Contexto de la empresa .................................................................................................. 6**|**2. Contexto de la empresa .................................................................................................. 6**|
||2.1. Antecedentes DataSecure SpA ................................................................................ 6|
||2.3. Problemática Identificada .......................................................................................... 8|
||2.4. Necesidades tecnológicas identificadas .................................................................... 9|
||2.4.1.  Tabla N°2: Necesidades Identificadas ....................................................... 9|
|**3.  Objetivos ......................................................................................................................... 9**|**3.  Objetivos ......................................................................................................................... 9**|
||3.1. Objetivo General ....................................................................................................... 9|
|**4. Alcance y Limitaciones ................................................................................................. 10**|**4. Alcance y Limitaciones ................................................................................................. 10**|
||4.1 Alcance técnico de la propuesta .............................................................................. 10|
||4.2 Limitaciones del entorno de implementación ........................................................... 11|
|**5. Diseño de Arquitectura de Red .................................................................................... 11**|**5. Diseño de Arquitectura de Red .................................................................................... 11**|
||5.1 Equipamiento ........................................................................................................... 11|
||5.2 Topología de red...................................................................................................... 12|
||5.2.2.  Figura N°1: Centro de Operaciones - Santiago ............................................. 13|
||5.3 Redundancia y escalabilidad ................................................................................... 15|
||5.4 Políticas de Seguridad ............................................................................................. 15|
||5.5 Seguridad Perimetral ............................................................................................... 16|
||5.6 Monitoreo y Control ................................................................................................. 16|
||5.7 Costos y justificación de equipos ............................................................................. 17|
||5.7.1  Tabla N°3: Costos y justificación de equipos ............................................ 17|
|**6. Configuración de dispositivos de Arquitectura de red ............................................... 18**|**6. Configuración de dispositivos de Arquitectura de red ............................................... 18**|
||6.1 Configuración de Router y Switches ........................................................................ 18|
||6.1.1  Figura N°1: Configuración de Router y Switches ...................................... 18|
||6.1.2  Figura N°2: Configuración de Interfaces FastEthernet .............................. 19|
||6.1.3  Figura N°3: Configuración de Vlans y Rutas ............................................ 20|
||6.1.4  Figura N°4: Configuración de ACL para Administración y Finanzas ......... 20|
||6.1.5 Figura N°5: Configuración de ACL para Gerencia General........................ 21|
||6.1.6  Figura N°6: Configuración de ACL para TI y Seguridad ........................... 21|
||6.1.7  Figura N°7: Configuración de Switch Santiago ......................................... 22|
||6.1.8  Figura N°8: Configuración de Sede Viña del Mar - VLANs ....................... 23|
||6.1.9  Figura N°9: Configuración de VLAN 1 y Rutas ......................................... 24|
||6.1.10  Figura N°10: Configuración de ACL para Desarrollo e Integración ......... 24|
||6.1.11  Figura N°12: Configuración de Acceso remoto y Seguridad ................... 25|
||6.2 Configuración de Firewalls (Pfsense) ....................................................................... 26|
||6.2.1  Figura N°1: Regla IPSEC - SCL ............................................................... 26|



2 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

6.2.2  Figura N°2: Reglas LAN -SCL .................................................................. 27 6.2.3  Figura N°3: ROUTING/Static routes-SCL ................................................. 28 6.2.4  Figura N°4: ROUTING/Gateways -SCL .................................................... 28 6.2.5  Figura N°5: IPSEC estado-SCL ................................................................ 29 6.2.6  Figura N°6: Regla IPSEC -VIÑA ............................................................... 30 6.2.7  Figura N°7: Reglas LAN Viña. .................................................................. 30 6.2.8  Figura N°8: ROUTING/Static routes-Viña. ................................................ 31 6.2.9  Figura N°9 ROUTING/Gateways Viña. ..................................................... 31 6.2.10  Figura N°10: IPSEC estado-VIÑA. ......................................................... 32 6.3 Configuración de Windows Server 2019 .................................................................. 33 6.3.1 Preparación del Sistema ................................................................................. 33 6.3.1.1 Figura N° 1 - Configuración de red Windows Server .............................. 33 6.3.1.2 Figura N° 2 - Configuración general Windows Server ............................. 34 6.3.2 Estructura de Unidades Organizativas (UOs) .................................................. 34 6.3.2.1 Figura N° 1 - Unidades Organizativas .................................................... 34 6.3.3 Implementación de Directivas de Grupo.......................................................... 35 6.3.3.1 Figura N° 1 - GPO General .................................................................... 35 6.3.3.2 Figura N° 2 - GPO Administración y Finanzas ........................................ 36 6.3.3.3 Figura N° 3 - GPO TI y Seguridad .......................................................... 37 6.3.4 Implementación del Servicio DHCP en sede Santiago .................................... 37 6.3.4.1 Figura N° 1 - Configuración DHCP ......................................................... 37 6.3.1 Figura N° 1 - Panel Administrativo Windows Server ........................................ 38 6.4 Configuración de Ubuntu (Wazuh) ........................................................................... 39 6.4.1 Instalación Servidor Wazuh en Ubuntu ........................................................... 39 6.4.1.1 Figura N°1 Comandos Instalación Wazuh. ............................................. 39 6.4.2 Instalación del Wazuh Agent en Windows Server 2019 .................................. 39 6.4.2.1 Figura N°1 Agente Wazuh en Windows Server 2019. ............................ 40 6.4.3 Configuración del Dashboard de Wazuh ......................................................... 40 6.4.3.1 Figura N°1 Wazuh Dashboard. ............................................................... 41 6.4.4.1 Figura N°1 Suscripción Reenvio de Eventos .......................................... 42 6.4.4.2 Figura N°2 Logs informativos. ................................................................ 43 6.5 Configuración de equipos clientes ........................................................................... 43 6.5.1 Áreas: Administrativas .......................................................................................... 43 6.5.2 Área: Soporte Técnico .......................................................................................... 44 6.5.3 Área: TI y Seguridad ............................................................................................. 44 **7. Pruebas y Validaciones................................................................................................. 45** 7.1 Pruebas de Conectividad ......................................................................................... 45 7.2 Pruebas de Control y acceso ................................................................................... 46 7.3 Pruebas de Monitoreo y trazabilidad ........................................................................ 46 7.4 Resultado y análisis ................................................................................................. 47 **8. Políticas de Seguridad .................................................................................................. 48** 8.1 Políticas de Autenticación ........................................................................................ 48 8.3 Política de Monitoreo y Auditoría ............................................................................. 49 8.4 Política de Actualizaciones ...................................................................................... 50 

3 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

8.5 Política de Respaldo ................................................................................................ 50 8.6 Política de Capacitación .......................................................................................... 51 **9. Gestión del cambio y análisis de riesgos .................................................................... 51** 9.1 Procedimiento de gestión del cambio ...................................................................... 51 9.2 Cronograma de implementación .............................................................................. 55 9.2.1  Tabla N°1: Cronograma de implementacion ............................................. 55 9.3 Matriz de riesgos y medidas de mitigación............................................................... 56 9.3.1  Tabla N°1: Matriz de riesgos y medidas de mitigación ............................. 56 **10. Plan de continuidad y mejora futura .......................................................................... 57** 10.1 Servicio complementario propuesto ....................................................................... 57 10.2 Posibles ampliaciones del sistema......................................................................... 57 10.3 Proyecciones de escalabilidad ............................................................................... 57 **11. Conclusiones ............................................................................................................... 57** 11.1 Resultados obtenidos....................................................................................... 58 11.2 Dificultades encontradas .................................................................................. 58 11.3 Lecciones aprendidas ...................................................................................... 59 **12. Bibliografía ................................................................................................................... 60** 

4 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **1. Introducción** 

## **1.1.Descripción General del Proyecto** 

Este informe tiene como objetivo presentar una propuesta integral de mejora para la infraestructura tecnológica de DataSecure SpA, una empresa dedicada a la administración de plataformas tecnológicas y servicios de respaldo de datos. La solución planteada se enfoca en tres áreas clave: la seguridad perimetral, la autenticación centralizada y el monitoreo de accesos. 

Con el fin de abordar los problemas de seguridad actuales, se implementarán tecnologías como Windows Server 2019 para la gestión de usuarios y políticas de acceso mediante Active Directory, pfSense como firewall para segmentar la red y proteger la comunicación entre las sedes, Wazuh para monitorear, auditar los accesos y eventos de seguridad. 

Esta propuesta busca garantizar un entorno seguro,escalable, y eficiente que responda a las necesidades operativas de la empresa, mitigando riesgos y asegurando la protección de la información crítica de la empresa. 

## **1.2. Propósito del Informe** 

El propósito de este documento es detallar el diseño, implementación y validación técnica de la infraestructura propuesta para DataSecure SpA. Esta solución responde directamente a las vulnerabilidades críticas detectadas en la organización, como la falta de autentificación centralizada, la ausencia de visibilidad y trazabilidad sobre los accesos a sistemas internos. 

Se pretende demostrar la capacidad de nuestro equipo para analizar dicho entorno y plantear una solución integral que implementa un servicio de directorio centralizado (Windows Server) y un sistema de gestión de eventos y monitoreo de seguridad (Wazuh), respondiendo a estándares de buenas prácticas en administración de sistemas. 

En este sentido, se integran el diseño lógico de la topología, un procedimiento formal de gestión del cambio, una matriz de riesgos y las políticas de seguridad aplicadas, junto con las validaciones prácticas que evidencian la funcionalidad del entorno implementado. 

5 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **1.3 Metodología de trabajo aplicada** 

El desarrollo del proyecto se realizó bajo un enfoque técnico-práctico, dividido en etapas que abarcan desde el análisis inicial hasta las pruebas finales. 

En la primera fase, se efectuó un levantamiento de requerimientos y un diagnóstico de los principales problemas de seguridad y conectividad de DataSecure SpA. Posteriormente, se diseñó la topología de red, considerando criterios de segmentación, escalabilidad y redundancia. 

Finalmente, se realizaron pruebas de funcionamiento, conectividad y trazabilidad, junto con la documentación detallada de configuraciones, cumpliendo los lineamientos establecidos. 

## **1.4 Definición de Roles.** 

Dentro del informe y la topología de red, cada miembro del equipo tiene asignado un rol específico para garantizar una distribución eficiente de tareas y un enfoque especializado en cada área. 

- Marco Canquil se encarga del control y monitoreo de la infraestructura, utilizando Ubuntu y Wazuh para la gestión de la seguridad y el análisis de eventos en los sistemas. 

- Esteban Galdames es responsable de la configuración y gestión de Active Directory y las políticas de seguridad, asegurando la autenticación centralizada y el control de acceso en toda la red. 

- Martin Gallardo se ocupa del diseño y la implementación de la topología de red y las subredes, asegurando la correcta segmentación del tráfico y la distribución eficiente de los recursos a través de VLANs. 

## **2. Contexto de la empresa** 

## **2.1. Antecedentes DataSecure SpA** 

DataSecure SpA, es una empresa chilena dedicada a la administración de plataformas tecnológicas y servicios de respaldo de datos orientados a pequeñas y medianas empresas. Su principal objetivo es ofrecer soluciones que aseguren la protección, disponibilidad y recuperación de la información crítica de sus clientes frente a fallas o incidentes. 

6 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **2.2. Estructura organizacional y operativa** 

La estructura organizacional de DataSecure SpA se compone de dos sedes principales. Centro de Operaciones (Santiago) y Sucursal Técnica (Viña del Mar) que funcionan de manera complementaria y coordinada a través de un enlace WAN seguro. Esta distribución permite mantener la continuidad del servicio, optimizar los recursos tecnológicos y asegurar la disponibilidad de la información en todo momento. 

## **Centro de Operaciones – Santiago:** 

Es la sede principal donde se concentran los servidores centrales, el área de TI y Seguridad, la Gerencia General y el Departamento de Administración y Finanzas. Desde esta ubicación se gestionan los servicios críticos, las políticas de seguridad, el respaldo de datos y la planificación estratégica de la empresa. 

## **Sucursal Técnica – Viña del Mar:** 

Cumple funciones operativas orientadas al soporte técnico, implementación en terreno y atención a clientes corporativos. Además, es responsable de ejecutar los mantenimientos preventivos, gestionar solicitudes de soporte remoto y coordinar con el área central las incidencias de infraestructura. 

La estructura organizativa se divide en los siguientes departamentos funcionales: 

|**Departamento**|**Función Principal**|**Cantidad de**<br>**empleados**|
|---|---|---|
|TI y Seguridad|Administración de servidores, gestión de<br>usuarios, control de accesos y monitoreo<br>de la infraestructura.|5|
|Soporte Tecnico|Atención de incidencias, instalación de<br>equipos y asistencia a clientes|8|
|Desarrollo e<br>Integración|Implementación de sistemas de respaldo,<br>automatización de procesos y pruebas de<br>nuevas soluciones|6|
|Administración y<br>Finanzas|Gestión contable, control de licencias,<br>recursos humanos y presupuesto|4|
|Gerencia General|Dirección estratégica, toma de decisiones y<br>relaciones comerciales.|Dirección estratégica, toma de decisiones y<br>3|



7 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**2.2.1.  Tabla N°1: Funciones por Área** 

8 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

Esta estructura permite mantener una línea jerárquica clara, con responsabilidades definidas por área, lo que facilita la implementación de políticas de seguridad, segmentación de red y gestión centralizada de usuarios. 

Cada sede cuenta con autonomía operativa, pero todas las decisiones técnicas y de seguridad se coordinan desde la Gerencia y el Departamento de TI y Seguridad, garantizando coherencia en las configuraciones y continuidad en los servicios críticos. 

## **2.3. Problemática Identificada** 

Tras una reunión entre la gerencia y el área de TI, se diagnosticaron una serie de vulnerabilidades críticas que afectan la postura de seguridad y la eficiencia operativa de DataSecure SpA. 

El personal técnico y de seguridad manifestó su preocupación, destacando los siguientes problemas principales: 

1. **Ausencia de autenticación centralizada** : El Jefe de Seguridad informó que cada servidor mantiene su propio sistema de usuario y contraseñas. Esto genera inconsistencias, aumenta el riesgo de accesos no autorizados y la sobrecarga de la gestión. 

2. **Falta de segmentación en la red:** El área  de soporte técnico manifestó que debido a la falta de segmentación, cualquier usuario con acceso a la red interna puede conectarse a servidores de respaldo o servicios sensibles, sin restricciones. 

3. **Escasa visibilidad y trazabilidad:** Se detectó una falta de visibilidad sobre los registros de ingreso de usuarios a los sistemas internos, lo que impide realizar auditorías efectivas o detectar anomalías de comportamiento. 

Estás deficiencias impactan directamente en la seguridad, integridad y disponibilidad de los sistemas. Esto compromete la confianza de los clientes en los servicios de respaldo y la continuidad operativa de la organización. 

9 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **2.4. Necesidades tecnológicas identificadas** 

Considerando el contexto y las problemáticas descritas, se determinaron las siguientes necesidades tecnológicas prioritarias para fortalecer la infraestructura: 

|**Necesidad Identificada**|**Solución**|
|---|---|
|Autenticación centralizada|Implementar un servidor Active Directory que<br>permite gestionar usuarios, grupos y políticas de<br>seguridad. Además incluye servicio DHCP y DNS.<br>Esto por medio de Windows Server 2019|
|Segmentación y control perimetral|Incorporación de un firewall Pfsensepara controlar el<br>tráfico entre las WANs,y la creación  de subredes<br>seguras (VLANs) y regular el tráfico entre áreas<br>internas y externas|
|Monitoreo y trazabilidad|Instalar una solución de auditoría y registro de<br>eventos mediante Wazuh, capaz de detectar<br>accesos, anomalías y alertas de seguridad en<br>tiempo real|
|Gestión formal de cambios y riesgos|Establecer procedimientos documentados que<br>definan responsabilidades y medidas de mitigación<br>de fallas|
|Escalabilidad|Diseñar una topología flexible que permita futuras<br>expansiones sin comprometer la estabilidad del<br>sistema|



## **2.4.1.  Tabla N°2: Necesidades Identificadas** 

## **3. Objetivos** 

## **3.1. Objetivo General** 

Diseñar e implementar una infraestructura tecnológica integral, segura y escalable para DataSecure SpA, que resuelva las vulnerabilidades críticas detectadas en materia de gestión de accesos y visibilidad de la red. Se centra en implementar mecanismos de autenticación centralizada para fortalecer la gestión de identidades y políticas de usuario, fortalecimiento de la seguridad perimetral mediante la segmentación de redes para regular la comunicación interna, y la incorporación de 

10 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

controles de registro y monitoreo para garantizar la trazabilidad completa de los accesos. 

11 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **3.2 Objetivos Específicos** 

1. Implementar un sistema de autenticación centralizada mediante Windows Server 2019 y Active Directory, que permita administrar usuarios grupos y políticas de acceso de forma unificada para ambas sedes de la empresa. 

2. Fortalecer la seguridad perimetral utilizando pfSense como firewall principal, estableciendo segmentación por VLANs, control de tráfico y políticas de acceso entre redes internas y externas. 

3. Incorporar una solución de monitoreo y auditoría de seguridad mediante Wazuh, con el propósito de registrar eventos, detectar accesos no autorizados y generar evidencias de actividad en la red. 

4. Establecer un plan de gestión del cambio y análisis de riesgos, documentando cada etapa de implementación, los responsables asignados, los posibles impactos y las medidas de mitigación correspondientes. 

5. Validar el correcto funcionamiento de la infraestructura propuesta mediante pruebas de conectividad, autenticación, segmentación y monitoreo, garantizando que la solución cumpla con los requerimientos técnicos y de seguridad definidos por la organización. 

## **4. Alcance y Limitaciones** 

## **4.1 Alcance técnico de la propuesta** 

La presente propuesta abarca el diseño, implementación y validación técnica de una infraestructura segura y escalable para DataSecure SpA, orientada a resolver las vulnerabilidades críticas de autenticación, control perimetral y monitoreo identificadas en la organización. 

Para cumplir con este objetivo, el alcance técnico incluye: 

**1. Diseño de la Topología de Red** 

**2. Autenticación Centralizada** 

**3. Seguridad Perimetral y Segmentación** 

**4. Monitoreo y Trazabilidad** 

**5. Validación y Documentación** 

12 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **4.2 Limitaciones del entorno de implementación** 

La propuesta representa una solución completa respecto a las necesidades de DataSecure SpA. El desarrollo se llevó a cabo en un entorno de laboratorio virtual, lo que implica ciertas limitaciones. 

- Escenario virtual simulado:  Las configuraciones se realizaron en plataformas como GNS3, VMware,  VirtualBox, por lo que no se incluyen factores físicos como latencias, disponibilidad de hardware ni conectividad ISP real. 

- Recursos de hardware limitados: El entorno se ejecutó en equipos personales, restringiendo el rendimiento y la posibilidad de implementar redundancia completa o replicación de servidores. 

A pesar de estar restricciones y las configuraciones; los resultados obtenidos reflejan de manera precisa los principios técnicos y de seguridad aplicables a un entorno real. 

## **5. Diseño de Arquitectura de Red** 

## **5.1 Equipamiento** 

La elección del equipamiento para la infraestructura de DataSecure SpA ha sido crítica para garantizar un entorno seguro y escalable. Los dispositivos seleccionados incluyen: 

- **Router Cisco C2691 e ISR 4331** : Estos dispositivos son clave para el enrutamiento inter-VLAN y el enlace entre las redes internas y la WAN, asegurando estabilidad y capacidad de gestión del tráfico entre sedes. 

- **Switch Cisco SG350-28** : Este switch proporciona soporte VLANs, lo cual es esencial para la segmentación de la red y la mejora de la seguridad. 

- **Servidor Dell PowerEdge T40** : Acomoda servicios y máquinas virtuales, como Active Directory, DNS, DHCP Y Wazuh, permitiendo una gestión centralizada de recursos. 

- **Windows Server 2019** : Para la gestión de usuarios y políticas de acceso mediante Active Directory. 

13 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

- **Ubuntu Server + Wazuh** : Utilizados para la monitorización de eventos y detección de intrusos. 

- **pfSense** : Actúa como firewall perimetral, gestionando el tráfico entre la red interna y la externa de la empresa. 

## **5.2 Topología de red** 

La topología de red de DataSecure SpA se ha diseñado para ser flexible, escalable y segura. La red conecta dos sedes principales a través de un enlace WAN seguro, utilizando tecnología VPN para cifrar el tráfico entre las redes. La segmentación de la red se logra mediante la implementación de VLANs que aislan areas críticos como los servidores y servicios sensibles, permitiendo un control más estricto sobre el acceso a los recursos. 

## **5.2.1.  Figura N°1: Topología de red** 

14 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **5.2.2.  Figura N°1: Centro de Operaciones - Santiago** 

## **Centro de Operaciones Santiago** : 

Es la sede principal de DataSecure SpA, donde se encuentran los servidores centrales, el área de TI y Seguridad, y las oficinas administrativas (incluyendo Gerencial General y Departamento de Administración y Finanzas). Aquí se gestionan los servicios críticos, las políticas de seguridad y el respaldo de datos. Además, se encuentran los equipos encargados de la planificación estratégica y de la supervisión de la infraestructura tecnológica. 

15 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**5.2.3.  Figura N°3: Sucursal Técnica - Viña del Mar** 

## **Sucursal Técnica - Viña del Mar** : 

Se encarga principalmente del soporte técnico, atención a clientes corporativos y la instalación de equipos en terreno. También es  responsable de la gestión de incidentes y mantenimiento preventivo, coordinando el soporte remoto y asegurando la conexión entre ambas sedes. Esta sede también ejecuta las funciones operativas relacionadas con la implementación de servicios y la gestión de incidencias tecnológicas. 

16 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **5.3 Redundancia y escalabilidad** 

La infraestructura de DataSecure SpA está diseñada para ser altamente redundante y escalable. La redundancia se implementa mediante el uso de dispositivos como el router Cisco ISR 4331, que permiten la interconexión entre sedes de manera segura y sin puntos únicos de falla. En cuanto a la escalabilidad, la topología de la red ha sido configurada para permitir la expansión futura sin comprometer la estabilidad. Las VLANs permiten añadir nuevas subredes según sea necesario, y el uso de soluciones virtualizadas en servidores Dell PowerEdge t40 facilita la incorporación de nuevos servicios sin necesidad de grandes cambios en la infraestructura física. 

Además, el uso de wazuh y pfSense complementa la estrategia de escalabilidad, ya que permiten gestionar y monitorear eficientemente el crecimiento de la infraestructura a medida que se añaden nuevos dispositivos y usuarios. 

## **5.4 Políticas de Seguridad** 

Para garantizar un entorno operativo confiable en DataSecure, es fundamental establecer un conjunto de políticas de seguridad y administración que rijan el comportamiento de la infraestructura tecnológica y de los usuarios. Estas políticas tienen como objetivo principal proteger la confidencialidad, integridad y disponibilidad de la información crítica de la organización, alineándose con las mejores prácticas que hemos visto. 

En las secciones siguientes de este informe, se detallarán las medidas específicas que se adoptarán para dar cumplimiento a los siguientes puntos: 

- **Gestión de Autenticación** 

- **Control de Acceso** 

- **Monitoreo y Auditoría** 

- **Actualizaciones** 

- **Respaldo** 

- **Capacitación** 

17 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **5.5 Seguridad Perimetral** 

La seguridad perimetral es fundamental para proteger la red de ataques externos y mantener la integridad de los sistemas internos. Para ello, se implementó un firewall pfSense, configurado para filtrar el tráfico entre las redes internas y externas, controlando el acceso según políticas definidas para cada segmento de la red. Además, se establece una VPN site-to-site para garantizar una conexión segura entre las sedes, protegiendo la transmisión de datos. La configuración también incluye políticas de acceso restrictivas para limitar el tráfico hacia servicios sensibles, asegurando que solo los usuarios y dispositivos autorizados puedan acceder a recursos críticos. La seguridad perimetral se complementa con una monitorización constante del tráfico de red, permitiendo detectar y bloquear posibles amenazas antes de que lleguen a la infraestructura interna. 

## **5.6 Monitoreo y Control** 

En el diseño de monitoreo y control, se utilizará Wazuh como la herramienta principal para la recolección, análisis y monitoreo de eventos de seguridad en tiempo real. Wazuh permitirá centralizar los logs de los sistemas y dispositivos críticos, detectar posibles amenazas, realizar auditorías de acceso y asegurar la trazabilidad de todas las actividades dentro de la infraestructura. Además, su integración con otras soluciones de seguridad como Active Directory garantizará una visibilidad completa y un control efectivo sobre los eventos de la red y los accesos a los recursos. 

18 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **5.7 Costos y justificación de equipos** 

|**Dispositivo**|**Funcion**|**Precio (CLP)**|**Enlace**|
|---|---|---|---|
|Cisco C2691|Router inter-VLAN|$76.937|Vinculo|
|Cisco ISR 4331<br>(K9)|Router WAN (enlace<br>entre firewalls)|$1.122.513|Vinculo|
|Cisco SG350-28|Switch con soporte<br>VLAN|$652.380|Vinculo|
|Dell PowerEdge<br>T40|Alojamiento de<br>servicios y VMs|$697.190|Vinculo|
|Windows Server<br>2019|Controlador de<br>dominio|$14.490|Vinculo|
|Windows 10 Pro|Estaciones clientes|$15.490|Vinculo|
|Ubuntu Server +<br>Wazuh|Monitoreo y<br>detección de<br>intrusos|Gratis|Vinculo|
|pfSense|Firewall perimetral|Gratis|Vinculo|



**5.7.1  Tabla N°3: Costos y justificación de equipos** 

La elección de los equipos se basó en criterios de compatibilidad, rendimiento, escalabilidad y soporte empresarial, asegurando que la infraestructura cumpla los estándares de una red corporativa moderna. 

Los routers Cisco C2691 e ISR 4331 fueron seleccionados por su estabilidad y capacidad de enrutamiento inter-VLAN y WAN, respectivamente, además de su soporte para protocolos dinámicos y VPN. 

El switch Cisco SG350-28 ofrece administración avanzada de VLANs y alta disponibilidad, garantizando segmentación eficiente entre departamentos. 

El servidor Dell PowerEdge T40 proporciona el entorno ideal para la virtualización de servicios como Active Directory, DNS, DHCP Y Wazuh, combinando rendimiento y bajo consumo energético. 

Las licencias de Windows Server 2019 y Windows 10 Pro aseguran una integración fluida en entornos de dominio, mientras que pfSense y Ubuntu Server + Wazuh complementan la arquitectura con soluciones open source de firewall y monitoreo, 

19 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

reforzando la seguridad perimetral y la trazabilidad de eventos sin incurrir en altos costos de licencia. 

20 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6. Configuración de dispositivos de Arquitectura de red** 

## **6.1 Configuración de Router y Switches** 

La configuración establece la versión del router, habilita timestamps para logs, y desactiva la encriptación de contraseñas. Define el nombre del router como SCLRTR001 y excluye ciertas IPs del pool DHCP. También desactiva la búsqueda automática de dominios y configura el dominio datasecure.cl. 

## **6.1.1  Figura N°1: Configuración de Router y Switches** 

21 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

Esta configuración asigna direcciones IP a las interfaces FastEthernet0/10, FastEthernet0/20, FastEthernet0/30, y FastEthernet0/40 para las VLANs 10, 20, 30, y 40, respectivamente, con 192.168.0.1, 192.168.0.33, 192.168.0.65, y 192.168.0.97. Se configura la interfaz FastEthernet0/99 como VLAN nativa sin IP. También se habilita ip helper-address 192.168.0.98 para direccionar las solicitudes DHCP y se establece un tiempo de espera TCP de 5 segundos. 

## **6.1.2  Figura N°2: Configuración de Interfaces FastEthernet** 

22 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

La configuración muestra dos interfaces Vlan1 y Vlan10 sin direcciones IP asignadas. Se establece una ruta predeterminada hacia 192.168.0.106 para redirigir todo el tráfico no especificado. Además, se deshabilita el servidor HTTP en el router con los comandos no ip http server y no ip http secure-server para evitar accesos no autorizados a través de la interfaz web. 

## **6.1.3  Figura N°3: Configuración de Vlans y Rutas** 

La configuración de la lista de control de acceso (ACL) Administración y Finanzas permite y bloquea tráfico específico para controlar el acceso entre redes. Se permite el tráfico ICMP (echo), UDP para bootps y bootpc, y UDP y TCP para la resolución de nombres de dominio (puerto 53) hacia el servidor 192.168.0.98. Además, se permite el tráfico TCP hacia puertos específicos (22 para SSH y 99 para otro servicio). Sin embargo, se bloquean ciertos puertos, como Telnet (puerto 23), y el acceso a direcciones específicas. Finalmente, se permite el tráfico hacia cualquier dirección dentro del rango 192.168.0.0/31. 

## **6.1.4  Figura N°4: Configuración de ACL para Administración y Finanzas** 

23 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

La configuración de la lista de control de acceso (ACL) Gerencia General permite y bloquea el tráfico en función de ciertas reglas. Se permite el tráfico UDP para bootps y bootpc, y también se permite ICMP (echo) hacia 192.168.0.65. Sin embargo, se bloquean conexiones TCP hacia 192.168.0.65 en los puertos 22 (SSH), 23 (Telnet) y 53 (DNS). Además, se permite el tráfico TCP hacia el puerto 53 en 192.168.0.99. También se bloquean conexiones ICMP hacia 192.168.0.99 y se permite tráfico a 192.168.0.64 en la red, mientras que otras direcciones específicas se bloquean. La última línea permite todo el tráfico IP dentro de la red 192.168.0.64/31. 

## **6.1.5 Figura N°5: Configuración de ACL para Gerencia General** 

La configuración de la lista de control de acceso (ACL) TI y Seguridad permite y bloquea tráfico específico para controlar el acceso a la red. Se permite el tráfico TCP hacia el puerto 22 (SSH) desde 192.168.0.32 a 192.168.0.33, así como ICMP (echo) hacia 192.168.0.33 y UDP para bootps y bootpc. También se permite el tráfico IP hacia el rango 192.168.0.96/29. Se bloquean conexiones IP desde 192.168.0.32 hacia 192.168.0.0/31 y 192.168.0.64/31, mientras que se permite todo el tráfico IP dentro de 192.168.0.32/31. Esto controla los accesos y asegura que solo el tráfico autorizado pase entre los dispositivos. 

## **6.1.6  Figura N°6: Configuración de ACL para TI y Seguridad** 

24 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

La configuración del switch SCL-SWC01 muestra cómo se asignan los puertos a diferentes VLANs. El puerto 0 está asignado a la VLAN 10, el puerto 1 a la VLAN 20, el puerto 2 a la VLAN 30, el puerto 3 a la VLAN 40, y los puertos 4 y 5 están configurados como acceso a la VLAN 1. Finalmente, el puerto 7 está configurado con dot1Q para VLAN 99, permitiendo el tráfico etiquetado para esta VLAN nativa. Esta configuración facilita la segmentación y el control del tráfico entre las diferentes áreas de la red. 

## **6.1.7  Figura N°7: Configuración de Switch Santiago** 

25 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

La configuración muestra cómo se asignan las direcciones IP y las VLANs a las interfaces del router en la sede Viña del Mar. La interfaz FastEthernet0/0 no tiene asignada una dirección IP, mientras que las subinterfaces FastEthernet0/10 y FastEthernet0/20 están configuradas para VLAN 10 y VLAN 20, con las direcciones IP 10.0.0.1/192 y 10.0.0.65/224, respectivamente. La subinterfaz FastEthernet0/99 está configurada como VLAN nativa sin una dirección IP asignada. Finalmente, FastEthernet0/1 tiene asignada la dirección IP 10.0.0.97/252 para la conexión a otro segmento de red. Estas configuraciones segmentan la red y asignan adecuadamente las direcciones IP a cada subred correspondiente. 

## **6.1.8  Figura N°8: Configuración de Sede Viña del Mar - VLANs** 

26 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

La configuración asigna la interfaz FastEthernet1/15 sin IP, configura Vlan1 sin dirección IP y establece una ruta predeterminada hacia 10.0.0.98. Además, desactiva los servicios HTTP para mejorar la seguridad. 

**6.1.9  Figura N°9: Configuración de VLAN 1 y Rutas** 

La configuración de la lista de control de acceso (ACL) Desarrollo e Integración permite y bloquea tráfico específico. Permite el tráfico ICMP (echo) y UDP para servicios como bootps, bootpc, y domain. Además, permite el acceso TCP a domain (puerto 53), pero bloquea el tráfico hacia puertos específicos como SSH (22), Telnet (23), y otras direcciones no deseadas. Finalmente, permite tráfico IP dentro del rango 10.0.0.64/31. 

**6.1.10  Figura N°10: Configuración de ACL para Desarrollo e Integración** 

27 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

La configuración permite el acceso remoto seguro a través de SSH en las líneas virtuales (vty 0 4) y desactiva el tiempo de espera en las líneas de consola y auxiliar. Se establece el nivel de privilegio 15 para acceso completo y se habilita login local para la autenticación. 

**6.1.11  Figura N°12: Configuración de Acceso remoto y Seguridad** 

28 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6.2 Configuración de Firewalls (Pfsense)** 

El túnel IPsec entre Santiago y Viña se configura a través de pfSense, y las reglas del firewall permiten el tráfico entre ambas ubicaciones de forma segura. Se establecen alias para las direcciones IP de cada red, y las puertas de enlace y rutas estáticas gestionan cómo se enruta el tráfico entre las dos ubicaciones. Las configuraciones de reglas en LAN y las políticas de firewall ayudan a asegurar que el tráfico permitido entre las dos redes sea controlado y no se permita acceso no deseado. 

## **1. Configuraciones Router Santiago:** 

**IPSEC:** Aquí se muestra una regla en el firewall de Santiago que permite el tráfico desde la red de Viña hacia la red de Santiago a través de IPsec. Esta regla permite que el tráfico IP (protocolo IPv4) sea aceptado sin especificar puertos ni destino específico, con la descripción "Tráfico de Viña a Santiago por VPN IPsec. 

## **6.2.1  Figura N°1: Regla IPSEC - SCL** 

29 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

**LAN** : Se crean las siguientes reglas. 

1. **Anti-Lockout Rule** : Previene el bloqueo de acceso a la LAN. 

2. **Default allow LAN to any** : Permite el tráfico desde la LAN SCL hacia Viña y desde SCL hacia cualquier destino, con a finalidad de dar acceso a Internet. s 

**6.2.2  Figura N°2: Reglas LAN -SCL** 

**ROUTING/Static routes** : Rutas estáticas configuradas en pfSense. Cada una de las rutas está asociada a una VLAN específica (VLAN10, VLAN20, VLAN30, VLAN40) y dirige el tráfico hacia una puerta de enlace (SCL_Router, 192.168.0.105). Estas rutas aseguran que el tráfico de cada red VLAN sea dirigido correctamente a través de la interfaz LAN, permitiendo la comunicación entre las diferentes subredes dentro de la red de la empresa. 

30 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **6.2.3  Figura N°3: ROUTING/Static routes-SCL** 

## **ROUTING/Gateways** : Interfaces Lan y Wan configuradas en pfSense. 

## **6.2.4  Figura N°4: ROUTING/Gateways -SCL** 

31 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

**IPSEC Estado:** :Estado de la conexión IPsec entre Santiago y Viña. El túnel está "Establecido", lo que significa que la comunicación entre los dos sitios está activa. Los detalles como los algoritmos de cifrado (AES_CBC), la autenticación (HMAC_SHA2_256_128), y las claves (MODP_2048) también están visibles. 

## **6.2.5  Figura N°5: IPSEC estado-SCL** 

## **2. Configuraciones Router Viña del Mar:** 

**IPSEC:** Aquí se muestra una regla en el firewall de Viña que permite el tráfico desde la red de Santiago hacia la red de Viña a través de IPsec. Esta regla permite que el tráfico IP (protocolo IPv4) sea aceptado sin especificar puertos ni destino específico, con la descripción "Tráfico de Santiago a Viña del Mar por VPN IPsec. 

32 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**6.2.6  Figura N°6: Regla IPSEC -VIÑA** 

**LAN** : Se crean las siguientes reglas. 

1. **Anti-Lockout Rule** : Previene el bloqueo de acceso a la LAN. 

2. **Default allow LAN to any** : Permite el tráfico desde la LAN Viña (Soporte TI) hacia SCL y desde Viña hacia cualquier destino, con a finalidad de dar acceso a Internet. 

**6.2.7  Figura N°7: Reglas LAN Viña.** 

33 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

**ROUTING/Static routes** : Rutas estáticas configuradas en pfSense. Cada una de las rutas está asociada a una VLAN específica (VLAN10, VLAN20) y dirige el tráfico hacia una puerta de enlace (SCL_Router, 10.0.0.98). Estas rutas aseguran que el tráfico de cada red VLAN sea dirigido correctamente a través de la interfaz LAN, permitiendo la comunicación entre las diferentes subredes dentro de la red de la empresa. 

## **6.2.8  Figura N°8: ROUTING/Static routes-Viña.** 

## **ROUTING/Gateways** : Interfaces Lan y Wan configuradas en pfSense. 

## **6.2.9  Figura N°9 ROUTING/Gateways Viña.** 

34 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

**IPSEC Estado:** :Estado de la conexión IPsec entre Viña y Santiago. El túnel está "Establecido", lo que significa que la comunicación entre los dos sitios está activa. Los detalles como los algoritmos de cifrado (AES_CBC), la autenticación (HMAC_SHA2_256_128), y las claves (MODP_2048) también están visibles. 

## **6.2.10  Figura N°10: IPSEC estado-VIÑA.** 

35 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **6.3 Configuración de Windows Server 2019** 

La implementación de Windows Server 2019 constituye el núcleo de la infraestructura de DataSecure, habiéndo configurado este equipo para operar como el controlador de dominio principal de la organización. En este servidor se ha desplegado el rol de Active Directory Domain Services para la estructuración del dominio corporativo, integrando además los servicios de infraestructura de red esenciales. En concreto, el equipo funciona como servidor DNS y como servidor DHCP, estando este último servicio habilitado exclusivamente para el direccionamiento de la sede Santiago. De igual manera, la configuración abarca la creación y despliegue de objetos de directiva de grupo (GPO) aplicados sobre la estructura del dominio. 

## **6.3.1 Preparación del Sistema** 

Como paso inicial para la implementación del controlador de dominio, se procedió con la configuración de la configuración base del servidor. Tal como se evidencia, se estableció el dominio raíz datasecure.cl sobre el Windows Server. 

A nivel de conectividad, se asignó una configuración de red estática correspondiente a la VLAN 40 (Servidores), utilizando la dirección IP 192.168.0.98 con máscara de subred /29. Asimismo, se definió la dirección de loopback 127.0.0.1 como servidor DNS preferido, requisito indispensable para la promoción del equipo como servidor de identidad. 

**6.3.1.1 Figura N° 1 - Configuración de red Windows Server** 

36 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6.3.1.2 Figura N° 2 - Configuración general Windows Server** 

## **6.3.2 Estructura de Unidades Organizativas (UOs)** 

Para garantizar una gestión granular y escalable de los objetos del dominio, se implementó una estructura jerárquica de unidades organizativas que refleja la vista operativa y geográfica que tenemos de DataSecure. Un aspecto de este diseño es la estandarización interna aplicada a cada departamento, donde se han creado subcontenedores para "usuarios", "equipos" y "grupos de seguridad". Esta segmentación no sólo optimiza el orden administrativo, sino que resulta fundamental para la aplicación precisa de las directivas de grupo, permitiendo diferenciar las políticas de seguridad aplicadas a las cuentas de usuario de aquellas destinadas a los equipos, así como facilitar la delegación de permisos. 

## **6.3.2.1 Figura N° 1 - Unidades Organizativas** 

37 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6.3.3 Implementación de Directivas de Grupo** 

Para configurar las políticas de seguridad definidas y garantizar un control granular sobre las unidades organizativas, se procedió al despliegue de directiva de grupos (GPO). Estas directivas se estructuraron en niveles jerárquicos para diferenciar entre las directivas globales y las restricciones departamentales específicas. 

**Directiva General (GPO_DATASECURE):** Vinculada a la raíz de la unidad organizativa principal, esta GPO establece la base de seguridad obligatoria para todos los usuarios y equipos de la organización: 

1. **Políticas de Contraseña:** Se impuso el requisito de complejidad y una longitud mínima de 8 caracteres para fortalecer las credenciales de acceso. 

2. **Bloqueo de Cuenta:** Se configuró un umbral de seguridad que bloquea la cuenta tras 3 intentos de inicio de sesión fallidos por un periodo de 30 minutos, medida orientada a mitigar ataques de fuerza bruta. 

3. **Auditoría Avanzada:** Se habilitaron las directivas de auditoría para registrar eventos de "Inicio de sesión" y "Acceso a objetos", generando los logs necesarios para la trazabilidad en el sistema de monitoreo. 

## **6.3.3.1 Figura N° 1 - GPO General** 

38 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**Directiva Departamental Administración y Finanzas (GPO_Adm_Fin):** Esta política aplica controles de seguridad específicos para usuarios con perfil administrativo/financiero: 

- **Restricción de Sistema:** Se habilitó la directiva "Impedir el acceso al símbolo del sistema", limitando la capacidad de los usuarios para ejecutar comandos de sistema o scripts no autorizados. 

## **6.3.3.2 Figura N° 2 - GPO Administración y Finanzas** 

_**Para áreas administrativas como Desarrollo e Integración, Administración y Finanzas, y Gerencia General, se utilizó la misma estructura de GPO , ya que en términos de accesos y demás funciones, cumplen roles similares. Esta unificación permite una gestión más eficiente y consistente de los permisos y configuraciones, asegurando que las políticas sean aplicadas de manera uniforme en todas las áreas, sin comprometer la seguridad ni la eficiencia operativa.**_ 

**Directiva Departamental TI y Seguridad (GPO_TI_Seguridad):** Orientada a proteger los privilegios administrativos y el acceso a la infraestructura crítica: 

- **Asignación de Derechos de Usuario:** Se modificó la directiva de "Permitir el inicio de sesión local", restringiendo este permiso exclusivamente a los miembros del grupo _TI_Seguridad_ y a los _Administradores del Dominio_ . Esto asegura que ningún usuario estándar pueda iniciar sesión localmente en los equipos críticos. 

39 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

**6.3.3.3 Figura N° 3 - GPO TI y Seguridad** 

## **6.3.4 Implementación del Servicio DHCP en sede Santiago** 

Para garantizar una gestión centralizada del direccionamiento de red en la sede principal, se habilitó el rol de servidor DHCP en Windows Server. La configuración del servicio se alineó con la topología de red diseñada, estableciendo una correspondencia directa entre los segmentos lógicos (VLANs) y los ámbitos de distribución de direcciones. 

Como se evidencia en la captura de la consola de administración, se crearon tres ámbitos  IPv4 activos, cada uno destinado a un departamento específico: 

- **Ámbito [192.168.0.0]:** Configurado para la VLAN 10, atendiendo al departamento de Administración y Finanzas. 

- **Ámbito [192.168.0.32]:** Asignado a la VLAN 20, correspondiente al área de TI y Seguridad. 

- **Ámbito [192.168.0.64]:** Destinado a la VLAN 30, para la Gerencia General. 

**6.3.4.1 Figura N° 1 - Configuración DHCP** 

40 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

Finalmente, el panel del administrador del servidor ofrece una vista unificada del estado operativo de la infraestructura. En la captura se aprecia que todos los roles implementados (Active Directory, DHCP y DNS) se encuentran activos y operando correctamente bajo las configuraciones establecidas. 

## **6.3.1 Figura N° 1 - Panel Administrativo Windows Server** 

41 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6.4 Configuración de Ubuntu (Wazuh)** 

## **6.4.1 Instalación Servidor Wazuh en Ubuntu** 

El servidor de Wazuh se instala en un sistema Ubuntu Server utilizando el asistente de instalación oficial, el cual simplifica la configuración de un entorno de monitoreo centralizado. El proceso de instalación comienza con la descarga del script de instalación desde el repositorio oficial de Wazuh. Una vez descargado el script, se ejecuta en el servidor con los siguientes comandos: 

**6.4.1.1 Figura N°1 Comandos Instalación Wazuh.** 

## **6.4.2 Instalación del Wazuh Agent en Windows Server 2019** 

En cuanto al Windows Server 2019, la instalación del agente de Wazuh es un proceso esencial para permitir la recolección de datos de seguridad y eventos desde este sistema operativo. El agente se instala a través del instalador de Wazuh diseñado para Windows, el cual se configura con la dirección IP del servidor Wazuh y otros parámetros relevantes. 

42 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

Una vez que el agente está instalado, se realiza la configuración de su archivo principal, ossec.conf, donde se especifica la dirección IP del servidor Wazuh (en este caso, 192.168.0.99) y el puerto de comunicación (generalmente el puerto 1514). Además, en el archivo se definen configuraciones como el tiempo de reconexión. La configuración típica del archivo ossec.conf es la siguiente: 

**==> picture [4 x 5] intentionally omitted <==**

**----- Start of picture text -----**<br>
a<br>**----- End of picture text -----**<br>


**6.4.2.1 Figura N°1 Agente Wazuh en Windows Server 2019.** 

## **6.4.3 Configuración del Dashboard de Wazuh** 

El dashboard de Wazuh proporciona una visualización integral de la actividad de seguridad a través de alertas generadas por los agentes en los diferentes sistemas. A través del Wazuh Dashboard, se pueden monitorear los eventos de seguridad, gestionar los agentes, y analizar las alertas de severidad. 

43 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**6.4.3.1 Figura N°1 Wazuh Dashboard.** 

En cuanto a las alertas generadas en las últimas 24 horas, el dashboard muestra que no se han generado alertas de alta o crítica severidad, pero sí hay alertas de baja severidad (3 alertas de nivel 0 a 6). Estas alertas de baja severidad pueden corresponder a eventos menos críticos que no requieren una intervención inmediata, pero que aún deben ser monitoreados para garantizar la seguridad general del sistema. 

## **6.4.4. Configuración del Visor de Eventos y Event Forwarding (recolección de eventos).** 

La siguiente imagen muestra la configuración del Visor de Eventos en Windows Server, donde se puede observar que hay una suscripción llamada recopilación. Esta suscripción está configurada para recopilar los eventos de otros sistemas y reenviarlos al servidor central. 

44 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**==> picture [409 x 10] intentionally omitted <==**

**----- Start of picture text -----**<br>
fc|<br>**----- End of picture text -----**<br>


## **6.4.4.1 Figura N°1 Suscripción Reenvio de Eventos** 

**Tipo de suscripción** : Se encuentra configurada como "Iniciada por el recopilador", lo que significa que el servidor de Wazuh (o el servidor de eventos central) iniciará la recolección de eventos desde los equipos. 

**Cuenta de usuario** : Se especifica una cuenta de usuario con acceso a los registros de eventos de origen, en este caso, DATASECURE\Administrador, para poder acceder y recolectar los registros de eventos desde los equipos clientes windows 10 pro. 

En la segunda imagen, se observa el Visor de Eventos donde se han registrado diversos eventos provenientes de Windows Error Reporting. Este es un ejemplo de los eventos que el servidor Wazuh recolectará a través de Event Forwarding. 

Eventos: Se visualizan eventos informativos generados por el servicio Windows Error Reporting. 

Para asegurar que Wazuh pueda centralizar los logs de estos eventos, es necesario que el sistema de Windows Server esté configurado para reenviar estos eventos de manera efectiva al servidor central de Wazuh, como se está haciendo en la suscripción recopilación. 

45 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

**6.4.4.2 Figura N°2 Logs informativos.** 

## **6.5 Configuración de equipos clientes** 

## **6.5.1 Áreas: Administrativas** 

El área administrativa de la sede de Santiago se centra en la gestión y administración de los servicios tecnológicos críticos, con especial énfasis en el acceso y control de la red. En este entorno, los dispositivos y usuarios están organizados en diferentes VLANs para asegurar la segmentación del tráfico y la correcta distribución de los recursos. El área de Administración y Finanzas se encuentra en la VLAN 10, con equipos conectados a través del switch SCL-SW01 y accesos controlados por IP 192.168.0.1/27. A través de esta infraestructura, se gestionan las políticas de acceso, permitiendo que solo usuarios autorizados puedan acceder a los sistemas críticos y asegurando que las comunicaciones sean seguras. 

Además, se realiza un monitoreo constante de los equipos mediante herramientas de gestión de red, como PuTTY y Wazuh, permitiendo la supervisión de dispositivos de la red y el estado de los equipos administrativos, además de validar las conexiones y accesos. Esta estrategia está orientada a mantener un control eficiente de la infraestructura tecnológica, favoreciendo una cooperación segura y fluida de los servicios administrativos de la empresa. Las políticas de acceso también están alineadas con los protocolos de seguridad definidos en la sede, permitiendo una gestión y control centralizado. 

46 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6.5.2 Área: Soporte Técnico** 

El área de Soporte Tecnico en la sede de Viña del Mar tiene como responsabilidad principal la gestión remota de los sistemas de la infraestructura tecnológica de la empresa. Utilizando herramientas como Remote Desktop Protocol (RDP), el equipo de soporte se conecta de manera remota a los servidores y estaciones de trabajo ubicadas en las diferentes sedes para resolver problemas, realizar mantenimientos y configurar dispositivos según sea necesario. Este trabajo remoto permite un soporte rápido y efectivo sin necesidad de intervención física, garantizando que los sistemas operativos y las aplicaciones se mantengan funcionando correctamente, y que los usuarios reciban asistencia oportuna para cualquier incidencia técnica. 

## **6.5.3 Área: TI y Seguridad** 

El área de TI y Seguridad es la encargada de administrar y supervisar los accesos remotos hacia los distintos servidores y dispositivos críticos de la infraestructura. Para ello utiliza PuTTY como herramienta de conexión segura mediante SSH hacia el servidor Ubuntu donde se encuentra instalado Wazuh, además de gestionar el acceso a las interfaces web de administración del firewall y de Wazuh a través de HTTPS, lo que permite revisar su funcionamiento, políticas aplicadas y alertas de seguridad en tiempo real. 

Asimismo, esta área se ocupa del monitoreo operativo de los servidores Windows mediante Remote Desktop (RDP), desde donde se validan servicios, logs y el estado de los agentes instalados. 

**6.4.4.2 Figura N°3 PC TI y seguridad.** 

47 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **7. Pruebas y Validaciones** 

## **7.1 Pruebas de Conectividad** 

|**ID**|**Prueba**|**Descripción breve**|**Herramienta**<br>**utilizada**|**Resultado**<br>**esperado**|
|---|---|---|---|---|
|C1|Conectividad<br>entre sedes<br>(Santiago ↔<br>Viña)|Validar que el túnel<br>WAN/VPN permita<br>comunicación<br>operacional|ping,<br>traceroute<br>desde routers<br>Cisco|Se recibe<br>respuesta estable<br>(latencia dentro<br>del rango)|
|C2|Acceso SSH<br>al servidor<br>Wazuh|Confirmar que solo TI<br>y Seguridad puede<br>conectarse al Ubuntu<br>Server|PuTTY (SSH)|Acceso exitoso<br>solo desde VLAN<br>20; denegado<br>desde VLAN 10 y<br>30|
|C3|Acceso<br>HTTPS al<br>firewall<br>pfSense|Validar que la interfaz<br>administrativa del<br>firewall sea accesible<br>solo para TI|Navegador +<br>HTTPS|Acceso permitido<br>solo desde TI;<br>bloqueado para<br>Finanzas y<br>Gerencia|
|C4|Acceso<br>HTTPS al<br>dashboard<br>Wazuh|Validar visibilidad del<br>dashboard<br>únicamente desde<br>administradores|Navegador +<br>HTTPS|Acceso exitoso<br>para TI; acceso<br>denegado desde<br>otras VLAN|
|C5|Prueba de<br>VLAN y<br>routing|Verificar que cada<br>VLAN tenga<br>conectividad a su<br>gateway|ping desde<br>equipos de<br>cada área|Cada estación<br>puede hacer ping<br>solo a su gateway<br>y no hacia otras<br>VLAN|



48 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **7.2 Pruebas de Control y acceso** 

|**ID**|**Prueba**|**Descripción breve**|**Herramienta**<br>**utilizada**|**Resultado esperado**|
|---|---|---|---|---|
|A1|Restricción de<br>acceso entre<br>áreas|Validar que Finanzas no<br>pueda acceder a Servidores o<br>TI|ACLs en routers<br>Cisco|Tráfico bloqueado (ICMP,<br>RDP, SMB)|
|A2|Inicio de<br>sesión con AD|Confirmar que solo usuarios<br>del dominio puedan<br>autenticarse|Login Windows +<br>AD DS|Usuario válido → acceso<br>OK; usuario externo →<br>rechazo|
|A3|Restricción de<br>RDP a<br>servidores|Validar que solo TI/Security<br>pueda abrir sesión remota|Remote Desktop|Conexión permitida solo<br>para grupo TI_Seguridad|
|A4|Aplicación de<br>GPO|Confirmar que políticas de<br>complejidad, bloqueo y<br>restricciones se apliquen|GPMC + equipos<br>clientes|Políticas activas en clientes<br>según OU correspondiente|
|A5|Intentos<br>fallidos de<br>acceso|Probar bloqueo tras 3 intentos<br>fallidos|Inicio de sesión<br>Windows|La cuenta se bloquea<br>durante el periodo definido|



## **7.3 Pruebas de Monitoreo y trazabilidad** 

|**ID**|**Prueba**|**Descripción breve**|**Herramienta**<br>**utilizada**|**Resultado esperado**|
|---|---|---|---|---|
|M1|Envío de logs desde<br>Windows Server a<br>Wazuh|Validar que el agente<br>Wazuh envía registros<br>correctamente|Wazuh Agent +<br>Dashboard|Logs visibles en “Security<br>Events”|
|M2|Event Forwarding<br>desde clientes a<br>WS2019|Confirmar que WS2019<br>recopila eventos de<br>clientes|Event Viewer<br>(Suscripciones)|Eventos reenviados<br>aparecen en "Eventos<br>Reenviados"|
|M3|Alertas por intentos<br>fallidos|Validar que Wazuh<br>detecta accesos no<br>autorizados|Dashboard Wazuh|Alertas de severidad<br>baja/media según reglas|



49 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

|M4|Inventario y<br>vulnerabilidades|Verificar que Wazuh<br>liste software y CVEs|Wazuh Dashboard<br>(Vulnerability<br>Detector)|Lista de componentes +<br>vulnerabilidades del<br>sistema|
|---|---|---|---|---|
|M5|Trazabilidad de<br>accesos remotos|Validar registros de<br>RDP, SSH y<br>administración|Wazuh + Event<br>Viewer|Entradas registradas y<br>auditadas correctamente|



## **7.4 Resultado y análisis** 

|**Criterio**|**Resultado obtenido**|**Análisis**|
|---|---|---|
|Segmentación y<br>ACL|Funcionó correctamente|Se impidió movimiento lateral y acceso<br>entre áreas, cumpliendo la necesidad del<br>caso.|
|Autenticación<br>centralizada|Funcionamiento validado|AD resolvió el problema de cuentas<br>independientes descrito en la consigna.|
|Monitoreo y<br>auditoría|Operación estable|Wazuh permitió obtener trazabilidad<br>completa, resolviendo la falta de<br>visibilidad inicial.|
|Seguridad<br>perimetral|Correctamente<br>implementada|pfSense filtró tráfico entre VLANs y<br>controló accesos remotos.|
|Accesos remotos<br>autorizados|Correcto|Solo TI accedió al firewall, Wazuh y<br>servidores. Soporte Técnico fue<br>bloqueado (requisito del caso).|



Todas las pruebas descritas en esta sección fueron ejecutadas utilizando exclusivamente las herramientas, servicios y configuraciones previamente documentadas en el informe. Estas incluyen el uso de PuTTY para accesos SSH, Remote Desktop para validación de sesiones remotas, las ACL configuradas en los routers Cisco, el firewall pfSense, las políticas de Active Directory implementadas en Windows Server 2019, el dashboard de Wazuh y el sistema de reenvío de eventos configurado mediante Event Viewer. 

## _**Cada prueba se basa directamente en la infraestructura construida por el equipo y en la configuración detallada en las secciones anteriores.**_ 

50 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

51 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **8. Políticas de Seguridad** 

Para garantizar la integridad, confidencialidad y disponibilidad de la infraestructura implementada en DataSecure SpA, se ha establecido un marco normativo basado en las mejores prácticas de administración de sistemas. Estas políticas se reflejan directamente en las configuraciones técnicas aplicadas en los controladores de dominio, firewalls y sistemas de monitoreo. 

## **8.1 Políticas de Autenticación** 

El objetivo fundamental es definir quiénes tienen acceso a los sistemas y recursos de la infraestructura. Dado que hemos centralizado la “identidad” en el servidor Windows Server 2019, es importante proteger estas credenciales contra ataques de fuerza bruta o compromiso de identidad. 

## **Directrices Implementadas:** 

- ❖ **Complejidad de contraseñas:** Se establece un requisito de “creación de contraseñas seguras”, exigiendo una longitud mínima de 12 caracteres y el uso combinado de mayúsculas, minúsculas, números y caracteres especiales. 

   - ➢ I **mplementación:** Configurado mediante una GPO (GPO_DATASECURE) en Active Directory 

- ❖ **Prohibición de cuentas compartidas:** Se prohíbe estrictamente el uso de contraseñas compartidas entre usuarios. Cada empleado debe autenticarse con su cuenta nominativa única en el dominio. 

52 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **8.2 Política de Control de Acceso** 

Esta política busca limitar los privilegios de acceso según los roles y responsabilidades de los usuarios. En nuestra topología, esto es crítico para evitar el “movimiento lateral”. Por ejemplo,un usuario de finanzas no debe tener visibilidad de red sobre los servidores críticos o sobre Gerencia. 

## **Directrices Implementadas:** 

- ❖ **Segmentación de red (VLANs):** El acceso a la red está restringido física y lógicamente mediante VLANs. 

   - ➢ **Implementación:** Se aplicaron ACLs en cada Router de cada sede que deniegan por defecto el tráfico entre VLANs, permitiendo únicamente el tráfico estrictamente necesario. 

- ❖ **Restricción de Inicio de Sesión:** Solo el personal autorizado del área de TI y Seguridad tiene permiso para iniciar sesión vía acceso remoto en los servidores críticos ubicados en la VLAN de servidores. 

## **8.3 Política de Monitoreo y Auditoría** 

No basta con proteger, es necesario implementar herramientas y procesos de monitoreo para detectar “actividades sospechosas”. La falta de visibilidad es una de las problemáticas de DataSecure. 

## **Directrices Implementadas:** 

- ❖ **Registro de Eventos Críticos:** Es obligatorio registrar y auditar eventos de seguridad relevantes, como intentos de inicio de sesión fallidos. 

   - ➢ Implementación: Configurado mediante una GPO (GPO_DATASECURE) que fuerza a Windows Server a generar logs de seguridad. Esto con el fin de que el agente Wazuh pueda registrarlos. 

- ❖ **Centralización de Logs:** Los logs no deben permanecer aislados en cada máquina. Se utiliza Wazuh como sistema centralizado de recolección y análisis de logs en tiempo real. 

53 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **8.4 Política de Actualizaciones** 

Para mantener la superficie de ataque al mínimo, es importante establecer un proceso para aplicar de manera oportuna y regular las actualizaciones de software y parches de seguridad. 

## **Directrices Implementadas:** 

- ❖ **Inventario de Software:** El sistema Wazuh mantiene un inventario actualizado de los componentes de la infraestructura, permitiendo identificar qué versiones de software están instaladas en los servidores y estaciones de trabajo. 

- ❖ **Detección de Vulnerabilidades:** Se utiliza el módulo de Vulnerability Detector de Wazuh para escanear automáticamente los sistemas operativos y compararlos con las bases de datos de CVEs conocidas, alertando al equipo de TI y Seguridad sobre parches faltantes. 

## **8.5 Política de Respaldo** 

Dado el tipo del negocio de DataSecure, es vital establecer un plan de recuperación ante desastres que garantice la “supervivencia” de los datos críticos. 

## **Directrices Implementadas:** 

- ❖ **Respaldos Regulares:** Se deben realizar respaldos regulares de los datos críticos, específicamente: 

   - ➢ El estado del sistema del Active Directory para recuperar usuarios y grupos ante una corrupción de la base de datos. 

   - ➢ Los logs y configuraciones del servidor Wazuh. 

- ❖ **Verificación de Integridad:** El equipo de TI debe verificar regularmente la integridad y validez de los respaldos mediante pruebas de restauración, asegurando que los datos sean recuperables cuando se necesiten. 

54 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **8.6 Política de Capacitación** 

La implementación de nuevas tecnologías de seguridad resulta ineficaz si los usuarios no comprenden su uso correcto ni los riesgos asociados. Esta política responde a la capacitación, buscando reducir la brecha de conocimiento y mitigar riesgos derivados de errores humanos. 

## **Directrices Implementadas:** 

- ❖ **Inducción sobre Gestión de Identidades:** Todo el personal de DataSecure SpA (Santiago y Viña del Mar) debe recibir capacitación sobre la nueva política de contraseñas del dominio. Se les instruirá sobre la creación de claves robustas y la prohibición de compartirlas, alineándose con los controles técnicos impuestos por el Controlador de Dominio. 

- ❖ **Interpretación de Alertas:** El departamento de TI y Seguridad deberá capacitarse en el uso del dashboard de Wazuh. Dado que este sistema centraliza la auditoría, el equipo debe ser capaz de distinguir entre eventos rutinarios y alertas críticas para responder eficazmente ante incidentes. 

- ❖ **Alertas Continuas:** Se realizarán alertas periódicas para informar sobre amenazas (como Phishing o Ransomware), asegurando que todos los departamentos comprendan su rol en la protección de los activos de información de la empresa. 

## **9. Gestión del cambio y análisis de riesgos** 

## **9.1 Procedimiento de gestión del cambio** 

La gestión del cambio es un proceso estructurado y formalizado que tiene como objetivo asegurar que todas las modificaciones a los sistemas, procesos y recursos dentro de una organización se realicen de manera eficiente, efectiva y sin generar interrupciones en los servicios. A continuación, se detalla un enfoque integral para una gestión del cambio de excelencia, que garantiza el éxito en la implementación de soluciones tecnológicas como las que propone este proyecto para DataSecure SpA. 

## **1. Planificación del Cambio** 

La planificación del cambio es la primera fase crítica en cualquier proceso de cambio exitoso. En esta etapa, se definen los objetivos, se identifican los recursos necesarios y se establece un cronograma claro para la ejecución de cada paso. Es vital que se alineen las expectativas con los objetivos organizacionales y que se involucren a todas las partes interesadas desde el principio. 

55 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **Elementos clave de la planificación del cambio:** 

- **Análisis de Impacto:** Evaluar los efectos del cambio en las operaciones, los empleados y los sistemas. Este análisis ayudará a identificar posibles riesgos, como la interrupción de servicios o la resistencia del personal. 

- **Definición de Roles:** Establecer quien será responsable de cada parte del proceso. Esto incluye los responsables de la implementación, la comunicación, el monitoreo y la gestión de las incidencias. 

- **Cronograma Detallado:** Desarrollar un cronograma con fechas claras para la implementación de cada fase del cambio, asegurando que todos los plazos sean realistas y alcanzables. 

## **2. Comunicación del Cambio** 

La comunicación eficaz es un pilar fundamental en la gestión del cambio. Mantener a todas las partes interesadas informadas sobre el proceso de cambio ayuda a reducir la incertidumbre y mejora la aceptación del mismo. 

## **Elementos clave de la comunicación del cambio:** 

- **Transparencia:** Explicar claramente los motivos del cambio, los beneficios esperados y cómo afectará a la organización. 

- **Canales de Comunicación:** Establecer múltiples canales de comunicación (reuniones, correos electrónicos, boletines, etc.) para garantizar que todos los niveles de la organización reciban la misma información. 

- **Frecuencia:** La información debe ser actualizada regularmente para mantener el compromiso y la participación de todos los empleados. 

## **3. Evaluación y Preparacion del Personal** 

La preparación del personal es esencial para asegurar que todos los miembros de la organización estén listos para adaptarse a las nuevas herramientas, procesos y roles. La resistencia al cambio es uno de los principales obstáculos, por lo que se debe realizar un trabajo previo de sensibilización. 

## **Elementos clave de la preparación del personal:** 

- **Capacitacion y Formacion:** Proporcionar entrenamientos específicos para los empleados, enfocados en las nuevas tecnologías y en cómo estas impactan sus tareas diarias. 

- **Sesiones de Preguntas y Respuestas:** Ofrecer espacios donde los empleados puedan expresar sus dudas y obtener respuestas claras. 

- **Desarrollo de Habilidades:** Además de la capacitación técnica, se debe fomentar el desarrollo de habilidades blandas, como la resiliencia 

56 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

y la gestión del cambio, para preparar mejor al equipo frente a futuros cambios. 

## **4. Implementación del Cambio** 

La fase de implementación es donde se pone en práctica lo planificado. En esta fase se realizan las configuraciones necesarias en los sistemas, se aplican las nuevas políticas y procedimientos, y se ponen en marcha los nuevos dispositivos y herramientas. 

## **Elementos clave de la implementación:** 

- **Pruebas Piloto:** Antes de una implementación a gran escala, se debe realizar una prueba piloto para asegurar que los sistemas y herramientas funcionen correctamente. Esto permite identificar posibles problemas de manera temprana. 

- **Implementación Gradual:** En lugar de hacer un cambio abrupto, una implementación gradual minimiza el riesgo de interrupciones y permite ajustes en tiempo real. Esto es especialmente útil en entornos complejos. 

- **Soporte en Vivo:** Durante y después de la implementación, es necesario contar con un equipo de soporte disponible para atender cualquier incidencia o pregunta que surja, asegurando que la transición se realice sin problemas. 

## **5. Monitoreo y Evaluación del Cambio** 

Una vez implementado el cambio, el proceso no termina. Es crucial monitorear cómo están funcionando los nuevos sistemas y procesos, para evaluar si se están alcanzando los objetivos establecidos. 

## **Elementos clave del monitoreo y evaluación:** 

- **Seguimiento Continuo:** Realizar un seguimiento detallado de los sistemas, analizando métricas de rendimiento, accesibilidad y seguridad. Se pueden utilizar herramientas como Wazuh para monitorear eventos y actividades relacionadas con la seguridad de la infraestructura. 

- **Evaluacion de la Eficiencia:** Medir si los cambios están mejorando la eficiencia operativa y si los usuarios están satisfechos con las nuevas herramientas y procesos. 

- **Revisión Post-Implementación:** Después de la implementación, se deben realizar reuniones de revisión para evaluar el éxito del cambio, identificar lecciones aprendidas y determinar posibles mejoras. 

57 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **6. Gestión de Riesgos** 

Es crucial que durante todo el proceso se lleve un control de riesgos para identificar y mitigar posibles obstáculos. La matriz de riesgos es una herramienta útil para gestionar los riesgos asociados al cambio. 

## **Elementos clave de la gestión de riesgos:** 

- **Identificación de Riesgos:** Los riesgos asociados con la implementación del cambio pueden incluir resistencia al cambio, fallos en la tecnología, o problemas en la comunicación interna. 

- **Evaluación de Impacto y Probabilidad:** Cada riesgo debe ser evaluado según su impacto en el negocio y la probabilidad de que ocurra. Esto permite priorizar los riesgos más críticos. 

- **Planes de Contingencia:** Establecer acciones preventivas y correctivas para cada riesgo identificado, de modo que si un problema ocurre, se puede manejar rápidamente sin afectar gravemente la operación. 

## **7. Cierre del Cambio y Retroalimentación** 

El proceso de gestión del cambio culmina con la evaluación final y el cierre formal del cambio. La retroalimentación de los involucrados es crucial para aprender y mejorar futuros procesos de cambio. 

## **Elementos clave del cierre y retroalimentación:** 

- **Cierre Formal:** Una vez que el cambio se ha implementado con éxito, debe cerrarse formalmente con una reunión de cierre, donde se revisen los objetivos alcanzados y las tareas completadas. 

- **Lecciones Aprendidas:** Recoger retroalimentación de todos los involucrados y documentar las lecciones aprendidas es vital para futuros procesos de cambio, para evitar cometer los mismos errores y mejorar la eficiencia. 

- **Celebración de Éxitos:** Reconocer el esfuerzo de los equipos que participaron y celebrar los logros alcanzados genera un ambiente positivo y motivador para futuras iniciativas. 

## **8. Mejoras Continuas** 

La gestión del cambio no es un proceso aislado, sino que debe ser parte de una cultura de mejora continua dentro de la organización. Cada cambio implementado debe permitir la evolución constante de la infraestructura y los procesos, garantizando que la empresa siga siendo competitiva y eficiente. 

58 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **9.2 Cronograma de implementación** 

|**Fase**|**Tareas**|**Duración**<br>**Estimada**|**Responsable**|**Recursos**<br>**Necesarios**|
|---|---|---|---|---|
|**1.Preparacion y**<br>**Analisis**|-Revisión de los objetivos y<br>alcance del cambio<br>-Identificación de stakeholders.<br>-Análisis de impacto|1 semana|Esteban, Marco,<br>Martin|Reuniones,<br>herramientas de<br>análisis de<br>impacto|
|**2.Planificación del**<br>**Cambio**|-Definición de roles y<br>responsabilidades<br>-Desarrollo de la estrategia de<br>comunicación<br>-Cronograma detallado|1 semana|Esteban, Marco,<br>Martin|Herramientas de<br>planificación y<br>comunicación|
|**3.Capacitacion y**<br>**Comunicacion**|-Diseño de plan de capacitación<br>-Ejecución de talleres de<br>sensibilización y capacitación<br>técnica<br>-Comunicación continua a<br>empleados|2 semanas|Esteban, Marco,<br>Martin|Sala de reuniones,<br>materiales de<br>capacitación|
|**4.Implementación**<br>**del Cambio**|-Configuración de equipos<br>(servidores, routers, switches)<br>-Implementación de Active<br>Directory y pfSense<br>-Configuración de políticas de<br>seguridad|3 semanas|Esteban, Marco,<br>Martin|Equipos y<br>software<br>necesarios<br>(Windows Server,<br>pfSense, etc)|
|**5.Pruebas y**<br>**Validación**|-Ejecución de pruebas de<br>conectividad<br>-Validación de autenticación<br>centralizada y segmentación de<br>red<br>-Revisión de seguridad|1 semana|Esteban, Marco,<br>Martin|Herramientas de<br>pruebas de<br>conectividad y<br>seguridad|
|**6.Monitoreo y**<br>**Seguimiento**|-Monitoreo de la implementación<br>en tiempo real<br>-Recopilación de<br>retroalimentación<br>-Ajustes según incidencias|2 semanas|Esteban, Marco|Herramientas de<br>monitoreo<br>(Wazuh, etc.)|
|**7.Reforzamiento**<br>**Post-Cambio**|-Evaluación de desempeño a<br>largo plazo<br>-Ajustes de configuraciones y<br>resolución de problemas<br>residuales.|1 semana|Esteban, Marco,<br>Martin|Equipos y<br>sistemas de<br>gestión de<br>cambios|
|**8.Mejora Continua**|-Análisis de lecciones<br>aprendidas<br>-Propuestas de mejoras y<br>ajustes para futuros cambios|Continuo|Esteban, Marco,<br>Martin|Herramientas de<br>análisis post-<br>mortem|



## **9.2.1  Tabla N°1:** Cronograma de implementacion 

59 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

## **9.3 Matriz de riesgos y medidas de mitigación** 

|**Riesgo**|**Impacto**|**Probabilidad**|**Nivel**|**Medida de Mitigación**|
|---|---|---|---|---|
|**Falla del servidor**<br>**principal de**<br>**usuarios**|Crítico|Media|Crítico|Instalar un segundo<br>servidor que sirva de<br>respaldo automático si el<br>primero falla|
|**Interrupción del**<br>**negocio durante la**<br>**implementación**|Alto|Alta|Crítico|Aplicar la Gestión del<br>Cambio: realizar la<br>migración en horario no<br>hábil (noche o fin de<br>semana) y tener un plan<br>para revertir todo si algo<br>sale mal.|
|**Error humano al**<br>**configurar el**<br>**firewall**|Alto|Alta|Crítico|Definir la política de<br>“bloquear todo por<br>defecto”. Requerir que<br>una segunda persona<br>siempre revise los<br>cambios en el firewall<br>antes de aplicarlos.|
|**Resistencia al**<br>**cambio de los**<br>**empleados**|Medio|Alta|Alto|Capacitar a los equipos<br>(especialmente Soporte)<br>sobre por qué son<br>necesarias las nuevas<br>reglas de seguridad.<br>Documentar los nuevos<br>flujos de trabajo.|
|**Exceso de alertas**<br>**del sistema de**<br>**monitoreo**|Alto|Alta|Crítico|Configurar Wazuh para<br>que solo genere alertas<br>en eventos realmente<br>graves. Limpiar los<br>“falsos positivos” para<br>evitar que el equipo de TI<br>ignore las alertas.|
|**Falla eléctrica o**<br>**corte de energía en**<br>**servidores o**<br>**firewall**|Crítico|Media|Crítico|Implementar un UPS<br>(sistema de alimentación<br>ininterrumpida) que<br>mantiene operativos los<br>servidores y el firewall<br>durante cortes eléctricos,<br>con apagado seguro<br>automatizado|
|**Actualizaciones no**<br>**controladas de**<br>**software o firmware**|Alto|Media|Alto|Establecer una política<br>de mantenimiento<br>programado. Probar<br>actualizaciones en<br>entorno de prueba y<br>documentar cada cambio<br>mediante el proceso de<br>Gestión del Cambio|



## **9.3.1  Tabla N°1:** Matriz de riesgos y medidas de mitigación 

60 

**Taller Administración de Sistemas Paralelo: 301** 

**Fecha: 26/11/2025** 

61 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **10. Plan de continuidad y mejora futura** 

## **10.1 Servicio complementario propuesto** 

Para garantizar la continuidad operativa a largo plazo y mejorar la seguridad, se propone la integración de un servidor proxy que permita filtrar el tráfico web y controlar el acceso a internet de manera más efectiva. Adicionalmente, se podría implementar un control de ancho de banda para optimizar el uso de recursos de la red, especialmente durante horas pico, asegurante que las aplicaciones críticas tengan el rendimiento adecuado 

## **10.2 Posibles ampliaciones del sistema** 

Con el crecimiento de la infraestructura, el sistema podría ampliarse mediante la incorporación de nuevas VLANs para diferentes áreas o servicios, mejorando la segmentación y el control de tráfico. También se sugiere considerar la implementación de autenticación multifactor (MFA) para los accesos remotos, reforzando la seguridad frente a posibles amenazas externas. Además, la infraestructura puede ampliarse con nuevos dispositivos de red como switches y routers para soportar un mayor volumen de usuarios y dispositivos conectados. 

## **10.3 Proyecciones de escalabilidad** 

El sistema ha sido diseñado con una estructura flexible que permite una escalabilidad sencilla. A medida que la empresa crezca, se podrán añadir nuevas sedes o subredes sin que esto afecte el rendimiento de la red. Las VLANs permiten segmentar aún más la red, lo que facilita la administración y el aislamiento de servicios críticos. Además, con la incorporación de servidores virtualizados y tecnologías de almacenamiento en la nube, el sistema podría adaptarse rápidamente a las necesidades cambiantes de la organización. 

## **11. Conclusiones** 

La ejecución del presente proyecto ha permitido diseñar, implementar y validar una propuesta de infraestructura tecnológica para DataSecure, cumpliendo satisfactoriamente con el objetivo de transformar un entorno vulnerable y descentralizado en una arquitectura segura, segmentada y auditada. A través de la integración de tecnologías de enrutamiento, gestión de identidad y monitoreo de seguridad, se ha logrado establecer un estándar que garantiza la continuidad y la protección de la información crítica. 

62 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **11.1 Resultados obtenidos** 

Los resultados de la implementación responden directamente a las problemáticas críticas levantadas inicialmente, logrando subsanar las siguientes deficiencias: 

- **Resolución de la Ausencia de Autenticación Centralizada:** Se resolvió la gestión dispersa de cuentas locales mediante la implementación de Active Directory en Windows Server. Esto centralizó la base de datos de usuarios, eliminando inconsistencias y permitiendo aplicar políticas de seguridad seguras a toda la organización. 

- **Mitigación Efectiva de la Falta de Segmentación:** Se solucionó el acceso irrestricto a servidores críticos mediante la segmentación por VLANs y el uso de ACLs estrictas. Esto aisló eficazmente las áreas operativas, impidiendo que accedan a la red de servidores sin autorización. 

- **Visibilidad y Trazabilidad de Accesos:** Se reparó la falta de registros implementando Wazuh como sistema SIEM. Integrado con la auditoría avanzada, ahora es posible centralizar logs y alertar en tiempo real sobre intentos de acceso, garantizando la trazabilidad completa de la actividad en la red. 

- **Seguridad Perimetral y Conectividad Segura:** Se fortaleció la conexión de sedes mediante firewalls pfSense y un túnel VPN IPsec. Esto asegura que la transferencia de datos y la gestión remota se realicen exclusivamente por canales cifrados y protegidos contra amenazas externas. 

## **11.2 Dificultades encontradas** 

Durante el desarrollo del proyecto, el equipo enfrentó desafíos técnicos y operativos propios de una implementación de esta envergadura en un entorno simulado: 

- **Complejidad en el Filtrado de Tráfico:** La configuración de las reglas de firewall en pfSense y las ACLs en los routers requirió múltiples intentos de prueba y error. Definir el orden correcto de las reglas para permitir servicios importantes mientras se bloqueaba el tráfico no autorizado entre VLANs fue uno de los puntos más críticos para evitar “cortes” de servicios involuntarios. 

63 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

- **Gestión de Recursos en Virtualización:** Dado que la implementación se realizó en un entorno de laboratorio virtual, la asignación de recursos de hardware para soportar simultáneamente la virtualización de Windows Server, Wazuh (Ubuntu), Clientes Windows y los firewalls generó limitaciones de rendimiento que requirieron optimizar las configuraciones para mantener la estabilidad del sistema. 

- **Integración de Agentes de Monitoreo:** La correcta comunicación entre el agente de Wazuh y el servidor central presentaron desafíos iniciales relacionados con los puertos de firewall y los permisos de lectura de logs, los cuales fueron resueltos mediante ajustes en las directivas locales y archivos de configuración. 

## **11.3 Lecciones aprendidas** 

La realización de este proyecto ha confirmado que la seguridad informática es un proceso continuo que depende de una arquitectura bien planificada. 

- **Defensa en Profundidad:** Se evidenció que la seguridad perimetral no es suficiente por sí sola, debe complementarse con seguridad interna y monitoreo activo. La redundancia de controles es vital para proteger la infraestructura. 

- **Importancia de la Estandarización:** La estructura ordenada de las unidades organizativas y el orden coherente de dispositivos facilitaron enormemente la administración y la aplicación de políticas, demostrando que el orden lógico es clave para la escalabilidad. 

64 

**Taller Administración de Sistemas Paralelo: 301 Fecha: 26/11/2025** 

## **12. Bibliografía** 

- Clockwork Computer. (2025, 16 de junio). _WAZUH . INSTALACIÓN de WAZUH en UBUNTU SERVER_ [Video]. YouTube. https://www.youtube.com/watch?v=jv3Z6zSq4gU 

- OpenAI. (2025). _Explicación sobre términos, narrativa y estructura de la propuesta_ . Recuperado de https://chat.openai.com/ 

- Mendoza, G. (2025). _Clase de Taller de Sistemas_ . Universidad Técnica Federico Santa María. 

- YouTube. (2020, octubre 30). _Título del video_ [Video]. YouTube. https://www.youtube.com/watch?v=UxHhiuH1bXs 

65 

