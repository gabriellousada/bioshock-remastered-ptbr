# BioShock Remastered/Legacy — Tradução para Português Brasileiro (pt-BR)

Tradução completa de **BioShock Remastered** (PC — Steam / Epic / GOG) para **Português Brasileiro (`pt-BR`)**, mantendo a **dublagem original em inglês** intacta.

## O que está traduzido

- **Menus, HUD e Interface** (inventário, mapa, máquinas de venda, hacking, banco genético, atalhos e opções)
- **Diálogos e Legendas in-game** (todas as falas e legendas de cena)
- **Diários de Áudio e Jornais/Colecionáveis**
- **Missões e Objetivos** (títulos, descrições e dicas)
- **Plasmídeos, Tônicos Genéticos, Armas e Melhorias**
- **Manual do Jogo, Placas de Cenário e Challenge Rooms**
- **Comentários dos Diretores** (legendas `.srt` dos 11 vídeos de bastidores)

> **Observação:** Conquistas exibidas no overlay da Steam/Epic são gerenciadas pelos servidores da plataforma e permanecem no idioma da conta/plataforma; os avisos de conquistas dentro do jogo estão traduzidos.

---

## Como instalar no jogo

### Passo 1: Baixar os arquivos
1. Clique em **Code → Download ZIP** (ou baixe pela aba **Releases**) e extraia o arquivo `.zip`.
2. Dentro da pasta extraída você verá a pasta `ContentBaked`.

### Passo 2: Localizar a pasta do jogo
- **Windows (Steam):**
  - Na Steam, clique com o botão direito em **BioShock Remastered → Gerenciar → Explorar arquivos locais**.
  - Geralmente fica em: `C:\Program Files (x86)\Steam\steamapps\common\BioShock Remastered\`
- **Windows (Epic / GOG):**
  - Abra a pasta onde o **BioShock Remastered** foi instalado.
- **Linux (Steam / Proton):**
  - Geralmente fica em: `~/.local/share/Steam/steamapps/common/BioShock Remastered/`

### Passo 3: Fazer backup (recomendado)
Antes de substituir, faça uma cópia de segurança dos arquivos originais na pasta do jogo:
- `ContentBaked/pc/Localizedint.lbf`
- `ContentBaked/pc/BinkMovies/DC_*_INT.srt`

### Passo 4: Copiar a tradução
1. Copie a pasta `ContentBaked` deste repositório e cole dentro da pasta raiz **`BioShock Remastered`**.
2. Quando o sistema perguntar se deseja **mesclar pastas e substituir os arquivos**, confirme (**Substituir tudo**).

> **Linux (opcional):** Você também pode executar o script [`instalar_linux.sh`](./instalar_linux.sh) no terminal, que faz o backup automático e copia os arquivos para a instalação padrão da Steam.

### Passo 5: Ativar legendas no jogo
1. Certifique-se de que o idioma do jogo na Steam esteja em **Inglês (English)** (a tradução substitui o pacote `int` para preservar o áudio original em inglês).
2. Abra o jogo, vá em **Opções → Opções de Áudio** e ative:
   - **Legendas de Diálogo** (`DialogSubtitles=True`)
   - **Legendas de Arte / Placas** (`ArtSubtitles=True`)

---

## Como remover / reverter para o inglês

- **Via Steam:** Clique com o botão direito em **BioShock Remastered → Propriedades → Arquivos Instalados → Verificar integridade dos arquivos**.
- **Manual:** Restaure os arquivos originais do seu backup para `ContentBaked/pc/`.

---

## Detalhes Técnicos

- **Codificação:** UTF-16LE com BOM (`FF FE`), compatível nativamente com a fonte embutida (`fonts.swf`) do BioShock Remastered (suporte completo a acentuação e `ç`).
- **Integridade:** Nenhum executável (`.exe`), DLL, script compilado (`.U`) ou mapa (`.bsm`) é alterado. Todas as tags (`<Mapping=...>`, `<img src=...>`, `<b>`) e placeholders (`%s`, `%d`, `%i`) são preservados.
