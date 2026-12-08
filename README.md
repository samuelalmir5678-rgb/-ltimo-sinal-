# Último Sinal — protótipo Flutter 0.1

Este pacote contém o código-fonte de um protótipo Android em Flutter.

## O que já funciona
- Criação local de nickname, idade fictícia, ocupação e descrição.
- Tela inicial com navegação entre Chats, Mapa, Notícias, Galeria e Perfil.
- Conversa demonstrativa com Lucas e envio de mensagens.
- Resposta simulada para demonstrar o fluxo de chat.

## O que ainda NÃO está implementado
- Salvamento persistente após fechar o aplicativo.
- IA real, servidor ou multiplayer.
- Fotos, áudios e vídeos anexados.
- Mapa funcional e localização.
- Relógio em segundo plano.
- História completa, mortes e finais ramificados.

## Como executar e gerar APK
1. Instale Flutter SDK e Android Studio.
2. No terminal, entre na pasta do projeto.
3. Execute `flutter pub get`.
4. Execute `flutter run` para testar em um Android conectado ou emulador.
5. Para gerar APK: `flutter build apk --release`.
6. O APK de saída normalmente fica em `build/app/outputs/flutter-apk/app-release.apk`.

Este ambiente preparou o código-fonte; não compilou nem testou o APK. O projeto precisa ser aberto em um ambiente com Flutter e Android SDK instalados.
