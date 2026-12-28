"""
RunShortcutSequence.py

ParaView macro: trigger several existing ParaView shortcuts in sequence.

Example:
    If you already assigned ParaView shortcuts:
        A -> some ParaView action
        B -> another ParaView action
        C -> another ParaView action

    This macro sends:
        A, then B, then C

Windows-only, because it uses ctypes to send keyboard events.

Edit SHORTCUT_SEQUENCE below.
"""

import time
import ctypes

# ============================================================
# EDIT HERE
# ============================================================

SHORTCUT_SEQUENCE = [
    "Ctrl+Shift+3",
    "Ctrl+Shift+4",
    "Ctrl+Shift+5",
]

DELAY_BETWEEN_SHORTCUTS = 0.05

# ============================================================


user32 = ctypes.windll.user32

KEYEVENTF_KEYUP = 0x0002

VK = {
    "ctrl": 0x11,
    "control": 0x11,
    "shift": 0x10,
    "alt": 0x12,
    "enter": 0x0D,
    "return": 0x0D,
    "esc": 0x1B,
    "escape": 0x1B,
    "space": 0x20,
    "tab": 0x09,
    "left": 0x25,
    "up": 0x26,
    "right": 0x27,
    "down": 0x28,
    "f1": 0x70,
    "f2": 0x71,
    "f3": 0x72,
    "f4": 0x73,
    "f5": 0x74,
    "f6": 0x75,
    "f7": 0x76,
    "f8": 0x77,
    "f9": 0x78,
    "f10": 0x79,
    "f11": 0x7A,
    "f12": 0x7B,
}


def _vk_for_key(key):
    key = key.lower().strip()

    if key in VK:
        return VK[key]

    # Single letter or digit
    if len(key) == 1:
        ch = key.upper()
        if "A" <= ch <= "Z" or "0" <= ch <= "9":
            return ord(ch)

    raise ValueError("Unsupported key: %r" % key)


def key_down(vk):
    user32.keybd_event(vk, 0, 0, 0)


def key_up(vk):
    user32.keybd_event(vk, 0, KEYEVENTF_KEYUP, 0)


def tap_key(key):
    vk = _vk_for_key(key)
    key_down(vk)
    time.sleep(0.04)
    key_up(vk)


def send_shortcut(shortcut):
    """
    Supported examples:
        "a"
        "b"
        "ctrl+shift+1"
        "ctrl+alt+y"
        "alt+v"
        "f11"
        "ctrl+f11"
    """
    parts = [p.strip().lower() for p in shortcut.split("+") if p.strip()]

    modifiers = []
    normal_keys = []

    for p in parts:
        if p in ("ctrl", "control", "shift", "alt"):
            modifiers.append(p)
        else:
            normal_keys.append(p)

    if len(normal_keys) != 1:
        raise ValueError("Shortcut must contain exactly one normal key: %r" % shortcut)

    # Press modifiers
    for m in modifiers:
        key_down(_vk_for_key(m))
        time.sleep(0.02)

    # Tap main key
    tap_key(normal_keys[0])

    # Release modifiers in reverse order
    for m in reversed(modifiers):
        time.sleep(0.02)
        key_up(_vk_for_key(m))


# Give ParaView a moment after launching the macro
time.sleep(0.08)

for shortcut in SHORTCUT_SEQUENCE:
    send_shortcut(shortcut)
    time.sleep(DELAY_BETWEEN_SHORTCUTS)
