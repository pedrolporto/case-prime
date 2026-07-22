# Estudo de caso — PRIME

## 1. Visão executiva

Plataforma em produção que oferece transparência aos participantes de programas institucionais e fornece à gerência ferramentas para administrar ciclos, campanhas, benefícios, pontuações e comunicação.

| Dimensão | Informação |
| --- | --- |
| Instituição | AEBEL |
| Área solicitante | Corpo clínico |
| Período | Setembro de 2025 a maio de 2026 |
| Minha atuação | Layout, dados e desenvolvimento full stack |
| Usuários | Gerência do corpo clínico e médicos |
| Situação | Produção |

## 2. Contexto

Programas de incentivo dependem de confiança: participantes precisam compreender desempenho e critérios, enquanto a gestão precisa atualizar ciclos e benefícios sem perder consistência histórica.

## 3. Situação anterior

O acompanhamento era realizado por planilhas e BI. A gestão concentrava o acesso, e participantes não tinham consulta imediata às informações. O processo gerava dependência de mediação e menor transparência percebida.

## 4. Objetivo

Dar autonomia de consulta aos participantes e criar uma plataforma gerenciável para campanhas, níveis, benefícios, mensagens e pontuações.

## 5. Usuários e necessidades

| Usuário | Necessidade |
| --- | --- |
| Médico participante | Consultar score, composição, nível e benefícios |
| Gerência do corpo clínico | Configurar ciclos, campanhas e comunicação |
| Operação responsável pelos dados | Importar e validar pontuações |
| TI | Sustentar autenticação, integrações e notificações |

## 6. Meu papel

Realizei o planejamento visual, a extração dos dados e o desenvolvimento do produto. Atuei nas jornadas do participante, painéis administrativos, regras de pontuação, importações, notificações, PWA e endurecimento de segurança. A equipe apoiou a escolha e disponibilização do local de extração dos arquivos.

## 7. Descoberta

1. Mapeamento da jornada gerencial baseada em planilhas e BI.
2. Identificação das perguntas do participante.
3. Organização de ciclos, campanhas, níveis, benefícios e indicadores.
4. Desenho responsivo da experiência autenticada.
5. Integração das fontes de pontuação.
6. Criação das ferramentas administrativas.
7. Evolução de notificações, importação e personalização.

## 8. Jornada

![Jornada do usuário](assets/jornada-usuario.svg)

O participante entra, entende o contexto do ciclo ativo, consulta seu score, abre a composição e verifica benefícios. A gestão trabalha em um fluxo separado para evitar mistura entre consumo e configuração.

## 9. Decisões de UX

| Decisão | Motivo | Benefício |
| --- | --- | --- |
| Score em destaque com composição acessível | Um número isolado gera dúvida | Transparência do cálculo apresentado |
| Benefícios associados ao nível | Conectar desempenho a valor percebido | Jornada mais compreensível |
| Ciclos e campanhas separados | Preservar contexto temporal | Gestão e histórico mais claros |
| Importação com prévia | Evitar aplicar arquivo inconsistente | Prevenção de erro operacional |
| PWA e navegação responsiva | Acesso frequente em dispositivos móveis | Menor atrito de uso |
| Notificação com destino contextual | Levar o usuário ao conteúdo relevante | Comunicação acionável |

## 10. Arquitetura

![Arquitetura](assets/arquitetura.svg)

- Express e EJS para renderização e rotas do produto.
- Sessões autenticadas e controle de acesso por papel.
- Knex com suporte às bases institucionais adotadas no ciclo do projeto.
- Redis como opção de sessão em produção.
- serviços para campanhas, pontuação, importação e notificações;
- jobs programados para atualização;
- Web Push e service worker para experiência PWA;
- logs e auditoria de eventos relevantes.

## 11. Modelo conceitual

![Modelo de domínio fictício](assets/modelo-dados.svg)

O modelo público relaciona ciclo, campanha, participante, lançamento de pontuação, nível e benefício. Nomes, atributos e cardinalidades foram simplificados e não representam o banco corporativo.

## 12. Integração de dados

A pontuação pode ser atualizada por arquivo controlado. O fluxo separa recebimento, validação, prévia, aplicação e auditoria. A integração SMB foi um aprendizado importante por precisar operar em ambientes Windows e Ubuntu.

## 13. Segurança e privacidade

- autenticação e sessão;
- autorização por papel;
- proteção de login e limitação de tentativas;
- cabeçalhos de segurança e validação de entradas;
- proteção de operações de formulário;
- criptografia de dados sensíveis onde aplicável;
- logs e auditoria;
- variáveis de ambiente para segredos;
- limpeza de inscrições push inválidas.

## 14. Resultado

Participantes passaram a acessar métricas e resultados dos programas, enquanto a gerência ganhou controle de benefícios, campanhas e mensagens. A informação deixou de depender exclusivamente do acesso gerencial às planilhas.

**Métrica não formalizada:** adoção, frequência de consulta e redução de solicitações à gerência ainda precisam ser medidas.

## 15. Aprendizado principal

A integração SMB entre Ubuntu e Windows demonstrou que uma funcionalidade de produto pode depender profundamente de decisões de infraestrutura, permissões, formatos e operação segura de arquivos.

## 16. Evoluções possíveis

- formalizar métricas de uso e compreensão do score;
- ampliar testes automatizados de domínio e interface;
- tornar o pipeline de importação mais observável;
- versionar regras de campanha de forma explícita;
- ampliar acessibilidade e testes com leitores de tela;
- evoluir documentação de operação e recuperação.

## 17. Confidencialidade

As imagens e exemplos são recriações. Nenhum participante, pontuação, benefício, campanha, regra, arquivo, endpoint ou configuração do ambiente real é divulgado.

