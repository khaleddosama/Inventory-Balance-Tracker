; MASM-P02 - Part A: Net Movement Processing
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    openingBalance WORD 10
    received       WORD 4, 0, 6, 2
    issued         WORD 3, 20, 1, 2

    netMovement    SDWORD 4 DUP(?)

    titleText      BYTE "INVENTORY MOVEMENT AND BALANCE TRACKER",0
    openingLabel   BYTE "Opening balance: ",0
    receivedLabel  BYTE "Received: ",0
    issuedLabel    BYTE "Issued: ",0
    netLabel       BYTE "Net movements: ",0

.code
main PROC
    ; Stage 1: Initialize the period count and index.
    mov ecx, LENGTHOF received
    mov esi, 0

    ; Stage 2: Subtract the unsigned quantities as 32-bit operands.
nextPeriod:
    movzx eax, received[esi*2]
    movzx edx, issued[esi*2]
    sub eax, edx
    mov netMovement[esi*4], eax
    inc esi
    loop nextPeriod

    ; Stage 3: All four net movements have been stored.
    ; Insert Part B balance calculations here.
resultsReady:
    nop

    ; Stage 4: Display the original inputs and net movements.
    mov edx, OFFSET titleText
    call WriteString
    call Crlf
    call Crlf
    COA_PrintArray openingLabel, openingBalance, 1, TYPE openingBalance, 0, 0
    COA_PrintArray receivedLabel, received, LENGTHOF received, TYPE received, 0, 0
    COA_PrintArray issuedLabel, issued, LENGTHOF issued, TYPE issued, 0, 0
    COA_PrintArray netLabel, netMovement, LENGTHOF netMovement, TYPE netMovement, 1, 0
    ; Insert Part B output here.

    exit
main ENDP
END main
