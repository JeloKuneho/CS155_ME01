
%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <math.h>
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
%token PLUS MINUS TIMES DIVIDE EXPONENT LPAREN RPAREN NEWLINE

// Operator Precedence & Associativity
%left PLUS MINUS
%left TIMES DIVIDE
%right EXPONENT
%right UMINUS

// Declares what these Non Terminals Return
%type <ival> expr term factor

%%

program:
        statement final_statement // MOD: forces to separate out the final statement
    ;
statement: // MOD: handle multiple lines gracefully
        /* EMPTY */
    |   statement NEWLINE
    |   statement expr NEWLINE { printf("Result: %d\n", $2); }
    ;
final_statement: // MOD: accepts last line regardless if it has a newline or not 
        expr NEWLINE { printf("Result: %d\n", $1); }
    |   expr { printf("Result: %d\n", $1); }
    ;
expr:
        expr PLUS term { $$ = $1 + $3; }
    |   expr MINUS term { $$ = $1 - $3; }
    |   term { $$ = $1; }
    ;
term:
        term TIMES factor { $$ = $1 * $3; }
    |   term DIVIDE factor { $$ = $1 / $3; }
    |   factor { $$ = $1; }
    ;
factor:
        NUM { $$ = $1; }
    |   LPAREN expr RPAREN { $$ = $2; }
    |   MINUS factor %prec UMINUS { $$ = -$2; }
    |   factor EXPONENT factor {$$ = (int)pow((double)$1, (double)$3); } // MOD: handle exponents
    ;

%%

void yyerror(const char *msg) {
    fprintf(stderr, "Parse error: %s\n", msg);
}
int main(void) {
    return yyparse();
}