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
pyz = PYZ(a.pure)
exe = EXE(pyz, a.scripts, a.binaries, a.datas, [], name="FlavourRushPulaoPOSOffline",
          debug=False, strip=False, upx=False, console=False,
          icon=str(project / "app/resources/top_city_pos.ico"))
