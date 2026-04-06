# Activar entorno virtual
.\venv\Scripts\Activate

# Comprobar si requirements.txt existe y ha sido modificado
if (Test-Path "requirements.txt") {
    $reqHashFile = ".req_hash"
    $installRequired = $false
    
    # Comprobar si el archivo de hash existe
    if (Test-Path $reqHashFile) {
        $oldHash = Get-Content $reqHashFile
        $newHash = Get-FileHash "requirements.txt" | Select-Object -ExpandProperty Hash
        
        # Si el hash ha cambiado, es necesario reinstalar
        if ($oldHash -ne $newHash) {
            Write-Host "El archivo requirements.txt ha cambiado. Actualizando paquetes..." -ForegroundColor Yellow
            $installRequired = $true
            $newHash | Set-Content $reqHashFile
        }
    } else {
        # Si no existe archivo de hash, crear uno y marcar para instalar
        Write-Host "Primera ejecución detectada. Instalando dependencias..." -ForegroundColor Cyan
        $installRequired = $true
        Get-FileHash "requirements.txt" | Select-Object -ExpandProperty Hash | Set-Content $reqHashFile
    }
    
    # Instalar dependencias si es necesario
    if ($installRequired) {
        pip install -r requirements.txt
    }
} else {
    Write-Host "Advertencia: No se encontró archivo requirements.txt" -ForegroundColor Red
}

# Mostrar información del entorno activo
Write-Host "
Entorno virtual activado:" -ForegroundColor Green
Write-Host "Python: Python 3.13.2"
Write-Host "Pip: pip 25.0.1 from C:\Users\luisg\AppData\Local\Programs\Python\Python313\Lib\site-packages\pip (python 3.13) "
Write-Host "Ubicación: C:\Users\luisg\Downloads\Code\simple-ad-editor"
