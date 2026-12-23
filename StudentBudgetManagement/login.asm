INCLUDE Irvine32.inc

.data
	; 5 usernames
	username1 BYTE "usman", 0
	username2 BYTE "ali", 0
	username3 BYTE "babar", 0
	username4 BYTE "hiba", 0
	username5 BYTE "pakeeza", 0

	; passwords of 5 username
	password1 BYTE "140", 0
	password2 BYTE "090", 0
	password3 BYTE "133", 0
	password4 BYTE "254", 0
	password5 BYTE "148", 0

	; Prompts
	usernamePrompt BYTE "Enter username: ", 0
	passwordPrompt BYTE "Enter password: ", 0

	; Inputs 
	enteredUsername BYTE 30 DUP(0)
	enteredPassword BYTE 30 DUP(0)

	; success failure msg for username
	successMsg BYTE "Username accepted ", 0
	failureMsg BYTE "Invalid username ", 0
	
	; success failure msg for password
	passwordSuccess BYTE "Login Successful!", 0
	passwordFailure BYTE "Invalid password", 0

	; to store correct corresponding password in this to match later 
	correctPassword DWORD ?
	passwordAttempts DWORD 0
	usernameAttempts DWORD 0

.code

PUBLIC Login

Login PROC

ReadUsername:
	; read Username from user
	mov edx, OFFSET usernamePrompt  ; mov asking message to edx
	call WriteString  ; Write to string
	mov edx, OFFSET enteredUsername  ; mov offset of string to take input
	mov ecx, 29  ; put value in counter variable 
	call ReadString  ; read value from user


	; Compare with admin1
	INVOKE Str_compare, ADDR enteredUsername, ADDR username1
	je Admin1Found

	; Compare with admin2
	INVOKE Str_compare, ADDR enteredUsername, ADDR username2
	je Admin2Found

	; Compare with admin3
	INVOKE Str_compare, ADDR enteredUsername, ADDR username3
	je Admin3Found

	; Compare with admin4
	INVOKE Str_compare, ADDR enteredUsername, ADDR username4
	je Admin4Found

	; Compare with admin5
	INVOKE Str_compare, ADDR enteredUsername, ADDR username5
	je Admin5Found

	; No username Matched
	mov edx, OFFSET failureMsg ; mov failure msg string into edx
	call WriteString  ; Write that message to console
	call Crlf ; mov cursor to next line

	inc usernameAttempts
	cmp usernameAttempts, 3
	jge UsernameFailed

	jmp ReadUsername

UsernameFailed:
	mov eax, 0
	ret

Admin1Found: ; movs the offset of password to correctPassword according to admin
	mov correctPassword, OFFSET password1
	jmp UsernameFound

Admin2Found:
	mov correctPassword, OFFSET password2
	jmp UsernameFound

Admin3Found:
	mov correctPassword, OFFSET password3
	jmp UsernameFound

Admin4Found:
	mov correctPassword, OFFSET password4
	jmp UsernameFound

Admin5Found:
	mov correctPassword, OFFSET password5
	jmp UsernameFound


UsernameFound: ; it displays success msg only
	mov edx, OFFSET successMsg ; mov successMsg string into edx
	call WriteString  ; call writing string procedure 
	call Crlf ; mov cursor to next line

ReadPassword:
	; Read Password
	mov edx, OFFSET passwordPrompt ; ask password message
	call WriteString ; write that message to console

	mov edx, OFFSET enteredPassword ; mov offset of enteredpassword variable into edx
	mov ecx, 29 ; mov value of characters to be read into counter variable 
	call ReadString ; call reading procedure

	; Compare Password
	INVOKE Str_compare, ADDR enteredPassword, correctPassword
	je PasswordFound ; jmp to this location if password matches

	; Invalid Password
	mov edx, OFFSET passwordFailure ; mov offset of failure msg into edx
	call WriteString ; write that string to console
	call Crlf ; mov cursor to next line

	inc passwordAttempts
	cmp passwordAttempts, 3
	jge PasswordFailed

	jmp ReadPassword

PasswordFailed:
	mov eax, 0
	ret

PasswordFound:
	mov edx, OFFSET passwordsuccess ; mov offset of success msg to edx
	call WriteString ; write string to console
	call Crlf

	mov eax, 1
	ret

Login ENDP    ; end of login procedure

END