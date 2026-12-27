# Testes

Reserve esta pasta para cenários reproduzíveis e instrumentos permanentes revisados. Use tmp/ para descartáveis locais. Não versione capturas temporárias, credenciais ou perfis reais.

## Proposta de regressão do mundo

Os [ensaios da 09A](../docs/WORLD_09A.md) podem ser convertidos nos casos abaixo. A proposta não instala um executor nem cria serviços em Play.

1. **Estrutura em Edit** — ler XML e árvore. Verificar uma entrada por tipo, posição no volume correto, altura sobre piso, folga de perseguição e ausência de pasta de execução salva.
2. **Circuito de navegação** — consultar caminhos sem saltos para raio 2 e altura 6, depois atravessar a pé com o herói. Amostrar posição e estado. Registrar travamento, salto de posição, colisão, duração, parada e inversão. Incluir a casa oeste e as três subidas.
3. **Fronteiras** — testar centro, borda e exterior dos volumes. Enviar Target pelo remoto real, inclusive perto do treino pelo lado externo. Recuar em combate até a ponte. Exigir cancelamento, HP estável e retorno do hostil. Usar o serviço já inicializado no servidor de jogo. Um require isolado do serviço de inimigos em outra VM pode repetir a inicialização.
4. **Ciclo e recompensas** — em MemoryAdapter, escolher, equipar, invocar, derrotar três Saqueadores e conferir XP, ouro, tickets, missão e recarga. Repetir liquidação por vida, testar bloqueio de sessão, derrota, morte do avatar, saída e limpeza. Conferir passivas em atores isolados.
5. **Carga** — salvar câmeras e trajetos. Comparar quadros, memória, física, navegação e Scene Analysis com o mesmo perfil de qualidade. Repetir em dois clientes reais e aparelhos físicos quando disponíveis. Três acompanhantes temporários não reproduzem três jogadores.

Siga [lht-testing](../.agents/skills/lht-testing/SKILL.md). Registre ambiente, versão, preparação, passos, resultado esperado, observado e evidências. Distinga simulação em MemoryAdapter de DataStore real. Classifique cada cenário como aprovado, parcialmente aprovado, reprovado, bloqueado ou não executado. Consulte as [pendências](../docs/KNOWN_ISSUES.md).
