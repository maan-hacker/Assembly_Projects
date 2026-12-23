INCLUDE Irvine32.inc

.data
	filename BYTE "budget.txt", 0
	fileHandle DWORD ?

.code

PUBLIC SaveData
SaveData PROC

	push ebp
	mov ebp, esp
	; [EBP+8] = totalBudget address
	; [EBP+12] = totalExpenses address
	; [EBP+16] = expenseCount address
	; [EBP+20] = expenses array address
	; [EBP+24] = expenseNames array adress

	; Create output file
	mov edx, OFFSET filename
	call CreateOutputFile

	; Store file handle
	mov fileHandle, eax

	; Write total budget
	mov esi, [ebp+8]
	mov edx, esi
	mov ecx, 4
	mov eax, fileHandle 
	call WriteToFile

	; Write total expenses
	mov esi, [ebp+12]
	mov edx, esi
	mov ecx, 4
	mov eax, fileHandle
	call WriteToFile


	; Write expense count
	mov esi, [ebp+16]
	mov edx, esi
	mov ecx, 4
	mov eax, fileHandle
	call WriteToFile

	; Write expenses array
	mov esi, [ebp+20]
	mov edx, esi
	mov ecx, 40
	mov eax, fileHandle
	call WriteToFile

	; Write expense names
	mov esi, [ebp+24]
	mov edx, esi
	mov ecx, 320
	mov eax, fileHandle
	call WriteToFile

	; Close the File
	mov eax, fileHandle
	call CloseFile

	mov esp, ebp
	pop ebp
	ret 20

SaveData ENDP

PUBLIC LoadData
LoadData PROC
	push ebp
	mov ebp, esp

	; Open existing file
	mov edx, OFFSET filename
	call OpenInputFile
	cmp eax, -1
	je LoadDataFinish

	; Store file Handle
	mov fileHandle, eax

	; Read total budget
	mov edx, [ebp+8]
	mov ecx, 4
	mov eax, fileHandle
	call ReadFromFile

	; Read total expenses
	mov edx, [ebp+12]
	mov ecx, 4
	mov eax, fileHandle
	call ReadFromFile

	; Read expense count
	mov edx, [ebp+16]
	mov ecx, 4
	mov eax, fileHandle
	call ReadFromFile

	; Read expenses array
	mov edx, [ebp+20]
	mov ecx, 40
	mov eax, fileHandle
	call ReadFromFile

	mov edx, [ebp+24]
	mov ecx, 320
	mov eax, fileHandle
	call ReadFromFile

	; Close File
	mov eax, fileHandle
	call CloseFile

LoadDataFinish:
	mov esp, ebp
	pop ebp
	ret 20

LoadData ENDP

END