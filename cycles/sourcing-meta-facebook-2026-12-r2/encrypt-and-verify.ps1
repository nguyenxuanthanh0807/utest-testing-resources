# encrypt-and-verify.ps1
# Ma hoa file Excel bang mat khau (qua LibreOffice) va kiem tra lai ngay.
#
# Cach dung:
#   powershell -ExecutionPolicy Bypass -File .\encrypt-and-verify.ps1 `
#       -InputFile "$env:USERPROFILE\Downloads\template-filled.xlsx"
#
#   -OutputFile : tuy chon, mac dinh = <ten-file>-encrypted.xlsx cung thu muc
#   Mat khau duoc hoi kin (khong hien tren man hinh, khong luu vao history)
#
# Sau khi xong: gui passcode qua email, upload file da ma hoa, xoa ban plaintext.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [string]$OutputFile
)

$ErrorActionPreference = 'Stop'

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$pyExe = 'C:\Program Files\LibreOffice\program\python.exe'
$pyScript = Join-Path $here 'encrypt-xlsx.py'
$verifier = Join-Path $here 'verify-encryption.ps1'

if (-not (Test-Path -LiteralPath $InputFile)) {
    throw "Khong tim thay file dau vao: $InputFile"
}

if (-not (Test-Path -LiteralPath $pyExe)) {
    throw "Khong tim thay Python cua LibreOffice: $pyExe"
}

$InputFile = (Resolve-Path -LiteralPath $InputFile).Path

if (-not $OutputFile) {
    $dir = Split-Path -Parent $InputFile
    $base = [System.IO.Path]::GetFileNameWithoutExtension($InputFile)
    $ext = [System.IO.Path]::GetExtension($InputFile)
    if ($ext -notin @('.xlsx', '.xls')) { $ext = '.xlsx' }
    $OutputFile = Join-Path $dir "$base-encrypted$ext"
}

Write-Host "Input  : $InputFile"
Write-Host "Output : $OutputFile"
Write-Host ""

$secure = Read-Host -Prompt 'Nhap mat khau (>= 8 ky tu)' -AsSecureString
$plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
)

if ($plain.Length -lt 8) {
    throw "Mat khau phai tu 8 ky tu tro len"
}

$confirm = Read-Host -Prompt 'Nhap lai mat khau' -AsSecureString
$plain2 = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($confirm)
)

if ($plain -ne $plain2) {
    throw "Mat khau nhap lai khong khop"
}

$env:PI_PASSWORD = $plain
try {
    & $pyExe $pyScript $InputFile $OutputFile
    if ($LASTEXITCODE -ne 0) {
        throw "Ma hoa that bai (exit $LASTEXITCODE)"
    }
}
finally {
    Remove-Item Env:\PI_PASSWORD -ErrorAction SilentlyContinue
    $plain = $null
    $plain2 = $null
}

Write-Host ""
& powershell -NoProfile -ExecutionPolicy Bypass -File $verifier -Path $OutputFile
$verifyCode = $LASTEXITCODE

Write-Host ""
if ($verifyCode -eq 0) {
    Write-Host "XONG. File da ma hoa va kiem tra thanh cong." -ForegroundColor Green
    Write-Host "Nho: gui passcode qua email, upload file nay, roi XOA ban plaintext."
}
else {
    Write-Host "CANH BAO: kiem tra that bai - KHONG upload file nay." -ForegroundColor Red
    exit 1
}
