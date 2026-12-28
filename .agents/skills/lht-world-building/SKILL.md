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
3. Escolha pontos de nascimento de inimigos sobre solo navegável. Trace seleção, perseguição, linha de visão, retorno e renascimento. No blockout 09A, CombatConfig usa SelectDistance 42, ChaseDistance 48 e EnemyLeash 22 studs. Verifique TargetService, CombatConfig.Encounters e EnemyCatalog antes de reutilizar essas distâncias. Evite que um perseguidor alcance uma zona segura ou reapareça bloqueando a saída.
4. Separe módulos estáticos do cenário em Workspace dos modelos privados e das pastas de execução ActiveHeroes e Enemies. Use pivôs e encaixes consistentes, colisões simples e conjuntos reutilizáveis. Reserve espaço para formação, recuperação de bloqueios e pathfinding sob demanda.
5. Prepare o carregamento parcial com StreamingEnabled. Trate objetos distantes como potencialmente ausentes no cliente e reavalie referências quando voltarem. Mantenha regras no servidor. Avalie o custo de vistas longas, transparência, vegetação e sombras no mobile.

## Composição e circulação
- Consulte a [referência ambiental](../../../docs/ART_GUIDE.md#referência-permanente-de-qualidade-ambiental) e a [planta do primeiro blockout](../../../docs/WORLD_09A.md). Os nomes e as medidas locais são provisórios.
- Planeje detalhe moderado para a produção futura. Deixe espaço para fachadas, telhados e mobiliário nas vilas, para vegetação variada nas trilhas e para alvenaria quebrada e vegetação nas ruínas. Reserve marcos temáticos sem implementar uma dungeon por antecipação.
- Confira as rotas à altura do avatar, em ambas as direções, e proteja a leitura dos personagens. Varie os módulos, reserve detalhe para pontos de interesse e verifique câmera, colisão e custo mobile. Em blockout, valide os volumes e adie o acabamento.
- Valide os limites de CombatConfig.Encounters com ordens reais no servidor. Teste retirada com alvo ativo, retorno do inimigo, curvas em volta de casas, entrada e saída da ponte, aclives e caminhos alternativos. Reavalie a colisão de rodapés e ornamentos antes de alterar a navegação.

## Restrições
Submeta narrativa, direção artística e nomes definitivos das regiões ao responsável. Não construa mapa definitivo, ative streaming, invente regras de zona ou amplie a equipe sem autorização.

## Validação e entrega
Quando houver protótipo autorizado, atravesse rotas nos dois sentidos, pare e inverta a direção em pontes, teste inclinações, obstáculos, teletransporte, retorno e formação múltipla isolada. Verifique a leitura em tela pequena. Entregue planta ou lista de áreas, medidas, rotas, riscos e resultados observados. Separe ensaios futuros do que foi executado.

## Integração de kit ambiental
Na troca de um blockout aprovado, guarde uma planta, câmeras e uma lista de colisores com nome, tipo, transformação e tamanho. Compare a lista no XML após reabrir. Um total idêntico pode esconder um deslocamento. Verifique as quinas das casas, curvas, margens e visibilidade de placas com o avatar presente. Inspecione interseções da vegetação com pavimento, degraus e áreas de combate. Meça a cena montada por vista, incluindo o custo de repetir um tufo ou uma borda ao longo de toda a trilha.

## Regressão ambiental · 09B.2 R1
Meça as emendas do perímetro a partir do solo local e sobreponha as amostras ao perfil das malhas transformadas. Confira também com caminhada frontal, diagonal, salto e retorno. Uma linha de colisão contínua pode estar recuada demais e permitir que o avatar desapareça na rocha.
