# Lost Heroes Training

RPG 3D em desenvolvimento local no Roblox. O jogador controla seu avatar, reúne heróis perdidos e treina cada cópia individualmente. A [vila e a floresta](docs/WORLD_09A.md) mantêm o traçado aprovado da 09A. O primeiro passe artístico usa o [kit modular Vale](assets/blender/world/README.md) e aguarda revisão. Confira malhas e atlas ao mudar de máquina.

A versão local inclui escolha inicial, coleção, equipe, companheiros físicos, progressão, passivas, ouro e protótipos de invocação e missão. Consulte o [roteiro](docs/ROADMAP.md) para acompanhar as aprovações e as etapas ainda bloqueadas.

## Abrir localmente

1. Abra [LostHeroesTraining.rbxlx](LostHeroesTraining.rbxlx) pelo comando de abrir arquivo local no Roblox Studio. O arquivo contém a experiência e o código Luau.
2. Use Play, confirme um herói e equipe-o pelo inventário. Contorne a fonte, visite o pátio de treino a leste e siga pela ponte ao norte. Selecione o Saqueador na primeira clareira ou suba até o Colosso. Use Stop para retornar a Edit.
3. O Studio está configurado para memória. Não conte com retenção entre sessões. Não é preciso publicar nem habilitar acesso a serviços externos para esse fluxo.

## Estrutura e ferramentas

- [AGENTS.md](AGENTS.md) orienta o Codex e as seis skills em `.agents/skills/`. Git acompanha o arquivo do jogo e a documentação.
- [Design](docs/GAME_DESIGN.md) e [decisões](docs/DECISIONS.md) distinguem implementação e intenção.
- [Arquitetura](docs/ARCHITECTURE.md), [testes](tests/README.md) e [pendências](docs/KNOWN_ISSUES.md) orientam manutenção e validação.
- [Roteiro](docs/ROADMAP.md) registra o estado das etapas.
- [Guia artístico](docs/ART_GUIDE.md) orienta [originais](assets/blender/README.md), [exportações](assets/exports/README.md) e [texturas](assets/textures/README.md).
- [Kael R2](assets/animations/heroes/kael/README.md) reúne os caminhos da fonte, do atlas e das poses e explica como reconstruir o herói. As referências visuais foram verificadas localmente. Confira a disponibilidade das malhas e da textura ao trocar de máquina.
- As integrações MCP de Roblox Studio, Blender e Context7 apoiam desenvolvimento, arte e consulta técnica.
