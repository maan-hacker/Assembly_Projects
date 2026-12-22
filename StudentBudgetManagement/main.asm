INCLUDE Irvine32.inc
Login PROTO STDCALL
DisplayMenu PROTO STDCALL
AddExpense PROTO STDCALL
TestFileWrite PROTO STDCALL
SaveExpenses PROTO STDCALL

.data
	; Login variables
	loginAttempts DWORD 0
	attemptMsg BYTE 'Maximum login attempts reached!', 0

	invalidChoiceMsg BYTE "Invalid choice!", 0
	
	choice DWORD ? ; to take choice integer from buffer


	; Expense Section
	expensePrompt BYTE "Enter expense amount: ", 0  	  ; success failure msg of expense
	expenseSuccess BYTE "Expense added successfully!", 0
	expenses DWORD 10 DUP(0)     ; to store expenses added by user upto 10
	expenseCount DWORD 0 ; to keep record for displaying and accessing
	expenseNames BYTE 320 DUP(0)
	namePrompt BYTE "Enter expense name: ", 0
	expenseFulMsg BYTE "Expense storage is full", 0    ; Expense full msg
	expenseSeparator BYTE " - ", 0


	; View Expense variables
	viewExpenseMsg BYTE "Recorded Expenses: ", 0
	noExpenseMsg BYTE "No expeses recorded yet!", 0
	expenseNumberMsg BYTE "Expense ", 0
	colonMsg BYTE ": ", 0

	
	; Budget Section variables
	totalBudget DWORD 0
	totalExpenses DWORD 0
	remainingBudget DWORD ?

	budgetMsg BYTE "Total Budget: ", 0
	spentMsg BYTE "Total Expenses: ", 0
	remainingMsg BYTE "Remaining Budget: ", 0

	setBudgetMsg BYTE "Enter total budget: ", 0
	budgetSuccessmsg BYTE "Budget set successfully!", 0

	
	invalidAmountMsg BYTE "Amount must be greater than zero!", 0 ; Invalid Amount msg
	resetMsg BYTE "Budget and expenses reset successfully!", 0  ; Rest Budget msg

.code
main PROC ; start of main procedure

	call TestFileWrite

LoginAttempt:

	; Login Procedure
	call Login

	cmp eax, 1
	je MainMenu

	inc loginAttempts
	cmp loginAttempts, 3
	jge LoginFailed

	jmp LoginAttempt

LoginFailed:
	
	mov edx, OFFSET attemptMsg  ; mov offset of attemptMsg to edx
	call WriteString
	call Crlf

	jmp Finish

; location of main menu
MainMenu:
	call DisplayMenu

	call ReadInt  ; Read int from buffer
	mov choice, eax ; mov read value from eax to choice variable

	; compare choice with user entered number and proceed to corresponding location
	cmp choice, 1 
	je AddExpenseOption

	cmp choice, 2
	je ViewExpenses

	cmp choice, 3
	je ViewBudget

	cmp choice, 4
	je SetBudget

	cmp choice, 5
	je ResetBudget

	cmp choice, 6
	je Finish

	mov edx, OFFSET invalidChoiceMsg ; mov invalidMsg offset to edx
	call WriteString ; write that invalidMsg to console
	call Crlf ; mov cursor to next line

	jmp MainMenu ; after invalid go to menu again


AddExpenseOption:
	push OFFSET expenseNames
	push OFFSET invalidAmountMsg
	push OFFSET expenseFulMsg
	push OFFSET expenseSuccess
	push OFFSET totalExpenses
	push OFFSET expensePrompt
	push OFFSET expenses
	push OFFSET expenseCount

	call AddExpense

	jmp MainMenu


ViewExpenses:  ; practice this location on online compiler
	
	call Crlf

	; Check if there are any expenses
	mov eax, expenseCount  ; mov expensecount to eax
	cmp eax, 0             ; cmp with 0
	je NoExpenses          ; jump to noExpenses location

	mov edx, OFFSET viewExpenseMsg   
	call WriteString ; write 'Recorded expenses' to console
	call Crlf        ; mov cursor to next line

	mov esi, 0       ; mov 0 into esi
	mov edi, OFFSET expenseNames

DisplayExpenses:
	; Display Espense number
	mov edx, OFFSET expenseNumberMsg
	call WriteString   ; write 'Expense: ' to console

	mov eax, esi  ; mov esi into eax, which is 0
	inc eax       ; eax++
	call WriteDec  ; Write decimal to console 

	mov edx, OFFSET colonMsg
	call WriteString

	; Display expense name
	mov edx, edi
	call WriteString

	; Display separator
	mov edx, OFFSET expenseSeparator
	call WriteString

	; Display expense amount
	mov eax, expenses[esi*4]
	call WriteDec
	call Crlf

	; Move to next expense
	inc esi

	cmp esi, expenseCount
	jl DisplayExpenses

	jmp MainMenu

NoExpenses:

	; Displays no expense message
	mov edx, OFFSET noExpenseMsg  
	call WriteString
	call Crlf

	jmp MainMenu

ViewBudget:
	call Crlf 

	; Display total Budget
	mov edx, OFFSET budgetMsg
	call WriteString
	mov eax, totalBudget
	call WriteDec
	call Crlf

	; Display total Expenses
	mov edx, OFFSET spentMsg
	call WriteString
	mov eax, totalExpenses
	call WriteDec
	call Crlf

	; Calculate remaining Budget
	mov eax, totalBudget
	sub eax, totalExpenses
	mov remainingBudget, eax

	; Display remaining Budget
	mov edx, OFFSET remainingMsg
	call WriteString
	mov eax, remainingBudget
	call WriteInt
	call Crlf

	jmp MainMenu

SetBudget:
	call Crlf

	; Take and save expense value from buffer
	mov edx, OFFSET setBudgetMsg
	call WriteString
	call ReadInt
	;Vaildate budget
	cmp eax, 0
	jle InvalidAmount
	;move eax value into totalBudget
	mov totalBudget, eax

	; Budget set successful msg
	mov edx, OFFSET budgetSuccessMsg
	call WriteString
	call Crlf

	jmp MainMenu

InvalidAmount:
	mov edx, OFFSET invalidAmountMsg
	call WriteString
	call Crlf

	jmp MainMenu

ResetBudget:
	; assign 0 to variables
	mov totalBudget, 0
	mov totalExpenses, 0
	mov expenseCount, 0

	; Display reset msg
	mov edx, OFFSET resetMsg  
	call WriteString
	call Crlf

	jmp MainMenu

Finish:
	push OFFSET expenseNames
	push OFFSET expenses
	push OFFSET expenseCount

	call SaveExpenses

	call WaitMsg
	exit

main ENDP ; end of main procedure
END main