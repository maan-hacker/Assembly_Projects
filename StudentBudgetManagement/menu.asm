INCLUDE Irvine32.inc

.data
		
	; Menu msg
	menuMsg BYTE "1. Add Expense", 0dh, 0ah,
				 "2. View Expense", 0dh, 0ah,
				 "3. View Remaining Budget", 0dh, 0ah,
				 "4. Set Budget", 0dh, 0ah,
				 "5. Reset Budget", 0dh, 0ah,
				 "6. Exit", 0dh, 0ah, 0

	choiceMsg BYTE "Enter your choice: ", 0
	
.code

PUBLIC DisplayMenu

DisplayMenu PROC

	call Crlf

	mov edx, OFFSET menuMsg ; mov offset of menu msg to edx
	call WriteString ; write menu to console

	mov edx, OFFSET choiceMsg  ; mov offset of choice msg to edx
	call WriteString  ; write choice msg to console

	ret

DisplayMenu ENDP
END