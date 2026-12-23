INCLUDE Irvine32.inc
Login PROTO STDCALL                                                     ; login.asm
DisplayMenu PROTO STDCALL                                               ; menu.asm
AddExpense PROTO STDCALL                                                ; expense.asm
ViewExpenses PROTO STDCALL
SetBudget PROTO STDCALL                                                 ; budget.asm
ViewBudget PROTO STDCALL
ResetBudget PROTO STDCALL
SaveData PROTO STDCALL
LoadData PROTO STDCALL


.data
	; Login Procedure Variables
	loginAttempts DWORD 0
	attemptMsg BYTE 'Maximum login attempts reached!', 0
	invalidChoiceMsg BYTE "Invalid choice!", 0
	choice DWORD ?                                                      ; to take choice integer from buffer


	; Expense Procedure Variables
	expensePrompt BYTE "Enter expense amount: ", 0  	                ; success failure msg of expense
	expenseSuccess BYTE "Expense added successfully!", 0
	expenses DWORD 10 DUP(0)                                            ; to store expenses added by user upto 10
	expenseCount DWORD 0                                                ; to keep record for displaying and accessing
	expenseNames BYTE 320 DUP(0)
	namePrompt BYTE "Enter expense name: ", 0
	expenseFulMsg BYTE "Expense storage is full", 0                     ; Expense full msg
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

	setBudgetMsg BYTE "Enter total budget: ", 0
	budgetSuccessmsg BYTE "Budget set successfully!", 0

	invalidAmountMsg BYTE "Amount must be greater than zero!", 0        ; Invalid Amount msg
	resetMsg BYTE "Budget and expenses reset successfully!", 0          ; Rest Budget msg

.code
main PROC                                                               ; start of main procedure
	; Load previously saved Data
	push OFFSET expenseNames
	push OFFSET expenses
	push OFFSET expenseCount
	push OFFSET totalExpenses
	push OFFSET totalBudget

	call LoadData
	mov eax, expenseCount
	call WriteDec
	call Crlf

LoginAttempt:
	call Login                                                          ; Login Procedure
	
	cmp eax, 1
	je MainMenu

	jmp LoginAttempt

LoginFailed:
	; display failure message
	mov edx, OFFSET attemptMsg                                          ; mov offset of attemptMsg to edx
	call WriteString
	call Crlf
	exit

; location of main menu
MainMenu:
	call DisplayMenu

	call ReadInt                                                        ; Read int from buffer
	mov choice, eax                                                     ; mov read value from eax to choice variable

	; compare choice with user entered number and proceed to corresponding location
	cmp choice, 1 
	je AddExpenseOption

	cmp choice, 2
	je ViewExpensesOption

	cmp choice, 3
	je ViewBudgetOption

	cmp choice, 4
	je SetBudgetOption

	cmp choice, 5
	je ResetBudgetOption

	cmp choice, 6
	je Finish

	mov edx, OFFSET invalidChoiceMsg                                    ; mov invalidMsg offset to edx
	call WriteString                                                    ; write that invalidMsg to console
	call Crlf                                                           ; mov cursor to next line

	jmp MainMenu                                                        ; after invalid go to menu again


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

ViewExpensesOption:

	push OFFSET expenseSeparator
	push OFFSET colonMsg
	push OFFSET expenseNumberMsg
	push OFFSET noExpenseMsg
	push OFFSET viewExpenseMsg
	push OFFSET expenseNames
	push OFFSET expenses
	push OFFSET expenseCount
	call ViewExpenses
	jmp MainMenu

ViewBudgetOption:
	push OFFSET remainingBudget
	push OFFSET totalExpenses
	push OFFSET totalBudget
	call ViewBudget
	jmp MainMenu

SetBudgetOption:
	push OFFSET invalidAmountMsg
	push OFFSET budgetSuccessMsg
	push OFFSET totalBudget
	push OFFSET setBudgetMsg
	call SetBudget

	jmp MainMenu

ResetBudgetOption:
	push OFFSET resetMsg
	push OFFSET expenseCount
	push OFFSET totalExpenses
	push OFFSET totalBudget
	call ResetBudget
	jmp MainMenu

Finish:

	push OFFSET expenseNames
	push OFFSET expenses
	push OFFSET expenseCount
	push OFFSET totalExpenses
	push OFFSET totalBudget
	call SaveData
	exit

main ENDP                                                               ; end of main procedure
END main