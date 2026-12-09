# check-card.ps1
# Kiem tra the co dap ung yeu cau cycle Sourcing Meta/Facebook hay khong.
#
#   powershell -ExecutionPolicy Bypass -File .\check-card.ps1
#
# Script hoi so the va han the, sau do kiem tra:
#   1. Do dai so the (16 so)
#   2. Luhn checksum (so the co hop le ve mat dinh dang)
#   3. Mang the (Visa / Mastercard / Napas noi dia ...)
#   4. Han the con >= 12 thang (vi PI bi giu 1 nam)
#
# An toan: chi giu trong bo nho, KHONG ghi file, KHONG in so the day du
#          (chi hien 4 so cuoi). Khong gui di dau ca.

[CmdletBinding()]
param(
    # Tuy chon: truyen san de khong phai nhap lai. Luu y: tham so tren command line
    # co the bi ghi vao lich su PowerShell -> cach an toan nhat la bo trong va nhap khi duoc hoi.
    [string]$CardNumber,
    [string]$Expiry
)

$ErrorActionPreference = 'Stop'

$fail = 0
$warn = 0

function Line($status, $text, $color) {
    Write-Host ("  [{0}] {1}" -f $status, $text) -ForegroundColor $color
}

Write-Host ""
Write-Host "=== KIEM TRA THE (Sourcing Meta/Facebook) ===" -ForegroundColor Cyan
Write-Host "Chi nhap so the tren may nay. Khong luu, khong gui di dau."
Write-Host ""

# --- 1. So the -------------------------------------------------------------
if ($CardNumber) {
    $num = $CardNumber
}
else {
    $sec = Read-Host -Prompt 'Nhap so the (16 so, khong khoang trang)' -AsSecureString
    $num = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec)
    )
}
$num = ($num -replace '\D', '')

if ($num.Length -eq 0) {
    Write-Host "Khong nhap so the - dung lai." -ForegroundColor Red
    exit 1
}

$last4 = $num.Substring([Math]::Max(0, $num.Length - 4))
Write-Host ""
Write-Host ("So the: **** **** **** {0}  ({1} so)" -f $last4, $num.Length)
Write-Host ""

# Do dai
if ($num.Length -eq 16) {
    Line 'PASS' 'Do dai 16 so' 'Green'
}
else {
    Line 'WARN' ("Do dai {0} so (Visa/Mastercard thuong la 16)" -f $num.Length) 'Yellow'
    $warn++
}

# Luhn
$sum = 0
$alt = $false
for ($i = $num.Length - 1; $i -ge 0; $i--) {
    $d = [int]::Parse($num[$i])
    if ($alt) {
        $d *= 2
        if ($d -gt 9) { $d -= 9 }
    }
    $sum += $d
    $alt = -not $alt
}

if ($sum % 10 -eq 0) {
    Line 'PASS' 'Luhn checksum hop le (so the khong bi go sai)' 'Green'
}
else {
    Line 'FAIL' 'Luhn checksum KHONG hop le - nhap lai hoac the bi go sai' 'Red'
    $fail++
}

# --- 2. Mang the -----------------------------------------------------------
$prefix = $num.Substring(0, [Math]::Min(6, $num.Length))
$network = $null

if ($num.StartsWith('9704')) {
    $network = 'Napas (the noi dia)'
    Line 'FAIL' ("Day la the NAPAS noi dia (dau $prefix) - KHONG dung duoc cho cycle nay") 'Red'
    $fail++
}
elseif ($num.StartsWith('4')) {
    $network = 'Visa'
    Line 'PASS' 'Mang the: VISA' 'Green'
}
elseif ($num.StartsWith('5') -or $num.StartsWith('2')) {
    $network = 'Mastercard'
    Line 'WARN' 'Mang the: Mastercard - cycle nay can VISA' 'Yellow'
    $warn++
}
elseif ($num.StartsWith('3')) {
    $network = 'Amex/JCB'
    Line 'WARN' ("Mang the: {0} - cycle nay can VISA" -f $num.Substring(0,2)) 'Yellow'
    $warn++
}
else {
    $network = 'Khong xac dinh'
    Line 'WARN' 'Khong nhan dang duoc mang the tu 6 so dau' 'Yellow'
    $warn++
}

# --- 3. Han the ------------------------------------------------------------
Write-Host ""
if ($Expiry) {
    $exp = $Expiry
}
else {
    $exp = Read-Host -Prompt 'Nhap han the tren mat the (dinh dang MM/YY, vi du 09/28)'
}

if ($exp -match '^\s*(\d{1,2})\s*[/\-\s]\s*(\d{2}|\d{4})\s*$') {
    $m = [int]$Matches[1]
    $y = [int]$Matches[2]
    if ($y -lt 100) { $y += 2000 }

    if ($m -lt 1 -or $m -gt 12) {
        Line 'FAIL' ("Thang {0} khong hop le" -f $m) 'Red'
        $fail++
    }
    else {
        $now = Get-Date
        $monthsLeft = ($y * 12 + $m) - ($now.Year * 12 + $now.Month)
        Line 'PASS' ("Han the {0:D2}/{1} - con khoang {2} thang" -f $m, ($y % 100), $monthsLeft) 'Green'

        if ($monthsLeft -lt 0) {
            Line 'FAIL' 'The DA HET HAN - khong dung duoc' 'Red'
            $fail++
        }
        elseif ($monthsLeft -lt 12) {
            Line 'WARN' ("Chi con {0} thang - PI bi giu 1 nam, nen doi the moi truoc khi accept" -f $monthsLeft) 'Yellow'
            $warn++
        }
        else {
            Line 'PASS' 'Du han de giu PI trong 1 nam' 'Green'
        }
    }
}
else {
    Line 'WARN' 'Khong doc duoc han the - kiem tra lai tren mat the' 'Yellow'
    $warn++
}

# --- 4. Ket luan -----------------------------------------------------------
Write-Host ""
Write-Host "=== KET LUAN ===" -ForegroundColor Cyan

if ($fail -gt 0) {
    Write-Host ("  CO {0} LOI NGHIEM TRONG - KHONG duoc accept slot voi the nay." -f $fail) -ForegroundColor Red
}
elseif ($warn -gt 0) {
    Write-Host ("  Hop le, nhung co {0} canh bao - xem lai truoc khi accept slot." -f $warn) -ForegroundColor Yellow
}
else {
    Write-Host "  The dap ung yeu cau dinh dang cua cycle." -ForegroundColor Green
}

Write-Host ""
Write-Host "Script KHONG kiem tra duoc (phai tu lam):" -ForegroundColor DarkGray
Write-Host "  - The da kich hoat chua" -ForegroundColor DarkGray
Write-Host "  - Da bat thanh toan truc tuyen / quoc te chua (kiem tra app VietinBank)" -ForegroundColor DarkGray
Write-Host "  - Da tung nop cho Meta/Facebook chua" -ForegroundColor DarkGray
Write-Host "  - So du / han muc hien tai" -ForegroundColor DarkGray
Write-Host ""

if ($fail -gt 0) { exit 1 }
exit 0
