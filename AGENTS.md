# Instruções para Lost Heroes Training

Defeitos comprovados e validações obrigatórias permanecem na etapa de origem até correção e verificação ou decisão explícita do responsável. Nunca os transfira automaticamente. Para testes externos, reutilize exclusivamente a [QA privada](docs/VALIDACAO_EXTERNA.md) com autorização vigente e confirme os IDs antes de operar.

RPG 3D no Roblox com exploração livre, coleção, treinamento individual, combate semiautomático e narrativa própria. Anime Pixel Legends inspira mecânicas. Preserve a identidade visual original do projeto.

## Autoridade e escopo

O responsável humano aprova escopo, gameplay, narrativa e identidade visual. O ChatGPT auxilia no planejamento, direção criativa, arquitetura e prompts. O Codex implementa, testa, documenta e relata evidências. Não fixe decisões artísticas ou de gameplay sem aprovação.

Comece pelo [README](README.md). Confira [decisões](docs/DECISIONS.md), [design](docs/GAME_DESIGN.md), [arquitetura](docs/ARCHITECTURE.md), [guia artístico](docs/ART_GUIDE.md), [pendências](docs/KNOWN_ISSUES.md) e [etapas](docs/ROADMAP.md). Sinalize divergências. Respeite a decisão explícita mais recente do responsável e as restrições de segurança. O roteiro nunca autoriza a etapa seguinte.

## Ferramentas e skills

Use Git para revisar alterações, Roblox Studio MCP para inspecionar, editar e testar o jogo, Blender MCP para trabalho 3D autorizado e Context7 MCP para consultar documentação técnica. Confira disponibilidade antes de depender de uma integração. Combine as skills pertinentes.

- [lht-development](.agents/skills/lht-development/SKILL.md) para Luau, arquitetura, remotos e persistência.
- [lht-game-design](.agents/skills/lht-game-design/SKILL.md) para regras, progressão e balanceamento.
- [lht-world-building](.agents/skills/lht-world-building/SKILL.md) para escala, circulação, regiões e navegação.
- [lht-3d-modeling](.agents/skills/lht-3d-modeling/SKILL.md) para modelos originais e importação.
- [lht-testing](.agents/skills/lht-testing/SKILL.md) para testes, regressões e integridade.
- [lht-performance](.agents/skills/lht-performance/SKILL.md) para medições, carga e otimização.

## Procedimento

1. Inspecione Git, arquivos e estado das ferramentas relevantes. Leia instruções e skills aplicáveis, delimite a autorização e preserve alterações locais. Antes de editar o jogo, registre o SHA-256 e faça backup externo verificado quando necessário.
2. Preserve funcionalidades aprovadas. Reutilize módulos, mantenha a autoridade do servidor, valide remotos e proteja migrações, bloqueios de sessão e revisões. Evite sistemas duplicados e dependências dispensáveis. Não rebalanceie sem autorização.
3. Execute testes pertinentes, corrija falhas e repita os cenários afetados. Remova instrumentos temporários, volte a Edit e salve o arquivo local se o jogo mudou. Confira XML, hash e diferenças no Git. Em tarefas documentais valide conteúdo, links e integridade sem iniciar gameplay.
4. Relate arquivos, decisões, evidências, limitações e pendências. Distinga comprovação local, simulação, resultado parcial, falha, bloqueio e teste não executado. Código escrito não comprova funcionamento. Validação local não comprova produção. Encerre a etapa e aguarde revisão.

Não exponha credenciais nem use assets de procedência desconhecida. Exija autorização para serviços pagos, publicação, envio permanente de assets, commits e pushes. Altere configurações globais somente com necessidade e aprovação.
