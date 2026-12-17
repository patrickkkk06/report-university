.386
.MODEL FLAT, STDCALL
OPTION CASEMAP:NONE

GetStdHandle PROTO :DWORD
WriteConsoleA PROTO :DWORD, :PTR BYTE, :DWORD, :PTR DWORD, :DWORD
ExitProcess PROTO :DWORD

INCLUDELIB kernel32.lib

.DATA
message BYTE "Result: -1", 13, 10
hStdOut DWORD ?
bytesWritten DWORD ?

.CODE

MAIN PROC

MOV EAX, 2
ADD EAX, 3
SUB EAX, 6

INVOKE GetStdHandle, -11
MOV hStdOut, EAX

INVOKE WriteConsoleA, hStdOut, ADDR message, 11, ADDR bytesWritten, 0

INVOKE ExitProcess, 0

MAIN ENDP

END MAIN
