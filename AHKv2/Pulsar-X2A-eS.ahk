#Requires AutoHotkey >=2.0

appTitle := "Pulsar X2A eS - Custom"
appDesc := "Custom key bindings for Pulsar X2A eS.`n`n" .
    "Back:`n" .
    "- XButton1 + WheelUp|WheelDown → Horizontal Scroll`n`n" .
    "Forward:`n" .
    "- XButton2 + WheelUp|WheelDown → Zoom`n" .
    "- XButton2 → Reset Zoom`n`n" .
    "Author: kakaiba-talaga`n" .
    "License: GPL-3.0-or-later`n" .
    "Repository: https://github.com/kakaiba-talaga/AutoHotkey-Scripts"

try
{
    ahVersion := FileGetVersion(A_ProgramFiles . "\Utilities\AutoHotkey\v2\AutoHotkey64.exe")
}
catch Error as versionError
{
    ahVersion := "2.0.31"
}

revisions := 1
appVersion := "v" . ahVersion . "-" . revisions
appTitleLong := appTitle . " " . appVersion

; Set the Tray Icon tooltip.
A_IconTip := appTitleLong

; Set the TrayMenu object.
trayMenu := A_TrayMenu

; Remove the standard tray menus.
trayMenu.Delete

; Creates the About menu item.
trayMenu.Add "About", AboutHandler

; Exit the application.
A_TrayMenu.Add "Exit", ExitHandler


; --------------------
; MENU HANDLERS
; --------------------

AboutHandler(*)
{
    MsgBox appDesc, appTitleLong, 64
}

ExitHandler(*)
{
    ExitApp 0
}


; --------------------
; KEY BINDINGS
; --------------------

; --- XButton1: Horizontal Scroll + Normal Back ---
XButton1 & WheelUp::Send "{WheelLeft}"
XButton1 & WheelDown::Send "{WheelRight}"
XButton1::XButton1

; --- XButton2: Zoom + Reset Zoom ---
XButton2 & WheelUp::Send "^{WheelUp}"
XButton2 & WheelDown::Send "^{WheelDown}"
XButton2::Send "^0"
