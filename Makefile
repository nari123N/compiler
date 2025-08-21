CC = g++
LEX = flex
YACC = bison

TARGET = compiler

LEX_FILE = scanner.l  # Changed from scanner.y to scanner.l
YACC_FILE = parser.y
CC_FILE = main.cc

LEX_OUT = lex.yy.c
YACC_OUT = parser.tab.c
YACC_HEADER = parser.tab.h
PARSER_OUTPUT = parser.output  # Added for the parser output

OBJECTS = $(LEX_OUT:.c=.o) $(YACC_OUT:.c=.o) $(CC_FILE:.cc=.o)

CFLAGS = -Wall -Wextra -std=c++11

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS)

$(YACC_OUT) $(YACC_HEADER): $(YACC_FILE)
	$(YACC) -d -v -o $(YACC_OUT) $(YACC_FILE)  # Added -v to generate parser.output

$(LEX_OUT): $(LEX_FILE) $(YACC_HEADER)
	$(LEX) -o$(LEX_OUT) $(LEX_FILE)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.cc
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(TARGET) $(OBJECTS) $(LEX_OUT) $(YACC_OUT) $(YACC_HEADER) $(PARSER_OUTPUT)



# CC = g++
# LEX = flex
# YACC = bison

# TARGET = compiler

# LEX_FILE = scanner.l  # Changed from scanner.y to scanner.l
# YACC_FILE = parser.y
# CC_FILE = main.cc

# LEX_OUT = lex.yy.c
# YACC_OUT = parser.tab.c
# YACC_HEADER = parser.tab.h

# OBJECTS = $(LEX_OUT:.c=.o) $(YACC_OUT:.c=.o) $(CC_FILE:.cc=.o)

# CFLAGS = -Wall -Wextra -std=c++11

# all: $(TARGET)

# $(TARGET): $(OBJECTS)
# 	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS)

# $(YACC_OUT) $(YACC_HEADER): $(YACC_FILE)
# 	$(YACC) -d -o $(YACC_OUT) $(YACC_FILE)

# $(LEX_OUT): $(LEX_FILE) $(YACC_HEADER)
# 	$(LEX) -o$(LEX_OUT) $(LEX_FILE)

# %.o: %.c
# 	$(CC) $(CFLAGS) -c $< -o $@

# %.o: %.cc
# 	$(CC) $(CFLAGS) -c $< -o $@

# clean:
# 	rm -f $(TARGET) $(OBJECTS) $(LEX_OUT) $(YACC_OUT) $(YACC_HEADER)


# CPP = g++
# BISON = bison
# FLEX = flex
# TGT = parser
# SCAN = $(TGT).l
# PARSE = $(TGT).y

# OBJ = scan.o parse.tab.o main.o

# CFLAGS = -g

# $(TGT): $(OBJ)
# 	$(CPP) --std=c++0x $(OBJ) -o $(TGT) -ly

# scan.o: scan.c $(HEADERS)
# 	$(CPP) --std=c++0x $(CFLAGS) -c $<

# parse.tab.o: parse.tab.c $(HEADERS)
# 	$(CPP) --std=c++0x $(CFLAGS) -c $<

# %.o: %.cc $(HEADERS)
# 	$(CPP) --std=c++0x $(CFLAGS) -c $<

# scan.c: $(SCAN) parse.tab.h
# 	$(FLEX) -l --yylineno -o scan.c $(SCAN)

# parse.tab.c parse.tab.h: $(PARSE)
# 	$(BISON) -b parse -dv $(PARSE)

# clean:
# 	rm -f *.*.output
# 	rm -f $(TGT) 
# 	rm parse.tab.c parse.tab.h scan.c 