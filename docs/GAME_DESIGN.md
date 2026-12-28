# Jogo e regras locais

## Exploração experimental · 09B.1

A 09B.2 acrescenta duas descobertas provisórias, Santuário Esquecido e Mirante dos Ecos. O acampamento integra a clareira do Saqueador. O fogo é decorativo. Os 11 locais usam o mesmo histórico de sessão sem benefícios. O santuário não define história e o mirante não funciona como checkpoint.

A [rota existente](WORLD_09A.md) liga Vila dos Sobreviventes, Travessia do Rio e Floresta dos Ecos. Nomes e raios continuam provisórios. A entrada exibe nome e classificação. A primeira visita a cada ponto mostra “Local descoberto”. O histórico individual sobrevive ao renascimento e termina ao sair. Não há prêmio, persistência de visitas, bloqueio de acesso, viagem rápida ou checkpoint. O pátio continua permitindo treino dentro da vila segura.

## Direção aprovada

RPG 3D de exploração livre e identidade própria. O jogador conduz o avatar, encontra desafios, reúne heróis e os treina. A derrota e recuperação dos heróis perdidos orientam a narrativa futura. Anime Pixel Legends serve de referência mecânica.

### Identidade visual e leitura do jogo

Os heróis seguem proporções estilizadas do Roblox. Mesmo quando compartilham classe, subclasse, elemento e raridade, podem ter silhuetas, roupas, armas e paletas distintas. A aparência de um herói comum deve ser interessante desde o início. A evolução visual preserva os traços que permitem reconhecê-lo. Essa orientação artística não define novas regras de progressão nem vincula mudanças de aparência ao nível ou ao XP.

Na exploração, cenários low-poly estilizados destacam pontos de interesse e ajudam a identificar rotas. O HUD minimalista preserva a visão do mundo. Menus de fantasia organizam as informações para computador e dispositivos móveis. O [guia artístico](ART_GUIDE.md) registra a direção aprovada e as especificações ainda abertas. As interfaces locais e os modelos dos demais heróis permanecem provisórios.

### Kael R2

O visual aprovado para `hero_001` é um jovem espadachim aventureiro, confiante e enérgico, com influência oriental discreta. A espada de uma mão é uma escolha individual. Os demais atacantes podem usar armas diferentes. O projeto local usa a [R2](ART_GUIDE.md#kael-r2-no-projeto-principal). As poses acompanham o combate do servidor sem definir alcance, instante do dano ou cadência. Subclasse e raridade de Kael continuam em aberto.

## Ciclo implementado

Escolha um inicial uma vez por perfil e equipe uma instância. Ela acompanha o avatar. No pátio, selecione o boneco neutro. Para enfrentar hostis, atravesse a ponte e entre na floresta com o herói. A seleção é manual. O herói se aproxima e ataca automaticamente até o fim do confronto ou cancelamento. Sair da região permitida interrompe o ataque. A participação pode render XP individual e ouro ao dono. No Studio, troque ouro por tickets, invoque outra cópia ou cumpra a missão de teste. Novas aquisições entram desequipadas. A equipe comporta uma vaga.

Na [09A](WORLD_09A.md), os espaços de invocação, comércio e missões são referências físicas para orientação. A invocação de desenvolvimento continua disponível pela interface. O Saqueador da floresta conta para a missão existente Patrulha da arena. O portão reservado está fechado e não possui interação.

## Catálogo e passivas implementadas

Valores locais provisórios. Velocidade de ataque em ataques por segundo, movimento de combate em studs por segundo e alcance em studs.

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

## Treinamento e participação

Cada instância inicia no nível 1 com 0 XP. Para L abaixo de 30, o custo é `50 + 25 × (L − 1)` XP. Subtraia o custo a cada subida enquanto houver saldo. No teto, Keep preserva o saldo e o ganho para. Vida, ataque e defesa usam `round(base × (1 + 0,05 × (L − 1)))`. Velocidades e alcance não crescem com o nível.

O golpe básico considera ataque modificado e multiplicadores condicionais, aplica `100 / (100 + defesa efetiva)` e redução de dano, com arredondamento e piso de 1 para golpes comuns. A esquiva zera o dano. Conta a vida efetivamente perdida, incluindo retaliação válida.

Por vida do inimigo, cada herói que atinge `ceil(0,05 × vida máxima)` de dano recebe XP integral, sujeito ao teto. O dono qualificado recebe ouro uma vez, mesmo com mais de um participante elegível.

| Alvo | XP por herói | Ouro por dono |
|---|---:|---:|
| Boneco | 5 | 0 |
| Saqueador | 25 | 20 |
| Colosso | 75 | 60 |

## Economia e obtenção experimentais

Ouro inicial zero. No Studio, perfis novos recebem dez tickets e a troca custa 100 de ouro por ticket. Uma invocação no Chamado elemental gasta um ticket. O servidor sorteia entre elegíveis com probabilidade igual ao peso dividido pela soma. Com quatro pesos de 100, cada inicial tem 25%. Cópias têm IDs e progresso distintos.

Na Patrulha da arena, três vitórias válidas contra Saqueadores concedem uma única vez o Eco de Toren. Esse protótipo exclusivo de missão fica fora do Summon. A missão, o modelo do Eco, os nomes, taxas, limites e balanceamento são provisórios.

## Futuro

Expansão das regiões, dungeons, chefes, outras fontes de aquisição, narrativa e cutscenes seguem o [roteiro](ROADMAP.md). Atribuições de subclasses aos iniciais e crédito por suporte dependem de decisão. Consulte as [pendências](KNOWN_ISSUES.md).
