# Club TV — IPTV Multiplataforma

Aplicativo ultra leve de IPTV para assistir **TV ao vivo, filmes e séries** em qualquer dispositivo: Android, iOS, Smart TVs, TV Box, tablet e computador.

Desenvolvido com **Flutter** e focado em desempenho: não trava, consome poucos recursos e roda em qualquer aparelho.

---

## 📱 Plataformas suportadas

| Plataforma | Status | Observações |
|------------|--------|-------------|
| Android (celular, tablet, TV Box, Android TV) | ✅ Native | APK/AAB via Flutter |
| iOS (iPhone, iPad, tvOS/Apple TV) | ✅ Native | Compila via Xcode |
| Smart TVs (Tizen/Samsung, webOS/LG) | ✅ PWA/Web | Navegador integrado ou PWA instalável |
| Web (navegador desktop) | ✅ PWA | Roda em qualquer navegador |

---

## 🚀 Instalação para desenvolvedores

### Pré-requisitos

Instale o [Flutter SDK](https://docs.flutter.dev/get-install) (versão 3.16 ou superior).

Verifique a instalação:

```bash
flutter doctor
```

### Clonar o repositório

```bash
git clone https://github.com/SNDGROUP/clubtv.git
cd clubtv
```

### Instalar dependências

```bash
flutter pub get
```

### Rodar no emulador ou dispositivo

```bash
flutter run
```

Selecionar dispositivo específico:

```bash
flutter devices          # lista dispositivos conectados
flutter run -d <device-id>
```

### Gerar builds de produção

**Android APK:**

```bash
flutter build apk --release
```

**Android App Bundle (para Google Play):**

```bash
flutter build appbundle --release
```

**iOS (requer macOS + Xcode):**

```bash
flutter build ipa --release
```

**Web / PWA:**

```bash
flutter build web --release
```

---

## 📦 Estrutura do projeto

```
clubtv/
├── lib/
│   ├── main.dart                 # Ponto de entrada e rotas (GoRouter)
│   ├── models/                   # Modelos de dados
│   │   ├── canal.dart            # Canal de TV ao vivo
│   │   ├── conteudo.dart         # Filmes e séries (on-demand)
│   │   └── epg_programa.dart     # Guia de programação (EPG)
│   ├── providers/                # Gerenciamento de estado (Riverpod)
│   │   └── app_providers.dart
│   ├── services/                 # Serviços de API e cache
│   │   ├── api_service.dart      # Requisições HTTP (Dio)
│   │   ├── cache_service.dart    # Cache local (Hive)
│   │   ├── epg_service.dart      # Lógica do EPG
│   │   └── m3u_parser.dart       # Parser de listas M3U/M3U8
│   ├── screens/                  # Telas do app
│   │   ├── ajustes_screen.dart
│   │   ├── catalogo_screen.dart
│   │   ├── detalhe_screen.dart
│   │   ├── home_screen.dart
│   │   ├── player_screen.dart
│   │   └── tv_ao_vivo_screen.dart
│   └── widgets/                  # Componentes reutilizáveis
│       ├── canal_card.dart
│       ├── canal_grid_view.dart
│       ├── conteudo_grid_view.dart
│       └── poster_card.dart
├── pubspec.yaml                  # Dependências do Flutter
├── .gitignore
└── README.md
```

---

## 📐 Telas do aplicativo

| Tela | Caminho | Descrição |
|------|---------|-----------|
| Início | `/` | Destaques, TV ao vivo, continuar assistindo |
| TV ao vivo | `/tv-ao-vivo` | Grade de canais ao vivo com logos e categorias |
| Catálogo | `/catalogo` | Filmes e séries com filtros e grid de pôsteres |
| Detalhe | `/detalhe/:id` | Sinopse, elenco, ano, botão "Assistir agora" |
| Player | `/player/:id` | Reprodução de vídeo (HLS/DASH) |
| Ajustes | `/ajustes` | Lista M3U, qualidade, legendas, modo escuro |

---

## 🔧 Como usar o aplicativo

### 1. Adicionar lista de canais (M3U)

Abra **Ajustes > Adicionar lista M3U** e insira a URL da sua lista de canais no formato M3U ou M3U8. O app irá:

- Baixar a lista
- Extrair nomes, logos e categorias dos canais
- Testar quais canais estão funcionando
- Exibir na tela "TV ao vivo"

### 2. Assistir TV ao vivo

Na tela **TV ao vivo**, toque em qualquer canal para iniciar a reprodução. O player suporta:
- Streams HLS (.m3u8) e DASH (.mpd)
- Múltiplas fontes por canal (troca automática se uma cair)
- Qualidade selecionável (Auto, 480p, 720p, 1080p)

### 3. Assistir filmes e séries

Na tela **Catálogo**, navegue pelos conteúdos on-demand. Toque em um item para ver detalhes e depois em **Assistir agora**.

### 4. Guia de programação (EPG)

O app exibe o programa atual e os próximos de cada canal, se a lista M3U/include dados de EPG (`tvg-id`, `tvg-name`, `group-title`).

### 5. Favoritos e histórico

- Marque canais e conteúdos como favoritos na tela de detalhes
- Acesse "Continue assistindo" na tela Início para retomar onde parou

---

## ⚙️ Configuração da API

Por padrão, o app aponta para `https://api.clubtv.example.com`. Substitua por sua própria API em:

- `lib/services/api_service.dart` — altere `baseUrl`

Endpoints esperados pela API:

```
GET  /canais          → lista de canais ao vivo
GET  /canais/:id      → detalhes de um canal
GET  /conteudos       → lista de filmes e séries
GET  /conteudos?tipo=0 → apenas filmes (tipo=1 para séries)
```

---

## 🧩 Engenharia reversa e listas M3U

O projeto inclui um parser de listas M3U/M3U8 (`lib/services/m3u_parser.dart`) que pode ser usado para importar canais de qualquer lista pública ou privada.

Exemplo de uso:

```dart
final texto = await http.read(Uri.parse('https://exemplo.com/lista.m3u'));
final canais = M3UParser.parse(texto);
```

---

## 🛡️ Aviso legal

O Club TV é um **player de mídia**. Ele não hospeda, não distribui e não fornece nenhum conteúdo de TV, filme ou série. O usuário é responsável por:

- Possuir direitos legais sobre as listas M3U utilizadas
- Cumprir as leis de direitos autorais do seu país
- Usar apenas conteúdos dos quais possui licença de exibição

---

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

---

## 🤝 Contribuindo

1. Faça um fork do repositório
2. Crie uma branch para sua feature: `git checkout -b feature/minha-feature`
3. Commit suas mudanças: `git commit -m 'feat: adiciona nova funcionalidade'`
4. Push para a branch: `git push origin feature/minha-feature`
5. Abra um Pull Request

---

Desenvolvido com ❤️ para assistir TV em qualquer lugar, em qualquer aparelho, sem travar.
