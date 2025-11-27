<<<<<<< HEAD
/* Definition Section */
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "bison.tab.h"

%}
/* Rules Section */
%%
[0-9]+ { yylval.num=atoi(yytext); return NUMBER; } // convert string to int
[0-9]*\.[0-9]+ { yylval.frac=atof(yytext); return FRACTION; }
[a-zA-Z]+ {yylval.text=strdup(yytext); return NAME;}

"+" { return PLUS; }
"-" { return MINUS; }
"*" { return MULTIPLY;}
"/" { return DIVISION;}
"(" {return LEFTPAREN;}
")" {return RIGHTPAREN;}

\n { return EOL; }
[ \t\r]+ {}
. { printf("Unknown character: %s\n", yytext);}

%%

=======
/* Definition Section */
%{
#include <stdio.h>
#include <stdlib.h>
#include "bison.tab.h"

%}
/* Rules Section */
%%
[0-9]+ { yylval.num=atoi(yytext); return NUMBER; } // convert string to int
[0-9]*\.[0-9]+ { yylval.frac=atof(yytext); return FRACTION; }
[a-zA-Z]+ {yylval.text=yytext; return NAME;}

"+" { return PLUS; }
"-" { return MINUS; }
"*" { return MULTIPLY;}
"/" { return DIVISION;}
"(" {return LEFTPAREN;}
")" {return RIGHTPAREN;}

\n { return EOL; }
[ \t\r]+ {}
. { printf("Unknown character: %s\n", yytext);}

%%

>>>>>>> 8fca30190b44dc403bb41ae4d1e201e316761997
int yywrap(void) { return 1; }