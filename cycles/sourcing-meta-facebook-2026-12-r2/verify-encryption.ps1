# verify-encryption.ps1
# Kiểm tra file Excel đã được mã hoá bằng mật khẩu thật hay chưa, TRƯỚC khi upload.
#
# Cách dùng:
#   powershell -ExecutionPolicy Bypass -File .\verify-encryption.ps1 -Path "C:\path\to\file.xlsx"
#
# Kết quả:
#   PASS  -> file đã mã hoá (Office Agile Encryption) - được phép upload
#   FAIL  -> file CHƯA mã hoá (chỉ là zip OOXML) - KHÔNG được upload
#
# Ghi chú: file Office có mật khẩu là OLE compound file, magic bytes D0 CF 11 E0 A1 B1 1A E1.
#          File .xlsx không mã hoá là zip, magic bytes 50 4B ("PK").
#          Script chỉ đọc 8 byte đầu, không đọc/không in nội dung thẻ.

param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

$ErrorActionPreference = 'Stop'

function Fail($msg) {
    Write-Host "FAIL: $msg" -ForegroundColor Red
    exit 1
}

function Pass($msg) {
    Write-Host "PASS: $msg" -ForegroundColor Green
    exit 0
}

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    Fail "Khong tim thay file: $Path"
}

$item = Get-Item -LiteralPath $Path
$ext = $item.Extension.ToLowerInvariant()

Write-Host "File     : $($item.Name)"
Write-Host ("Size     : {0:N0} bytes" -f $item.Length)
Write-Host "Modified : $($item.LastWriteTime)"
Write-Host ""

if ($ext -notin @('.xlsx', '.xls')) {
    Fail "Sai dinh dang '$ext' - chi chap nhan .xlsx hoac .xls"
}

if ($item.Length -lt 8) {
    Fail "File qua nho, khong phai file Excel hop le"
}

$fs = [System.IO.File]::OpenRead($item.FullName)
try {
    $buf = New-Object byte[] 8
    $read = $fs.Read($buf, 0, 8)
}
finally {
    $fs.Dispose()
}

if ($read -lt 8) {
    Fail "Khong doc duoc header file"
}

$hex = ($buf | ForEach-Object { $_.ToString('X2') }) -join ' '

# OLE compound file = da ma hoa
$oleHeader = @(0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1)
$isOle = $true
for ($i = 0; $i -lt 8; $i++) {
    if ($buf[$i] -ne $oleHeader[$i]) { $isOle = $false; break }
}

# ZIP = chua ma hoa
$isZip = ($buf[0] -eq 0x50 -and $buf[1] -eq 0x4B)

Write-Host "Header   : $hex"
Write-Host ""

if ($isOle) {
    Write-Host "Trang thai: DA MA HOA (password-protected Office file)" -ForegroundColor Green
    Write-Host ""
    Write-Host "Buoc tiep theo:"
    Write-Host "  1. Gui passcode qua email theo huong dan cycle"
    Write-Host "  2. Upload chinh file nay qua Drive Form"
    Write-Host "  3. Xoa ban plaintext tren may"
    Pass "File san sang upload"
}

if ($isZip) {
    Write-Host "Trang thai: CHUA MA HOA (zip OOXML thong thuong)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Hay mo file bang Excel / LibreOffice va luu lai voi mat khau:"
    Write-Host "  Excel       : File > Info > Protect Workbook > Encrypt with Password"
    Write-Host "  LibreOffice : File > Save As > tick 'Save with password' > Save"
    Fail "File chua duoc bao ve bang mat khau - KHONG duoc upload"
}

Fail "Header khong nhan dang duoc ($hex) - kiem tra lai file"
