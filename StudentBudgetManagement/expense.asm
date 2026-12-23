INCLUDE Irvine32.inc

.data
	namePrompt BYTE "Enter expense name: ", 0


.code
PUBLIC AddExpense

AddExpense PROC
	push ebp
	mov ebp, esp

	; Check if array is full
	mov esi, [ebp+8]
	mov eax, [esi]
	cmp eax, 10  ; compare expense count with 10
	jge ExpenseFull  ; if eax >= 10, jmp to ExpenseFull location
	
	call Crlf

ReadExpense:

	; Ask for expense name
	mov edx, OFFSET namePrompt
	call WriteString

	; Get current expense index
	mov esi, [ebp+8]
	mov esi, [esi]

	; Get address of expenseNames array
	mov edi, [ebp+36]

	; Find correct name slot
	mov ecx, esi
	cmp ecx, 0
	je NameSlotReady

NameSlotLoop:
	add edi, 32
	loop NameSlotLoop

NameSlotReady:
	; Read expense name
	mov edx, edi
	mov ecx, 31
	call ReadString

	; Take expense value from user
	mov edx, [ebp+16]
	call WriteString              ; write string to console
	call Readint                  ; read expense from user into eax

	; Validate expense
	cmp eax, 0
	jle InvalidExpense

	; Preserve expense amount
	push eax



	; Restore expenes amount
	pop eax

	; Store expense in array
	mov esi, [ebp+8]
	mov esi, [esi]

	mov edi, [ebp+12]
	mov [edi+esi*4], eax      ; mov expense from eax into expenses array

	; Add expense to total expense
	mov edx, [ebp+20]
	add [edx], eax
	mov esi, [ebp+8]
	mov eax, [esi]
	inc eax
	mov [esi], eax


	; expense success msg and go to menu
	mov edx, [ebp+24]
	call WriteString               ; write success msg to console
	call Crlf                      ; mov cursor to next line

	mov esp, ebp
	pop ebp
	ret 32

InvalidExpense:

	mov edx, [ebp+32]
	call WriteString
	jmp ReadExpense

ExpenseFull:

	; expense full mesg
	mov edx, [ebp+28]
	call WriteString              ; write to console
	call Crlf                     ; mov cursor to next line
	mov esp, ebp
	pop ebp
	ret 32

AddExpense ENDP

PUBLIC ViewExpenses
ViewExpenses PROC               ; practice this location on online compiler
	push ebp
	mov ebp, esp
	push esi
	push edi
	

	call Crlf

	; Check if there are any expenses
	mov esi, [ebp+8]	        ; expenseCount variable
	mov eax, [esi]
	cmp eax, 0                  ; cmp with 0
	je NoExpenses               ; jump to noExpenses location

	mov edx, [ebp+20]           ; viewExpenseMsg variable 
	call WriteString            ; write 'Recorded expenses' to console
	call Crlf                   ; mov cursor to next line

	mov esi, 0                  ; mov 0 into esi
	mov edi, [ebp+16]           ; expenseNames variable

DisplayExpenses:
	; Display Espense number
	mov edx, [ebp+28]           ; expenseNumberMsg variable
	call WriteString            ; write 'Expense: ' to console

	mov eax, esi                ; mov esi into eax, which is 0
	inc eax                     ; eax++
	call WriteDec               ; Write decimal to console 

	mov edx, [ebp+32]           ; colonMsg variable
	call WriteString

	; Display expense name
	mov edx, edi
	call WriteString

	; Display separator
	mov edx, [ebp+36]           ; expenseSeparator variable
	call WriteString

	; Display expense amount
	mov edx, [ebp+12]
	mov eax, [edx+esi*4]        ; expenses array
	call WriteDec
	call Crlf

	; Move to next expense
	inc esi
	add edi, 32

	mov eax, [ebp+8]
	mov eax, [eax]
	cmp esi, eax          ; expenseCount variable
	jl DisplayExpenses

	jmp ViewExpensesFinish



NoExpenses:

	; Displays no expense message
	mov edx, [ebp+24]      ; noExpenseMsg  variable
	call WriteString
	call Crlf

ViewExpensesFinish: 
	pop edi
	pop esi
	mov esp, ebp
	pop ebp
	ret 32


ViewExpenses ENDP


END