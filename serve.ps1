<#
 Simple serve script for Windows PowerShell.
 Usage: .\serve.ps1 -Port 8000
 This uses Python's http.server module. Ensure Python is installed and on PATH.
#>
param(
    [int]$Port = 8000
)

if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "Starting Python HTTP server on port $Port..."
    python -m http.server $Port
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    Write-Host "Starting Python (py) HTTP server on port $Port..."
    py -m http.server $Port
} else {
    Write-Host "Python not found. Install Python or use another static server."
}
