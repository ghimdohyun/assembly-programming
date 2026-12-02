TITLE 구구단 출력 프로그램                  (Gugudan.asm)

; 어셈블리 언어 기말 프로젝트
; 2023764006 김도현
;
; 2~9 사이의 단을 입력받아 구구단을 출력한다.
; 0을 입력하면 프로그램이 끝나고, 범위를 벗어난 값은 다시 입력받는다.

INCLUDE Irvine32.inc

.data
titleMsg  BYTE "===== Multiplication Table =====", 0
askMsg    BYTE "Enter a number (2~9, 0 = exit): ", 0
errMsg    BYTE "Please enter a number from 2 to 9.", 0
byeMsg    BYTE "Program ended. Bye!", 0
timesStr  BYTE " x ", 0
equalStr  BYTE " = ", 0

dan       DWORD ?                ; 사용자가 입력한 단

.code
main PROC
    ; 1. 제목 출력
    mov  edx, OFFSET titleMsg
    call WriteString
    call Crlf

InputLoop:
    ; 2. 단 입력받기
    call Crlf
    mov  edx, OFFSET askMsg
    call WriteString
    call ReadInt                 ; 입력한 정수가 EAX에 들어온다
    jo   InputError              ; 숫자가 아닌 값이면 오류 처리
    mov  dan, eax                ; 입력값을 변수 dan에 저장

    ; 3. 입력값 검사
    cmp  eax, 0
    je   ExitProgram             ; 0이면 종료
    cmp  eax, 2
    jl   InputError              ; 2보다 작으면 오류
    cmp  eax, 9
    jg   InputError              ; 9보다 크면 오류

    ; 4. 구구단 출력 준비
    mov  ecx, 9                  ; 반복 횟수 9번 (LOOP가 ECX를 1씩 줄임)
    mov  ebx, 1                  ; 곱할 수는 1부터 시작

PrintLoop:
    ; "dan x ebx = " 출력
    mov  eax, dan
    call WriteDec
    mov  edx, OFFSET timesStr
    call WriteString
    mov  eax, ebx
    call WriteDec
    mov  edx, OFFSET equalStr
    call WriteString

    ; 곱셈: EAX = dan * EBX
    mov  eax, dan
    mul  ebx                     ; 결과는 EDX:EAX (작은 값이라 EAX만 사용)
    call WriteDec
    call Crlf

    inc  ebx                     ; 곱할 수 1 증가
    loop PrintLoop               ; ECX가 0이 될 때까지 반복

    jmp  InputLoop               ; 다시 입력받기

InputError:
    ; 5. 잘못된 입력 안내
    mov  edx, OFFSET errMsg
    call WriteString
    call Crlf
    jmp  InputLoop

ExitProgram:
    ; 6. 종료
    call Crlf
    mov  edx, OFFSET byeMsg
    call WriteString
    call Crlf
    exit
main ENDP
END main
