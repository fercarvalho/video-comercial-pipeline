# Changelog

Todas as mudanças notáveis desta skill serão documentadas aqui.

## [1.0.0] - 2026-06-11

### Adicionado
- Pipeline completo em 7 etapas com portões de aprovação humana
- Regras de escrita de roteiro para TTS natural em PT-BR (references/regras-tts.md)
- Template de briefing Remotion com boas práticas (references/template-briefing-remotion.md)
- Checklist de revisão pós-render com privacidade como item bloqueante (references/checklist-revisao.md)
- Tratamento dos erros conhecidos da API ElevenLabs (voice_not_found, paid_plan_required)
- Técnica de re-sincronização por fator único para mudanças de duração (atempo)

### Adicionado (instalação)
- Manifesto .claude-plugin/marketplace.json — permite instalar a skill pela
  interface do Claude Code via `/plugin marketplace add` (sem copiar pasta)
