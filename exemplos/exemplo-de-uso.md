# Exemplo de uso — passo a passo de um caso real

Este é o resumo de uma execução real do pipeline (nomes e dados adaptados), para
você saber o que esperar em cada portão de aprovação.

## O ponto de partida

Um screen recording mudo de iPhone (1180x2556, 99s) demonstrando um app de gestão
de propriedades rurais, e a proposta: "vídeo comercial empolgante para vender o
sistema, formato vertical".

## Etapa 1 — Roteiro

A IA extraiu frames do vídeo, identificou as cenas (dashboard → gráficos →
ficha do imóvel → compartilhamento → mapa) e entregou um roteiro com timestamps:

> **[0:00–0:08] — Abertura**
> "Gerenciar imóveis rurais nunca foi tão simples. Conheça o..."
>
> **[0:08–0:20] — Dashboard**
> "Logo na tela inicial, você tem a visão completa do seu patrimônio..."

✋ **Portão:** o usuário aprovou e seguiu.

## Etapa 2 — Vozes

A IA buscou vozes **nativas de PT-BR** na biblioteca da ElevenLabs (vozes premade
são nativas de inglês e vazam sotaque) e apresentou opções com links de preview
gratuitos: um narrador para social media/reels e um locutor comercial mais sóbrio.

✋ **Portão:** o usuário escutou os previews e escolheu o narrador de social media.

## Etapa 3 — Narração (com iteração real)

Primeira geração: o nome do produto (composto, tipo "TerraControl") saiu embolado
e "georreferenciamento" tropeçou. A correção foi **na grafia do roteiro**:
"Terra Control" separado e "geo referenciamento" — sem trocar a voz.

> 💡 Neste caso real também apareceram os dois erros documentados no README:
> `voice_not_found` (resolvido adicionando a voz à conta no site) e
> `paid_plan_required` (plano free; resolvido gerando pelo site com o roteiro
> que a skill forneceu pronto para colar).

✋ **Portão:** segunda versão aprovada.

## Etapas 4-5 — Sincronização e briefing Remotion

A IA mediu a narração (91,9s) e detectou as pausas entre blocos por análise de
silêncio, gerando a tabela de sincronização cena a cena. O briefing incluiu:
specs (1080x1920, 30fps), paleta extraída das telas do app, estrutura de
composições (mockup de iPhone + contadores animados + callouts + end card).

✋ **Portão:** briefing aprovado, projeto implementado no Remotion e renderizado.

## Etapa 6 — Revisão (onde a skill se paga)

A revisão frame a frame do render encontrou:

1. **🔴 Bloqueante de privacidade:** o share sheet do iOS mostrava contatos
   reais com nome e foto → resolvido com blur posicional no intervalo de frames
2. Barra de status da gravação original visível no mockup → crop de ~150px no topo
3. Header de uma cena "atrasado" sobre o conteúdo da cena seguinte → antecipada
   a troca para sincronizar com a narração

✋ **Portão:** correções aprovadas e re-renderizadas.

## Etapa 7 — Refinamentos finais

O usuário pediu duas mudanças: encurtar o vídeo de 96s para 89s e trocar o ícone
genérico da intro pela logo oficial. Soluções aplicadas:

- Narração acelerada uniformemente em 6,3% via ffmpeg atempo (pitch preservado,
  imperceptível) + timeline re-sincronizada multiplicando todos os timings por
  um fator único (0,9412)
- Logo veio com fundo preto sólido → máscara circular aplicada para gerar a
  versão transparente antes de entrar na composição

✋ **Portão final:** "Quer mais alguma alteração?" → não → **ciclo encerrado.** ✅

## Resultado

De um screen recording mudo para um comercial vertical com narração nativa,
motion graphics, identidade visual consistente e revisão de privacidade —
em uma única conversa.
