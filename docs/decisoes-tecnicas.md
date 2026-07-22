# Decisões técnicas e trade-offs

| Decisão | Benefício | Trade-off |
| --- | --- | --- |
| Express com EJS | Entrega integrada de backend e interface | Renderização no servidor exige disciplina de componentes |
| Sessões no servidor | Revogação e controle centralizados | Requer armazenamento compartilhado em escala |
| Knex para bancos suportados | Padroniza acesso e migrations | Diferenças de dialeto ainda precisam ser tratadas |
| Importação com prévia | Evita aplicar arquivo incorreto | Adiciona uma etapa ao fluxo administrativo |
| Job programado de atualização | Reduz trabalho repetitivo | Precisa de exclusão mútua e observabilidade |
| PWA e Web Push | Acesso recorrente e comunicação contextual | Exige gestão de permissões e endpoints expirados |
| Regras organizadas por ciclos e campanhas | Preserva contexto temporal | Domínio mais rico que um cadastro simples |

## Princípio de produto

Transparência não é apenas exibir um score. A aplicação precisa informar contexto, composição e relação com níveis e benefícios, preservando as regras e os limites autorizados pela instituição.

