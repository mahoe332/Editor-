# Janela de seleção separada — instalação segura

Esta implementação mantém o screenpack como base e acrescenta a grelha personalizada como painel sobreposto.

## Ficheiros a aplicar

- `start.lua`: lógica da janela, recorte, grelha, navegação e scroll.
- `data/ikemen1/roster-layout.lua`: dimensões, grupos, cores e posicionamento do painel.

## Ficheiros que devem ser preservados

**Não substituir nem reescrever** `data/select.def` ou `data/ikemen1/system.def` para aplicar esta alteração.

- `select.def` continua a ser a fonte da lista de personagens e dos seus parâmetros.
- `system.def` continua a definir o screenpack e o fundo original.
- O código de seleção desenha o fundo original com `bgDraw(motif.selectbgdef.BGDef, 0)` e desenha o painel por cima. Não é necessário apagar o screenpack.

## Instalação

1. Faça uma cópia de segurança dos ficheiros atuais.
2. Substitua o script de seleção do jogo pelo `start.lua` deste repositório, mantendo o caminho esperado pela sua distribuição (normalmente `external/script/start.lua`).
3. Copie `data/ikemen1/roster-layout.lua` para o mesmo caminho relativo na pasta `data/ikemen1` do jogo.
4. Não substitua `data/select.def`, `data/ikemen1/system.def`, imagens, sons ou o executável.
5. Inicie o jogo e teste a seleção com o rato e o teclado.

## Nota sobre erros anteriores

Os registos adicionados ao repositório mostram um erro de operação aritmética com valor `nil` durante a seleção. A versão atual de `start.lua` valida as coordenadas do rato antes de somar o deslocamento de scroll. Se o erro continuar, confirme que o jogo está a carregar a versão atualizada do script e envie o novo ficheiro de log.
