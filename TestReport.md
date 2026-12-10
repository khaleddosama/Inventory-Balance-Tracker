# MASM-P02 Test Report

**Inventory Movement and Balance Tracker**

Verification consisted of comparing the saved console output and debugger Watch values at `resultsReady` with the expected results on pages 11–12 of the COA Final Project Handbook.

| Test | Result | Observed results / notes |
| ---- | ------ | ------------------------ |
| T01 — Normal | Pass | Net movements `[1, -20, 5, 0]` · Running balances `[11, -9, -4, -4]` · Closing balance `-4`<br>[T01_ConsoleOutput.png](Evidence/T01_ConsoleOutput.png) · [T01_DebuggerEvidence.png](Evidence/T01_DebuggerEvidence.png) |
| T02 — All zero | Pass | Net movements `[0, 0, 0, 0]` · Running balances `[0, 0, 0, 0]` · Closing balance `0`<br>[T02_ConsoleOutput.png](Evidence/T02_ConsoleOutput.png) · [T02_DebuggerEvidence.png](Evidence/T02_DebuggerEvidence.png) |
| T03 — Maximum receipts | Pass | Net movements `[65535, 65535, 65535, 65535]` · Running balances `[131070, 196605, 262140, 327675]` · Closing balance `327675`<br>[T03_ConsoleOutput.png](Evidence/T03_ConsoleOutput.png) · [T03_DebuggerEvidence.png](Evidence/T03_DebuggerEvidence.png) |
| T04 — Maximum issues | Pass | Net movements `[-65535, -65535, -65535, -65535]` · Running balances `[-65535, -131070, -196605, -262140]` · Closing balance `-262140`<br>[T04_ConsoleOutput.png](Evidence/T04_ConsoleOutput.png) · [T04_DebuggerEvidence.png](Evidence/T04_DebuggerEvidence.png) |
| T05 — No net movement | Pass | Net movements `[0, 0, 0, 0]` · Running balances `[100, 100, 100, 100]` · Closing balance `100`<br>[T05_ConsoleOutput.png](Evidence/T05_ConsoleOutput.png) · [T05_DebuggerEvidence.png](Evidence/T05_DebuggerEvidence.png) |
| T06 — Alternating movements | Pass | Net movements `[1, -1, 1, -1]` · Running balances `[1, 0, 1, 0]` · Closing balance `0`<br>[T06_ConsoleOutput.png](Evidence/T06_ConsoleOutput.png) · [T06_DebuggerEvidence.png](Evidence/T06_DebuggerEvidence.png) |
| T07 — Zero crossings | Pass | Net movements `[-5, -5, 20, -20]` · Running balances `[5, 0, 20, 0]` · Closing balance `0`<br>[T07_ConsoleOutput.png](Evidence/T07_ConsoleOutput.png) · [T07_DebuggerEvidence.png](Evidence/T07_DebuggerEvidence.png) |
| T08 — Unsigned boundary | Pass | Net movements `[65535, -65534, -1, 0]` · Running balances `[98303, 32769, 32768, 32768]` · Closing balance `32768`<br>[T08_ConsoleOutput.png](Evidence/T08_ConsoleOutput.png) · [T08_DebuggerEvidence.png](Evidence/T08_DebuggerEvidence.png) |

- Total tests: 8
- Passed: 8
- Failed: 0
- Not run: 0
