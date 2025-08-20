::\mb::{
    SendText("/mat")
    SendInput("h{Enter}")
}
::\mi::{
    SendInput("^+e")
}
::\ma::{
    SendText("\begin{align*}")
    Send("+{Enter}")
    Send("+{Enter}")
    SendText("\end{align*}")
    Send("{Up}")
}

::\lr::{
    SendText("\left(  \right)")
    Send("{Left 7}")
}
::\fr::{
    SendText("\frac{}{}")
    Send("{Left 3}")
}

::\sq::{
    SendText("\sqrt{}")
    Send("{Left}") 
}

::\mat::{
    SendText("\begin{pmatrix}")
    Send("+{Enter}")
    Send("+{Enter}")
    SendText("\end{pmatrix}")
    Send("{Up}")
}

Hotstring(":*?X:(?<=\\\\diff)[A-Za-z]+", (m) => "diff(" m[0] ")")

:*?:\pdiff::{
    SendText("\frac{\partial}{\partial x}")
}
::\int::{
    SendText("\int_{}^{}")
    Send("{Left 4}")
}
::\inti::{
    SendText("\int_{-\infty}^{\infty}")
}

F1::{
    OriginalClipboard := A_Clipboard
    A_Clipboard := ""
    SendInput("+^{End}")
    SendInput("^c")
    ClipWait("0.3")

    CopiedText := A_Clipboard
    Position := InStr(CopiedText, "{}")
    SendInput("{Left}")
    if (Position > 0) {
        Count := Position
        Send("{Right " Count "}")
    }
    A_Clipboard := OriginalClipboard
    Return
}


;Greek Alphabet
::\a::{
    SendText("\alpha")
}
::\b::{
    SendText("\beta")
}
::\D::{
    SendText("\delta")
}
::\t::{
    SendText("\theta")
}
::\l::{
    SendText("\lambda")
}
::\w::{
    SendText("\omega")
}
::\x::{
    SendText("\xi")
}
::\z::{
    SendText("\zeta") 
}








