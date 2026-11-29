$ErrorActionPreference = 'Stop'
$dest = 'C:\xampp\htdocs\proje\wp-content\uploads\elite-fitness'
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$images = [ordered]@{
    'hero-gym.jpg'          = 'photo-1534438327276-14e5300c3a48'
    'gym-interior.jpg'      = 'photo-1571902943202-507ec2618e8f'
    'gym-equipment.jpg'     = 'photo-1540497077202-7c8a3999166f'
    'gym-training.jpg'      = 'photo-1517836357463-d25dfeac3438'
    'weights.jpg'           = 'photo-1581009146145-b5ef050c2e1e'
    'fitness-studio.jpg'    = 'photo-1594381898411-846e7d193883'
    'workout.jpg'           = 'photo-1598971639058-fab3c3109a00'
    'hiit.jpg'              = 'photo-1534258936925-c58bed479fcb'
    'pilates.jpg'           = 'photo-1599058917212-d750089bc07e'
    'yoga.jpg'              = 'photo-1518611012118-696072aa579a'
    'yoga-2.jpg'            = 'photo-1552196563-55cd4e45efb3'
    'functional.jpg'        = 'photo-1517963879433-6ad2b056d712'
    'spinning.jpg'          = 'photo-1541534741688-6078c6bfb5c5'
    'strength.jpg'          = 'photo-1571019613454-1cb2f99b2d8b'
    'pilates-2.jpg'         = 'photo-1599447421416-3414500d18a5'
    'antrenor-1.jpg'        = 'photo-1567013127542-490d757e51fc'
    'antrenor-2.jpg'        = 'photo-1583454110551-21f2fa2afe61'
    'antrenor-3.jpg'        = 'photo-1500648767791-00dcc994a43e'
    'antrenor-4.jpg'        = 'photo-1544005313-94ddf0286df2'
    'antrenor-5.jpg'        = 'photo-1507003211169-0a1dd7228f2d'
    'antrenor-6.jpg'        = 'photo-1531123897727-8f129e1688ce'
    'antrenor-7.jpg'        = 'photo-1560250097-0b93528c311a'
    'antrenor-8.jpg'        = 'photo-1599566150163-29194dcaad36'
    'antrenor-9.jpg'        = 'photo-1519085360753-af0119f7cbe7'
    'antrenor-10.jpg'       = 'photo-1573497019940-1c28c88b4f3e'
    'antrenor-11.jpg'       = 'photo-1580489944761-15a19d654956'
    'tesis-soyunma.jpg'     = 'photo-1552674605-db6ffd4facb5'
    'tesis-kafe.jpg'        = 'photo-1562774053-701939374585'
    'tesis-resepsiyon.jpg'  = 'photo-1556742049-0cfed4f6a45d'
    'tesis-otopark.jpg'     = 'photo-1502672260266-1c1ef2d93688'
    'tesis-salon.jpg'       = 'photo-1534751516642-a1af1ef26a56'
    'trainer-action.jpg'    = 'photo-1571019614242-c5c5dee9f50b'
    'dus-sauna.jpg'         = 'photo-1552321554-5fefe8c9ef14'
    'kafe.jpg'              = 'photo-1554118811-1e0d58224f24'
    'otopark.jpg'           = 'photo-1590674899484-d5640e854abe'
    'spinning-class.jpg'    = 'photo-1541625602330-2277a4c46182'
}

$names = @()
foreach ($entry in $images.GetEnumerator()) {
    $name = $entry.Key
    $id = $entry.Value
    $width = if ($name -like 'antrenor-*') { 800 } else { 1400 }
    $url = "https://images.unsplash.com/${id}?w=${width}&q=82&fit=crop&auto=format"
    $target = Join-Path $dest $name
    if (-not (Test-Path $target)) {
        $done = $false
        for ($attempt = 1; $attempt -le 4 -and -not $done; $attempt++) {
            try {
                Invoke-WebRequest -Uri $url -OutFile $target -TimeoutSec 45 -UseBasicParsing
                $done = $true
            } catch {
                Start-Sleep -Seconds (2 * $attempt)
            }
        }
        if (-not $done) { throw "Indirilemedi: $name" }
    }
    $names += $name
    Write-Output "OK $name $((Get-Item $target).Length) bytes"
    Start-Sleep -Milliseconds 400
}

$manifest = 'C:\xampp\htdocs\proje\tests\assets-manifest.json'
$json = $names | ConvertTo-Json -Depth 2
[System.IO.File]::WriteAllText($manifest, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "TOTAL=$($names.Count)"
