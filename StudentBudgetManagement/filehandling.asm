INCLUDE Irvine32.inc

.data
	filename BYTE "budget.txt", 0
	textMsg BYTE "Student Budget Management System", 0
	fileHandle DWORD ?

.code 
PUBLIC TestFileWrite ; make it public for other files to use

TestFileWrite PROC ; make procedure

	mov edx, OFFSET filename  ; move name of file into edx
	call CreateOutputFile ; create the file by calling the procedure onto edx

	mov fileHandle, eax	 ; mov the handle from eax into fileHandle variable

	mov eax, fileHandle  ; move the file handle into eax
	mov edx, OFFSET textMsg ; mov the address of testMsg into edx register
	mov ecx, LENGTHOF textMsg - 1 ; minus one for null terminator

	call WriteToFile ; call to write in file
	mov eax, fileHandle ; move te filehandle into the eax register
	call CloseFile ; close the file 
	ret

TestFileWrite ENDP  ; end the procedure

PUBLIC SaveExpenses

SaveExpenses PROC
	push ebp
	mov ebp, esp

	; Create budget file
	mov edx, OFFSET filename  ; mov offset of file name into edx
	call CreateOutputFile	; call procedure to create file
	mov fileHandle, eax		; mov the filehandle from eax into variable

	; Save expense count
	mov eax, fileHandle  ; mov the filehandle from the variable into the eax
	mov edx, [ebp+8]
	mov ecx, 4
	call WriteToFile

	; Save expense names (10 slots x 32 bytes)
	mov eax, fileHandle  ; mov the filehandle from variable into the eax register
	mov edx, [ebp+16] ; mov the value from the stack to edx
	mov ecx, 320  ; give the number of characters
	call WriteToFile

	; Close File
	mov eax, fileHandle ; mov the filehandle from variable to the eax register
	call CloseFile  ; call the procedure to close the file

	mov esp, ebp   ; mov ebp to esp
	pop ebp       ; pop ebp
	ret 12


SaveExpenses ENDP
END