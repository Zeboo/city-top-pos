"""Flavour Rush entry point for its isolated offline POS installation."""
import os

os.environ["TOP_CITY_BRAND"] = "Flavour Rush"
COUNTER = os.getenv("FLAVOUR_RUSH_COUNTER", "pulao").strip().lower()
if COUNTER not in {"pulao", "fastfood"}:
    COUNTER = "pulao"
os.environ["TOP_CITY_BRANCH_ID"] = "FlavourRush-" + COUNTER.title()
os.environ["TOP_CITY_MENU_PROFILE"] = COUNTER
os.environ["TOP_CITY_UPDATE_PREFIX"] = "FlavourRush-" + COUNTER.title() + "-"
os.environ["TOP_CITY_UPDATE_MANIFEST_URL"] = "https://example.invalid/flavour-rush/" + COUNTER + "/update.json"

from app.offline_web_client_legacy import *  # noqa: F401,F403,E402

APP_ICON = Path(__file__).resolve().parent / "resources" / "flavour_rush.ico"

if __name__ == "__main__":
    import sys
    from PySide2.QtGui import QIcon
    from PySide2.QtWidgets import QApplication

    LOCAL_ROOT.mkdir(parents=True, exist_ok=True)
    logging.basicConfig(filename=str(LOCAL_ROOT / ("FlavourRush-" + COUNTER.title() + ".log")), level=logging.INFO,
                        format="%(asctime)s %(levelname)s %(message)s")
    qt_app = QApplication(sys.argv)
    qt_app.setApplicationName("Flavour Rush POS Offline")
    qt_app.setOrganizationName("FlavourRush-" + COUNTER.title())
    qt_app.setWindowIcon(QIcon(str(APP_ICON)))
    qt_app.setStyle("Fusion")
    window = OfflineWindow()
    window.show()
    sys.exit(qt_app.exec_())
