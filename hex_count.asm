;Enter Status:255
;Converted Hex: FF
;Status Count: 2

.model small
.stack 100h
.data

deci db "Enter Status Code: $"
hex db 13,10, "Converted Hex: $"
status db 13,10, "Status Count: $"
buffer db 6 dup(?)


.code

main proc

    mov ax, @data
    mov ds, ax
    
    ;decimal msg print
    lea dx, deci
    mov ah, 9h
    int 21h
    
    
    ;si, di, bx
    mov si, 0 ;si = multi digit holder
    
    
    
    read_digit: ;decimal input
    mov ah, 1
    int 21h
    ;al
    cmp al,13 ;enter ascii value = 13
    je convert_hex ;jump if equal
    
    
    ;else
    sub al, 30h ;decimal convert
    mov bl, al
    mov ax, si  ; ax = multiplicand
    mov cx, 10
    mul cx       ;cx= multiplier
    add ax, bx
    mov si, ax      ;multidigit holder
    jmp read_digit    
    
    convert_hex:
    mov ax, si ; ax=255
    mov bx, 16
    mov cx,0
   
   div_hex:
   xor dx, dx  ; dx =0, memory clear, reset
   div bx ; ax= dividend, bx = divisor
   push dx ;remainder store in stack
   inc cx
   cmp ax, 0
   jne div_hex ; jump if not equal to
   
   mov bp, cx ; cx=2 , hex digit save
   
   
   ;hex msg print
   lea dx, hex
   mov ah,9
   int 21h
   
   mov cx, bp
   
   print_hex: ;hex digit print
   pop dx   ;0-9, A-F
   cmp dl, 9
   jbe hex_show ;jump if below or equal
   
   ;else
   add dl, 7  ;10,11,12,13,14,15
   
   
   hex_show:
   add dl, 48
   mov ah, 2
   int 21h
   loop print_hex
   
   
   
    
    
    
    
exit :

    mov ah, 4ch
    int 21h

main endp
end main
