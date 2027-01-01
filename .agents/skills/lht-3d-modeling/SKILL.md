---
name: lht-3d-modeling
description: "Use no Lost Heroes Training para criar ou revisar modelos 3D originais no Blender, preparar malhas, materiais, pivôs e exportações FBX ou GLB e validar importação real no Roblox Studio."
---

# Modelagem e transferência de assets

## Objetivo e uso
Produza um modelo editável e verifique a fidelidade entre programas no escopo solicitado. Em revisão, inspecione sem modificar. Prevalece a decisão explícita mais recente do responsável. Esta skill não libera etapas futuras.

## Procedimento

Na 09B.3 R3 o responsável manteve Kael R2 do Blender, rig R6 e sete animações. Preserve os editáveis e o acabamento aprovado. A migração R15 foi cancelada. Mantenha as variações experimentais apenas no Sandbox.

1. Pelo Blender MCP, consulte get_addon_status e get_scene_info. Confira arquivo, cena, seleção, modo e alterações não salvas. Isole o trabalho e preserve os originais. Use nomes inéditos e restaure a cena anterior. Confirme referências visuais aprovadas, função, tamanho em studs e frente.
2. Defina orçamento por categoria antes de detalhar. Para adereços repetidos e vegetação, estime triângulos por unidade × cópias visíveis, materiais e transparência. Para estruturas modulares, estime por trecho e por vista. Para peças de destaque, preserve a silhueta na distância de câmera prevista. Para personagens, acrescente deformação, ossos e animações simultâneas. Registre meta numérica proposta e custo agregado, valide com medições e confira limites atuais do tipo de asset no Creator Hub.
3. Modele de forma convencional ou procedural com recursos nativos. Agrupe peças por função e material, com nomes estáveis entre programas. Remova faces internas dispensáveis, vértices soltos e degenerações. Inspecione normais, bordas, triangulação, transformações e pivô. Para objetos apoiados, considere a origem na base. Verifique UVs, densidade, costuras e texturas quando usadas.
4. Use look para conferir frente, perfil e vista de jogo. Corrija e reavalie. Salve o .blend editável, preserve versões de exportação e exporte somente os objetos previstos. Para props estáticos, teste FBX Unit Scale, fator 1, frente −Z e vertical Y. Para GLB use glTF 2.0 com Y para cima, materiais e normais. Confira dimensões e conteúdo dos arquivos.
5. No Studio, identifique a experiência separada de teste. Se o MCP exigir upload, use o importador nativo com Upload to Roblox desmarcado. Se não for possível garantir o modo local, interrompa essa operação. Confirme MeshParts reais, escala junto ao avatar, orientação, pivô, hierarquia e aparência antes de ajustar. Não simule importação com Parts.
6. Separe geometria visual de colisão quando útil. Para decoração estática, confira Anchored, CanCollide, CanQuery, CanTouch e CollisionFidelity. Teste percursos, raios e quedas com trajetória observada em Play. Compare capturas antes e depois das correções e reabra a experiência local.

## Evidência da Etapa 08.5A
O Prisma da Maré teve 844 vértices, 1.504 triângulos, oito objetos de malha, seis materiais, oito MeshParts e altura de seis studs. A meta de 2.000 triângulos valeu apenas para esse experimento. O FBX chegou cinza em Plastic. Foi preciso reaplicar Slate, Metal, SmoothPlastic e Neon no Studio. Neon sozinho não ilumina o entorno como uma luz. Exportou-se GLB sem validar a transferência de materiais. Raios e quedas curtas passaram, a queda alta foi inconclusiva. A reabertura funcionou na mesma máquina. Portabilidade e disponibilidade em produção seguem desconhecidas.

## Verificações incorporadas na 08.5D.2
Consulte o [guia artístico](../../../docs/ART_GUIDE.md). Confira Upload to Roblox por arquivo, inclusive em filas. Para cores de vértice, confirme COLOR_0 e Ignore Vertex Colors desmarcado. Para PBR, verifique UVs, imagens, mapas e aparência após reabertura. Compare IDs ao reabrir a mesma experiência. Ao reimportar, compare nomes, geometria e aparência, pois os IDs podem mudar. Em quedas, descarte sobreposição inicial e registre contatos, velocidade e trajetória até o repouso.

## Acabamento de heróis
- Preserve a identidade individual, os editáveis, o atlas e as definições de poses por revisão. Confira dependências empacotadas e hashes. Consulte a [reconstrução de Kael R2](../../../assets/animations/heroes/kael/README.md).
- Prefira textura para detalhes faciais planos. Antes de aumentar a resolução, revise UVs e compare expressão, contornos e olhos de frente, de perfil e em três quartos.
- Inspecione todos os ângulos, incluindo topo, nuca, costas e têmporas. Procure exposição indevida do couro cabeludo entre mechas. Ajuste a cobertura interna preservando o desenho e a silhueta.
- Inspecione normais, faces abertas, superfícies coplanares e ornamentos sobrepostos. Confira interseções, fixações e leitura da silhueta ao longo dos movimentos e transições no Blender e em Play.
- Os 5.460 triângulos, dez MeshParts e atlas de 512 × 512 descrevem Kael R2. Defina o orçamento de cada personagem conforme sua finalidade e testes de carga.

## Identidade ambiental
Consulte a [referência ambiental](../../../docs/ART_GUIDE.md#referência-permanente-de-qualidade-ambiental). Em produção autorizada, crie no Blender módulos originais de low-poly estilizado com detalhe moderado. Varie copas facetadas, rochas, telhados com telhas representadas, vigas, vãos, alvenaria quebrada e fragmentos. Adapte portões, pilares, cristais e ornamentos à região. Use as referências como orientação de qualidade, preservando composição e identidade próprias.

Teste os módulos montados no espaço reservado pelo blockout, com o avatar e acompanhantes. Preserve as rotas, concentre detalhe nos marcos e compare custo agregado e leitura em tela pequena. Adie a produção definitiva quando a tarefa se limitar ao blockout.

## Restrições
Não utilize serviços pagos ou assets externos, publique ou envie assets permanentemente sem aprovação. Não sobrescreva fontes. Não trate um ID numérico local como comprovação de disponibilidade em outra máquina.

## Validação e entrega
Informe caminhos, tamanhos, configurações, estatísticas por malha e conjunto, orçamento versus medição, capturas comparáveis, correções, colisões, lacunas e estado das cenas. Distinga exportado, importado localmente e verificado em outro ambiente.

## Kits de ambiente
Teste uma amostra de arquitetura, copa, pedra, vegetação e acessório no Sandbox existente antes de multiplicar variantes. Exporte somente a cena pretendida. Confira a lista de nós no GLB para detectar objetos da cena de trabalho. Faça uma prova de eixo com uma fachada assimétrica e outra com um objeto vertical. Separe rotação da malha e orientação do colisor. Registre centro, dimensões, orçamento por família e multiplicidade no mapa. Reabra o .blend em processo limpo e confirme cena ativa, objetos e dependências. A gravação como biblioteca pode abrir uma cena vazia mesmo com os objetos presentes.

## Regressão ambiental · 09B.2 R1
Em cristais compostos, projete os volumes das hastes acessíveis a partir do GLB, aplicando escala, pivô e orientação de cada cópia. Confira a silhueta lateral com o avatar. Uma caixa envolvente única pode bloquear ar ou deixar saliências acessíveis.
