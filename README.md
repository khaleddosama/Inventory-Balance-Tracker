# MASM Mini-Project Submission

## Project Information

- **Project ID:** MASM-P02
- **Project Title:** Inventory Movement and Balance Tracker
- **Team Number:** 1

## Team Members

| Student name | Student ID | Main contribution |
| :--- | :--- | :--- |
| حمزة رائف عزت محمود عزالدين | 212401621 | **Team A — Net Movement Processing:** Input declarations, unsigned extension, net movement calculation, input and movement output, unit testing |
| خالد أسامة عبداللطيف سليم | 212400405 | **Team A — Net Movement Processing:** Input declarations, unsigned extension, net movement calculation, input and movement output, unit testing |
| عبدالرحمن شريف حسن | 212400571 | **Team A — Net Movement Processing:** Input declarations, unsigned extension, net movement calculation, input and movement output, unit testing |
| محمد سعد سليمان المصلحي | 212401275 | **Team B — Inventory Balance Processing:** Balance declarations, running balance calculation, closing balance calculation, balance output, unit testing |
| عبدالرحمن ايهاب حسان عبدالهادي | 212401795 | **Team B — Inventory Balance Processing:** Balance declarations, running balance calculation, closing balance calculation, balance output, unit testing |
| محمد ياسر حسن محمد محمد الحداد | 212401837 | **Team B — Inventory Balance Processing:** Balance declarations, running balance calculation, closing balance calculation, balance output, unit testing | 

## Application Overview

The application helps reconcile warehouse inventory across four reporting periods. It uses the opening balance and the quantities received and issued in each period to show how stock levels change and what balance remains after the last period. Negative balances are allowed.

## Implementation Summary

In [`Main.asm`](Main.asm), the `.data` section declares `openingBalance` and the four-element `received` and `issued` arrays as unsigned 16-bit `WORD` values. It reserves signed 32-bit `SDWORD` storage for the four net movements, four running balances, and one closing balance.

Each loop loads its count into `ECX` with `LENGTHOF` and starts the index `ESI` at zero. In the first loop, `MOVZX` loads the received quantity into `EAX` and the issued quantity into `EDX`, using `ESI*2` to address each two-byte input. The program subtracts issued from received and stores the result in `netMovement` at offset `ESI*4`. Both loops increment `ESI` and use `LOOP` to decrement `ECX` and repeat until it reaches zero.

The second loop starts with the zero-extended opening balance in `EAX`. It adds each net movement to the previous balance and stores the new balance in `runningBalance`, using `ESI*4` for both arrays. After period four, it copies the final `EAX` value to `closingBalance`. At `resultsReady`, all results are available for debugger inspection. Irvine32 and `COA_PrintArray` then print the unsigned inputs and signed results.

## Build and Execution Instructions

1. On Windows, use Visual Studio 2026 with **Desktop development with C++**, the MSVC v145 x86/x64 build tools, and a Windows 10 or 11 SDK.
2. Extract the complete Irvine32 distribution to `C:\Irvine`. For a different location, copy `Irvine.local.props.example` to `Irvine.local.props` beside the solution and set `IrvineDir` to the absolute path. [Irvine32 setup guide](https://asmirvine.com/gettingStartedVS2026/)
3. Open `Inventory-Balance-Tracker.sln` and select **Debug** and **x86** in the solution toolbar. The project platform appears as **Win32**.
4. Choose **Build > Build Solution**, then press **Ctrl+F5** to run without debugging. The default inputs produce a closing balance of `-4`.

## Testing Summary

- **Public tests passed** (8 of 8, T01 through T08). The saved console and debugger results match the handbook's expected values. [Test evidence](Evidence/)
- **Public tests failed** (0 of 8).
- **Known limitations** include a fixed length of four periods and predefined inputs in the range 0 to 65,535. Changing the inputs requires editing the declarations in `Main.asm` and rebuilding.

## AI Assistance Declaration

AI tools were used during this project in accordance with the course's academic integrity guidelines:

* **Codex:** Used selectively when hitting technical roadblocks or encountering unfamiliar errors, to explain concepts, diagnose errors, review logic, and assist with debugging.
* **Gemini:** Used to structure and format the project `README.md` (including organizing team members, team splits, and documentation layout).

All team members understand the final submitted implementation and can explain the code and logic during the project discussion and live modification exercise.


## Team Declaration

We confirm that all team members have reviewed the submitted implementation, understand its logic, and can explain and modify it during the project discussion and live modification exercise.
