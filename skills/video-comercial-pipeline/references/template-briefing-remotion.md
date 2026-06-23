# Template de Briefing Remotion

Preencher todas as seções antes de apresentar ao usuário (Portão 4).

```markdown
# Briefing — [Nome do projeto]

## Objetivo
[O que o vídeo vende, formato (vertical/horizontal), duração alvo]

## Assets (colocar em public/)
- [vídeo-fonte com specs: resolução, fps, duração]
- [narração com duração exata]
- [logos/imagens, com nota sobre transparência]

## Specs técnicas
- Resolução: [1080x1920 vertical | 1920x1080 horizontal]
- FPS: 30
- Duração total: [frames] ([narração + 2-4s de end card])
- Áudio: narração como trilha principal

## Identidade visual
[Cores hex extraídas das telas/marca, gradientes, tipografia sugerida,
grafia oficial do nome da marca]

## Timeline sincronizada
| Cena | Narração (s) | Conteúdo da narração | Visual sugerido |
[Uma linha por bloco, com tempos medidos por silencedetect e o trecho
correspondente do vídeo-fonte (startFrom/endAt)]

## Estrutura de composições
- <Main> raiz com <Audio> + <Series> das cenas
- <PhoneFrame>/<DeviceFrame> com <OffthreadVideo> (startFrom/endAt por cena)
- <KineticStat> — contadores animados com spring()
- <Callout> — badges/setas de destaque
- <EndCard> — CTA final
[Adaptar ao projeto]

## Detalhes de animação
[Transições, springs (damping ~200 para tom profissional), Ken Burns nos
trechos de tela, sombras/cantos do mockup]

## Render
npx remotion render Main out/[nome].mp4 --codec h264
```

## Boas práticas aprendidas
- Screen recordings: cortar a barra de status original (~150px no topo de
  gravações de iPhone 2556px) via container overflow:hidden + translateY;
  verificar que nenhum título de modal foi cortado (reduzir para ~120px se preciso)
- Headers/títulos por cena dão ritmo editorial — trocar SEMPRE em sincronia
  com o início do bloco de narração correspondente
- Validar direção de arte com 2-3 cenas antes de implementar tudo
