;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; memset
;;

section .text
global memset

memset:
    ; Arguments :
    ; rdi : void *s (pointeur vers le bloc de mémoire)
    ; rsi : int c (valeur à remplir, interprétée comme un unsigned char)
    ; rdx : size_t n (nombre d'octets à remplir)
    ; sil : partie basse 8 bits de rsi

    ; Sauvegarder la valeur de rdi (adresse de départ) pour la retourner à la fin
    push rdi                ; sauvegarder rdi sur la pile

    .loop:
        cmp rdx, 0          ; vérifier si n == 0
        je .end             ; si oui, terminer
        mov [rdi], sil      ; écrire le byte de rsi (c) à l'adresse rdi
        inc rdi             ; passer à l'octet suivant
        dec rdx             ; décrémenter le compteur n
        jmp .loop           ; répéter la boucle

    .end:
        pop rax             ; récupérer l'adresse de départ depuis la pile
        ret                 ; retourner l'adresse de départ (rax)