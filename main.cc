#include <stdio.h>
#include <argp.h>
#include <string>
#include <iostream>

using namespace std;

static int parse_opt(int key, char *arg, struct argp_state *state);
int yyparse();
int yylex();

extern FILE *yyin;  // Input file for lexer

bool show_tokens = false;
bool stop_after_scanning = false;
char *input_file = NULL;  // Store input file if given

int main(int argc, char **argv) {
    struct argp_option options[] = {
        { "show-tokens", 't', 0, 0, "Show tokens on the terminal", 9 }, 
        { "sa-scan", 's', 0, 0, "Stop after lexical analysis", 0 },
        { 0 }
    };

    struct argp argp = { options, parse_opt };
    argp_parse(&argp, argc, argv, 0, 0, &input_file);

    // If an input file is provided, open it
    if (input_file) {
        yyin = fopen(input_file, "r");
        if (!yyin) {
            cerr << "Error: Cannot open file " << input_file << endl;
            return 1;
        }
    } else {
        yyin = stdin;  // Read from standard input
    }

    if (stop_after_scanning) {
        while (yylex());  // Process all tokens
    } else {
        yyparse();
    }

    if (input_file) fclose(yyin);  // Close file if it was opened
    return 0;
}

static int parse_opt(int key, char *arg, struct argp_state *state) {
    switch (key) {
        case 't':
            show_tokens = true;
            break;
        case 's':
            stop_after_scanning = true;
            break;
        default:
            return ARGP_ERR_UNKNOWN;
    }
    return 0;
}

// Prints token information directly on the terminal
void store_token_name(string token_name, char *lexeme, int lineno) {
    if (show_tokens) {
        cout << "Token Name: " << token_name 
             << "  Lexeme: " << lexeme 
             << "  Lineno: " << lineno << endl;
    }
}
