# Regras de escrita de roteiro para TTS (ElevenLabs, PT-BR)

Regras validadas em produção para a leitura sair natural:

## Pontuação
- Troque dois-pontos (:) e reticências (...) por ponto final ou vírgula —
  eles causam entonações e pausas estranhas
- Frases curtas com ponto final geram pausas mais limpas que vírgulas longas
- Parágrafos separados = pausas maiores (use um parágrafo por cena/bloco)

## Siglas e nomes
- Siglas lidas como palavra (INCRA, CAR, ITR, CCIR) costumam sair corretas em
  vozes nativas PT-BR — manter como estão
- "APP" sai como a palavra inglesa "app" — escrever por extenso
  ("área de preservação permanente")
- Nomes compostos de marca (TerraControl) → separar na grafia do roteiro
  ("Terra Control") para a voz não embolar. ATENÇÃO: isso vale só para o texto
  da narração; na tela, o nome da marca aparece com a grafia oficial
- Palavras longas/técnicas que saírem estranhas → separar em partes na grafia
  ("georreferenciamento" → "geo referenciamento")
- Se uma sigla sair errada, respele foneticamente ("Cê-Cê-I-Érre")

## Parâmetros de voz (ponto de partida comercial)
- stability 0.5 / similarity_boost 0.8 / style 0.3 / speed 1.0
- Mais energia/emoção: stability 0.4, style 0.35
- Mais sóbrio/institucional: stability 0.6, style 0.15

## Ajustes pós-geração
- Velocidade global: ffmpeg -af "atempo=X" (preserva pitch; até ~1.07 natural)
- Sempre regenerar apenas quando a mudança for de texto/voz; mudanças só de
  velocidade são mais baratas via atempo (não gasta créditos)
