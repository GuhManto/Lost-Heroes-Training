---
name: lht-performance
description: "Use no Lost Heroes Training para medir ou otimizar custo de scripts, física, memória e renderização, investigar travamentos e avaliar carga de acompanhantes, mapas ou assets em desktop e mobile."
---

# Desempenho técnico e artístico

## Objetivo e uso
Localize o gargalo por subsistema antes de propor ou executar otimizações. Distingua estimativa, medição local e carga real. Prevalece a decisão explícita mais recente do responsável. Esta skill não libera etapas futuras.

## Procedimento
1. Fixe cenário reproduzível, dispositivo, qualidade gráfica, câmera, duração, aquecimento, jogadores, unidades ativas e visíveis. Registre a linha de base com MicroProfiler e, para custo da cena, Scene Analysis no Studio. Consulte as ferramentas disponíveis na sessão. Separe servidor e cliente.
2. Aumente a carga progressivamente. Para avaliar cem acompanhantes, por exemplo, compare 1, 5, 10, 25, 50 e 100 em ambiente isolado conforme a estabilidade permitir. Separe ociosidade, marcha, obstáculo comum, combate e remoção em massa. Registre a carga realmente atingida. Não altere a capacidade permanente de equipe. Interrompa a escalada se o ambiente perder estabilidade.
3. Colete número de amostras, média, P95 e pico quando aplicáveis. Compare cenários equivalentes antes e depois de uma única mudança. Declare o que cada cronômetro inclui.

| Área | Observar e investigar |
|---|---|
| Scripts | Tempo de CPU e frequência real de HeroCombat e HeroFollowers. HeroEntityService compartilha o agendador. Confira CombatConfig.Step (0,05 s) e HeroWorldConfig.Step (0,12 s). São intervalos configurados. Evite loops por entidade, busca integral no Workspace e consultas de saldo por quadro. |
| Física | Tempo de simulação, corpos ativos, colisões, juntas, autoridade de rede e reconstrução de caminhos. Use pathfinding sob demanda, reavalie obstáculos e destino antes de recalcular. Confira RepathInterval e descarte caminhos antigos. Simplifique colisão decorativa sem perder piso ou bloqueios necessários. |
| Memória | Compare antes de criar, no pico e após sucessivos ciclos de remoção. Verifique instâncias, tabelas por sessão, conexões, animações, efeitos, referências de alvo e registros por vida. Investigue crescimento persistente. |
| Renderização | Meça tempo de quadro no cliente, GPU quando disponível, MeshParts visíveis, triângulos, materiais, texturas, transparências, sombras e luzes. Avalie reutilização de malhas, distância de detalhe e redução de animações fora de vista. Considere o custo de perder descarte espacial ao unir peças. |

4. No mobile, compare vistas densas e deslocamento rápido. Diferencie emulação de tela de capacidade do hardware. Avalie StreamingEnabled em cópia autorizada com carga, descarregamento e retorno. Verifique referências ausentes, memória, pausas e continuidade das interações.

## Restrições e validação
Não altere globalmente qualidade, streaming, balanceamento ou autoridade do servidor para melhorar números sem autorização. Confirme equivalência funcional e limpeza das sondas. Um lote de liquidações em memória não mede física ou rede. Poucos jogadores ou cem unidades simuladas não comprovam escalabilidade em produção.

## Entrega
Apresente cenário, versão, ambiente, ferramenta, unidade, amostras e resultados separados por subsistema. Informe regressões, limitações, hipótese prioritária e próximo ensaio. Se só houver estimativa, identifique as premissas sem fabricar medições.
