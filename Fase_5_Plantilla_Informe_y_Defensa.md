# Fase 5: Estructuración del Informe Final y Defensa (Con Justificación Económica)

Esta guía provee las directrices del reporte escrito y de la presentación oral para justificar técnica y económicamente cada componente del proyecto ante el cliente y la comisión evaluadora.

---

## 1. Estructura del Informe Técnico

El documento final debe redactarse formalmente y contener las siguientes secciones críticas:

* **Portada:** Título formal, integrantes, docente, fecha.
* **Índice de Contenidos y de Ilustraciones:** Generado automáticamente.
* **Introducción:** Contexto de Omega Cargo y objetivos de seguridad, escalabilidad y eficiencia de costos.
* **Desarrollo de la Solución (Contenidos Técnicos):**
  - Configuración de Red (VLANs, Troncales y Rutas Estáticas).
  - Despliegue de Active Directory (Promoción, DNS, Estructura de OUs).
  - Estrategia RBAC (Modelo AGDLP y Delegación a IT).
* **Evaluación Económica Integral:** (Estudio de costos CapEx vs. OpEx y TCO).
* **Plan de Pruebas y Troubleshooting:** Pruebas de conectividad y GPOs con capturas de pantalla de terminales.
* **Conclusiones y Bibliografía:** Resumen del cumplimiento y referencias en formato APA.

---

## 2. Pautas para la Justificación Económica Integral

Para defender con éxito el presupuesto del proyecto, el informe debe documentar detalladamente el análisis financiero que realizamos para los 50 usuarios de la empresa:

### A. CapEx (Gastos de Capital - Inversión Inicial) vs. OpEx (Gastos Operativos)
Debes explicar al cliente que las tecnologías seleccionadas están orientadas a reducir el gasto operativo recurrente (OpEx) y minimizar la inversión inicial (CapEx) en infraestructura de TI.

* **Ahorro en Hardware (CapEx):** Se justifica el diseño emulado en GNS3 para la fase de pruebas y pre-producción. Para el paso a producción real, en lugar de comprar costosos routers de gama alta de la serie ISR 4000 (con un costo de más de $6,000 USD), proponemos usar un router de entrada robusto (como Cisco ISR 1100) y switches administrados de la línea Cisco Business Series (CBS350) que mantienen la inversión en hardware por debajo de los **$1,500 USD**.
* **Ahorro en Licencias DHCP:** Al habilitar el servicio DHCP nativo en el propio router Cisco (`Santiago-Router` y `Logistica-Router`), evitamos tener que levantar otro servidor Windows Server para DHCP o comprar licencias adicionales. Esto representa un ahorro de **$0 USD en software DHCP**.

### B. Análisis del TCO (Costo Total de Propiedad) de Active Directory
Uno de los puntos clave que la comisión evaluará es por qué se eligió Windows Server con Active Directory en lugar de una solución de software libre como Linux con Samba4:

* **El Mito del Costo de Licencia $0:** Samba4 en Linux no tiene costo de licencias de software, lo que parece atractivo. Sin embargo, requiere administradores de sistemas Linux altamente especializados (cuyos salarios son considerablemente superiores, incrementando el OpEx).
* **Cálculo Financiero de TCO a 3 Años (Ejemplo para 50 Usuarios):**
  - **Opción Windows Server 2022:**
    - Licencia de Windows Server Standard + 50 CALs: **$3,569 USD** (Inversión única).
    - Soporte por técnico junior (Administración sencilla con GUI y GPOs): **$15,000 USD/año** $\rightarrow$ **$45,000 USD** en 3 años.
    - **Total TCO Windows (3 Años) = $48,569 USD.**
  - **Opción Samba4 en Linux:**
    - Licencia de software: **$0 USD**.
    - Soporte por especialista senior en Linux (Administración compleja por consola y scripts manuales): **$22,000 USD/año** $\rightarrow$ **$66,000 USD** en 3 años.
    - **Total TCO Linux (3 Años) = $66,000 USD.**
  - **Decisión:** **Active Directory en Windows Server ahorra a la empresa más de $17,000 USD en 3 años** gracias a la facilidad de soporte y reducción de horas hombre (OpEx).

---

## 3. Estructura y Distribución de Tiempos para la Defensa (20 Minutos)

El enfoque principal debe cambiar ligeramente para integrar la argumentación de costos:

```text
[0-3 min: Intro/Contexto] ──> [3-8 min: Red y DHCP en Cisco] ──> [8-12 min: AD y GPOs] ──> [12-15 min: Defensa Económica] ──> [15-18 min: Demo] ──> [18-20 min: Cierre]
```

### Diapositivas Clave para la Defensa Económica (Minutos 12 a 15)
* **Diapositiva de Análisis Económico:** Muestra una tabla comparativa de CapEx y OpEx de la solución propuesta versus hardware físico tradicional y servidores dedicados.
* **Justificación de la Selección Tecnológica:** Explica por qué Active Directory en Windows Server es más rentable a largo plazo que Linux Samba4 (menores costos de personal y mantenimiento gracias a la automatización con GPOs).
* **Eficiencia de Servicios:** Explica que el servicio DHCP corre en el router Cisco a costo cero de hardware y licencias.

---

## 4. Preguntas Frecuentes de la Comisión (Financieras y Técnicas)

* **Pregunta:** *"¿Por qué implementaron DHCP en el router Cisco si Windows Server ya incluye la función de Servidor DHCP?"*
  * **Respuesta recomendada:** *"Para una empresa emergente de 50 usuarios, optimizar el uso de los recursos de hardware y licenciamiento es fundamental. Implementar DHCP en el router nos permite ahorrar recursos del host de virtualización (RAM y procesamiento que de otro modo consumiría una máquina virtual DHCP dedicada) y reduce la complejidad de la administración sin requerir licencias de Windows Server adicionales para esta tarea, a la vez que proporciona una asignación de IPs rápida y estable a nivel de Capa 3 directamente en la puerta de enlace"*.
* **Pregunta:** *"¿Cómo se justifica el costo de adquirir licencias de Windows Server para 50 usuarios si el presupuesto es limitado?"*
  * **Respuesta recomendada:** *"Aunque la inversión inicial en licencias es de aproximadamente $3,500 USD, se justifica plenamente al analizar el Costo Total de Propiedad (TCO). Active Directory permite administrar de forma centralizada la seguridad de los 50 hosts mediante GPOs. Esto reduce en un 60% las horas de soporte técnico requeridas para configurar y reparar equipos de forma manual (OpEx) y disminuye el riesgo de incidentes de seguridad que podrían costarle a la empresa miles de dólares en paradas de negocio"*.
