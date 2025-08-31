; Real Mode Bootloader
; This bootloader runs in real mode and displays a welcome message

[org 0x7c00]                    ; BIOS loads bootloader at 0x7c00
[bits 16]                       ; 16-bit real mode

; Initialize segment registers
    mov ax, 0                   ; Clear AX
    mov ds, ax                  ; Data segment = 0
    mov es, ax                  ; Extra segment = 0
    mov ss, ax                  ; Stack segment = 0
    mov sp, 0x7c00             ; Stack pointer = 0x7c00

; Clear screen
    mov ah, 0x00               ; BIOS function: set video mode
    mov al, 0x03               ; 80x25 text mode
    int 0x10                   ; Call BIOS interrupt

; Set cursor position
    mov ah, 0x02               ; BIOS function: set cursor position
    mov bh, 0x00               ; Page number
    mov dh, 0x0a               ; Row (10)
    mov dl, 0x20               ; Column (32)
    int 0x10                   ; Call BIOS interrupt

; Display welcome message
    mov si, welcome_msg        ; Load message address
    call print_string          ; Call print function

; Set cursor position for instruction
    mov ah, 0x02               ; BIOS function: set cursor position
    mov bh, 0x00               ; Page number
    mov dh, 0x0c               ; Row (12)
    mov dl, 0x20               ; Column (32)
    int 0x10                   ; Call BIOS interrupt

; Display instruction message
    mov si, instruction_msg    ; Load instruction message address
    call print_string          ; Call print function

; Wait for key press
    mov ah, 0x00               ; BIOS function: read character
    int 0x16                   ; Call BIOS interrupt

; Display success message
    mov si, success_msg        ; Load success message address
    call print_string          ; Call print function

; Infinite loop (halt)
halt:
    jmp halt                   ; Jump to halt label forever

; Print string function
; Input: SI = string address
print_string:
    pusha                      ; Save all registers
.loop:
    lodsb                      ; Load byte from SI into AL, increment SI
    or al, al                  ; Check if AL is 0 (end of string)
    jz .done                   ; If zero, we're done
    mov ah, 0x0e              ; BIOS function: teletype output
    int 0x10                   ; Call BIOS interrupt
    jmp .loop                  ; Repeat for next character
.done:
    popa                       ; Restore all registers
    ret                        ; Return from function

; Data section
welcome_msg:
    db 'Welcome to Real Mode Bootloader!', 0x0d, 0x0a, 0

instruction_msg:
    db 'Press any key to continue...', 0x0d, 0x0a, 0

success_msg:
    db 'Key pressed! Bootloader completed successfully.', 0x0d, 0x0a, 0

; Boot signature
times 510-($-$$) db 0         ; Fill remaining bytes with 0
dw 0xaa55                     ; Boot signature (little-endian)
