# Installiert PHOSPHOR unter Windows nach %LOCALAPPDATA%\Programs\phosphor,
# ohne Administratorrechte.
#
#   irm https://raw.githubusercontent.com/98gtsfyr6n-cloud/phosphor-download/main/install.ps1 | iex

# In einem eigenen Block, damit die Einstellungen hier die PowerShell nicht ändern.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue' # sonst lädt Windows PowerShell sehr langsam
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $url = 'https://github.com/98gtsfyr6n-cloud/phosphor-download/releases/latest/download/phosphor.exe'
    $dir = Join-Path $env:LOCALAPPDATA 'Programs\phosphor'
    $exe = Join-Path $dir 'phosphor.exe'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null

    Write-Host 'Lade PHOSPHOR ...'
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile "$exe.download"
    if (Test-Path $exe) {
        # Ein laufendes PHOSPHOR lässt sich nicht überschreiben, wohl aber umbenennen.
        Remove-Item "$exe.old" -Force -ErrorAction SilentlyContinue
        Move-Item $exe "$exe.old" -Force
    }
    Move-Item "$exe.download" $exe -Force
    Write-Host "Installiert: $exe ($(& $exe --version))"

    $other = Get-Command phosphor -ErrorAction SilentlyContinue
    if ($other -and $other.Source -ne $exe) {
        Write-Host "Achtung: Es gibt noch ein anderes phosphor: $($other.Source). Bitte lösche es."
    }

    # In den PATH des Benutzers eintragen. Direkt in der Registry, damit
    # Einträge wie %USERPROFILE% darin erhalten bleiben.
    $key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true)
    $path = [string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
    if (($path -split ';') -notcontains $dir) {
        $new = (@($path.TrimEnd(';'), $dir) | Where-Object { $_ }) -join ';'
        $key.SetValue('Path', $new, 'ExpandString')
        # Das Setzen und Löschen einer Variable sagt Windows, dass sich etwas geändert hat.
        [Environment]::SetEnvironmentVariable('PHOSPHOR_INSTALL', '1', 'User')
        [Environment]::SetEnvironmentVariable('PHOSPHOR_INSTALL', $null, 'User')
    }
    $key.Close()
    if (($env:Path -split ';') -notcontains $dir) { $env:Path = "$env:Path;$dir" }

    Write-Host 'Fertig. Starte PHOSPHOR mit: phosphor'
}
