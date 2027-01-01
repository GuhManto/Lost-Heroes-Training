---
name: lht-game-design
description: "Use no Lost Heroes Training para revisar propostas de balanceamento, regras de gameplay, identidade, narrativa, classes, atributos, progressão, economia e formas de obtenção de heróis."
---

# Decisões de gameplay

## Objetivo e uso
Distinguir direção aprovada, parâmetros atuais e propostas ao avaliar uma mecânica. A decisão explícita mais recente do responsável prevalece. Esta skill não libera etapas futuras.

## Procedimento

Kael R2 do Blender permanece oficial com rig R6 e sete movimentos. A reformulação e a migração R15 foram canceladas na 09B.3 R3. Preserve os estudos exclusivamente no Sandbox.

1. Compare a proposta com o catálogo e as regras da versão local. Identifique o problema do jogador e os sistemas atingidos. Registre o cenário atual antes de propor alterações.
2. Preserve o RPG 3D de exploração livre, identidade própria e heróis estilizados. Anime Pixel Legends inspira mecânicas e progressão. Não copie personagens, arte ou interfaces. Pixel art não é obrigatória.
3. O avatar continua sob controle do jogador. Os heróis independentes acompanham o dono, recebem seleção manual de alvo e executam combate semiautomático. Cada cópia progride individualmente. Respeite o treinamento, a coleção, o Summon e as missões exclusivas. Outras atividades e cutscenes sobre a derrota e recuperação dos heróis perdidos são direções futuras.
4. Compare antes e depois em cenários equivalentes, incluindo cópias, efeitos combinados, elegibilidade e tempo de progressão. Não aplique mudanças numa revisão.

## Referência implementada na Etapa 08

Confira Catalog e HeroStatsService. As colunas finais seguem Health, Attack, Defense, AttackSpeed, MoveSpeed e Range.

| ID | Nome | Elemento | Classe | Vida | ATQ | DEF | Vel. ataque | Movimento | Alcance |
|---|---|---|---|---:|---:|---:|---:|---:|---:|
| hero_001 | Kael | Fire · Fogo | Attacker · Atacante | 100 | 18 | 6 | 1 | 14 | 5 |
| hero_002 | Néria | Water · Água | Support · Suporte | 95 | 10 | 8 | 1 | 14 | 12 |
| hero_003 | Toren | Earth · Terra | Defender · Defensor | 150 | 9 | 16 | 0,8 | 11 | 4 |
| hero_004 | Zira | Lightning · Raio | Speedster · Velocista | 85 | 12 | 5 | 1,6 | 20 | 5 |

Confira SubclassCatalog, PassiveService, CombatEffects e DamageService. Mantenha independentes classe, elemento, origem e eventual raridade. A subclasse opcional deve ser compatível com a classe. Os iniciais estão sem atribuição fixa. Guardião permanece excluído.

| Classe | Subclasse e chave | Passiva e condição |
|---|---|---|
| Atacante | Atirador · Marksman | Precisão Distante multiplica por 1 + 0,25 × clamp(distância / alcance, 0, 1). Não habilita disparo fora do alcance. |
| Atacante | Assassino · Assassin | Alvo Isolado dá +30% sem outro hostil vivo registrado até 15 studs do alvo. O boneco é neutro. |
| Atacante | Executor · Executioner | Golpe Final dá +35% abaixo de 30% de vida imediatamente antes do golpe. Igual a 30% não ativa. |
| Defensor | Couraçado · Armored | Armadura Inabalável reduz em 20% o dano após a defesa, antes do arredondamento. |
| Defensor | Regenerador · Regenerator | Vitalidade Contínua recupera 3% da vida máxima a cada 5 s vivo em combate, limitada ao máximo. |
| Defensor | Retaliador · Retaliator | Contraofensiva reflete 20% da perda efetiva por golpe básico, arredondada, sem cadeia ou nova defesa. Conta como contribuição. |
| Suporte | Curandeiro · Healer | Benção Vital cura 10% da vida máxima do outro aliado vivo com menor proporção de vida até 15 studs a cada 4 acertos. Sem aliado válido, cura a si. |
| Suporte | Amplificador · Amplifier | Aura de Poder dá +15% de ataque a outros aliados vivos até 15 studs. Sem soma de fontes iguais. |
| Suporte | Debilitador · Weakener | Fraqueza Exposta reduz em 20% a defesa efetiva contra a própria equipe por 5 s após acerto. Renova sem somar. |
| Velocista | Frenético · Frenzied | Aceleração Crescente dá +5% de velocidade de ataque por acerto até 6 acúmulos (+30%). Zera após 3 s sem acerto ou ao encerrar combate. |
| Velocista | Evasivo · Evasive | Reflexos Sobrenaturais ignora cada quinto ataque básico inimigo válido. Dano zero, sem piso ou retaliação. |
| Velocista | Perseguidor · Pursuer | Caçada Implacável dá +35% de movimento na perseguição fora do alcance. Não afeta a escolta. |

## Restrições e parâmetros provisórios

- Nomes, modelos experimentais, balanceamento, nomes de regiões futuras e capacidade de uma vaga são provisórios. Não promova propostas a decisões finais.
- ProgressionConfig inicia no nível 1 com 0 XP, teto 30. Custo para subir de nível L igual a 50 + 25 × (L − 1). Vida, ataque e defesa crescem 5% da base por nível adicional e são arredondados.
- Contribuição mínima por herói de 5% da vida máxima, arredondada para cima. Boneco, Saqueador e Colosso dão respectivamente 5, 25 e 75 XP por elegível e 0, 20 e 60 de ouro por dono qualificado.
- Taxas e probabilidades experimentais no Studio. Dez tickets iniciais, 100 de ouro por um ticket, uma invocação por ticket no Chamado elemental. Quatro pesos de 100 resultam em 25% cada com todos elegíveis. Recalcule pela distribuição autorizada.
- Patrulha da arena é missão de desenvolvimento. Três vitórias válidas sobre Saqueadores concedem uma vez o Eco de Toren, protótipo exclusivo fora do Summon. Não generalize sua regra para o conteúdo futuro.

## Validação e entrega
Indique quais regras preservar, quais valores são provisórios, conflitos, efeito estimado e validações necessárias. Informe a decisão que depende de aprovação. Não altere catálogos por conta própria.
