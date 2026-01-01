# Generate image manifest for gallery
$albums = @{
    "featured" = "images\albums\featured"
    "traditional" = "images\albums\traditional"
    "candid" = "images\albums\candid"
    "ceremony" = "images\albums\ceremony"
    "reception" = "images\albums\reception"
    "couple-portraits" = "images\albums\couple-portraits"
    "bride" = "images\albums\bride"
    "groom" = "images\albums\groom"
}

$manifest = @{
    albums = @{}
}

foreach ($albumKey in $albums.Keys) {
    $albumPath = $albums[$albumKey]
    if (Test-Path $albumPath) {
        $allImages = Get-ChildItem -Path $albumPath -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|JPG|JPEG)$' }
        $imageNames = @()
        if ($allImages.Count -gt 0) {
            $imageNames = $allImages | ForEach-Object {
                $_.Name
            }
        }
        $manifest.albums[$albumKey] = @{
            images = $imageNames
            count = $allImages.Count
        }
    }
}

$manifest | ConvertTo-Json -Depth 3 | Out-File -FilePath "images\image-manifest.json" -Encoding UTF8
Write-Host "Image manifest generated: images\image-manifest.json" -ForegroundColor Green

