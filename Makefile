main:
	bison -d 2007001.y
	flex 2007001.l
	gcc -o bhasha lex.yy.c 2007001.tab.c
	./bhasha.exe