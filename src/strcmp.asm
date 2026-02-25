;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; strlen
;;
section .text
global strcmp

strcmp:
    .loop:
        mov al, [rdi]        ; charger l'octet de rdi dans al
        mov bl, [rsi]        ; charger l'octet de rsi dans bl
        cmp al, bl           ; comparer al et bl
        jne .end             ; si différent, sauter à la fin
        cmp al, 0            ; comparer al avec zéro (fin de chaîne)
        je .end              ; si zéro, sauter à la fin
        inc rdi              ; incrémenter rdi pour pointer sur l'octet suivant
        inc rsi              ; incrémenter rsi pour pointer sur l'octet suivant
        jmp .loop            ; répéter la boucle

    .end:
        movzx eax, al        ; étendre al à eax avec des zéros pour mettre en 32bits et eviter les erreurs
        movzx ebx, bl        ; (ex 8 bits : 0x63 - 0x64 = -1, 32 bits : 0x00000063 - 0x00000064 = 0xFFFFFFF)
        sub eax, ebx         ; soustraire ebx de eax
        ret                  ; retourner le résultat
