---
name: lht-world-building
description: "Use no Lost Heroes Training para planejar regiões, florestas, arenas, rotas e pontos de interesse ou revisar blockouts, escala em studs, circulação e navegação dos acompanhantes."
---

# Construção do mundo

## Objetivo e uso
Transforme o pedido espacial em percursos legíveis para jogador, câmera e equipe. Em planejamento, entregue uma proposta sem editar o Studio. Prevalece a decisão explícita mais recente do responsável. Esta skill não libera etapas futuras.

## Procedimento
1. Inspecione a área existente e a conexão com spawn, acessos e marcos. Desenhe em studs a planta com alturas, distâncias, tempo de travessia, pontos de interesse visíveis e caminhos de retorno. Diferencie zona segura proposta, transição e área de combate. Não suponha que sinalização visual impeça agressão.
2. Para construção autorizada, valide primeiro um blockout reversível. Dimensione portas, curvas, pontes, tetos, aclives e saídas pelo avatar e pelo volume dos acompanhantes. Confira HeroWorldConfig, HeroFormation e HeroMovementService. A referência atual usa AgentRadius 2 e AgentHeight 6. Meça folga em curvas e bordas em vez de assumir uma largura universal.
3. Escolha pontos de nascimento de inimigos sobre solo navegável. Trace seleção, perseguição, linha de visão, retorno e renascimento. Na arena de teste, CombatConfig usa SelectDistance 42, ChaseDistance 48 e EnemyLeash 22 studs. Verifique TargetService e EnemyCatalog antes de reutilizar essas distâncias. Evite que um perseguidor alcance uma zona segura ou reapareça bloqueando a saída.
4. Separe módulos estáticos do cenário em Workspace dos modelos privados e das pastas de execução ActiveHeroes e Enemies. Use pivôs e encaixes consistentes, colisões simples e conjuntos reutilizáveis. Reserve espaço para formação, recuperação de bloqueios e pathfinding sob demanda.
5. Prepare o carregamento parcial com StreamingEnabled. Trate objetos distantes como potencialmente ausentes no cliente e reavalie referências quando voltarem. Mantenha regras no servidor. Avalie o custo de vistas longas, transparência, vegetação e sombras no mobile.

## Restrições
Submeta narrativa, direção artística e nomes definitivos das regiões ao responsável. Não construa mapa definitivo, ative streaming, invente regras de zona ou amplie a equipe sem autorização.

## Validação e entrega
Quando houver protótipo autorizado, atravesse rotas nos dois sentidos, pare e inverta a direção em pontes, teste inclinações, obstáculos, teletransporte, retorno e formação múltipla isolada. Verifique a leitura em tela pequena. Entregue planta ou lista de áreas, medidas, rotas, riscos e resultados observados. Separe ensaios futuros do que foi executado.
