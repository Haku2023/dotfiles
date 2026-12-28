# Toggle Hover Points On in ParaView

try:
    from qtpy.QtWidgets import QApplication
except Exception:
    from PyQt5.QtWidgets import QApplication

app = QApplication.instance()

target_keywords = [
    "Hover Points",
    "Hover Points On",
]

found = False

for widget in app.allWidgets():
    for action in widget.actions():
        text = action.text().replace("&", "")
        tooltip = action.toolTip().replace("&", "")

        if any(k in text or k in tooltip for k in target_keywords):
            action.trigger()
            found = True
            break
    if found:
        break

if not found:
    print("Could not find the Hover Points action. Make sure a Render View is active.")
