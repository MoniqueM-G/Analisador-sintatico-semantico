import java_cup.runtime.*;
import java.util.*;

%%

%class Scanner
%unicode
%cup
%line
%column

%{
    public List<String> errosLexicos = new ArrayList<>();

    private Symbol token(int type) {
        return new Symbol(type, yyline + 1, yycolumn + 1);
    }

    private Symbol token(int type, Object value) {
        return new Symbol(type, yyline + 1, yycolumn + 1, value);
    }
%}

DIGITO = [0-9]
NUM    = {DIGITO}+(\.{DIGITO}+)?
ESPACO = [ \t\r\n]+
COMENT = "//"[^\r\n]*

%%

{ESPACO}    { /* ignora espaços */ }
{COMENT}    { /* ignora comentários */ }

"var"       { return token(sym.VAR); }
"resolver"  { return token(sym.RESOLVER); }
"se"        { return token(sym.SE); }
"x"         { return token(sym.X); }

"^"         { return token(sym.POW); }
"+"         { return token(sym.PLUS); }
"-"         { return token(sym.MINUS); }
"*"         { return token(sym.TIMES); }
"/"         { return token(sym.DIV); }
"="         { return token(sym.EQ); }
">="        { return token(sym.GE); }
"<="        { return token(sym.LE); }
">"         { return token(sym.GT); }
"<"         { return token(sym.LT); }
";"         { return token(sym.SEMI); }
"("         { return token(sym.LPAREN); }
")"         { return token(sym.RPAREN); }
"{"         { return token(sym.LBRACE); }
"}"         { return token(sym.RBRACE); }

{NUM}       { return token(sym.NUMBER, Double.parseDouble(yytext())); }
[a-zA-Z_][a-zA-Z0-9_]* { return token(sym.ID, yytext()); }

.           {
              errosLexicos.add("Erro Léxico [Linha " + (yyline + 1) + ", Coluna " + (yycolumn + 1) +
                               "]: caractere inválido '" + yytext() + "'");
            }