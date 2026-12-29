org 100h
jmp start

alh db 0
alm db 0
t   db 'Time: 00:00:00',13,'$'
m1  db 'Alarm time (HH:MM): $'
m2  db 13,10,'ALARM! Press any key$'
m3  db 13,10,'$'

start:
    mov ah,9
    mov dx,offset m1
    int 21h
    call rd
    mov alh,al
    mov ah,1
    int 21h
    call rd
    mov alm,al
    mov ah,9
    mov dx,offset m3
    int 21h

lp:
    mov ah,2Ch
    int 21h
    push cx
    mov al,ch
    mov di,offset t+6
    call pn
    pop cx
    push cx
    mov al,cl
    mov di,offset t+9
    call pn
    mov al,dh
    mov di,offset t+12
    call pn
    mov ah,9
    mov dx,offset t
    int 21h
    pop cx
    cmp ch,alh
    jne nx
    cmp cl,alm
    je  ring
nx:
    mov ah,0Bh
    int 21h
    inc al
    jnz lp
    mov ah,8
    int 21h
    ret

ring:
    mov ah,9
    mov dx,offset m2
    int 21h
r1:
    mov ah,2
    mov dl,7
    int 21h
    mov bx,20
d1: mov cx,0FFFFh
d2: loop d2
    dec bx
    jnz d1
    mov ah,0Bh
    int 21h
    inc al
    jnz r1
    mov ah,8
    int 21h
    ret

rd:
    mov ah,1
    int 21h
    sub al,'0'
    mov bl,10
    mul bl
    mov bh,al
    mov ah,1
    int 21h
    sub al,'0'
    add al,bh
    ret

pn:
    aam
    add ax,3030h
    mov [di],ah
    mov [di+1],al
    ret
