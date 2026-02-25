;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; strncmp
;;
section .text
global strncmp

strncmp:
    .loop:
        cmp rdx, 0          ; comparer rdx avec zéro (64 bits)
        je .end             ; si zéro, sauter à la fin
        mov al, [rdi]       ; charger l'octet de rdi dans al (8 bits)
        mov bl, [rsi]       ; charger l'octet de rsi dans bl (8 bits)
        cmp al, bl          ; comparer al et bl
        jne .end            ; si différent, sauter à la fin
        cmp al, 0           ; comparer al avec zéro (fin de chaîne)
        je .end             ; si zéro, sauter à la fin
        inc rdi             ; incrémenter rdi pour pointer sur l'octet suivant
        inc rsi             ; incrémenter rsi pour pointer sur l'octet suivant
        dec rdx             ; décrémenter rdx (64 bits)
        jmp .loop           ; répéter la boucle

    .end:
        movzx rax, al       ; étendre al à eax avec des zéros pour mettre en 32bits et eviter les erreurs
        movzx rbx, bl       ; (ex 8 bits : 0x63 - 0x64 = -1, 32 bits : 0x00000063 - 0x00000064 = 0xFFFFFFF)
        sub rax, rbx        ; soustraire rbx de rax (64 bits)
        ret                 ; retourner le résultat
