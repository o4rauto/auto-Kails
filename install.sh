#!/usr/bin/env bash
# auto-Kails: instala ferramentas do Kali Linux no Tails OS
set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
info()  { echo -e "${GREEN}[*]${NC} $*"; }
warn()  { echo -e "${YELLOW}[!]${NC} $*"; }
die()   { echo -e "${RED}[x]${NC} $*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Execute como root: sudo bash install.sh"

# Detecta se está rodando no Tails
if ! grep -qi tails /etc/os-release 2>/dev/null; then
    warn "Sistema não identificado como Tails. Continuando mesmo assim..."
fi

KALI_KEY_URL="https://archive.kali.org/archive-key.asc"
KALI_KEYRING="/usr/share/keyrings/kali-archive-keyring.gpg"
KALI_LIST="/etc/apt/sources.list.d/kali.list"

# Lista de ferramentas a instalar (personalizável)
TOOLS="${KALI_TOOLS:-kali-tools-top10}"

info "Adicionando chave GPG do Kali Linux..."
curl -fsSL "$KALI_KEY_URL" | gpg --dearmor -o "$KALI_KEYRING"

info "Adicionando repositório Kali Rolling..."
echo "deb [signed-by=$KALI_KEYRING] https://http.kali.org/kali kali-rolling main contrib non-free non-free-firmware" \
    > "$KALI_LIST"

info "Atualizando lista de pacotes..."
apt-get update -qq

info "Instalando: $TOOLS"
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends $TOOLS

info "Concluído! Ferramentas instaladas: $TOOLS"
