#!/usr/bin/env python
# encrypt-xlsx.py
# Ma hoa file Excel (.xlsx / .xls) bang mat khau, dung LibreOffice + UNO.
# Chay bang Python di kem LibreOffice:
#   "C:\Program Files\LibreOffice\program\python.exe" encrypt-xlsx.py <input> <output> <password>
#
# Vi du:
#   & "C:\Program Files\LibreOffice\program\python.exe" .\encrypt-xlsx.py `
#       "$env:USERPROFILE\Downloads\template-filled.xlsx" `
#       "$env:USERPROFILE\Downloads\PI-encrypted.xlsx" `
#       "MatKhauManh123!"
#
# Sau khi chay, kiem tra lai bang:
#   powershell -ExecutionPolicy Bypass -File .\verify-encryption.ps1 -Path <output>

import os
import subprocess
import sys
import tempfile
import time

SOFFICE = r"C:\Program Files\LibreOffice\program\soffice.exe"
PORT = 2002

FILTERS = {
    ".xlsx": "Calc MS Excel 2007 XML",
    ".xls": "MS Excel 97",
}


def die(msg):
    print("FAIL: " + msg, file=sys.stderr)
    sys.exit(1)


def main():
    if len(sys.argv) not in (3, 4):
        print(__doc__ or "usage: encrypt-xlsx.py <input> <output> <password>")
        sys.exit(2)

    src, dst = sys.argv[1], sys.argv[2]
    if len(sys.argv) == 4:
        password = sys.argv[3]
    else:
        # cho phep truyen mat khau qua bien moi truong de khong lo tren command line
        password = os.environ.get("PI_PASSWORD", "")

    if not os.path.isfile(src):
        die("khong tim thay file dau vao: " + src)

    ext = os.path.splitext(dst)[1].lower()
    if ext not in FILTERS:
        die("dinh dang dau ra phai la .xlsx hoac .xls (dang la '%s')" % ext)

    if len(password) < 8:
        die("mat khau phai tu 8 ky tu tro len")

    if not os.path.isfile(SOFFICE):
        die("khong tim thay LibreOffice tai " + SOFFICE)

    profile = tempfile.mkdtemp(prefix="lo_encrypt_")
    proc = subprocess.Popen(
        [
            SOFFICE,
            "-env:UserInstallation=file:///" + profile.replace("\\", "/"),
            "--headless",
            "--invisible",
            "--nologo",
            "--norestore",
            "--nodefault",
            "--accept=socket,host=127.0.0.1,port=%d;urp;StarOffice.ComponentContext" % PORT,
        ],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )

    try:
        ctx = connect()
        doc = None
        try:
            doc = open_doc(ctx, src)
            save_encrypted(ctx, doc, dst, password, ext)
        finally:
            if doc is not None:
                try:
                    doc.close(True)
                except Exception:
                    pass
            try:
                desktop(ctx).terminate()
            except Exception:
                pass
    finally:
        try:
            proc.wait(timeout=30)
        except Exception:
            proc.kill()

    size = os.path.getsize(dst)
    print("PASS: da tao file ma hoa")
    print("  output : " + dst)
    print("  size   : {:,} bytes".format(size))
    print("")
    print("Buoc tiep theo:")
    print("  1. Kiem tra: verify-encryption.ps1 -Path \"" + dst + "\"")
    print("  2. Gui passcode qua email")
    print("  3. Upload file nay qua Drive Form")
    print("  4. Xoa ban plaintext")


def connect(timeout=90):
    import uno

    local = uno.getComponentContext()
    resolver = local.ServiceManager.createInstanceWithContext(
        "com.sun.star.bridge.UnoUrlResolver", local
    )
    url = "uno:socket,host=127.0.0.1,port=%d;urp;StarOffice.ComponentContext" % PORT
    deadline = time.time() + timeout
    last = None
    while time.time() < deadline:
        try:
            return resolver.resolve(url)
        except Exception as exc:  # noqa: BLE001
            last = exc
            time.sleep(0.5)
    die("khong ket noi duoc LibreOffice: %s" % last)


def desktop(ctx):
    return ctx.ServiceManager.createInstanceWithContext(
        "com.sun.star.frame.Desktop", ctx
    )


def open_doc(ctx, path):
    import uno
    from com.sun.star.beans import PropertyValue

    url = uno.systemPathToFileUrl(os.path.abspath(path))
    hidden = PropertyValue()
    hidden.Name = "Hidden"
    hidden.Value = True
    return desktop(ctx).loadComponentFromURL(url, "_blank", 0, (hidden,))


def save_encrypted(ctx, doc, path, password, ext):
    import uno
    from com.sun.star.beans import PropertyValue

    def prop(name, value):
        p = PropertyValue()
        p.Name = name
        p.Value = value
        return p

    url = uno.systemPathToFileUrl(os.path.abspath(path))
    args = (
        prop("FilterName", FILTERS[ext]),
        prop("Overwrite", True),
        prop("Password", password),
    )
    doc.storeToURL(url, args)


if __name__ == "__main__":
    main()
