# Gerar o APK do Último Sinal

Este projeto contém o protótipo Flutter 0.1. O ambiente desta conversa não possui Flutter SDK nem Android SDK, então não é possível compilar/assinar o APK aqui.

## Opção automática pelo GitHub Actions

1. Crie um repositório no GitHub.
2. Envie todos os arquivos desta pasta para a raiz do repositório (incluindo `.github/workflows/android-apk.yml`).
3. Abra a aba **Actions** do repositório.
4. Selecione **Build Android APK** e clique em **Run workflow** (ou envie um commit para `main`/`master`).
5. Quando terminar, abra a execução e baixe o artefato **ultimo-sinal-apk**.
6. Extraia o ZIP do artefato. O arquivo será `app-release.apk`.

## Compilar localmente

Com Flutter SDK e Android SDK instalados, na raiz do projeto execute:

```bash
flutter pub get
flutter build apk --release
```

O resultado esperado é `build/app/outputs/flutter-apk/app-release.apk`.

## Limitações atuais do protótipo

O APK será apenas o protótipo existente: chat demonstrativo e respostas simuladas. Não inclui IA real, multiplayer/servidor, persistência, mapa funcional nem localização.
