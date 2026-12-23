# Planejamento DESEG

Gantt de planejamento da Divisão de Estudos para Segurança no Trânsito: cada dia de uma atividade é marcado por status de execução, com registro das entregas e um card por projeto.

O código deste repositório é público. Os dados **não ficam aqui**: ficam num banco Supabase, e só usuários cadastrados com e-mail `@detran.sp.gov.br` conseguem ler. Só quem está na lista de editores consegue alterar.

## Como usar

- **Barra superior:** os botões redondos são, em ordem, Hoje, Desfazer, Selecionar, Novo projeto e Apagar (o nome aparece ao passar o mouse). Exportar, Alterar senha e Sair ficam no menu de três pontos.
- **Pincel:** escolha um status e clique ou arraste sobre os dias de uma atividade. Clicar de novo com o mesmo status apaga a marcação. As teclas 1 a 6 trocam o status, 7 é Apagar e 8 é Selecionar. Para quem só consulta, os status servem de legenda.
- **Selecionar:** não pinta. Arraste para selecionar dias; Ctrl+C copia, Ctrl+V cola a partir do dia selecionado e Delete apaga.
- **Desfazer:** botão ou Ctrl+Z.
- **Projetos:** a seta ao lado do nome recolhe ou expande (recolhido, a linha do projeto mostra a sombra dos dias marcados); as setas ↑ e ↓ mudam a ordem.
- **Dias:** o próximo mês aparece ao rolar até o fim, ou pelo botão "+ mês". Clique no número do dia para marcar feriado.
- **Entregas:** clique num dia da linha "Entregas" de um projeto e ligue a entrega à atividade que a gerou. No card, as entregas aparecem dentro da atividade.
- **Card do projeto:** clique no nome do projeto ou de uma atividade.
- **Canvas de pesquisa:** o site lê o PowerPoint do modelo `DESEG_CanvasPesquisas` (um produto por slide). No menu de três pontos, "Novo projeto a partir do canvas" cria o projeto; no fim do card, "Importar canvas do projeto" atualiza um projeto existente. Cada caixa é reconhecida pelo seu título: OBJETIVO vai para a descrição; cada linha de PRAZOS vira uma atividade (a duração ou data fica na descrição da atividade, sem preencher o prazo); os demais campos (justificativas, benefícios, características dos produtos, escopo, não escopo, bases de dados, métodos, riscos e stakeholders) aparecem no card agrupados pelas perguntas do canvas. Antes de importar, dá para escolher o slide e desmarcar atividades. Também aceita .docx, .pdf, .txt ou texto colado com os mesmos títulos.
- **Exportar:** baixa uma cópia de segurança em JSON. Vale fazer uma vez por semana.

## Configuração

1. No **SQL Editor** do Supabase, rode [`supabase/schema.sql`](supabase/schema.sql) e depois [`supabase/editores.sql`](supabase/editores.sql) (com o e-mail de quem edita).
2. Em **Authentication > Users**, crie os usuários com senha e marque *Auto Confirm User*. Em **Authentication > Sign In / Providers**, deixe desligado *Allow new users to sign up*.
3. Em **Project Settings > API**, copie a *Project URL* e a chave *publishable* para o [`config.js`](config.js).
4. Em **Settings > Pages** deste repositório, publique a partir da branch `main`, pasta raiz.

### Observações

- A chave *publishable* pode ficar pública. Quem protege os dados são as regras do banco.
- Cada pessoa pode trocar a própria senha no botão "Alterar senha". Se alguém esquecer a senha, apague e recrie o usuário no Supabase; os dados não são afetados.
- Para dar ou tirar permissão de edição, veja os comandos no fim do `editores.sql`.
- No plano gratuito, o Supabase pausa o projeto depois de 7 dias sem uso e não faz cópia de segurança automática. Para reativar, use *Resume project* no painel.
