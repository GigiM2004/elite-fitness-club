$ErrorActionPreference = 'Stop'
$dest = 'C:\xampp\htdocs\proje\wp-content\uploads\elite-fitness'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$temp = Join-Path $env:TEMP 'pexels-search.html'

$jobs = @(
    @{ name='amenity-locker-1.jpg'; query='locker%20room'; pick=1 }
    @{ name='amenity-locker-2.jpg'; query='locker%20room'; pick=2 }
    @{ name='amenity-shower-1.jpg'; query='shower%20sauna'; pick=1 }
    @{ name='amenity-shower-2.jpg'; query='shower%20sauna'; pick=2 }
    @{ name='amenity-parking-1.jpg'; query='parking%20garage'; pick=1 }
    @{ name='amenity-equipment-1.jpg'; query='gym%20equipment'; pick=1 }
    @{ name='amenity-cafe-1.jpg'; query='cafe%20interior%20coffee'; pick=1 }
    @{ name='amenity-lounge-1.jpg'; query='modern%20lounge%20waiting%20area'; pick=1 }
    @{ name='amenity-lounge-2.jpg'; query='modern%20lounge%20waiting%20area'; pick=2 }
    @{ name='amenity-reception-1.jpg'; query='reception%20desk%20modern'; pick=1 }
)

foreach ($job in $jobs) {
    $target = Join-Path $dest $job.name
    if (Test-Path $target) { Write-Output "SKIP $($job.name)"; continue }
    curl.exe -L -A "Mozilla/5.0" -s "https://www.pexels.com/search/$($job.query)/" -o $temp
    $html = Get-Content $temp -Raw
    $urls = [regex]::Matches($html, 'https://images\.pexels\.com/photos/\d+/[^"?\s]+?\.jpeg') | ForEach-Object { $_.Value } | Select-Object -Unique
    if ($urls.Count -lt $job.pick) { Write-Output "NO_URL $($job.name)"; continue }
    $url = $urls[$job.pick - 1] + '?auto=compress&cs=tinysrgb&w=1400'
    Invoke-WebRequest -Uri $url -OutFile $target -TimeoutSec 60 -UseBasicParsing
    Write-Output "OK $($job.name) $((Get-Item $target).Length) bytes <- $url"
}

$manifest = 'C:\xampp\htdocs\proje\tests\assets-manifest.json'
$names = [System.IO.File]::ReadAllText($manifest, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
foreach ($job in $jobs) { if ($names -notcontains $job.name -and (Test-Path (Join-Path $dest $job.name))) { $names += $job.name } }
[System.IO.File]::WriteAllText($manifest, ($names | ConvertTo-Json -Depth 2), (New-Object System.Text.UTF8Encoding($false)))
Write-Output "TOTAL=$($names.Count)"
