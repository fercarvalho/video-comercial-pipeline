#!/usr/bin/env bash
# Verifica se o ambiente está pronto para a skill video-comercial-pipeline
# Uso: bash scripts/verificar-ambiente.sh

ok=0; falhas=0

check() {
  if eval "$2" &> /dev/null; then
    echo "✅ $1"
    ok=$((ok+1))
  else
    echo "❌ $1 — $3"
    falhas=$((falhas+1))
  fi
}

echo "Verificando ambiente para video-comercial-pipeline..."
echo ""

check "Claude Code instalado" \
  "command -v claude" \
  "instale com: npm install -g @anthropic-ai/claude-code"

check "Node.js 18+" \
  "node -e 'process.exit(parseInt(process.versions.node) >= 18 ? 0 : 1)'" \
  "instale em https://nodejs.org"

check "ffmpeg instalado" \
  "command -v ffmpeg" \
  "Mac: brew install ffmpeg | Linux: sudo apt install ffmpeg"

check "ffprobe instalado" \
  "command -v ffprobe" \
  "vem junto com o ffmpeg"

check "ImageMagick instalado" \
  "command -v convert || command -v magick" \
  "Mac: brew install imagemagick | Linux: sudo apt install imagemagick"

check "uv/uvx instalado (para o MCP da ElevenLabs)" \
  "command -v uvx" \
  "instale com: curl -LsSf https://astral.sh/uv/install.sh | sh"

check "Skill instalada em ~/.claude/skills/" \
  "test -f \"\$HOME/.claude/skills/video-comercial-pipeline/SKILL.md" -o -d "$HOME/.claude/plugins\"" \
  "copie a pasta video-comercial-pipeline para ~/.claude/skills/"

check "MCP da ElevenLabs registrado no Claude Code" \
  "claude mcp list 2>/dev/null | grep -qi elevenlabs" \
  "rode: claude mcp add ElevenLabs -e ELEVENLABS_API_KEY=sua-chave -- uvx elevenlabs-mcp"

echo ""
if [ $falhas -eq 0 ]; then
  echo "🎬 Tudo pronto ($ok/$((ok+falhas)))! Abra o Claude Code na pasta do seu projeto e mande o vídeo."
else
  echo "⚠️  $falhas pendência(s) de $((ok+falhas)) verificações. Resolva os itens ❌ acima."
  echo "   Lembrete: a skill do Remotion também precisa estar instalada (ver README)."
fi
