%{
#include <iostream>
#include <string>
#include "parser.tab.h"

extern YYSTYPE yylval;
extern int yylex();
extern int yylineno;
extern char* yytext;

void store_token_name(std::string token_name, char* lexeme, int lineno);

void yyerror(const char *s) {
    fprintf(stderr, "Error at line %d: %s\n", yylineno, s);
}

using namespace std;
%}

%union {
    int intval;
    float floatval;
    char* strval;
    struct ASTNode* node; // For storing AST nodes
}


%token <intval> INT_NUM
%token <floatval> FLOAT_NUM
%token <strval> STRING
%token <strval> NAME WRITE READ ASSIGN_OP SEMICOLON PLUS MINUS MULT DIV COMMA 
%token <strval> LEFT_ROUND_BRACKET RIGHT_ROUND_BRACKET LEFT_CURLY_BRACKET RIGHT_CURLY_BRACKET
%token <strval> VOID INTEGER FLOAT RETURN BOOL STR_CONST 

%left UMINUS
%left PLUS MINUS
%left MULT DIV

%start program

%%

program
    : global_decl_statement_list func_def
    | func_def
    | statement
    ;

global_decl_statement_list
    : global_decl_statement_list func_decl
    | global_decl_statement_list var_decl_stmt
    | var_decl_stmt
    | func_decl
    ;

func_decl
    : function_header LEFT_ROUND_BRACKET RIGHT_ROUND_BRACKET SEMICOLON
    | function_header LEFT_ROUND_BRACKET formal_param_list RIGHT_ROUND_BRACKET SEMICOLON
    | func_def
    ;

function_header
    : named_type NAME
    ;

func_def
    : function_header LEFT_ROUND_BRACKET RIGHT_ROUND_BRACKET LEFT_CURLY_BRACKET statement_block RIGHT_CURLY_BRACKET
    | function_header LEFT_ROUND_BRACKET formal_param_list RIGHT_ROUND_BRACKET LEFT_CURLY_BRACKET statement_block RIGHT_CURLY_BRACKET
    ;
formal_param_list
    : formal_param_list COMMA formal_param
    | formal_param
    ;

formal_param
    : param_type NAME
    ;

param_type
    : INTEGER
    | FLOAT
    | BOOL
    | STRING
    ;
statement_block
    : local_decl_list statement_list
    | statement_list
    ;

local_decl_list
    : local_decl_list var_decl_stmt
    | var_decl_stmt
    ;

var_decl_stmt
    : named_type var_decl_item_list SEMICOLON
    ;

var_decl_item_list
    : var_decl_item_list COMMA var_decl_item
    | var_decl_item
    ;

var_decl_item
    : NAME
    ;

named_type
    : INTEGER
    | FLOAT
    | VOID
    | STRING
    | BOOL
    ;

statement_list
    : statement_list statement
    | statement
    ;

statement
    : assignment_statement
    | print_statement
    | read_statement
    | return_statement
    ;

assignment_statement
    : NAME ASSIGN_OP expression SEMICOLON
    ;
para_type
    : INT_NUM
    | FLOAT_NUM
    | STR_CONST
    | NAME 
    ;
print_statement : WRITE para_type SEMICOLON
    | WRITE LEFT_ROUND_BRACKET expression RIGHT_ROUND_BRACKET SEMICOLON
    ;

read_statement
    : READ NAME SEMICOLON
    | READ STR_CONST SEMICOLON
    ;

return_statement
    : RETURN SEMICOLON
    ;

expression
    : expression PLUS expression
    | expression MINUS expression
    | expression MULT expression
    | expression DIV expression
    | LEFT_ROUND_BRACKET expression RIGHT_ROUND_BRACKET
    | MINUS expression %prec UMINUS
    | INT_NUM
    | FLOAT_NUM
    | NAME
    | STR_CONST
    ;

%%
