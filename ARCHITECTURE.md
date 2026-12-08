# Arquitetura planejada — Último Sinal

## Princípios
- O roteiro central é a fonte de verdade dos eventos canônicos.
- A IA interpreta conversas dentro dos limites de conhecimento de cada personagem.
- Personagens só conhecem fatos que presenciaram ou receberam.
- Decisões do jogador são registradas como eventos e podem alterar relações, rotas e finais.
- A primeira versão é local e demonstrativa; não há servidor, IA remota ou multiplayer conectado.

## Módulos
1. `player`: perfil, identidade e inventário do protagonista.
2. `messaging`: conversas individuais e grupos, mensagens e anexos.
3. `world_clock`: tempo simulado, eventos agendados e retomada após fechar o app.
4. `characters`: estado, objetivos, personalidade, memória e relações.
5. `story_engine`: capítulos, condições, escolhas, consequências e finais.
6. `media`: imagens, áudio e vídeo fictícios.
7. `map`: locais descobertos, posição conhecida e eventos por região.
8. `persistence`: banco local e migrações.
9. `ai_gateway`: interface futura para provedores de IA; nunca deve controlar sozinho os fatos canônicos.

## Modelo mínimo de personagem
- id, nome, idade fictícia, ocupação, personalidade
- status: vivo, desaparecido, morto
- localização atual e última localização conhecida
- objetivos, segredos e relações
- fatos conhecidos e origem de cada fato
- memória resumida e histórico relevante

## Fluxo de uma mensagem
Jogador envia mensagem -> validação de contexto -> atualização de relacionamento -> roteirista verifica gatilhos -> resposta roteirizada ou IA limitada -> persistência do evento -> atualização da interface.

## Próximas entregas
- Persistência local real (SQLite/Drift ou Isar).
- Relógio simulado persistente e fila de eventos.
- Sistema de escolhas com consequências.
- Catálogo de personagens e conversas.
- Importação de imagens/áudios/vídeos de produção.
- Backend e IA somente após definir custos, privacidade e provedor.
