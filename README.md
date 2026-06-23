# 🎬 video-comercial-pipeline

Uma skill para **Claude Code** que transforma um vídeo bruto (screen recording, gravação de produto) em um **vídeo comercial finalizado**, com narração profissional gerada por IA (ElevenLabs) e motion graphics (Remotion) — tudo dentro de uma conversa, com você aprovando cada etapa.

## Como funciona

O pipeline tem 7 etapas com portões de aprovação humana. A IA nunca avança sem o seu "aprovado":

```
Você envia o vídeo + proposta
        │
        ▼
 1. IA analisa o vídeo (frame a frame) e gera o ROTEIRO sincronizado
        │  ✋ você aprova
        ▼
 2. IA sugere VOZES nativas do idioma, com previews gratuitos
        │  ✋ você escolhe
        ▼
 3. IA gera a NARRAÇÃO (ElevenLabs) e ajusta pronúncia/velocidade/entonação
        │  ✋ você aprova (ou pede mudanças, quantas vezes precisar)
        ▼
 4. IA mede a narração e monta a PROPOSTA de motion graphics (briefing Remotion)
        │  ✋ você aprova
        ▼
 5. IA implementa e RENDERIZA no Remotion, e revisa o próprio resultado
        │  ✋ você aprova
        ▼
 6. IA sugere MELHORIAS proativas, implementa as que você aceitar
        │  ✋ você aprova
        ▼
 7. "Quer mais alguma alteração?" → sim: volta ao 6 │ não: FIM ✅
```

A skill embute aprendizados de produção real: regras de escrita de roteiro para TTS soar natural em PT-BR, checklist de revisão com **privacidade como item bloqueante** (ex.: contatos visíveis em share sheets), tratamento dos erros comuns da API da ElevenLabs, e técnicas de sincronização de narração com cenas por detecção de silêncio.

---

## Pré-requisitos

| Requisito | Para quê | Como obter |
|-----------|----------|------------|
| [Claude Code](https://docs.claude.com/en/docs/claude-code) | Ambiente onde a skill roda | `npm install -g @anthropic-ai/claude-code` (requer Node.js 18+) |
| Conta [ElevenLabs](https://elevenlabs.io) | Gerar a narração | Plano free funciona com limitações (ver [Limitações](#limitações-importantes)); **Starter+ recomendado** |
| [uv](https://docs.astral.sh/uv/) | Rodar o MCP da ElevenLabs | `curl -LsSf https://astral.sh/uv/install.sh \| sh` |
| [ffmpeg](https://ffmpeg.org) | Análise de vídeo e áudio | `brew install ffmpeg` (Mac) / `sudo apt install ffmpeg` (Linux) |
| ImageMagick | Tratamento de logos/frames | `brew install imagemagick` / `sudo apt install imagemagick` |
| [Skill do Remotion](https://www.remotion.dev) | Motion graphics e render | Seguir instruções de instalação no site do Remotion |
| Node.js 18+ | Claude Code e Remotion | [nodejs.org](https://nodejs.org) |

## Instalação

### 1. Instale a skill

**Opção A — Pela interface do Claude Code (recomendado)**

Dentro do Claude Code, registre este repositório como marketplace e instale pela aba Discover:

```
/plugin marketplace add fercarvalho/video-comercial-pipeline
/plugin
```

Na aba **Discover**, selecione `video-comercial-pipeline`, revise o que será instalado e escolha o escopo (usuário = todos os projetos, ou projeto = só o repo atual). A skill fica disponível na sessão atual sem reiniciar.

**Opção B — Manual (pasta)**

```bash
git clone https://github.com/fercarvalho/video-comercial-pipeline.git
mkdir -p ~/.claude/skills
cp -r video-comercial-pipeline/video-comercial-pipeline ~/.claude/skills/
```

> Escopo por projeto: copie a pasta para `.claude/skills/` dentro do diretório do projeto — a skill só vale ali.

### 2. Conecte a ElevenLabs ao Claude Code

Pegue sua API key em [elevenlabs.io](https://elevenlabs.io) (Profile → API Keys) e rode:

```bash
claude mcp add ElevenLabs -e ELEVENLABS_API_KEY=sua-chave-aqui -- uvx elevenlabs-mcp
```

Verifique com `claude mcp list` — "ElevenLabs" deve aparecer conectado.

> ⚠️ Se você já configurou o MCP no **Claude Desktop**, precisa configurar de novo no Claude Code — são configurações separadas.

### 3. Verifique o ambiente

Rode o script de verificação incluído no repositório:

```bash
bash scripts/verificar-ambiente.sh
```

Ele checa todos os pré-requisitos (Claude Code, ffmpeg, ImageMagick, uv, MCP da ElevenLabs e a skill instalada) e indica como resolver cada pendência.

## Uso

1. Crie uma pasta para o projeto e coloque o vídeo bruto nela
2. Abra o Claude Code na pasta (`claude`)
3. Mande a proposta junto com o vídeo:

```
Crie um vídeo comercial a partir do IMG_1234.MP4. É um app de gestão
financeira para autônomos; quero um tom empolgante para Instagram Reels,
formato vertical, em torno de 60 segundos.
```

A skill dispara automaticamente e te conduz pelas 7 etapas. Em cada portão, responda com aprovação ("aprovado", "pode seguir") ou peça mudanças em linguagem natural ("a voz ficou robótica no fim", "acelera a narração", "troca a cor do botão").

### Dicas de uso

- **Previews de voz são grátis** — escute antes de gastar créditos de geração
- **Valide a direção de arte cedo**: peça primeiro 2-3 cenas no Remotion Studio antes do render completo (renders longos levam minutos)
- **Pronúncia estranha?** Diga qual palavra — a skill ajusta a grafia no roteiro (ex.: separar sílabas, soletrar siglas) e regenera
- **Vídeo precisa ser mais curto que a narração?** A skill acelera o áudio uniformemente (até ~7% é imperceptível) e re-sincroniza a timeline por um fator único

## Limitações importantes

- **Plano free da ElevenLabs**: vozes da biblioteca comunitária (onde estão as melhores vozes nativas de PT-BR e outros idiomas) **não funcionam via API** no plano gratuito — só pelo site. A skill detecta o erro e oferece o caminho manual, mas para automação completa o plano Starter é necessário. Vozes premade funcionam no free via API, porém são nativas de inglês (sotaque perceptível em outros idiomas).
- **Vozes da biblioteca** precisam ser adicionadas à sua conta antes do uso via API (site → Voice Library → *Add to My Voices*). A skill te instrui quando isso acontecer.
- **Render do Remotion** roda na sua máquina e usa o Chrome — vídeos de ~90s podem levar vários minutos dependendo do hardware.
- Idioma: as regras de TTS embutidas foram validadas para **PT-BR**; os princípios (pontuação, siglas, grafia fonética) valem para outros idiomas, mas podem precisar de ajustes.

## Solução de problemas

| Erro | Causa | Solução |
|------|-------|---------|
| `spawn uvx ENOENT` | `uv` fora do PATH | Reinstale o uv e reinicie o terminal; confirme com `which uvx` |
| `voice_not_found` | Voz da biblioteca não adicionada à conta | Site da ElevenLabs → Voice Library → Add to My Voices |
| `paid_plan_required` | Plano free + voz da biblioteca via API | Gere pelo site (a skill fornece o roteiro pronto) ou assine o Starter |
| Skill não dispara | Pasta errada ou skill não instalada | Confirme que `~/.claude/skills/video-comercial-pipeline/SKILL.md` existe |
| Narração com sotaque estrangeiro | Voz não-nativa do idioma | Peça vozes nativas na Etapa 2 (a skill busca na biblioteca) |

## Estrutura do repositório

```
├── .claude-plugin/
│   └── marketplace.json                      # Manifesto p/ instalar via /plugin
├── README.md                                 # Este guia
├── LICENSE                                   # MIT
├── CHANGELOG.md                              # Histórico de versões
├── CONTRIBUTING.md                           # Como contribuir
├── exemplos/
│   └── exemplo-de-uso.md                     # Passo a passo de um caso real
├── scripts/
│   └── verificar-ambiente.sh                 # Checagem dos pré-requisitos
└── video-comercial-pipeline/                 # A skill (copiar para ~/.claude/skills/)
    ├── SKILL.md                              # O pipeline com os 7 portões
    └── references/
        ├── regras-tts.md                     # Escrita de roteiro para TTS natural
        ├── template-briefing-remotion.md     # Template do briefing de motion graphics
        └── checklist-revisao.md              # Revisão pós-render (privacidade bloqueante)
```

> 💡 Antes do primeiro uso, vale ler o [exemplo de uso completo](exemplos/exemplo-de-uso.md) para saber o que esperar em cada portão de aprovação.

## Licença

MIT — use, modifique e distribua à vontade. Veja [LICENSE](LICENSE).

---

*Criada a partir de um fluxo real de produção: screen recording mudo → comercial publicado, em uma conversa.*
