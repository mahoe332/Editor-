# Janela de seleção separada — instalação segura

Esta implementação mantém o screenpack como base e acrescenta a grelha personalizada como painel sobreposto.

## Ficheiros a aplicar

Editor visual:
- `index (2).html`: editor de universos, slots, posições e exportação da configuração.

Motor Ikemen GO — branch `feature/mouse-support`:
- `external/script/start.lua`: janela, recorte, grelha, cabeçalhos, seleção por rato e scroll.
- `external/script/roster.lua`: carregamento da configuração, cálculo das linhas e posições dos universos.

Configuração exportada:
- `data/ikemen1/roster-layout.lua`: dimensões, grupos, posições individuais dos slots, cores e painel.

Repositório do motor:
https://github.com/mahoe332/Ikemen-GO/tree/feature/mouse-support

## Ficheiros que devem ser preservados

**Não substituir nem reescrever** `data/select.def` ou `data/ikemen1/system.def` para aplicar esta alteração.

- `select.def` continua a ser a fonte da lista de personagens e dos seus parâmetros.
- `system.def` continua a definir o screenpack e o fundo original.
- O código de seleção desenha o fundo original com `bgDraw(motif.selectbgdef.BGDef, 0)` e desenha o painel por cima. Não é necessário apagar o screenpack.

## Instalação

1. Faça uma cópia de segurança dos ficheiros atuais.
2. Aplique os ficheiros `external/script/start.lua` e `external/script/roster.lua` da branch indicada, preservando os respetivos caminhos.
3. Abra o editor `index (2).html`, configure os universos e exporte `roster-layout.lua`.
4. Copie o ficheiro exportado para `data/ikemen1/roster-layout.lua` na pasta do jogo.
5. Não substitua `data/select.def`, `data/ikemen1/system.def`, imagens, sons ou o executável.
6. As alterações desta integração são scripts Lua e configuração; não exigem recompilar o executável, desde que a build já suporte as APIs de rato utilizadas.
7. Inicie o jogo e teste a seleção com o rato e o teclado.

## Nota sobre erros anteriores

Os registos adicionados ao repositório mostram um erro de operação aritmética com valor `nil` durante a seleção. A versão atual de `start.lua` valida as coordenadas do rato antes de somar o deslocamento de scroll. Se o erro continuar, confirme que o jogo está a carregar a versão atualizada do script e envie o novo ficheiro de log.
