# Watch-Skript: Ueberwacht Dateien und baut automatisch neu

$slidesDir = "slides"
$outputFile = "slides.md"

Write-Host "Ueberwache $slidesDir fuer Aenderungen..." -ForegroundColor Green
Write-Host "Druecke STRG+C zum Beenden" -ForegroundColor Yellow

# Erster Build
& .\build-slides.ps1

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $slidesDir
$watcher.Filter = "*.md"
$watcher.IncludeSubdirectories = $false
$watcher.EnableRaisingEvents = $true

$changed = {
    $path = $Event.SourceEventArgs.FullPath
    $name = $Event.SourceEventArgs.Name
    $changeType = $Event.SourceEventArgs.ChangeType

    Write-Host "Aenderung erkannt: $name ($changeType)" -ForegroundColor Cyan

    # Kurze Pause um sicherzugehen, dass die Datei komplett geschrieben ist
    Start-Sleep -Milliseconds 500

    # Neu builden
    & .\build-slides.ps1

    Write-Host "Praesentation wurde neu gebaut!" -ForegroundColor Green
}

# Event-Handler registrieren
Register-ObjectEvent -InputObject $watcher -EventName Changed -Action $changed > $null
Register-ObjectEvent -InputObject $watcher -EventName Created -Action $changed > $null
Register-ObjectEvent -InputObject $watcher -EventName Deleted -Action $changed > $null
Register-ObjectEvent -InputObject $watcher -EventName Renamed -Action $changed > $null

# Skript am Laufen halten
while ($true) {
    Start-Sleep -Seconds 1
}