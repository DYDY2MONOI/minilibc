##
## EPITECH PROJECT, 2025
## header
## File description:
## makefile
##

NAME	=	libasm.so

SRC	=	src/strlen.asm	\
		src/strchr.asm	\
		src/strcmp.asm	\
		src/strncmp.asm	\
		src/memset.asm	\
		src/memcpy.asm	\

OBJ	=	$(SRC:.asm=.o)

NASM	=	nasm -f elf64
LD	=	ld -shared

all: $(NAME)

$(NAME): $(OBJ)
	$(LD) -o $(NAME) $(OBJ)

%.o: %.asm
	$(NASM) $< -o $@

re: fclean all

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

.PHONY: all clean fclean re
