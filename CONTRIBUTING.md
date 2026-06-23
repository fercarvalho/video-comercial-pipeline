# Contribuindo

Contribuições são bem-vindas! As mais valiosas para esta skill:

## Regras de TTS para outros idiomas
As regras em `references/regras-tts.md` foram validadas para PT-BR. Se você
rodou o pipeline em outro idioma (espanhol, inglês etc.) e descobriu ajustes
de grafia/pontuação que funcionam, abra um PR adicionando uma seção para o idioma.

## Novos erros mapeados
Encontrou um erro da ElevenLabs ou do Remotion que a skill não trata? Abra uma
issue com: a mensagem de erro completa, o plano da sua conta ElevenLabs, e o que
resolveu (se descobriu). Soluções validadas entram no SKILL.md e no README.

## Melhorias no checklist de revisão
Casos reais de problemas pegos (ou não pegos) na revisão pós-render ajudam a
melhorar o `references/checklist-revisao.md` — especialmente casos de privacidade.

## Como testar suas mudanças
1. Copie a pasta da skill modificada para `~/.claude/skills/`
2. Rode o pipeline com um vídeo real do início ao fim
3. Descreva no PR o que mudou no comportamento

Por favor mantenha o SKILL.md abaixo de 500 linhas (limite recomendado para
skills) — detalhes extensos vão para arquivos em `references/`.
