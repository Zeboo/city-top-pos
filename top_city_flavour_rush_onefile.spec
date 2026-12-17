from pathlib import Path

project = Path(SPECPATH)
a = Analysis(
    [str(project / "app/flavour_rush_offline.py")],
    pathex=[str(project)],
    binaries=[],
    datas=[(str(project / "app/web"), "app/web"),
           (str(project / "app/resources"), "app/resources")],
    hiddenimports=["uvicorn.logging", "uvicorn.loops.auto", "uvicorn.protocols.http.auto",
                   "uvicorn.protocols.websockets.auto", "uvicorn.lifespan.on"],
    hookspath=[], hooksconfig={}, runtime_hooks=[], excludes=["psycopg"], noarchive=False,
)
from PyInstaller.utils.hooks import collect_all
qt_datas, qt_binaries, qt_hiddenimports = collect_all("PySide2")
datas = a.datas + [(src, dest, "DATA") for src, dest in qt_datas]
binaries = a.binaries + [(src, dest, "BINARY") for src, dest in qt_binaries]
hiddenimports = (a.hiddenimports or []) + qt_hiddenimports + [
    "PySide2.QtCore", "PySide2.QtGui", "PySide2.QtWidgets",
    "PySide2.QtPrintSupport", "PySide2.QtWebChannel", "PySide2.QtWebEngineWidgets",
]
pyz = PYZ(a.pure)
exe = EXE(pyz, a.scripts, binaries, datas, [], name="FlavourRushPulaoPOSOffline",
          debug=False, strip=False, upx=False, console=False,
          icon=str(project / "app/resources/flavour_rush.ico"))
