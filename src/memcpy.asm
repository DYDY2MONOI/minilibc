;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; memcpy
;;

section .text

global memcpy

memcpy:
    .loop:
        cmp rdx, 0          ; comparer rdx avec zéro (64 bits)
        je .end             ; si zéro, sauter à la fin
        mov al, [rsi]       ; charger l'octet de rsi dans al (8 bits)
        mov [rdi], al       ; copier al dans l'adresse de rdi
        inc rdi             ; incrémenter rdi pour pointer sur l'octet suivant
        inc rsi             ; incrémenter rsi pour pointer sur l'octet suivant
        dec rdx             ; décrémenter rdx (64 bits)
        jmp .loop           ; répéter la boucle

    .end:
        ret                 ; retourner le résultat
