%{
#include <string>
#include <iostream>
#include "parser.tab.h"

void store_token_name(std::string token_name, char *lexeme, int lineno);

using namespace std;
%}

%option noyywrap

DIGIT     [0-9]
LETTER    [a-zA-Z]
ID        {LETTER}({LETTER}|{DIGIT})*
WS        [ \t\r]+
ASSIGN_OP "="
PRINT     print
READ      read
LEFT_ROUND_BRACKET    \(
RIGHT_ROUND_BRACKET   \)
SEMICOLON             ;
LEFT_SQUARE_BRACKET    \[
RIGHT_SQUARE_BRACKET   \]
ADDRESSOF              "&"

POINTER_OPERATOR       "->"

%%

"void"         { store_token_name("VOID", yytext, yylineno); return VOID; }
"int"          { store_token_name("INTEGER", yytext, yylineno); return INTEGER; }
"float"        { store_token_name("FLOAT", yytext, yylineno); return FLOAT; }
"return"       { store_token_name("RETURN", yytext, yylineno); return RETURN; }
"print"        { store_token_name("WRITE", yytext, yylineno); return WRITE; }

"bool"         { store_token_name("BOOL", yytext, yylineno); return BOOL; }

"string"       { store_token_name("STRING", yytext, yylineno); return STRING; }
"\""[^\"\n]*"\"" { store_token_name("STR_CONST", yytext, yylineno); return STR_CONST; }

"/"            { store_token_name("DIV", yytext, yylineno); return DIV; }
"read"         { store_token_name("READ", yytext, yylineno); return READ; }


{DIGIT}+       { yylval.intval = atoi(yytext); store_token_name("INT_NUM", yytext, yylineno); return INT_NUM; }
{DIGIT}+"."{DIGIT}+  { yylval.floatval = atof(yytext); store_token_name("FLOAT_NUM", yytext, yylineno); return FLOAT_NUM; }
{ID}           { store_token_name("NAME", yytext, yylineno); return NAME; }

"+"            { store_token_name("PLUS", yytext, yylineno); return PLUS; }
"-"            { store_token_name("MINUS", yytext, yylineno); return MINUS; }
"*"            { store_token_name("MULT", yytext, yylineno); return MULT; }
"="            { store_token_name("ASSIGN_OP", yytext, yylineno); return ASSIGN_OP; }
","            { store_token_name("COMMA", yytext, yylineno); return COMMA; }

{ASSIGN_OP}    { store_token_name("ASSIGN_OP", yytext, yylineno); return ASSIGN_OP; }
{LEFT_ROUND_BRACKET}  { store_token_name("LEFT_ROUND_BRACKET", yytext, yylineno); return LEFT_ROUND_BRACKET; }
{RIGHT_ROUND_BRACKET} { store_token_name("RIGHT_ROUND_BRACKET", yytext, yylineno); return RIGHT_ROUND_BRACKET; }

"{"            { store_token_name("LEFT_CURLY_BRACKET", yytext, yylineno); return LEFT_CURLY_BRACKET; }
"}"            { store_token_name("RIGHT_CURLY_BRACKET", yytext, yylineno); return RIGHT_CURLY_BRACKET; }

{SEMICOLON}    { store_token_name("SEMICOLON", yytext, yylineno); return SEMICOLON; }

{WS}           { /* Ignore whitespace */ }

"\n"           { yylineno++; }
%%

std::string error_message;
