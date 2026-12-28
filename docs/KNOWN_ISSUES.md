# Pendências conhecidas

Prioridade sugerida para revisão. Alta indica risco para dados, distribuição ou validação de produção. Média afeta qualidade ou escopo. Baixa indica melhoria de fluxo. Uma validação ausente não demonstra defeito.

| Nº | Importância | Situação | Evidência ou decisão necessária |
|---|---|---|---|
| 1 | Alta | DataStore real não validado | Testar gravação, retorno e disputa de sessão em ambiente isolado autorizado |
| 2 | Alta | Carga de produção desconhecida | Medir carga crescente com jogadores, acompanhantes e inimigos |
| 3 | Alta | Mobile físico pendente | Medir toque, memória, quadros e estabilidade em aparelhos reais |
| 4 | Média | FBX e GLB original cinza nas duas experiências | A reaplicação nativa por nome funcionou. Conservar o mapeamento de cada modelo |
| 5 | Média | GLB com atlas reproduziu cores e mapas locais. Cores de vértice ficaram escuras | Verificar fidelidade PBR, transparência e emissão com amostras específicas antes de generalizar |
| 6 | Média | Apoio e saída variam com o colisor | A queda de 7 studs foi esclarecida. Avaliar rebote de 24 studs e saída após salto antes de usar como plataforma. Ver [ensaios](ART_GUIDE.md) |
| 7 | Alta | Persistência local verificada. Disponibilidade fora da máquina desconhecida | Verificar outra conta, máquina e ambiente de produção apenas quando autorizados |
| 8 | Média | [Kael R2](ART_GUIDE.md#kael-r2-no-projeto-principal) no projeto local | Reabertura, textura e sete movimentos Motor6D conferidos na mesma máquina. Validar disponibilidade de malhas e atlas em outro computador e em produção. Importação direta, animações publicadas, deformação por ossos, latência de rede, celulares físicos e carga multiplayer seguem sem validação. O ensaio de 20 cópias locais exclui IA, navegação e combate simultâneos |
| 9 | Média | Balanceamento provisório | Comparar progressão, recompensas e taxas com metas aprovadas |
| 10 | Média | Iniciais sem subclasses oficiais | Aprovar atribuições antes de alterar o catálogo |
| 11 | Média | Participação por cura e fortalecimento em aberto | Definir critérios e testar elegibilidade sem dano |
| 12 | Média | Equipe limitada a uma vaga | Aprovar capacidade futura e validar formação e custo |
| 13 | Média | Direção artística aprovada, desenhos individuais, composição final da interface e roteiro em aberto | Revisar cada desenho conforme o [guia artístico](ART_GUIDE.md), definir posições da interface após avaliar leitura em computador e mobile e submeter o roteiro ao responsável |
| 14 | Baixa | Seleção automática das skills em novas conversas não testada | Observar escolha em tarefas sem invocação explícita, separadamente da descoberta |
| 15 | Média | SHA-256 do PrismaDaMare.rbxlx experimental divergiu do manifesto da 08.5D.2 antes da retomada | XML legível, oito malhas presentes. Preservar as versões e comparar com a cópia histórica se disponível. O projeto principal e as fontes artísticas conferem |
| 16 | Média | [Arte 09A.1](WORLD_09A.md) em revisão | Estrutura da 09A aprovada. Rever encontros entre galhos, fachadas, bordas das trilhas e colisores simplificados. A câmera pode atravessar decoração sem consulta. O rio mantém piso sólido |
| 17 | Média | Visibilidade, streaming e ocupação compartilhada | Medições em Studio com um jogador e simulação de tela. Validar descarregamento sob pressão de memória, rede, múltiplos jogadores reais e aparelhos físicos antes de extrapolar |
| 18 | Baixa | Nomenclatura histórica | Patrulha da arena conserva o nome da missão de desenvolvimento. O Saqueador está na floresta. Rever textos quando o conteúdo for aprovado |
| 19 | Alta | Custo e portabilidade do kit Vale | A praça atingiu 773.421 triângulos na amostra do Studio e o total de memória observado subiu. Validar dispositivos modestos, perfil de GPU, instâncias distantes e outra máquina. Preservar GLB e atlas para recuperação. Importação local sem garantia de distribuição |
| 20 | Alta | R1 · composição mais cara na amostra automática | Repetir com nível gráfico fixo e GPU instrumentada. Não extrapolar média de quadro para celular. Conferir streaming e custo de 840 sólidos em multiplayer |
| 21 | Média | R1 · aproximações e juntas | Rever extremidades das cercas, recortes de pedras e telhas. A água conserva piso caminhável. A recuperação após dois deslocamentos foi retestada localmente, sem garantia sob latência |

## Observação de reabertura da R1

O Output do último Play registrou falha de representação para a textura 136217185161786, já referenciada nas dez MeshParts de Kael no backup. O personagem apareceu colorido nas capturas locais. Preservar o atlas original e validar outra sessão e máquina antes da distribuição. A referência não foi substituída nem publicada.
