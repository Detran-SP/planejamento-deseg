# Planejamento em Gantt da Divisão de Estudos para Segurança no Trânsito

Página para planejar e acompanhar as atividades da equipe: um gráfico de Gantt em que cada dia de uma atividade é marcado por status de execução, com registro das entregas e um card por projeto.

O código deste repositório é público. Os dados do planejamento **não ficam aqui**: eles ficam num banco Supabase, e só quem entra com e-mail `@detran.sp.gov.br` consegue ler ou editar.

## Como usar

- **Pincel:** escolha um status na barra superior e clique ou arraste sobre os dias de uma atividade. Clicar de novo com o mesmo status apaga a marcação. As teclas 1 a 7 trocam o pincel.
- **Feriados:** clique no número do dia no cabeçalho.
- **Mais dias:** botão "+ 30 dias".
- **Entregas:** clique num dia da linha "Entregas" de um projeto. Cada entrega pode ser ligada à atividade que a gerou.
- **Card do projeto:** clique no nome do projeto ou de uma atividade.
- **Exportar:** baixa uma cópia de segurança em JSON.

Status disponíveis: Planejado, Realizado, Realizado adiantado, Realizado atrasado, Entrega antecipada e Início atrasado.
