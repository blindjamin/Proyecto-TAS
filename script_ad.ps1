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

$DefaultPassword = ConvertTo-SecureString "usm_1234" -AsPlainText -Force

foreach ($User in $Usuarios) {
    $TargetOU = "OU=Usuarios,OU=$($User.OU),OU=OmegaCargo,$DomainDN"
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($User.Account)'")) {
        New-ADUser -SamAccountName $User.Account `
                   -UserPrincipalName "$($User.Account)@$((Get-ADDomain).DNSRoot)" `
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
