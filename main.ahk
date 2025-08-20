#Requires AutoHotkey v2.0
#SingleInstance Force
#Include <Acc>
gURL := ""
gActiveHwnd := 0
gLastTitle := ""
isNotion := false
SetTimer(WatchActive, 333)

#HotIf isNotion ; 노션 전용 명령어
#Include <Math_Macro>
#HotIf
::;where::{
    sendText("not notion")
}

WatchActive() {
    global gURL, gActiveHwnd, gLastTitle, isNotion
    hwnd := WinExist("A")
    if !hwnd
        return
    title := WinGetTitle("ahk_id " hwnd)
    if (hwnd != gActiveHwnd || title != gLastTitle) {
        gActiveHwnd := hwnd
        gLastTitle := title
        proc := WinGetProcessName("ahk_id " hwnd)
        if (proc ~= "i)chrome\.exe|msedge\.exe|firefox\.exe") {
            gURL := GetBrowserURL()
            isNotion := false
            if InStr(gURL, "notion.so"){
                isNotion := true
            }
        }
    }

}
#Warn VarUnset, Off
GetBrowserURL(force := false) {
    hwnd := WinExist("A")
    if !hwnd
        return ""
    proc := WinGetProcessName("ahk_id " hwnd)

    return ReadURLByFocusingAddressBar(hwnd, proc)
}
IsLikelyURL(s) {
    if !IsSet(s) || s = ""
        return false
    s := Trim(s)
    if RegExMatch(s, "i)^(?:[a-z][a-z0-9+\-.]*://|about:|view-source:|file:/|edge://|chrome://)")
        return true
    if RegExMatch(s, "i)^[\w-]+\.[\w.-]+(?:/|\?|$)")
        return true
    return false
}
ReadURLByFocusingAddressBar(hwnd, proc) {
    WinActivate "ahk_id " hwnd
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    Send "^l"
    Sleep 30
    Send "^c"
    ClipWait 0.1
    url := A_Clipboard
    Send "{Esc}"
    A_Clipboard := clipSaved
    url := Trim(url)
    return IsLikelyURL(url) ? url : ""
}