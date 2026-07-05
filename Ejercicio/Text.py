from antlr4 import *
from ExprLexer import ExprLexer

def main():
    # 1. Solicita la entrada del usuario en la consola
    texto_entrada = input("Escribe una operación (ej. 3+5): ")

    # 2. Convierte el texto plano en un flujo que ANTLR entienda
    input_stream = InputStream(texto_entrada)

    # 3. Inicializa el Lexer con la entrada
    lexer = ExprLexer(input_stream)

    # 4. Genera los tokens a partir del análisis del texto
    tokens = CommonTokenStream(lexer)
    tokens.fill()

    # 5. Imprime los tokens detectados en pantalla
    print("\n--- TOKENS DETECTADOS ---")
    for token in tokens.tokens:
        if token.type != Token.EOF:
            print(f"Token: '{token.text}' -> Tipo (ID): {token.type}")

if __name__ == '__main__':
    main()