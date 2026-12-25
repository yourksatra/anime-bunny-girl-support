from pathlib import Path
import os
import re
import sys

shell_dir = Path(os.environ.get("OMARCHY_PATH") or "/usr/share/omarchy") / "shell"
stock = (shell_dir / "startup-cover.qml").read_text()
loader = r"(?ms)^        Loader \{\n          id: logo\n.*?^        \}"
image = """        Image {
          id: logo
          visible: !root.setupPicture
          anchors.centerIn: parent
          width: Math.min(180 * cover.splashUnit, parent.width)
          height: width
          fillMode: Image.PreserveAspectFit
          smooth: false
          source: "file:///var/lib/omarchy/login/shutdown.png"
        }"""
cover, count = re.subn(loader, image, stock)
if count != 1 or "cover.splashUnit" not in stock or "root.setupPicture" not in stock:
    sys.exit("The installed Omarchy startup cover has an unsupported layout.")
Path(sys.argv[1]).write_text(cover)
