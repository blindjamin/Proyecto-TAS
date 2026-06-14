# ==============================================================================
# Script de Despliegue de GPOs para Omega Cargo
# ==============================================================================

Import-Module GroupPolicy

$GPOName = "GPO_Seguridad_Clientes"
$DomainDN = (Get-ADDomain).DistinguishedName
$TargetOU = "OU=OmegaCargo,$DomainDN"

Write-Host "Iniciando despliegue de GPOs en el dominio..." -ForegroundColor Cyan

# 1. Crear la GPO si no existe
if (-not (Get-GPO -Name $GPOName -ErrorAction SilentlyContinue)) {
    $gpo = New-GPO -Name $GPOName -Comment "GPO de seguridad para clientes Omega Cargo (Bloqueo USB, Panel de Control, Wallpaper)"
    Write-Host "GPO '$GPOName' creada con exito." -ForegroundColor Green
} else {
    Write-Host "La GPO '$GPOName' ya existe." -ForegroundColor Yellow
}

# 2. Configurar Restriccion del Panel de Control (Usuario)
Set-GPRegistryValue -Name $GPOName -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -ValueName "NoControlPanel" -Type DWord -Value 1 -ErrorAction SilentlyContinue
Write-Host "Configurando bloqueo de Panel de Control..." -ForegroundColor Gray

# 3. Configurar Bloqueo de Almacenamiento USB (Usuario)
Set-GPRegistryValue -Name $GPOName -Key "HKCU\Software\Policies\Microsoft\Windows\RemovableStorageDevices" -ValueName "Deny_All" -Type DWord -Value 1 -ErrorAction SilentlyContinue
Write-Host "Configurando bloqueo de almacenamiento USB..." -ForegroundColor Gray

# 4. Configurar Fondo de Pantalla Corporativo (Usuario)
Set-GPRegistryValue -Name $GPOName -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" -ValueName "Wallpaper" -Type String -Value "C:\Windows\Web\Wallpaper\Windows\img0.jpg" -ErrorAction SilentlyContinue
Set-GPRegistryValue -Name $GPOName -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" -ValueName "WallpaperStyle" -Type String -Value "4" -ErrorAction SilentlyContinue
Write-Host "Configurando fondo de pantalla corporativo..." -ForegroundColor Gray

# 5. Vincular la GPO a la OU OmegaCargo
$Linked = $false
try {
    $gpLink = Get-GPInheritance -Target $TargetOU -ErrorAction Stop
    foreach ($link in $gpLink.GPLinks) {
        if ($link.DisplayName -eq $GPOName) {
            $Linked = $true
        }
    }
} catch {
    $Linked = $false
}

if (-not $Linked) {
    New-GPLink -Name $GPOName -Target $TargetOU -LinkEnabled Yes
    Write-Host "GPO '$GPOName' vinculada correctamente a la OU '$TargetOU'." -ForegroundColor Green
} else {
    Write-Host "La GPO '$GPOName' ya esta vinculada a la OU '$TargetOU'." -ForegroundColor Yellow
}

Write-Host "Despliegue de GPOs completado con exito." -ForegroundColor Green
