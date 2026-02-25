;;
;; EPITECH PROJECT, 2025
;; header
;; File description:
;; strlen
;;

section .text       ; début section pour le code exécutable
global strlen       ; rend la fonction `strlen` visible à l'extérieur

strlen:
    xor rax, rax    ; initialise rax à 0 (rax sera notre compteur de longueur)
                    ; rax est = 0 car en évcrivant rax, rax ça met rax = 0
.loop:              ; début de la loop
    cmp byte [rdi + rax], 0  ; compare le byte à l'adresse (rdi + rax) avec 0
    je .done        ; si le byte est nul (donc comparaison rdi rax), saute à .done
    inc rax         ; sinon, incrémente rax (augmente la longueur de 1)
    jmp .loop       ; répète la loop jusqu'à "\0" car \0 = 0x00

.done:              ; fin de la fonction
    ret             ; retourne la valeur de rax (la longueur de la chaîne dcp)