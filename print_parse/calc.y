
%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <math.h>
    #include <string.h>
    void yyerror(const char *msg);
    void indent(int d);
    int yylex(void);
    int depth = 0;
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
    |   statement expr NEWLINE {  }
    ;
final_statement: // MOD: accepts last line regardless if it has a newline or not 
        expr NEWLINE { }
    |   expr {  }
    ;
expr:
        expr PLUS term { printf("term\n+\n"); }
    |   expr MINUS term { $$ = $1 - $3; }
    |   term { printf("term\n"); }
    ;
term:
        term TIMES factor { printf("factor\n*\n"); }
    |   term DIVIDE factor { $$ = $1 / $3; }
    |   factor { printf("factor\n"); }
    ;
factor:
        NUM { printf("\n%d\n", $1); }
    |   LPAREN expr RPAREN { $$ = $2; }
    |   MINUS factor %prec UMINUS { $$ = -$2; }
    |   factor EXPONENT factor {$$ = (int)pow((double)$1, (double)$3); } // MOD: handle exponents
    ;

%%

void yyerror(const char *msg) {
    fprintf(stderr, "Parse error: %s\n", msg);
}
void recursivePrint(const char* symbol, const char* upSymbol){
   if (strcmp(symbol, "expr") == 0){
        printf("%s\n", symbol);
   }
   else{
    recursivePrint();
    printf("%s\n", symbol);
   }
}
void indent(int d) {
    for (int i = 0; i < d * 2; i++){
        printf(" ");
    }
}
int main(void) {
    return yyparse();
}