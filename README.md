# Makefile, project structured with subdirectories

### References:
https://www.gnu.org/savannah-checkouts/gnu/make/manual/html_node/Automatic-Variables.html
https://www.gnu.org/software/make/manual/make.html#SEC_Contents
[Jacob Sorber, youtube channel](https://www.youtube.com/watch?v=CRlqU9XzVr4) 

---
 A Makefile for projects with subdirectories src, obj, bin.
 It has debug trace messages in order to figure how it works.

 make check
   shows the result of wildcard and patsubst function in order to validate and understand.
```
SRCS=$(wildcard $(SRC)/*c)
OBJS=$(patsubst $(SRC)/%.c, $(OBJ)/%.o, $(SRCS))

$make check
rule  check
src/allocator.c src/memtest.c
obj/allocator.o obj/memtest.o
```

# Example of the struct of directories

```
.
├── bin
│   └── main
├── Makefile
├── obj
│   ├── allocator.o
│   └── memtest.o
├── project.zip
├── README.md
└── src
    ├── allocator.c
    └── memtest.c
```

# USE

make               Create de project 
make clean         Clean de project
make relase        Create released project code optimized
make submit        Generate zip file of the project