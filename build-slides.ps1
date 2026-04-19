# Skript zum Zusammenbauen der Präsentation aus separaten Dateien

$outputFile = "slides.md"
$slidesDir = "slides"

# Alle Folien sortieren
$slideFiles = Get-ChildItem -Path $slidesDir -Filter "*.md" | Sort-Object Name

$sb = [System.Text.StringBuilder]::new()
$firstSlide = $true

foreach ($file in $slideFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $content = $content.Trim()

    if ($firstSlide) {
        # Erste Folie: Inhalt direkt
        [void]$sb.AppendLine($content)
        $firstSlide = $false
    } else {
        # Nachfolgende Folien: Prüfen ob sie mit "---" beginnt
        [void]$sb.AppendLine("")
        if ($content.StartsWith("---")) {
            # Frontmatter vorhanden - Inhalt direkt
            [void]$sb.Append($content)
        } else {
            # Kein Frontmatter - "---" + Inhalt
            [void]$sb.AppendLine("---")
            [void]$sb.Append($content)
        }
    }
}

# UTF8 ohne BOM schreiben
[System.IO.File]::WriteAllText(
    (Join-Path $PWD $outputFile),
    $sb.ToString(),
    [System.Text.UTF8Encoding]::new($false)
)

Write-Host "Präsentation wurde erstellt: $outputFile" -ForegroundColor Green
Write-Host "Anzahl Folien: $($slideFiles.Count)" -ForegroundColor Cyan
