# Fase 2: Plan de Gestión de Cambios y Matriz RBAC (Guía Paso a Paso)

Esta guía detalla el **paso a paso absoluto** para diseñar, estructurar y documentar la Fase 2 en tu informe final. Al ser una fase de diseño conceptual y metodológico, **todo el trabajo de esta sección se realiza a nivel documental en el archivo del informe técnico final** ([Informe_Tecnico_Omega_Cargo.md](file:///c:/Users/nehi3/OneDrive/Escritorio/TAS/Informe_Tecnico_Omega_Cargo.md)), antes de tocar el servidor Windows Server.

---

## 1. PASO 1: Diseñar y Documentar el Plan de Gestión de Cambios (ITILv4)

El plan de gestión de cambios define cómo el equipo de ingenieros realizará la transición del entorno sin control de Omega Cargo hacia la nueva infraestructura.

### ¿Dónde se documenta esto?
Debes escribirlo en la **Sección 9** del informe final.

### Paso a paso para redactarlo y estructurarlo:
1. **Definir el Flujo de Aprobación de Cambios:**
   Explica en el informe que el cambio es del tipo **Normal** (según ITIL) y requiere una Ventana de Mantenimiento programada. Describe las 5 etapas del flujo:
   * *Solicitud de Cambio (RFC):* Solicitud formal de la migración de red y dominio.
   * *Evaluación del Impacto:* Analizar qué servicios se verán afectados (ej: pérdida de red en computadores durante la unión al dominio).
   * *Aprobación:* Visto bueno del Director de TI.
   * *Implementación:* Ejecución técnica en horario no laboral.
   * *Pruebas y Cierre:* Validación y documentación de lecciones aprendidas.

2. **Crear la Tabla del Cronograma de Implementación:**
   Dibuja una tabla que divida las tareas del grupo. Copia y completa esta estructura en tu informe:
   * *Columna 1 (Fase):* Ej: Fase 1 (Red), Fase 3 (AD), Fase 4 (Unión).
   * *Columna 2 (Actividad):* Ej: Configuración DHCP en routers, Promoción de DCs, Ejecución de Script PowerShell.
   * *Columna 3 (Responsable):* Asigna un integrante del equipo a cada tarea (coherente con los roles de la portada).
   * *Columna 4 (Duración):* Horas estimadas (ej: 4 horas, 6 horas).
   * *Columna 5 (Impacto):* Ej: Nulo, Bajo (reinicio), Medio (pérdida temporal de red).

3. **Estructurar la Matriz de Riesgos y Mitigación:**
   Documenta al menos 3 riesgos técnicos críticos con sus respectivos planes de mitigación y **planes de rollback** (cómo volver atrás si algo falla). Ejemplos obligatorios:
   * *Riesgo 1: Falla de conectividad WAN.* Mitigación: Cada sede tiene su DNS y DHCP local independiente.
   * *Riesgo 2: Colisión de IPs con equipos estáticos.* Mitigación: Exclusión de las primeras 10 IPs en el pool del router Cisco.
   * *Riesgo 3: Bloqueo de inicio de sesión de usuarios.* Mitigación/Rollback: Desunir el equipo del dominio y volver a iniciar sesión con la cuenta de usuario local previa.

---

## 2. PASO 2: Diseñar la Estructura Jerárquica de Unidades Organizativas (OUs)

Antes de abrir Windows Server, debes dibujar y documentar exactamente cómo organizarás las carpetas (OUs) que contendrán a tus usuarios y computadores.

### ¿Dónde se documenta esto?
Debes documentarlo en la **Sección 5** (Diseño de la propuesta) y en la **Sección 6.3.2** (Configuración del Active Directory) del informe final.

### Paso a paso para diseñar la jerarquía:
1. **Determinar la OU Raíz:**
   * Crea una única OU principal llamada **`OmegaCargo`** en la raíz de tu dominio `omegacargo.cl`.
   * *Justificación técnica:* Esto evita que los usuarios y equipos de la empresa se mezclen con las cuentas por defecto del sistema de Windows (como el contenedor *Computers* o *Users*), permitiendo aplicar políticas GPOs globales y delegar el control administrativo de forma limpia.
2. **Crear las OUs Departamentales:**
   * Bajo `OmegaCargo`, diseña 4 OUs correspondientes a las áreas del negocio: `Ventas`, `Produccion_y_Despacho`, `IT`, `Gerencia`.
3. **Crear las Sub-OUs de Objetos:**
   * Dentro de **cada** OU departamental, diseña dos subcarpetas adicionales: **`Usuarios`** (para almacenar las cuentas de los empleados y los grupos globales) y **`Equipos`** (para almacenar las cuentas de las computadoras Windows 10).
   * *Justificación técnica:* Las GPOs se dividen en directivas de equipo y directivas de usuario. Separar los objetos en sub-OUs previene conflictos de aplicación de GPO y facilita la delegación (ej: permitir que soporte administre la OU `Equipos` de Ventas pero no la de `Usuarios`).

---

## 3. PASO 3: Diseñar la Matriz RBAC mediante el Modelo AGDLP

Este es el paso más importante para la seguridad de identidades. Debes mapear los accesos de los usuarios a los recursos compartidos siguiendo la anidación **AGDLP**.

### ¿Dónde se documenta esto?
Debes documentarlo en la **Sección 5** (como tabla de diseño) de tu informe final.

### Paso a paso para diseñar la matriz AGDLP:

1. **A - Accounts (Cuentas de Usuario):**
   * Define una nomenclatura estandarizada para las cuentas de inicio de sesión de los empleados.
   * *Nomenclatura recomendada:* `nombre.apellido` o `departamento.userXX` (ej: `venta.user01`, `prod.user01`, `it.admin01`).

2. **G - Global Groups (Grupos Globales - Roles de Negocio):**
   * Crea un Grupo Global por cada departamento en la OU `Usuarios`. Estos grupos representan la función laboral del usuario.
   * *Prefijo estándar:* **`G_`** (ej: `G_Ventas_Staff`, `G_Produccion_Staff`, `G_IT_Staff`, `G_Gerencia_Staff`).
   * *Paso de diseño:* Asigna tus usuarios **A** como miembros de estos grupos **G**.

3. **DL - Domain Local Groups (Grupos Locales de Dominio - Permisos de Recursos):**
   * Crea Grupos Locales de Dominio por cada recurso o carpeta compartida que exista en la red. Estos grupos definen el permiso de acceso específico.
   * *Prefijo estándar:* **`DL_`** + [NombreRecurso] + [Permiso] (ej: `DL_VentasFolder_Read` para leer, `DL_VentasFolder_Write` para escribir, `DL_GerenciaFolder_Read`).
   * *Paso de diseño:* Asigna los permisos NTFS (Lectura, Modificación, Control Total) en las carpetas de tu servidor de archivos a estos grupos **DL**.

4. **Anidamiento (G en DL):**
   * Define en tu matriz qué grupo de rol corporativo (**G**) debe pertenecer a qué grupo de acceso a recurso (**DL**).
   * *Ejemplo de flujo:* El usuario `venta.user01` (**A**) es miembro de `G_Ventas_Staff` (**G**). El grupo `G_Ventas_Staff` (**G**) se agrega como miembro del grupo `DL_VentasFolder_Write` (**DL**). El grupo `DL_VentasFolder_Write` (**DL**) tiene permisos de Escritura (**P**) en la carpeta física de Ventas.

---

## 4. ¿Cómo saber si funcionó? (Diagnóstico de Diseño de la Fase 2)

Dado que no estamos configurando el servidor en esta fase, la verificación se realiza mediante una auditoría lógica del documento:

* **Comprobación 1: Validación de Nomenclatura.**
  Revisa que todos tus grupos en la matriz RBAC sigan estrictamente los prefijos `G_` y `DL_`. Esto demostrará a la comisión evaluadora orden y apego a las mejores prácticas de Microsoft.
* **Comprobación 2: Verificación de Aislamiento.**
  Analiza tu matriz y asegúrate de que el grupo global de Ventas (`G_Ventas_Staff`) **no** pertenezca a ningún grupo local de dominio de Gerencia (como `DL_GerenciaFolder_Read`). Esto valida que el acceso diferenciado por departamento esté diseñado correctamente.
* **Comprobación 3: Coherencia de Roles del Cronograma.**
  Verifica que el integrante asignado a la configuración de Active Directory en el cronograma de la gestión de cambios sea el mismo que figura con ese rol en la portada del informe.
