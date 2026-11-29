$php = 'C:\xampp\php\php.exe'
$root = 'C:\xampp\htdocs\proje'
$errors = 0
$files = @()
$files += Get-ChildItem "$root\wp-content\plugins\elite-fitness-core" -Recurse -Filter *.php
$files += Get-ChildItem "$root\wp-content\themes\elite-fitness" -Recurse -Filter *.php
$files += Get-ChildItem "$root\tests" -Filter *.php
foreach ($file in $files) {
    $output = & $php -l $file.FullName 2>&1
    if ($output -notmatch 'No syntax errors detected') {
        Write-Output "LINT_FAIL: $($file.FullName)"
        Write-Output $output
        $errors++
    }
}
Write-Output "LINT checked=$($files.Count) errors=$errors"
if ($errors -gt 0) { exit 1 }
