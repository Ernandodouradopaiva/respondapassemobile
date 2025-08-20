# Responda ou Passe - Flutter

Um aplicativo de quiz interativo desenvolvido em Flutter para Android e iOS, baseado no sistema original da Hostinger Horizons.

## 📱 Sobre o Aplicativo

O "Responda ou Passe" é um jogo de perguntas e respostas dinâmico que oferece:

- **Modo Multiplayer**: Duas equipes competem respondendo perguntas
- **Modo Singleplayer**: Jogue sozinho contra o tempo
- **Criação de Perguntas**: Crie seus próprios questionários
- **Categorias Personalizadas**: Organize perguntas por temas
- **Configurações Flexíveis**: Ajuste tempo, pontuação e regras
- **Import/Export CSV**: Gerencie questionários facilmente

## 🏗️ Arquitetura

O projeto segue a **Clean Architecture** com as seguintes camadas:

```
lib/
├── core/                    # Constantes e utilitários
├── data/                    # Camada de dados
│   ├── datasources/         # Fontes de dados (local/remoto)
│   ├── models/              # Modelos de dados
│   └── repositories/        # Implementações dos repositórios
├── domain/                  # Camada de domínio
│   ├── entities/            # Entidades de negócio
│   ├── repositories/        # Interfaces dos repositórios
│   └── usecases/            # Casos de uso
├── presentation/            # Camada de apresentação
│   ├── pages/               # Telas da aplicação
│   ├── providers/           # Gerenciamento de estado (Provider)
│   └── widgets/             # Widgets reutilizáveis
├── services/                # Serviços externos (Supabase)
└── utils/                   # Utilitários
```

## 🛠️ Tecnologias Utilizadas

- **Flutter 3.24.5**: Framework principal
- **Provider**: Gerenciamento de estado
- **Supabase**: Backend e banco de dados
- **Go Router**: Navegação
- **Shared Preferences**: Armazenamento local
- **Audioplayers**: Reprodução de áudio
- **CSV**: Import/export de dados

## 📋 Pré-requisitos

- Flutter SDK 3.24.5 ou superior
- Dart SDK 3.5.0 ou superior
- Android Studio / Xcode (para desenvolvimento mobile)
- Conta no Supabase (para backend)

## 🚀 Instalação e Configuração

### 1. Clone o repositório
```bash
git clone <url-do-repositorio>
cd responda_ou_passe_flutter
```

### 2. Instale as dependências
```bash
flutter pub get
```

### 3. Configure o Supabase

1. Crie um projeto no [Supabase](https://supabase.com)
2. Crie a tabela `questions` com a seguinte estrutura:

```sql
CREATE TABLE questions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  text TEXT NOT NULL,
  options TEXT[] NOT NULL,
  correct_answer TEXT NOT NULL,
  category TEXT NOT NULL,
  audio_url TEXT,
  audio_file_name TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

3. Atualize as constantes em `lib/core/constants/app_constants.dart`:
```dart
static const String supabaseUrl = 'SUA_URL_DO_SUPABASE';
static const String supabaseAnonKey = 'SUA_CHAVE_ANONIMA_DO_SUPABASE';
```

### 4. Execute o aplicativo
```bash
flutter run
```

## 📱 Funcionalidades Implementadas

### Telas Principais

1. **Home Page** (`/`)
   - Seleção de modo de jogo (Singleplayer/Multiplayer)
   - Seleção de categorias
   - Acesso às configurações e outras funcionalidades

2. **Game Page** (`/game`)
   - Interface do jogo com timer
   - Seleção de equipes (modo multiplayer)
   - Exibição de perguntas e opções
   - Sistema de pontuação

3. **Create Questions Page** (`/create-questions`)
   - Formulário para criar/editar perguntas
   - Lista de perguntas cadastradas
   - Funcionalidades de import/export CSV

4. **Settings Page** (`/settings`)
   - Configurações do jogo (tempo, pontuação)
   - Configurações das equipes (nomes, cores)
   - Configurações de áudio

5. **End Screen Page** (`/end-screen`)
   - Exibição do resultado final
   - Placar das equipes
   - Opções para jogar novamente

6. **Support Page** (`/support`)
   - Informações sobre doações
   - Formas de apoiar o projeto
   - Contato para suporte

7. **Mirror Screen Page** (`/mirror-screen`)
   - Instruções de como jogar
   - Dicas e tutoriais

### Funcionalidades de Negócio

- **Gerenciamento de Perguntas**: CRUD completo com Supabase
- **Sistema de Categorias**: Organização e filtragem
- **Modos de Jogo**: Singleplayer e Multiplayer
- **Sistema de Pontuação**: Configurável e flexível
- **Timer**: Controle de tempo por pergunta
- **Persistência Local**: Configurações salvas localmente
- **Import/Export**: Suporte a arquivos CSV

## 🎮 Como Jogar

### Modo Multiplayer
1. Selecione "Multiplayer" na tela inicial
2. Escolha as categorias de perguntas
3. Quando uma pergunta aparecer, a equipe deve tocar em seu botão
4. Selecione a resposta correta
5. A primeira equipe a atingir a pontuação alvo vence!

### Modo Singleplayer
1. Selecione "Singleplayer" na tela inicial
2. Escolha as categorias de perguntas
3. Responda o máximo de perguntas corretamente
4. Acumule pontos e tente bater seu recorde

## 📊 Estrutura do CSV

Para importar perguntas via CSV, use o seguinte formato:

```csv
text,optionA,optionB,optionC,optionD,correctAnswer,category
"Qual é a capital do Brasil?","São Paulo","Rio de Janeiro","Brasília","Salvador","C","Geografia"
```

## 🔧 Configurações

O aplicativo permite configurar:

- **Tempo por pergunta**: Duração do timer
- **Pontos por acerto**: Pontuação para respostas corretas
- **Pontos perdidos por erro**: Penalidade para respostas incorretas
- **Pontuação alvo**: Meta para vencer o jogo
- **Nomes das equipes**: Personalização dos times
- **Volumes de áudio**: SFX e música de fundo

## 🎵 Arquivos de Áudio

O aplicativo inclui efeitos sonoros para:
- Resposta correta (`correct_answer.mp3`)
- Resposta incorreta (`incorrect_answer.mp3`)
- Seleção de equipe (`select_team.mp3`)

Coloque os arquivos na pasta `assets/sounds/`.

## 🚀 Build para Produção

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contribuindo

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 💝 Apoie o Projeto

Se você gostou do projeto, considere fazer uma doação via PIX:

**Chave PIX**: ernandodourado7@gmail.com

## 📞 Contato

Para dúvidas, sugestões ou reportar bugs:
- Email: ernandodourado7@gmail.com

---

Desenvolvido com ❤️ em Flutter

