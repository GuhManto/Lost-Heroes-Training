# 09B.2 R2 · Aproximação na coluna oeste

## Diagnóstico em Play

O ponto da R1 (6,9, −331,7 em XZ) permitia alcançar o Colosso. As 17 tentativas iniciais sem espera para buscar caminho tiveram impacto. A sequência histórica de 5,3 s não continha o motivo de cancelamento. O mesmo sintoma apareceu em três variações instrumentadas, inclusive na coordenada original. O teste simulou uma busca recente da escolta definindo o tempo residual de nextPath e, em parte da série, um Colosso já deslocado. São condições de partida de teste. A movimentação e a resolução do combate foram executadas pelo servidor em Play, com um cliente e adaptador em memória.

CombatService ordenava que o Colosso perseguisse um ponto além do próprio limite. Enquanto o herói contornava a madeira e a coluna, o inimigo passava de 22 studs da origem. Targets.allowed invalidava a perseguição na próxima coleta. Nenhum dos três cancelamentos veio do limite de tempo de Movement.seek. Exemplo da quarta tentativa, com amostragem de aproximadamente 0,1 s:

| s | Kael XZ | Colosso XZ | Evento |
|---:|---|---|---|
| 0,10 | 7,2 / −334,4 | 39,5 / −315,6 | Hull_Log_Timber, sem desvio curto livre |
| 1,20 | 6,9 / −333,9 | 33,7 / −322,2 | Caminho calculado, primeiro trecho em andamento |
| 2,50 | 12,8 / −324,1 | 27,9 / −330,1 | Kael progride na curva |
| 2,90 | 16,1 / −326,9 | 25,6 / −331,5 | Ordem cancelada, destino mudou para a formação |

A distância exata registrada no cancelamento foi 22,509 studs. O dono estava a 14,52 do inimigo. O instante de validação pode ficar entre amostras. A correção em CombatService.engage projeta o destino do inimigo para dentro do raio original com margem de um passo de deslocamento. Preserva o teste territorial efetivo, a verificação de visão e as regras de golpe, velocidade e busca. Os pontos intermediários do navmesh continuam sujeitos às verificações normais.

## Oito pares com as mesmas condições iniciais

Jogador em (12, −338), yaw −90°. O deslocamento do Colosso é relativo à origem (40, −315). Distâncias em studs. A última coluna mede o maior afastamento observado depois da correção até o impacto.

| Ensaio | Kael XZ | Espera s | Deslocamento XZ | R1 | R2 s | Máximo R2 |
|---|---|---:|---|---|---:|---:|
| 1 | 6.9 / -331.7 | 1.1 | 0 / 0 | impacto | 2.8 | 21.15 |
| 2 | 6.9 / -331.7 | 0 | -7 / -4 | impacto | 1.7 | 20.87 |
| 3 | 6.9 / -331.7 | 0.7 | -7 / -4 | impacto | 2.2 | 21.32 |
| 4 | 7.2 / -334.4 | 0.8 | 0 / 0 | cancelou a 22.51 | 2.6 | 20.13 |
| 5 | 7.2 / -334.4 | 1.1 | 0 / 0 | cancelou a 22.38 | 2.9 | 21.25 |
| 6 | 6.9 / -331.7 | 0 | -10 / -3 | impacto | 1.6 | 21.01 |
| 7 | 6.9 / -331.7 | 0.6 | -10 / -3 | cancelou a 22.13 | 2.1 | 21.33 |
| 8 | 6.9 / -331.7 | 0.4 | -5 / 2 | impacto | 1.93 | 17.68 |

Todos os oito pares tinham caminho na consulta independente. Na R2 todos causaram 12 de dano e tiveram zero saltos. Cronometrando apenas chamadas de Movement.seek do herói, as médias ponderadas foram 23,41 µs antes e 23,05 µs depois. O cronômetro exclui a parte assíncrona de ComputeAsync, o cálculo do destino em engage e o restante da simulação. A diferença não comprova ganho de desempenho.

## Vinte partidas com Kael na R2

Coordenadas em XZ e orientação inicial em graus. Posição do jogador medida no fim do trecho. A consulta de controle, com raio 2, altura 6 e salto desativado, retornou Success em cada linha. A coluna de buscas conta apenas ComputeAsync do herói durante a ordem, sem a consulta independente. Um desvio local usa sondagem de volume. O trajeto mede posições reais da raiz. Tempo até a primeira redução de HP, com resolução de cerca de 0,1 s. Nenhuma ordem cancelada antes do dano. Nas linhas com derrota, houve dano nos dois sentidos no mesmo intervalo.

| Nº | Kael XZ | Jogador XZ | Yaw | Caminho (pontos) | s | Busca inicial | Recálculos | Desvio local | Trajeto | Dano | Saltos | Desfecho |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 6.9 / -331.7 | 12.0 / -338.0 | -90 | 13 | 2 | 1 | 0 | 0 | 24.36 | 12 | 0 | impacto |
| 2 | 7.2 / -334.4 | 12.0 / -338.0 | -90 | 15 | 2.1 | 1 | 0 | 0 | 26.55 | 12 | 0 | impacto |
| 3 | 6.4 / -330 | 11.1 / -330.2 | 180 | 13 | 1.9 | 1 | 0 | 0 | 24.37 | 12 | 0 | impacto |
| 4 | 6 / -332 | 11.0 / -336.0 | -60 | 13 | 2 | 0 | 0 | 1 | 26.85 | 12 | 0 | impacto |
| 5 | 5 / -334 | 10.0 / -338.0 | -75 | 14 | 2.1 | 0 | 0 | 1 | 27.93 | 12 | 0 | impacto e derrota |
| 6 | 7.6 / -332 | 13.0 / -335.0 | -80 | 14 | 2 | 1 | 0 | 0 | 26.34 | 12 | 0 | impacto |
| 7 | 5.6 / -329 | 10.0 / -334.0 | 170 | 13 | 1.7 | 0 | 0 | 1 | 23.27 | 12 | 0 | impacto |
| 8 | 6 / -327 | 9.0 / -321.0 | 0 | 12 | 1.6 | 0 | 0 | 1 | 21.15 | 12 | 0 | impacto |
| 9 | 5 / -326 | 7.0 / -322.0 | 20 | 12 | 1.6 | 0 | 0 | 1 | 21.72 | 12 | 0 | impacto |
| 10 | 4 / -332 | 10.1 / -330.8 | -100 | 13 | 1.9 | 0 | 0 | 1 | 25.67 | 12 | 0 | impacto e derrota |
| 11 | 8 / -335 | 12.0 / -338.0 | -120 | 15 | 2.2 | 1 | 0 | 0 | 28.2 | 12 | 0 | impacto |
| 12 | 8 / -337 | 13.0 / -340.0 | -95 | 15 | 1.9 | 0 | 0 | 1 | 25.74 | 12 | 0 | impacto |
| 13 | 6.5 / -331 | 12.0 / -333.0 | -70 | 13 | 2 | 1 | 0 | 0 | 25.7 | 12 | 0 | impacto |
| 14 | 7 / -332.7 | 13.0 / -335.0 | -90 | 13 | 2 | 1 | 0 | 0 | 25.37 | 12 | 0 | impacto |
| 15 | 5 / -331 | 11.0 / -334.0 | -50 | 13 | 1.9 | 0 | 0 | 1 | 26.11 | 12 | 0 | impacto e derrota |
| 16 | 4 / -327 | 9.0 / -323.0 | 30 | 12 | 1.7 | 0 | 0 | 1 | 23.12 | 12 | 0 | impacto |
| 17 | 4 / -329 | 9.0 / -334.0 | 160 | 12 | 1.7 | 0 | 0 | 1 | 23.44 | 12 | 0 | impacto |
| 18 | 3 / -331 | 8.0 / -335.0 | -60 | 13 | 1.9 | 0 | 0 | 1 | 26.22 | 12 | 0 | impacto |
| 19 | 6 / -335 | 11.0 / -339.0 | -90 | 14 | 2.1 | 0 | 0 | 1 | 28.02 | 12 | 0 | impacto |
| 20 | 7 / -333 | 12.0 / -338.0 | -130 | 14 | 2 | 1 | 0 | 0 | 25.2 | 12 | 0 | impacto e derrota |

## Regressão complementar

Com o mesmo desgaste de combate e recuperação normal, cada herói percorreu os trechos abaixo. Tempos em segundos até o primeiro impacto. As 12 partidas tiveram zero saltos e uma busca por unidade do jogador, sem recálculo adicional.

| Herói | Tronco leste | Oeste com espera de 0,8 s | Coluna com espera de 0,6 s e Colosso deslocado | Dano por caso |
|---|---:|---:|---:|---:|
| Kael | 1,8 | 2,7 | 2,2 | 12 |
| Néria | 1,5 | 2,3 | 1,7 | 7 |
| Toren | 2,1 | 3,0 | 2,5 | 6 |
| Zira | 1,5 | 2,4 | 1,9 | 8 |

O alvo cercado por quatro paredes temporárias produziu NoPath, uma busca e dois recálculos, cancelamento por ausência de progresso em 3,6 s, zero dano e zero saltos. As barreiras foram removidas. O teste de perímetro da R1 foi dispensado nesta revisão exclusiva de navegação.

Após reabertura sem sondas, o cliente observou Kael contornar o tronco leste e atingir o Colosso em 1,82 s e atingir o inimigo pelo oeste em 2,02 s. O ensaio inicial de leste começou do lado oeste ainda em retorno e terminou sem dano. O instrumento passou a verificar a posição antes de selecionar. Na variante em (6,9, −331,7), a seleção com o inimigo em retorno produziu 12 de dano em 2,3 s. Em todos os três trajetos válidos houve 12 de dano e zero saltos. A retirada para a ponte limpou o alvo e o herói retornou ao repouso a cerca de 6 studs. A barreira voltou a impedir dano e a ordem terminou em 3,7 s.

[Procedimento manual e condições de regressão](README.md).
