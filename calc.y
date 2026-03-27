
%{
    #include <stdio.h>
    #include <stdlib.h>
    void yyerror(const char *msg);
    int yylex(void);
%}

// Token Type Union
%union {
    int ival;
    double fval;
}

// Token Declaration
%token <fval> FNUM
%token <ival> NUM
%token PLUS MINUS TIMES DIVIDE LPAREN RPAREN NEWLINE END

// Operator Precedence & Associativity
%left PLUS MINUS
%left TIMES DIVIDE
%right UMINUS

// Declares what these Non Terminals Return
%type <ival> expr term factor

%%

program: // MOD: handled newlines to correctly process multiple lined input
    program NEWLINE
    | program expr NEWLINE { printf("Result: %d\n", $2); }
    | program expr { printf("Result: %d\n", $2); }
    | /* NULL */
    ;
expr:
    expr PLUS term { $$ = $1 + $3; }
    | expr MINUS term { $$ = $1 - $3; }
    | term { $$ = $1; }
    ;
term:
    term TIMES factor { $$ = $1 * $3; }
    | term DIVIDE factor { $$ = $1 / $3; }
    | factor { $$ = $1; }
    ;
factor:
    NUM { $$ = $1; }
    | FNUM { $$ = (int)$1; }
    | LPAREN expr RPAREN { $$ = $2; }
    | MINUS factor %prec UMINUS { $$ = -$2; }
    ;

%%

void yyerror(const char *msg) {
    fprintf(stderr, "Parse error: %s\n", msg);
}
int main(void) {
    return yyparse();
}