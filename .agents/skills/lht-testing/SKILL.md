---
name: lht-testing
description: "Use no Lost Heroes Training para planejar ou executar validação de passivas e sistemas, regressão, segurança, multiplayer, persistência, testes mobile e verificação de entregas no Studio."
---

# Validação e regressão

## Objetivo e uso
Vincule cada requisito a uma evidência reproduzível. Se o pedido for apenas planejar, não execute os testes. A decisão explícita mais recente do responsável prevalece. Esta skill não libera etapas futuras.

## Procedimento
1. Registre escopo, Git, arquivo, SHA-256 inicial e estado do Studio. Compare XML e conteúdo em Edit. Antes de alterar o projeto, crie cópia local externa com nome único, confira igualdade dos hashes e preserve alterações não registradas. Se houver trabalho não salvo, não o perca ao trocar de experiência.
2. Para cada caso, anote pré-condição, entrada, resultado esperado, ambiente e método de observação. Isole perfis, tempo, RNG e equipes temporárias. Automatize limites e invariantes em Luau. Não assuma que as sondas de etapas anteriores permanecem no arquivo.
3. Em Play, observe servidor, cliente e Output. Teste entrada, escolha única, inventário, equipar e desequipar, entidade física, troca de alvo, morte, renascimento e saída. Para passivas, compare antes, exatamente no limite e depois. Verifique expiração, isolamento por equipe, ausência de recursão e limpeza sem alterar a classe dos iniciais.
4. Com dois clientes reais, verifique perfil alheio, contribuição simultânea, XP individual, ouro único por dono, efeitos e desconexão durante gravação. Diferencie isso de dois perfis simulados. Em mobile, registre emulador ou aparelho, orientação, áreas seguras, legibilidade, rolagem e toque.
5. Teste pedidos inválidos, repetidos e simultâneos, valores negativos, NaN, infinitos, preço forjado e chave de outra sessão. Cubra saldo insuficiente, débito único, resultado de invocação e missão exclusiva após reconexão.
6. Use MemoryAdapter em ambiente isolado para testar migração v3 → v4, rejeição de corrupção sem sobrescrita, recarga, falha de gravação, confirmação perdida, nova revisão durante salvamento e perda de bloqueio. O DataStore real permanece pendente. Não habilite serviços externos nem trate simulação em memória como persistência de produção.
7. Após correções, repita o caso original e regressões relacionadas. Remova apenas instrumentos próprios, desconecte eventos, restaure configurações temporárias e encerre Play. Confirme Edit. Se o escopo incluir alteração e salvamento local, verifique o destino, salve efetivamente, releia o XML e compare fontes, IDs, remotos e objetos temporários. Reconfira backup, SHA-256 e Git.

## Restrições e critérios
Nunca converta plano, leitura de código ou teste histórico em aprovação atual. Não publique, faça commit ou push automaticamente.

| Estado | Evidência |
|---|---|
| Aprovado | Executado, com resultado esperado observado em todo o caso. |
| Parcialmente aprovado | Parte do escopo passou e o restante ficou inconclusivo ou sem cobertura. |
| Reprovado | Comportamento observado contraria um requisito. Registre a falha mesmo que outros casos passem. |
| Não executado | Nenhuma execução nesta rodada. |
| Bloqueado | Dependência, permissão ou condição concreta impediu a execução. Identifique o impedimento. |

## Entrega
Apresente uma linha por requisito com ambiente, esperado, observado, evidência e estado. Liste falhas, correções, retestes, capturas, resultados do Output, arquivos, hashes e pendências. Não declare concluída uma etapa com requisito obrigatório em aberto.

## Regressão ambiental · 09B.2 R1
Em regressão de aproximação, registre a posição real do herói, estados, saltos, trajetória e primeiro dano. Aguarde a recuperação e descarte partidas fora do ponto inicial. Repita o contorno em ambos os sentidos e isole um alvo inacessível apenas em Play. Consulte tests/World09B2R1.luau e tests/README.md.
