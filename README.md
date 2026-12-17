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

## Configuração (feita uma vez)

1. Crie um projeto gratuito em [supabase.com](https://supabase.com).
2. No **SQL Editor**, rode o arquivo [`supabase/schema.sql`](supabase/schema.sql). Ele cria a tabela e as regras de acesso por domínio de e-mail.
3. Ainda no SQL Editor, rode o arquivo de dados iniciais, que é enviado separadamente e **não deve ser publicado aqui**.
4. Em **Authentication > URL Configuration**, coloque o endereço do GitHub Pages em *Site URL* e em *Redirect URLs*.
5. Em **Project Settings > API**, copie a *Project URL* e a chave *anon* (ou *publishable*) para o arquivo [`config.js`](config.js).
6. Em **Settings > Pages** deste repositório, publique a partir da branch `main`, pasta raiz.

### Observações

- A chave *anon* pode ficar pública. Quem protege os dados são as regras do `schema.sql`.
- O e-mail padrão do Supabase envia poucos links de acesso por hora. Para uma equipe grande, configure um SMTP próprio em *Authentication > Emails*. Depois do primeiro acesso, o login fica salvo no navegador.
- O link de acesso precisa ser aberto no mesmo navegador em que foi pedido.
- Para liberar outro domínio de e-mail, altere a função `is_equipe` no `schema.sql` e o campo `emailDomain` no `config.js`.
