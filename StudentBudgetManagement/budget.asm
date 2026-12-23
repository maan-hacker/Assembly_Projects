INCLUDE Irvine32.inc

.data
	budgetMsg BYTE "Total Budget: ", 0
	spentMsg BYTE "Total Expenses: ", 0
	remainingMsg BYTE "Remaining Budget: ", 0

.code 
PUBLIC ViewBudget

ViewBudget PROC
	push ebp
	mov ebp, esp

	push esi
	push edi

	call Crlf 

	; Display total Budget
	mov esi, [ebp+8]
	mov edx, OFFSET budgetMsg
	call WriteString
	mov eax, [esi]
	call WriteDec
	call Crlf

	; Display total Expenses
	mov esi, [ebp+12]
	mov edx, OFFSET spentMsg
	call WriteString
	mov eax, [esi]
	call WriteDec
	call Crlf

	; Calculate remaining Budget
	mov esi, [ebp+8]
	mov eax, [esi]

	mov esi, [ebp+12]
	sub eax, [esi]

	mov edi, [ebp+16]
	mov [edi], eax

	; Display remaining Budget
	mov edx, OFFSET remainingMsg
	call WriteString
	mov eax, [edi]
	call WriteInt
	call Crlf

	pop edi
	pop esi

	mov esp, ebp
	pop ebp

	ret 12

ViewBudget ENDP

PUBLIC SetBudget
SetBudget PROC

	push ebp
	mov ebp, esp

	call Crlf

	; Take budget from user
	mov edx, [ebp+8]
	call WriteString
	call ReadInt

	;Vaildate budget
	cmp eax, 0
	jle InvalidAmount

	; Store budget
	mov esi, [ebp+12]
	mov [esi], eax

	; Budget set successful msg
	mov edx, [ebp+16]
	call WriteString
	call Crlf

	mov esp, ebp
	pop ebp
	ret 16

InvalidAmount:
	mov edx, [ebp+20]
	call WriteString
	call Crlf

	mov esp, ebp
	pop ebp
	ret 16

SetBudget ENDP

PUBLIC ResetBudget
ResetBudget PROC
	push ebp
	mov ebp, esp


	; assign 0 to totalBudget
	mov esi, [ebp+8]
	mov eax, 0
	mov [esi], eax

	; assign 0 to totalExpense
	mov esi, [ebp+12]
	mov eax, 0
	mov [esi], eax

	; assign 0 to expenseCount
	mov esi, [ebp+16]
	mov eax, 0
	mov [esi], eax

	; Display reset msg
	mov edx, [ebp+20]
	call WriteString
	call Crlf

	mov esp, ebp
	pop ebp
	ret 16

ResetBudget ENDP

END