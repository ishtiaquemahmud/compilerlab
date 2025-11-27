<<<<<<< HEAD
/* Definition Section */
%{
#include <stdio.h>
#include <string.h>
int yylex(void);
int yyerror(const char *s);
extern FILE *yyin;
%}

%union {
    int num;
    float frac;
    char* text;
}

/* Token */
%token EOL
%token <num> NUMBER
%token <frac> FRACTION
%token <text> NAME
%token PLUS
%type <num> exp
%type <frac> exp2
%token MINUS
%token MULTIPLY
%left PLUS MINUS
%left MULTIPLY
%left DIVISION
%token LEFTPAREN
%token RIGHTPAREN
%type <num> fact
%type <frac> fact2
%type <text> string

%%

input:
     
    |input line
;

line:
    exp EOL {printf("%d \n",$1);}
|   exp {printf("%d \n",$1);}
|   exp2 EOL {printf ("%f \n", $1);}
|   exp2 {printf("%f \n", $1);}
|   string {printf("%s \n", $1);free($1);}
|   string EOL {printf ("%s \n", $1);free($1);}
|   EOL {}
;

exp:
    exp PLUS exp { $$ = $1 + $3; }
|   exp MINUS exp { $$ = $1 - $3; }
|   exp MULTIPLY exp { $$ = $1 * $3; }
|   exp DIVISION exp { $$ = $1 / $3; }
|   fact
;
exp2:
       exp2 PLUS exp2 { $$ = $1 + $3; }
|   exp2 MINUS exp2 { $$ = $1 - $3; }
|   exp2 MULTIPLY exp2 { $$ = $1 * $3; }
|   exp2 DIVISION exp2 { $$ = $1 / $3; }
|   exp PLUS exp2 { $$ = $1 + $3; }
|   exp MINUS exp2 { $$ = $1 - $3; }
|   exp MULTIPLY exp2 { $$ = $1 * $3; }
|   exp DIVISION exp2 { $$ = $1 / $3; }
|   exp2 PLUS exp { $$ = $1 + $3; }
|   exp2 MINUS exp { $$ = $1 - $3; }
|   exp2 MULTIPLY exp { $$ = $1 * $3; }
|   exp2 DIVISION exp { $$ = $1 / $3; }
|   fact2
;
fact:
    NUMBER { $$ = $1; }
|   LEFTPAREN exp RIGHTPAREN {$$ = $2;} 
fact2:
    FRACTION { $$ = $1; }
|   LEFTPAREN exp2 RIGHTPAREN {$$ = $2;} 
string:
    NAME                      { $$ = $1; }
|   NAME PLUS NAME {  
    char *tmp = malloc(strlen($1) + strlen($3) + 2);
    strcpy(tmp, $1);
    strcat(tmp, " ");
    strcat(tmp, $3);
    $$ = tmp;
  }
;
%%
/* User Section */
int main(void) {
    yyin = fopen("input.txt", "r");
    int res=yyparse();
    fclose(yyin);
    return res;
}

int yyerror(const char *s) {
    printf("ERROR: %s \n", s);
    return 0;
=======
/* Definition Section */
%{
#include <stdio.h>
#include <string.h>
int yylex(void);
int yyerror(const char *s);
extern FILE *yyin;
%}

%union {
    int num;
    float frac;
    char* text;
}

/* Token */
%token EOL
%token <num> NUMBER
%token <frac> FRACTION
%token <text> NAME
%token PLUS
%type <num> exp
%type <frac> exp2
%token MINUS
%token MULTIPLY
%left PLUS MINUS
%left MULTIPLY
%left DIVISION
%token LEFTPAREN
%token RIGHTPAREN
%type <num> fact
%type <frac> fact2
%type <text> string

%%

input:
     
    |input line
;

line:
    exp EOL {printf("%d \n",$1);}
|   exp {printf("%d \n",$1);}
|   exp2 EOL {printf ("%f \n", $1);}
|   exp2 {printf("%f \n", $1);}
|   string {printf("%s \n", $1);
    free($1)}
|   string EOL {printf ("%s \n", $1);
    free($1)}
|   EOL {}
;

exp:
    exp PLUS exp { $$ = $1 + $3; }
|   exp MINUS exp { $$ = $1 - $3; }
|   exp MULTIPLY exp { $$ = $1 * $3; }
|   exp DIVISION exp { $$ = $1 / $3; }
|   fact
;
exp2:
       exp2 PLUS exp2 { $$ = $1 + $3; }
|   exp2 MINUS exp2 { $$ = $1 - $3; }
|   exp2 MULTIPLY exp2 { $$ = $1 * $3; }
|   exp2 DIVISION exp2 { $$ = $1 / $3; }
|   exp PLUS exp2 { $$ = $1 + $3; }
|   exp MINUS exp2 { $$ = $1 - $3; }
|   exp MULTIPLY exp2 { $$ = $1 * $3; }
|   exp DIVISION exp2 { $$ = $1 / $3; }
|   exp2 PLUS exp { $$ = $1 + $3; }
|   exp2 MINUS exp { $$ = $1 - $3; }
|   exp2 MULTIPLY exp { $$ = $1 * $3; }
|   exp2 DIVISION exp { $$ = $1 / $3; }
|   fact2
;
fact:
    NUMBER { $$ = $1; }
|   LEFTPAREN exp RIGHTPAREN {$$ = $2;} 
fact2:
    FRACTION { $$ = $1; }
|   LEFTPAREN exp2 RIGHTPAREN {$$ = $2;} 
string:
    NAME                      { $$ = $1; }
|   NAME PLUS NAME {  
    char *tmp = malloc(strlen($1) + strlen($3) + 1);
    strcpy(tmp, $1);
    strcat(tmp, $3);
    $$ = tmp;
  }
|   string PLUS NAME  {
    char *tmp = malloc(strlen($1) + strlen($3) + 1);
    strcpy(tmp, $1);
    strcat(tmp, $3);
    free($1);
    $$ = tmp;
 }
;
%%
/* User Section */
int main(void) {
    yyin = fopen("input.txt", "r");
    int res=yyparse();
    fclose(yyin);
    return res;
}

int yyerror(const char *s) {
    printf("ERROR: %s \n", s);
    return 0;
>>>>>>> 8fca30190b44dc403bb41ae4d1e201e316761997
}