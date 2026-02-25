;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; strchr
;;

section .text       ; début section pour le code exécutable
global strchr       ; rend la fonction `strchr` visible à l'extérieur

strchr:
    ; rdi contient l'adresse de la chaîne s
    ; rsi contient le caractère c (int) -> on utilisera sil (8 bits)
    mov rax, rdi      ; on stocke le pointeur de départ pour potentiellement le retourner4

.loop:
    mov bl, byte [rax] ; charger le caractère courant de la chaîne
    cmp bl, sil        ; comparer avec le caractère recherché
    je .found          ; si égal, on a trouvé

    cmp bl, 0
    je .not_found      ; si oui, on retourne NULL

    inc rax            ; passer au caractère suivant
    jmp .loop          ; recommencer

.found:
    ret                ; rax contient déjà le bon pointeur, donc on retourne

.not_found:
    xor rax, rax       ; mettre rax à 0 (NULL)
    ret