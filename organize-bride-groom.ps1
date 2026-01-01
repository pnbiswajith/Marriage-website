# Helper script to organize images into bride and groom folders
# This script provides utilities to help manually organize images

param(
    [string]$Mode = "help"
)

$brideFolder = "images\albums\bride"
$groomFolder = "images\albums\groom"
$sourceFolders = @(
    "images\albums\traditional",
    "images\albums\candid"
)

function Show-Help {
    Write-Host "Bride & Groom Image Organizer" -ForegroundColor Green
    Write-Host ""
    Write-Host "Usage:" -ForegroundColor Yellow
    Write-Host "  .\organize-bride-groom.ps1 -Mode help          # Show this help"
    Write-Host "  .\organize-bride-groom.ps1 -Mode list          # List all images to organize"
    Write-Host "  .\organize-bride-groom.ps1 -Mode stats         # Show current statistics"
    Write-Host "  .\organize-bride-groom.ps1 -Mode move          # Interactive move tool"
    Write-Host ""
    Write-Host "Manual Organization:" -ForegroundColor Yellow
    Write-Host "  1. Review images in: $($sourceFolders -join ', ')"
    Write-Host "  2. Copy bride images to: $brideFolder"
    Write-Host "  3. Copy groom images to: $groomFolder"
    Write-Host "  4. Run 'generate-image-manifest.ps1' to update the gallery"
}

function Show-Stats {
    Write-Host "Current Image Statistics:" -ForegroundColor Green
    Write-Host ""
    
    $brideCount = 0
    $groomCount = 0
    
    if (Test-Path $brideFolder) {
        $brideCount = (Get-ChildItem -Path $brideFolder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }).Count
    }
    
    if (Test-Path $groomFolder) {
        $groomCount = (Get-ChildItem -Path $groomFolder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }).Count
    }
    
    Write-Host "Bride images: $brideCount" -ForegroundColor Cyan
    Write-Host "Groom images: $groomCount" -ForegroundColor Cyan
    Write-Host ""
    
    $totalSource = 0
    foreach ($folder in $sourceFolders) {
        if (Test-Path $folder) {
            $count = (Get-ChildItem -Path $folder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }).Count
            $totalSource += $count
            Write-Host "$folder : $count images" -ForegroundColor Gray
        }
    }
    Write-Host "Total source images: $totalSource" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Remaining to organize: $($totalSource - $brideCount - $groomCount)" -ForegroundColor Yellow
}

function List-Images {
    Write-Host "Listing images to organize..." -ForegroundColor Green
    Write-Host ""
    
    foreach ($folder in $sourceFolders) {
        if (Test-Path $folder) {
            Write-Host "Folder: $folder" -ForegroundColor Cyan
            $images = Get-ChildItem -Path $folder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' } | Select-Object -First 10
            foreach ($img in $images) {
                Write-Host "  - $($img.Name)" -ForegroundColor Gray
            }
            $total = (Get-ChildItem -Path $folder -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }).Count
            if ($total -gt 10) {
                Write-Host "  ... and $($total - 10) more" -ForegroundColor Gray
            }
            Write-Host ""
        }
    }
}

function Move-ImageInteractive {
    Write-Host "Interactive Image Mover" -ForegroundColor Green
    Write-Host "This will help you move images to bride or groom folders" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To use this feature, you can:" -ForegroundColor Yellow
    Write-Host "1. Manually copy images from source folders to bride/groom folders" -ForegroundColor White
    Write-Host "2. Use Windows Explorer to drag and drop images" -ForegroundColor White
    Write-Host "3. Use this script's list function to see what needs organizing" -ForegroundColor White
    Write-Host ""
    Write-Host "Example PowerShell command to move an image:" -ForegroundColor Cyan
    Write-Host '  Copy-Item "images\albums\traditional\000000_DSC_3731.JPG" "images\albums\bride\"' -ForegroundColor White
}

switch ($Mode.ToLower()) {
    "help" { Show-Help }
    "stats" { Show-Stats }
    "list" { List-Images }
    "move" { Move-ImageInteractive }
    default { Show-Help }
}

