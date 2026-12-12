#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_GAME_DIR="$HOME/.local/share/Steam/steamapps/common/BioShock Remastered"
GAME_DIR="${1:-$DEFAULT_GAME_DIR}"

if [[ ! -d "$GAME_DIR/ContentBaked/pc" ]]; then
  echo "Erro: pasta do jogo não encontrada em: $GAME_DIR"
  echo "Uso: $0 \"/caminho/para/BioShock Remastered\""
  exit 1
fi

BACKUP_DIR="$GAME_DIR/backup_ptbr_orig"
mkdir -p "$BACKUP_DIR/BinkMovies"

if [[ -f "$GAME_DIR/ContentBaked/pc/Localizedint.lbf" && ! -f "$BACKUP_DIR/Localizedint.lbf" ]]; then
  cp "$GAME_DIR/ContentBaked/pc/Localizedint.lbf" "$BACKUP_DIR/Localizedint.lbf"
  cp "$GAME_DIR/ContentBaked/pc/BinkMovies/"DC_*_INT.srt "$BACKUP_DIR/BinkMovies/" 2>/dev/null || true
  echo "Backup dos arquivos originais salvo em: $BACKUP_DIR"
fi

cp "$SCRIPT_DIR/ContentBaked/pc/Localizedint.lbf" "$GAME_DIR/ContentBaked/pc/Localizedint.lbf"
cp "$SCRIPT_DIR/ContentBaked/pc/BinkMovies/"DC_*_INT.srt "$GAME_DIR/ContentBaked/pc/BinkMovies/"

echo "Tradução pt-BR instalada com sucesso em: $GAME_DIR"
