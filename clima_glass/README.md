# Clima Glass

Aplicativo de clima extremamente bonito e elegante com o tema de liquid glass dark similar o do iPhone!

## 🚀 Tecnologias

Este projeto foi gerado pelo **AI App Architect v2.0** 💜

- **Flutter**: 3.24.5
- **Dart**: 3.5.4
- **Kotlin**: 2.0.21
- **Gradle**: 8.8
- **AGP**: 8.6.1

## 📋 Pré-requisitos

- Flutter 3.24.5+ instalado
- Dart 3.5.4+
- Android SDK 35
- JDK 17

## 🛠️ Instalação

```bash
# Clone o repositório
git clone <url-do-repositorio>
cd clima_glass

# Instale as dependências
flutter pub get

# Gere os arquivos necessários
flutter pub run build_runner build --delete-conflicting-outputs

# Execute o app
flutter run
```

## 📦 Build

### APK de Desenvolvimento
```bash
flutter build apk --flavor dev --debug
```

### APK de Produção
```bash
flutter build apk --flavor prod --release --split-per-abi
```

### App Bundle (Play Store)
```bash
flutter build appbundle --flavor prod --release
```

## 🏗️ Flavors

- **dev**: Desenvolvimento local
- **staging**: Ambiente de testes  
- **prod**: Produção

## 📁 Estrutura

```
lib/
├── core/           # Código compartilhado
│   ├── di/         # Injeção de dependências
│   ├── routes/     # Navegação
│   ├── theme/      # Temas
│   └── utils/      # Utilitários
├── features/       # Funcionalidades
│   ├── auth/       # Autenticação
│   ├── home/       # Home
│   └── splash/     # Splash
└── main.dart
```

## ✅ CI/CD

O projeto inclui GitHub Actions configurado para:
- Análise de código (lint)
- Execução de testes
- Build automático
- Criação de releases

## 📝 Licença

Este projeto está sob a licença MIT.

---

Made by lyraEz 💜
