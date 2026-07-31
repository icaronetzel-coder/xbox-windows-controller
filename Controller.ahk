
#NoEnv
#SingleInstance Force
#Persistent
SendMode Input
SetBatchLines, -1

; =====================================
; CONFIGURAÇÕES
; =====================================

deadzoneMouse := 12
velocidadeMouse := 8

deadzoneScroll := 18
intervaloScroll := 90

intervaloVolume := 60

velocidadeDirecional := 2
intervaloDirecional := 20

ultimoScroll := 0
ultimoVolume := 0
ultimoMovimentoDirecional := 0

clicando := false
clicandoDireito := false

; Impede o Alt+Tab de repetir enquanto o RT
; continua pressionado
altTabTravado := false

SetTimer, ControleJoystick, 10
return


ControleJoystick:

; =====================================
; ANALÓGICO ESQUERDO: CURSOR DO MOUSE
; =====================================

x := GetKeyState("1JoyX") - 50
y := GetKeyState("1JoyY") - 50

dx := 0
dy := 0

if (Abs(x) > deadzoneMouse)
    dx := Round((x / 50) * velocidadeMouse)

if (Abs(y) > deadzoneMouse)
    dy := Round((y / 50) * velocidadeMouse)

if (dx != 0 || dy != 0)
    MouseMove, %dx%, %dy%, 0, R


; =====================================
; ANALÓGICO DIREITO: SCROLL
; =====================================

scrollY := GetKeyState("1JoyR") - 50

if (A_TickCount - ultimoScroll >= intervaloScroll)
{
    if (scrollY < -deadzoneScroll)
    {
        Send, {WheelUp}
        ultimoScroll := A_TickCount
    }
    else if (scrollY > deadzoneScroll)
    {
        Send, {WheelDown}
        ultimoScroll := A_TickCount
    }
}


; =====================================
; EIXO JOYZ
;
; LT: valor acima de 80 = Volume -
; RT: valor abaixo de 20 = Alt+Tab
; Neutro: aproximadamente 49
; =====================================

gatilhoZ := GetKeyState("1JoyZ")


; LT: ABAIXAR VOLUME CONTINUAMENTE

if (gatilhoZ > 80)
{
    if (A_TickCount - ultimoVolume >= intervaloVolume)
    {
        Send, {Volume_Down}
        ultimoVolume := A_TickCount
    }
}


; RT: ALT+TAB UMA VEZ POR APERTO

if (gatilhoZ < 20 && !altTabTravado)
{
    Send, !{Tab}
    altTabTravado := true
}
else if (gatilhoZ > 40)
{
    ; Quando o RT é solto, libera para o próximo Alt+Tab
    altTabTravado := false
}


; =====================================
; BOTÃO A: CLIQUE ESQUERDO
; =====================================

botaoA := GetKeyState("1Joy1")

if (botaoA && !clicando)
{
    clicando := true
    Click, Down
}
else if (!botaoA && clicando)
{
    clicando := false
    Click, Up
}


; =====================================
; BOTÃO B: CLIQUE DIREITO
; =====================================

botaoB := GetKeyState("1Joy2")

if (botaoB && !clicandoDireito)
{
    clicandoDireito := true
    Click, Right, Down
}
else if (!botaoB && clicandoDireito)
{
    clicandoDireito := false
    Click, Right, Up
}


; =====================================
; DIRECIONAL / POV: MOVIMENTO LENTO
; =====================================

pov := GetKeyState("1JoyPOV")

if (A_TickCount - ultimoMovimentoDirecional >= intervaloDirecional)
{
    povX := 0
    povY := 0

    ; Cima
    if (pov = 0)
        povY := -velocidadeDirecional

    ; Direita
    else if (pov = 9000)
        povX := velocidadeDirecional

    ; Baixo
    else if (pov = 18000)
        povY := velocidadeDirecional

    ; Esquerda
    else if (pov = 27000)
        povX := -velocidadeDirecional

    if (povX != 0 || povY != 0)
    {
        MouseMove, %povX%, %povY%, 0, R
        ultimoMovimentoDirecional := A_TickCount
    }
}

return


; =====================================
; JOY3 / X: TECLADO VIRTUAL
; =====================================

1Joy3::
Run, osk.exe
return


; =====================================
; JOY4 / Y: BACKSPACE
; =====================================

1Joy4::
Send, {Backspace}
return


; =====================================
; JOY5 / LB: AUMENTAR VOLUME
; =====================================

1Joy5::
while GetKeyState("1Joy5")
{
    Send, {Volume_Up}
    Sleep, 60
}
return


; =====================================
; JOY6 / RB: TAB
; =====================================

1Joy6::
Send, {Tab}
return


; =====================================
; JOY7 / LT DIGITAL: ESC
; =====================================

1Joy7::
Send, {Esc}
return




; =====================================
; JOY8 / RT DIGITAL: ENTER
; =====================================

1Joy8::
Send, {Enter}
return


; =====================================
; JOY9 / SELECT: ESPAÇO
; =====================================

1Joy9::
Send, {Space}
return



; =====================================
; JOY10 / START: ENCERRAR SCRIPT
; =====================================
1Joy10::
Sleep, 1000

if GetKeyState("1Joy10")
{
    MsgBox, 36, Confirmar, Deseja realmente encerrar o script?
    IfMsgBox, Yes
        ExitApp
}

return




; =====================================
; F12: ENCERRAR SCRIPT
; =====================================

F12::ExitApp						
