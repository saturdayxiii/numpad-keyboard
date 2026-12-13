# numpad-keyboard

*An [AutoHotkey v2](https://www.autohotkey.com/) script for using a number pad as a one-handed keyboard.*

Turn your numpad 90° clockwise. There you go.

**Now vibecoded with a new button layout!**

![Button layout reference](https://raw.githubusercontent.com/saturdayxiii/numpad-keyboard/refs/heads/main/numpad-keyboard-v2-ref.webp)

---

## 📦 Install

**Manual:** install [AutoHotkey](https://www.autohotkey.com/) version 2, then run the `.ahk` file from this repo.

**Scoop:** if you use [Scoop](https://scoop.sh/), run:

```sh
scoop install https://raw.githubusercontent.com/saturdayxiii/numpad-keyboard/main/numpad-keyboard.json
```

---

## 🔢 The numpad

**This script was written specifically for this one:**

<a href="https://www.amazon.ca/gp/product/B018EEYK18"><img src="https://m.media-amazon.com/images/I/61M5KRe5MTL._AC_SL1500_.jpg" width="300" alt="The numpad this script was written for"></a>

Other pads are usable, but they may have different keys or behave differently. In particular, the <kbd>5</kbd> key might not send anything when Num Lock is off.

> [!NOTE]
> Even with this numpad, I couldn't get the script to detect the <kbd>00</kbd> button. It just types whatever is mapped to <kbd>Numpad0</kbd> twice, so "L" seems like the best choice for that spot.

---

## ⌨️ Usage tips

The **modifier key** is <kbd>NumpadSub</kbd>, the usual dash/minus key.

| To do this | Do this |
| --- | --- |
| Suspend the script | Hold **modifier** + press <kbd>Backspace</kbd> |
| Type one capital letter | Turn Caps Lock on, type the letter, turn it off |

### Shift only works on half the letters

That's just how number pads work: Shift deactivates Num Lock, or something. Use Caps Lock for capitals.

The **Shift key combo** is still handy alongside the mouse, for things like multi-select or horizontal scrolling (depending on the app).

### Missing keys? Double keys?

Yes. Some are. Chosen based on my use case. Like, rerouting backspace and duplicating it across layers might seem wasteful, but I found it extremely useful for how much I need it.
Conversely, some specialty characters are not useful to me, you might want to edit the script to include ones you need.
Remember that suspending the script gives you all the buttons found on your default numpad.

### Ctrl, Shift, and Alt are tricky

Say you want to copy or paste something. This has worked best for me:

1. Check that the numpad is on the right layout, so that pressing the key really does type `c`.
2. Hold the **modifier** key.
3. Hold the **Ctrl** key (currently <kbd>Enter</kbd> on the numpad, if I've remembered to update this readme).
4. Let go of the modifier key.
5. While still holding Ctrl, swiftly press `c` (or `v`).

### Stuck keys

Sometimes Ctrl (and probably Shift and Alt too) gets stuck "on" even though nothing is being pressed. Press that key combo again to release it.

---

## 🎬 Demo

A terrible demo of an older layout:

[![Video demo of an older layout](https://i3.ytimg.com/vi/52c01fJGBLw/hqdefault.jpg)](https://www.youtube.com/watch?v=52c01fJGBLw)
