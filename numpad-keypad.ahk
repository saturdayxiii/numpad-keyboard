#Requires AutoHotkey v2.0

; ============================================================
; NUMPAD KEYBOARD
;
; Physical layout:
;
;   0 | 1 | 4 | 7 | NumLock
;  00 | 2 | 5 | 8 | /
;   . | 3 | 6 | 9 | *
; Enter (wide)   | + | - | Backspace
;
; Resting fingers:
;   . | 2 | 5 | 8 | Backspace
;
; NumpadSub (-) is the permanent modifier.
; Suspend/resume: hold NumpadSub + Backspace.
;
; 00 repeats the 0 mapping; 0 = L on the main layer.
; ============================================================


; ============================================================
; NUMLOCK ON — LETTERS
; ============================================================

Numpad0::l
Numpad1::u
Numpad4::i
Numpad7::g

Numpad2::t
Numpad5::a
Numpad8::o

NumpadDot::e
Numpad3::d
Numpad6::h
Numpad9::f


; ============================================================
; NUMLOCK OFF — LETTERS
; C/V/Z are together; X is adjacent to Z.
; ============================================================

NumpadIns::p
NumpadEnd::b
NumpadLeft::j
NumpadHome::c

NumpadDown::w
NumpadClear::m
NumpadUp::v

NumpadDel::q
NumpadPgdn::k
NumpadRight::x
NumpadPgup::z


; ============================================================
; LAYER-INDEPENDENT LETTERS
; These are the bridge letters.
; ============================================================

NumpadDiv::n
NumpadMult::s
NumpadEnter::y
NumpadAdd::r

; ============================================================
; SPECIAL
; ============================================================

; Modifier layer
NumpadSub & NumpadDiv::Tab
NumpadSub & NumpadMult::Backspace
NumpadSub & NumpadEnter::Ctrl
NumpadSub & NumpadAdd::Shift


NumpadSub & Numpad0::CapsLock
NumpadSub & NumpadIns::Alt
Backspace::Space

; ============================================================
; SUB LAYER — SYMBOLS
; ============================================================

NumpadSub & Numpad1::@
NumpadSub & Numpad4::#
NumpadSub & Numpad7::^

NumpadSub & Numpad2::[
NumpadSub & Numpad5::'
NumpadSub & Numpad8::]

NumpadSub & NumpadDot::,
NumpadSub & Numpad3::(
NumpadSub & Numpad6:::
NumpadSub & Numpad9::)

NumpadSub & NumpadEnd::=
NumpadSub & NumpadLeft::\
NumpadSub & NumpadHome::$

NumpadSub & NumpadDown::`{
NumpadSub & NumpadClear::"
NumpadSub & NumpadUp::}
NumpadSub & NumpadDel::?

NumpadSub & NumpadPgdn::<
NumpadSub & NumpadRight::`;
NumpadSub & NumpadPgup::>


; ============================================================
; SUSPEND
; ============================================================

#SuspendExempt

NumpadSub::
{
    if A_IsSuspended
        Send "{NumpadSub}"
}

#SuspendExempt False

#SuspendExempt

NumpadSub & BackSpace::
{
    global layoutGui, layoutVisible, lastSubState

    layoutGui.Hide()
    layoutVisible := false
    lastSubState := false

    Suspend

    ; Read NumLock's current Windows toggle state
    numLockState := GetKeyState("NumLock")

    layoutState := A_IsSuspended ? "OFF" : "ON"

    ToolTipGui := Gui("+AlwaysOnTop -Caption +ToolWindow")
    ToolTipGui.BackColor := numLockState ? "245A35" : "7A2929"
    ToolTipGui.SetFont("s10 cFFFFFF", "Segoe UI")
    ToolTipGui.AddText(, "Layout: " layoutState "`nNumLock: " (numLockState ? "ON" : "OFF"))
    ToolTipGui.Show("NoActivate")
    SetTimer(() => ToolTipGui.Destroy(), -2000)
}

#SuspendExempt False


; ============================================================
; REFERENCE GUI
; ============================================================

global layoutGui := Gui(
    "+AlwaysOnTop -MinimizeBox -MaximizeBox -Caption +ToolWindow +E0x20",
    "Numpad Keyboard Reference"
)

WinSetTransparent(175, layoutGui)

layoutGui.BackColor := "FFFFFF"
layoutGui.SetFont("s15 c000000", "Segoe UI")


; ------------------------------------------------------------
; TITLE
; ------------------------------------------------------------

layoutGui.AddText(
    "xm ym w600 h30 Center",
    "NUMPAD KEYBOARD REFERENCE"
)


; ============================================================
; NUMLOCK ON
; ============================================================

layoutGui.AddGroupBox(
    "xm y+10 w360 h330",
    "          NUMLOCK ON "
)

layoutGui.AddText(
    "xp+15 yp+35",
    "  L      U       I      G      NL`n"
    "  LL     T      A      O      N`n"
    "  E      D      H      F      S`n"
    "  Y               R   MOD   SPC`n"
    "`n"
    "----- MODIFIER LAYER -----`n"
    "`n"
    " CAPS   @      #       ^      NL`n"
    "             [         '       ]      TAB`n"
    "     ,       (         :       )     BKSP`n"
    " CTRL       SHIFT    MOD     OFF"
)


; ============================================================
; NUMLOCK OFF
; ============================================================

layoutGui.AddGroupBox(
    "x+20 ym+40 w260 h330",
    "          NUMLOCK OFF "
)

layoutGui.AddText(
    "xp+15 yp+35",
    "  P      B      J      C      NL`n"
    "         W     M      V      N`n"
    "  Q      K      X      Z      S`n"
    "  Y               R   MOD   SPC`n"
    "`n"
    "----- MODIFIER LAYER -----`n"
    "`n"
    " ALT    =      \      $       NL`n"
    "            {      `"       }       TAB`n"
    "   ?       <      `;       >      BKSP`n"
    " CTRL       SHIFT    MOD     OFF"
)


; ============================================================
; GUI STATE
; ============================================================

global layoutVisible := false
global lastSubState := false


; ============================================================
; WATCH ONLY THE SUB KEY
; ============================================================

SetTimer WatchSub, 30

WatchSub()
{
    global layoutGui, layoutVisible, lastSubState

    ; Never display the reference when the layout is suspended.
    if A_IsSuspended
    {
        if layoutVisible
        {
            layoutGui.Hide()
            layoutVisible := false
        }

        lastSubState := false
        return
    }

    subState := GetKeyState("NumpadSub", "P")

    if (subState = lastSubState)
        return

    lastSubState := subState

    if subState
    {
        if !layoutVisible
        {
            layoutVisible := true
            layoutGui.Show("NA")
        }
    }
    else if layoutVisible
    {
        layoutVisible := false
        layoutGui.Hide()
    }
}
