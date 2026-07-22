# PRIME

![Capa do case PRIME](assets/capa.svg)

> Estudo de caso técnico de uma plataforma da AEBEL para relacionamento, adesão e benefícios do corpo clínico. Todo o conteúdo visual foi recriado; pontuações, campanhas, pessoas e regras apresentadas são fictícias.

## Visão geral

| Item | Descrição |
| --- | --- |
| Área solicitante | Corpo clínico |
| Período | Setembro de 2025 a maio de 2026 |
| Papel | Planejamento do layout, extração de dados e desenvolvimento full stack |
| Usuários | Gerência do corpo clínico e médicos de perfis clínico e cirúrgico |
| Situação | Produção |
| Tecnologias | Node.js, Express, EJS, JavaScript, CSS, Knex, Oracle/MariaDB, Redis, PWA, Web Push, CRON e importação CSV/SMB |

## O problema

O acompanhamento de programas de incentivo estava concentrado em planilhas e BI acessíveis à gestão. Participantes não possuíam consulta imediata do próprio desempenho, o que reduzia transparência e dificultava o entendimento de pontuação, nível e benefícios.

## A solução

O PRIME oferece uma jornada autenticada para acompanhar score, composição, níveis e benefícios, enquanto a gerência administra ciclos, campanhas, comunicação e importação de pontuações.

![Jornada do PRIME](assets/jornada-usuario.svg)

## Minha contribuição

- Planejamento do layout e da jornada.
- Extração, transformação e integração dos dados.
- Desenvolvimento das áreas do participante e administrativa.
- Regras de ciclos, campanhas, níveis, benefícios e pontuações.
- Importação manual e programada de arquivos.
- PWA, notificações push e comunicação interna.
- Evoluções de segurança, performance visual e experiência responsiva.

A equipe colaborou no alinhamento do melhor local para extração dos arquivos. Reconhecimento informado: **Danielle Mucin**.

## Resultado observado

- Médicos passaram a consultar métricas e resultados dos programas de forma direta.
- A gerência ganhou controle dinâmico de ciclos, benefícios e mensagens.
- Campanhas e pontuações passaram a ter apresentação centralizada.
- A transparência deixou de depender do acesso às planilhas gerenciais.

Não há métrica formal de adoção disponível para publicação. O case separa resultado observado de impacto quantitativo ainda não medido.

## Arquitetura

![Arquitetura pública do PRIME](assets/arquitetura.svg)

## Interfaces recriadas

![Telas sintéticas do PRIME](assets/telas/experiencia-prime.svg)

O conjunto representa login com mídia abstrata, home com score, benefícios, detalhamento, gestão de ciclo e importação. Todos os dados são sintéticos.

## Documentação

- [Estudo de caso completo](case-study.md)
- [Decisões técnicas](docs/decisoes-tecnicas.md)
- [Segurança e privacidade](docs/seguranca-e-privacidade.md)
- [Aprendizados](docs/aprendizados.md)
- [Autoavaliação](docs/avaliacao.md)
- [Exemplos fictícios](examples/)

## Confidencialidade

Código corporativo, arquivos de pontuação, regras institucionais, imagens, vídeos, logos, endpoints, credenciais e estruturas de banco não fazem parte deste repositório.

---

**Pedro Porto** — Analista de Desenvolvimento I · Produto, full stack, UX/UI e integrações.

