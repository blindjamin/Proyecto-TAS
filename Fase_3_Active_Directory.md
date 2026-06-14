# Fase 3: Despliegue de Active Directory y Subdominio (Windows Server)

Esta fase detalla la configuración e instalación paso a paso de los servicios de directorio (AD DS) y resolución de nombres (DNS) en Windows Server 2019/2022. Utilizaremos las denominaciones exactas de los nodos de tu maqueta de GNS3 para que la guía sea 100% coherente con lo que estás construyendo en pantalla.

* **Servidor Principal (Matriz):** Nodo GNS3 **`Servidor-VLAN50`** (Nombre de equipo en Windows: `DC-01`).
* **Servidor de Sucursal (Logística):** Nodo GNS3 **`ServSuc-VLAN150`** (Nombre de equipo en Windows: `SUC-DC-01`).

---

## 1. Configuración del Servidor Principal (`Servidor-VLAN50`)

### Paso 1: Configurar Nombre de Servidor e IP Estática (GUI)
1. En GNS3, haz doble clic sobre el nodo **`Servidor-VLAN50`** para abrir su consola (interfaz de Windows Server) e inicia sesión como Administrador local.
2. Haz clic en el botón de **Inicio** (esquina inferior izquierda) $\rightarrow$ escribe `Server Manager` $\rightarrow$ presiona **Enter**.
3. En el panel izquierdo de Server Manager, haz clic en **Local Server**.
4. Haz clic en el nombre actual del equipo junto a **Computer name** (ej. `WIN-A8F8...`).
5. En la pestaña *Computer Name*, haz clic en el botón **Change...**.
6. En el campo *Computer name*, escribe **`DC-01`**. Haz clic en **OK**. *(El sistema pedirá reiniciar, haz clic en "Restart Later" para configurar primero la IP).*
7. Vuelve a la pantalla principal, haz clic en el botón de **Inicio** $\rightarrow$ escribe `Control Panel` $\rightarrow$ haz clic en **Control Panel**.
8. Haz clic en **Network and Internet** $\rightarrow$ **Network and Sharing Center** $\rightarrow$ En el panel izquierdo, haz clic en **Change adapter settings**.
9. Haz clic derecho sobre el adaptador de red principal (ej. `Ethernet0`) $\rightarrow$ selecciona **Properties**.
10. Selecciona **Internet Protocol Version 4 (TCP/IPv4)** $\rightarrow$ haz clic en el botón **Properties**.
11. Selecciona la opción **Use the following IP address** e introduce los siguientes datos de red conforme a la VLAN 50:
    * **IP address:** `192.168.50.10`
    * **Subnet mask:** `255.255.255.0`
    * **Default gateway:** `192.168.50.1` (La subinterfaz de `Santiago-Router`)
    * **Preferred DNS server:** `127.0.0.1` (Apunta a sí mismo ya que este servidor alojará la zona DNS).
12. Haz clic en **OK** $\rightarrow$ **Close**.
13. Reinicia el servidor para aplicar el cambio de nombre.

### Paso 2: Instalación del Rol de AD DS y Promoción a DC Principal
1. Abre **Server Manager** $\rightarrow$ haz clic en **Manage** (esquina superior derecha) $\rightarrow$ selecciona **Add Roles and Features**.
2. En el asistente, haz clic en **Next** consecutivamente en las pantallas *Before You Begin*, *Installation Type*, *Server Selection* hasta llegar a **Server Roles**.
3. Marca la casilla **Active Directory Domain Services**. Se abrirá una ventana emergente; haz clic en **Add Features** para aceptar los componentes requeridos. Haz clic en **Next**.
4. Haz clic en **Next** en *Features*, **Next** en *AD DS* y finalmente haz clic en **Install**. Espera a que termine el proceso.
5. Al finalizar, aparecerá un triángulo de advertencia amarillo en la barra superior de Server Manager. Haz clic en él y selecciona **Promote this server to a domain controller**.
6. En la pantalla *Deployment Configuration*:
   * Selecciona **Add a new forest** (Crear un nuevo bosque).
   * En **Root domain name**, escribe: `omegacargo.cl`
   * Haz clic en **Next**.
7. En *Domain Controller Options*:
   * Deja marcadas las opciones por defecto: *Domain Name System (DNS) server* y *Global Catalog (GC)*.
   * En **Type the Directory Services Restore Mode (DSRM) password**, ingresa una contraseña segura (ej. `Omega2026!`). La necesitarás en caso de recuperación ante desastres. Haz clic en **Next**.
8. En *DNS Options*, ignora la advertencia sobre delegación DNS y haz clic en **Next**.
9. En *Additional Options*, confirma que el nombre NetBIOS generado sea `OMEGACARGO`. Haz clic en **Next**.
10. En *Paths*, mantén las ubicaciones por defecto para la base de datos (NTDS), logs y SYSVOL. Haz clic en **Next**.
11. En la pantalla *Prerequisites Check*, verifica que pase todas las comprobaciones y haz clic en **Install**. El servidor se reiniciará automáticamente al terminar y ya será el Controlador de Dominio principal de la matriz.

---

## 2. Configuración del Servidor de Sucursal (`ServSuc-VLAN150`)

Este servidor se promoverá como un **Subdominio** en el bosque existente.

### Paso 1: Cambiar Nombre de Equipo e IP Estática (GUI)
1. En GNS3, haz doble clic sobre el nodo **`ServSuc-VLAN150`** para abrir su consola e inicia sesión como Administrador local.
2. Cambia el nombre del equipo siguiendo los mismos pasos del servidor principal, nombrándolo **`SUC-DC-01`**. *(No reinicies todavía).*
3. Abre las conexiones de red (`ncpa.cpl`) y configura la IP estática en el adaptador según la VLAN 150:
   * **IP address:** `192.168.150.10`
   * **Subnet mask:** `255.255.255.0`
   * **Default gateway:** `192.168.150.1` (La subinterfaz de `Logisitica-Router`)
   * **Preferred DNS server:** `192.168.50.10` *(¡CRÍTICO! Debe apuntar a la IP de Servidor-VLAN50 de Santiago para poder resolver el nombre del bosque y unirse).*
4. Haz clic en **OK** $\rightarrow$ **Close** y reinicia el servidor.

### Paso 2: Promoción como Subdominio (`logistica.omegacargo.cl`)
1. Instala el Rol de **Active Directory Domain Services** en **`ServSuc-VLAN150`** siguiendo los mismos pasos del servidor principal.
2. Abre la notificación amarilla $\rightarrow$ selecciona **Promote this server to a domain controller**.
3. En la pantalla *Deployment Configuration*:
   * Selecciona **Add a new domain to an existing forest** (Añadir un nuevo dominio a un bosque existente).
   * En **Select domain type**, selecciona **Child Domain**.
   * En **Parent domain name**, escribe: `omegacargo.cl`
   * En **Single label DNS name**, escribe: `logistica` (El nombre completo del subdominio será `logistica.omegacargo.cl`).
   * En *Credentials*, haz clic en **Change...** e introduce las credenciales del Administrador de Santiago: `OMEGACARGO\Administrador` y su contraseña. Haz clic en **Next**.
4. En *Domain Controller Options*, mantén seleccionado *DNS* y *Global Catalog*. Define la contraseña de DSRM y haz clic en **Next**.
5. Sigue el asistente hasta la pantalla de instalación y haz clic en **Install**. El servidor se reiniciará.
6. **Configuración de Red Post-Promoción:** Tras reiniciar, cambia la configuración de red del adaptador IPv4 para que el **Preferred DNS Server** sea `127.0.0.1` (él mismo) y agrega como **Alternate DNS Server** la IP de `Servidor-VLAN50` de Santiago (`192.168.50.10`).

---

## 3. Configuración de Zonas DNS Directas e Inversas

Para resolver nombres e IPs inversas (requeridas por el diagnóstico y servicios internos):

1. En el menú de **Inicio** de **`Servidor-VLAN50`** (SO: `DC-01`) $\rightarrow$ abre **Server Manager** $\rightarrow$ haz clic en **Tools** $\rightarrow$ selecciona **DNS**.
2. En el panel izquierdo de la consola DNS Manager, despliega el nombre de tu servidor (`DC-01`) $\rightarrow$ despliega **Reverse Lookup Zones** (Zonas de Búsqueda Inversa).
3. Haz clic derecho sobre **Reverse Lookup Zones** $\rightarrow$ selecciona **New Zone...** $\rightarrow$ haz clic en **Next**.
4. Selecciona **Primary Zone** y asegúrate de marcar *Store the zone in Active Directory*. Haz clic en **Next**.
5. Selecciona **To all DNS servers running on domain controllers in this domain: omegacargo.cl**. Haz clic en **Next**.
6. Selecciona **IPv4 Reverse Lookup Zone** $\rightarrow$ haz clic en **Next**.
7. En el campo **Network ID**, introduce los primeros tres octetos de la subred de servidores de Santiago: `192.168.50`. Haz clic en **Next**.
8. Selecciona *Allow only secure dynamic updates*. Haz clic en **Next** $\rightarrow$ **Finish**.
9. **Crear el Registro PTR (Inverso) para DC-01:**
   * Despliega **Forward Lookup Zones** $\rightarrow$ selecciona `omegacargo.cl`.
   * Haz clic derecho sobre el registro tipo **Host (A)** de tu servidor (`DC-01`) $\rightarrow$ selecciona **Properties**.
   * Marca la casilla **Update associated pointer (PTR) record**. Haz clic en **Apply** y luego en **OK**.

*(Repite este procedimiento en **`ServSuc-VLAN150`** [SO: `SUC-DC-01`] para crear la zona inversa de la red `192.168.150.x` y asociar su respectivo registro PTR).*

---

## 4. Script de Automatización de Active Directory (PowerShell)

Para automatizar la creación de la estructura de OUs, grupos de seguridad (AGDLP) y usuarios piloto, abre **PowerShell como Administrador** en **`Servidor-VLAN50`** y ejecuta el siguiente script:

```powershell
# ==============================================================================
# Script de Despliegue de Estructura Active Directory para Omega Cargo
# ==============================================================================

Import-Module ActiveDirectory

# 1. Definición de Variables y Rutas
$DomainDN = (Get-ADDomain).DistinguishedName
$ParentOUName = "OmegaCargo"
$ParentOUPath = "OU=$ParentOUName,$DomainDN"

Write-Host "Iniciando despliegue de estructura AD bajo $ParentOUPath..." -ForegroundColor Cyan

# 2. Creación de la OU Principal (OmegaCargo)
if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$ParentOUName'")) {
    New-ADOrganizationalUnit -Name $ParentOUName -Path $DomainDN -ProtectedFromAccidentalDeletion $true
    Write-Host "OU Principal '$ParentOUName' creada exitosamente." -ForegroundColor Green
}

# 3. Departamentos a configurar
$Departamentos = @("Ventas", "Produccion_y_Despacho", "IT", "Gerencia")

foreach ($Dept in $Departamentos) {
    $DeptPath = "OU=$Dept,$ParentOUPath"
    
    # Crear OU del Departamento
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$Dept' -and DistinguishedName -like '*$ParentOUPath'")) {
        New-ADOrganizationalUnit -Name $Dept -Path $ParentOUPath -ProtectedFromAccidentalDeletion $true
        Write-Host "OU Departamento '$Dept' creada." -ForegroundColor Green
    }
    
    # Crear Sub-OUs Usuarios y Equipos
    $SubOUs = @("Usuarios", "Equipos")
    foreach ($Sub in $SubOUs) {
        if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$Sub' -and DistinguishedName -like '*$DeptPath'")) {
            New-ADOrganizationalUnit -Name $Sub -Path $DeptPath -ProtectedFromAccidentalDeletion $true
            Write-Host "  Sub-OU '$Sub' creada bajo $Dept." -ForegroundColor Gray
        }
    }
}

# 4. Creación de Grupos de Seguridad (AGDLP)
$OUParaGrupos = "OU=IT,OU=OmegaCargo,$DomainDN"

# A. Grupos Globales (G_...)
$GlobalGroups = @(
    @{ Name = "G_Ventas_Staff"; Desc = "Usuarios del area de Ventas" },
    @{ Name = "G_Produccion_Staff"; Desc = "Usuarios de Produccion y Despacho" },
    @{ Name = "G_IT_Staff"; Desc = "Especialistas de TI y Soporte" },
    @{ Name = "G_Gerencia_Staff"; Desc = "Plana Directiva y Gerencia" }
)

foreach ($Grp in $GlobalGroups) {
    if (-not (Get-ADGroup -Filter "Name -eq '$($Grp.Name)'")) {
        New-ADGroup -Name $Grp.Name -GroupScope Global -GroupCategory Security -Path $OUParaGrupos -Description $Grp.Desc
        Write-Host "Grupo Global '$($Grp.Name)' creado." -ForegroundColor Green
    }
}

# B. Grupos Locales de Dominio (DL_...)
$LocalGroups = @(
    @{ Name = "DL_VentasFolder_Read"; Desc = "Permiso de Lectura en Carpeta Ventas" },
    @{ Name = "DL_VentasFolder_Write"; Desc = "Permiso de Escritura en Carpeta Ventas" },
    @{ Name = "DL_ProdFolder_Write"; Desc = "Permiso de Escritura en Carpeta Produccion" },
    @{ Name = "DL_ITFolder_Modify"; Desc = "Permiso de Modificacion en Carpeta IT" },
    @{ Name = "DL_GerenciaFolder_Read"; Desc = "Permiso de Lectura en Carpeta Gerencia" }
)

foreach ($Grp in $LocalGroups) {
    if (-not (Get-ADGroup -Filter "Name -eq '$($Grp.Name)'")) {
        New-ADGroup -Name $Grp.Name -GroupScope DomainLocal -GroupCategory Security -Path $OUParaGrupos -Description $Grp.Desc
        Write-Host "Grupo Local de Dominio '$($Grp.Name)' creado." -ForegroundColor Green
    }
}

# C. Anidamiento (G en DL)
Add-ADGroupMember -Identity "DL_VentasFolder_Read" -Members "G_Ventas_Staff", "G_Gerencia_Staff" -ErrorAction SilentlyContinue
Add-ADGroupMember -Identity "DL_VentasFolder_Write" -Members "G_Ventas_Staff" -ErrorAction SilentlyContinue
Add-ADGroupMember -Identity "DL_ProdFolder_Write" -Members "G_Produccion_Staff" -ErrorAction SilentlyContinue
Add-ADGroupMember -Identity "DL_ITFolder_Modify" -Members "G_IT_Staff" -ErrorAction SilentlyContinue
Add-ADGroupMember -Identity "DL_GerenciaFolder_Read" -Members "G_Gerencia_Staff" -ErrorAction SilentlyContinue
Write-Host "Anidamiento de grupos AGDLP completado correctamente." -ForegroundColor Green

# 5. Creación de Usuarios de Prueba
$Usuarios = @(
    @{ Account = "venta.user01"; Given = "Pedro"; Family = "Ventas"; OU = "Ventas"; Group = "G_Ventas_Staff" },
    @{ Account = "prod.user01"; Given = "Maria"; Family = "Produccion"; OU = "Produccion_y_Despacho"; Group = "G_Produccion_Staff" },
    @{ Account = "it.admin01"; Given = "Esteban"; Family = "Soporte"; OU = "IT"; Group = "G_IT_Staff" },
    @{ Account = "gerente.user01"; Given = "Carlos"; Family = "Gerente"; OU = "Gerencia"; Group = "G_Gerencia_Staff" }
)

$DefaultPassword = ConvertTo-SecureString "Omega2026!" -AsPlainText -Force

foreach ($User in $Usuarios) {
    $TargetOU = "OU=Usuarios,OU=$($User.OU),OU=OmegaCargo,$DomainDN"
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($User.Account)'")) {
        New-ADUser -SamAccountName $User.Account `
                   -UserPrincipalName "$($User.Account)@omegacargo.cl" `
                   -Name "$($User.Given) $($User.Family)" `
                   -GivenName $User.Given `
                   -Surname $User.Family `
                   -Path $TargetOU `
                   -AccountPassword $DefaultPassword `
                   -ChangePasswordAtLogon $false `
                   -Enabled $true
        
        Add-ADGroupMember -Identity $User.Group -Members $User.Account
        Write-Host "Usuario '$($User.Account)' creado y asignado a $($User.Group)." -ForegroundColor Green
    }
}

Write-Host "Despliegue de Active Directory finalizado correctamente." -ForegroundColor Green
```

---

## 5. Delegación del Control Administrativo

Para permitir que el grupo de soporte técnico IT administre a los usuarios de la OU de Ventas:

1. En **`Servidor-VLAN50`**, ve a **Tools** $\rightarrow$ selecciona **Active Directory Users and Computers**.
2. En el árbol de la izquierda, navega hasta: `OmegaCargo` $\rightarrow$ haz clic derecho sobre la OU **Ventas** $\rightarrow$ selecciona **Delegate Control...**.
3. En el asistente *Delegation of Control Wizard*, haz clic en **Next**.
4. Haz clic en **Add...** $\rightarrow$ escribe `G_IT_Staff` $\rightarrow$ haz clic en **Check Names** $\rightarrow$ haz clic en **OK** y luego en **Next**.
5. Selecciona la opción **Delegate the following common tasks** y marca:
   * **Create, delete, and manage user accounts**
   * **Reset user passwords and force password change at next logon**
   * **Read all user information**
6. Haz clic en **Next** $\rightarrow$ **Finish**.

---

## 6. ¿Cómo saber si funcionó? (Diagnóstico de AD)

### Prueba 1: Diagnóstico de Estado del DC
Ejecuta en PowerShell en **`Servidor-VLAN50`**:
```powershell
dcdiag /test:Connectivity
dcdiag /test:Advertising
```
* Ambos deben finalizar en `Passed`.

### Prueba 2: Verificar Replicación WAN
Comprueba la replicación entre **`Servidor-VLAN50`** (Santiago) y **`ServSuc-VLAN150`** (Sucursal):
```powershell
repadmin /showrepl
```
* Debe mostrar `SUCCESSFUL` en todas las conexiones entrantes y salientes.
