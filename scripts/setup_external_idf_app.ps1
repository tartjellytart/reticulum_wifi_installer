param(
    [Parameter(Mandatory = $true)]
    [string]$RemoteUrl,

    [string]$DestinationPath = "..\reticulum-rust-idf-app"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "git is required but not available on PATH"
}

$workspace = Get-Location
$destination = Resolve-Path -Path (Join-Path $workspace $DestinationPath) -ErrorAction SilentlyContinue
if ($destination) {
    $destination = $destination.Path
} else {
    $destination = Join-Path $workspace $DestinationPath
}

if (Test-Path $destination) {
    if (Test-Path (Join-Path $destination ".git")) {
        Write-Host "Updating existing idf-app repo at $destination" -ForegroundColor Cyan
        Push-Location $destination
        try {
            git fetch --all --prune | Out-Null
            git pull --ff-only | Out-Null
        }
        finally {
            Pop-Location
        }
    } else {
        throw "Destination exists but is not a git repository: $destination"
    }
} else {
    Write-Host "Cloning idf-app into $destination" -ForegroundColor Cyan
    git clone $RemoteUrl $destination | Out-Null
}

Write-Host "idf-app ready at: $destination" -ForegroundColor Green
Write-Host "Point your flash workflow to this path when flashing ESP32 firmware." -ForegroundColor Green
