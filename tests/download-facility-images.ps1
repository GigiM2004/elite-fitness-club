$dest = 'C:\xampp\htdocs\proje\wp-content\uploads\elite-fitness'
$images = [ordered]@{
    'dus-sauna.jpg' = 'photo-1552321554-5fefe8c9ef14'
    'kafe.jpg'      = 'photo-1554118811-1e0d58224f24'
    'otopark.jpg'   = 'photo-1590674899484-d5640e854abe'
}
foreach ($entry in $images.GetEnumerator()) {
    $name = $entry.Key
    $id = $entry.Value
    $url = "https://images.unsplash.com/${id}?w=1400&q=82&fit=crop&auto=format"
    $target = Join-Path $dest $name
    if (-not (Test-Path $target)) {
        Invoke-WebRequest -Uri $url -OutFile $target -TimeoutSec 45 -UseBasicParsing
    }
    Write-Output "OK $name $((Get-Item $target).Length)"
}
$manifest = 'C:\xampp\htdocs\proje\tests\assets-manifest.json'
$names = [System.IO.File]::ReadAllText($manifest, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
foreach ($name in $images.Keys) { if ($names -notcontains $name) { $names += $name } }
$json = $names | ConvertTo-Json -Depth 2
[System.IO.File]::WriteAllText($manifest, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "TOTAL=$($names.Count)"
