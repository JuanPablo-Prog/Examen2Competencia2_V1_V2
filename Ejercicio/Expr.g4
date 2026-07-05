grammar Expr;

// Reglas Sintácticas
prog: expr EOF;
expr: expr ('*'|'/') expr
    | expr ('+'|'-') expr
    | INT
    ;

// Reglas Léxicas (Lexer)
INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
PRINT : 'print' ;
CADENA : '"' ~["\r\n]* '"' ;
PARENT_IZQ : '(' ;
PARENT_DER : ')' ;
PUNTO_COMA : ';' ;
CLASS: 'class';
PUBLIC: 'public';
STATIC: 'static';
VOID: 'void';
COR_A:'[';
COR_B:']';
LLAVE_A: '{';
LLAVE_B '}';
IG: '=';
PUNT: ':';
SYSTEM: 'System';
OUT: 'out';
PRINTLN 'println';
PUNTO: '.';
GUI_A: '_';
GUI_B: '-';
SIGNO_A: '?';
SIGNO_B: '¿';
BREAK: 'break';
LENGHT: 'lenght';



WS  : [ \t\r\n]+ -> skip ;

FLOAT: 'float';
STRING: 'String';
CHAR: 'char';
BOOLEAN: 'boolean';
DOUBLE: 'double';
BYTE: 'byte';
BIGINT: 'bigint';
MULT: '*';
MEN: '-';
SUM: '+';
DIV: '/';
SIGNO_C: '!';
PESOS: '$';
PORC: '%';
AMP: '&';
MENQUE: '<';
MAYQUE: '>';
MAYOR_IGUAL: '=>';


ELSE: 'else';
IF: 'if ';
SWITCH: 'switch';
ELSE_IF: 'else if';
BETWEEN: 'between';
DEFAULT: 'default';
CAS: 'case';
FOR: 'for';
FE: 'for each';
DW: 'do while';

GET: 'get';
SET: 'set';





