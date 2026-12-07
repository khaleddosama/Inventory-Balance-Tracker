@ -1,4 +1,4 @@
; MASM-P02 - Part A: Net Movement Processing
; masm-p02: net movements and balances
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

@ -8,12 +8,16 @@ INCLUDE COAOutput.inc
    issued         WORD 3, 20, 1, 2

    netMovement    SDWORD 4 DUP(?)
    runningBalance SDWORD 4 DUP(?)
    closingBalance SDWORD ?

    titleText      BYTE "INVENTORY MOVEMENT AND BALANCE TRACKER",0
    openingLabel   BYTE "Opening balance: ",0
    receivedLabel  BYTE "Received: ",0
    issuedLabel    BYTE "Issued: ",0
    netLabel       BYTE "Net movements: ",0
    runningLabel   BYTE "Running balances: ",0
    closingLabel   BYTE "Closing balance: ",0

.code
main PROC
@ -30,12 +34,23 @@ nextPeriod:
    inc esi
    loop nextPeriod

    ; Stage 3: All four net movements have been stored.
    ; Insert Part B balance calculations here.
    ; calculate running balances
    movzx eax, openingBalance
    mov ecx, LENGTHOF netMovement
    mov esi, 0
nextBalance:
    add eax, netMovement[esi*4]
    mov runningBalance[esi*4], eax
    inc esi
    loop nextBalance

    mov closingBalance, eax

    ; stage 3: all results stored
resultsReady:
    nop

    ; Stage 4: Display the original inputs and net movements.
    ; stage 4: display inputs and results
    mov edx, OFFSET titleText
    call WriteString
    call Crlf
@ -44,7 +59,8 @@ resultsReady:
    COA_PrintArray receivedLabel, received, LENGTHOF received, TYPE received, 0, 0
    COA_PrintArray issuedLabel, issued, LENGTHOF issued, TYPE issued, 0, 0
    COA_PrintArray netLabel, netMovement, LENGTHOF netMovement, TYPE netMovement, 1, 0
    ; Insert Part B output here.
    COA_PrintArray runningLabel, runningBalance, LENGTHOF runningBalance, TYPE runningBalance, 1, 0
    COA_PrintArray closingLabel, closingBalance, 1, TYPE closingBalance, 1, 0

    exit
main ENDP
