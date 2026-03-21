[![en](https://img.shields.io/badge/lang-en-blue.svg)](README.md)

# 📚 Portal de Documentação: Integration Service

Bem-vindo à central de inteligência do projeto **Integration Service**. Este repositório adota a estratégia de **Monorepo Modular Orientado a Domínios**, garantindo que a infraestrutura técnica e as regras de negócio evoluam de forma coesa, escalável e segura.

> **Objetivo:** Atender aos requisitos de alta disponibilidade, segurança progressiva e desacoplamento (RFP Telefónica Cap. 2, 5 e 11).

## 🗺️ Visão Geral do Ecossistema

O projeto é dividido em quatro camadas principais que separam as preocupações de plataforma das verticais de negócio:

1.  **Core de Infraestrutura:** Autenticação (OAuth2), Service Discovery e Gateway.
2.  **Produtos de Negócio (Services):** Microserviços especializados (ex: Gestão de Custos - PCM).
3.  **Interface (UI):** Portais de consumo e dashboards.
4.  **Operações:** Automação de infraestrutura (K8s/Terraform) e CI/CD.

## 📖 Sumário da Documentação

Navegue pelos módulos abaixo para entender diferentes perspectivas do sistema:

### 🎯 01. Visão de Negócio (O "Porquê")
* **[Business Case](./01-business/pt/business-case.md):** O problema que estamos resolvendo, objetivos da POC e KPIs de sucesso.
* **[Glossário de Termos](./01-business/pt/glossario.md):** Definições da Linguagem Ubíqua para alinhar TI e Business.
* **[User Stories](./01-business/pt/user-stories.md):** Requisitos funcionais detalhados sob a ótica do usuário.

### 🏗️ 02. Arquitetura e Decisões (O "Como")
* **[Diagramas de Solução](./02-architecture/diagrams/):** Modelagem C4 (Contexto, Containers, Componentes) e fluxos de sequência.
* **[Registro de Decisões (ADRs)](./02-architecture/adr/):**
    * [ADR 0001: Estratégia de Monorepo Modular](./02-architecture/adr/0001-structure-strategy.md)
    * [ADR 0002: Estratégia de Segurança e Auth](./02-architecture/adr/0002-auth-strategy.md)
    * [ADR 0003: Mix GraphQL & REST](./02-architecture/adr/0003-graphql-rest.md)
    * [ADR 0004: Quarkus Consumer](./02-architecture/adr/0004-quarkus-consumer-strategy.md)
    * [ADR 0005: Deployment Orchestration Manager](./02-architecture/adr/0005-deployment-orchestration-service.md)
* **[Modelo de Segurança](./02-architecture/security-model.md):** Detalhamento de Scopes, JWT, Roles e fluxo OAuth2.

### 🔌 03. API e Integrações (Contratos)
* **[GraphQL Schema](./03-api/graphql-schema.graphql):** Definição da malha de dados para consultas dinâmicas.
* **[OpenAPI / Swagger](./03-api/openapi-spec.yaml):** Especificação dos endpoints REST remanescentes.

### 🚀 04. Operações e Developer Experience
* **[Guia de Setup Local](./04-operations/setup-guide.md):** Como rodar o ecossistema completo via Docker Compose.
* **[Guia de Deployment](./04-operations/deployment.md):** Explicação das pipelines de CI/CD e ambientes (K8s).
* **[Postman / Insomnia](./04-operations/postman-insomnia/):** Collections prontas para testar a integração e o Gateway.

## 🛠️ Pilares Tecnológicos

| Componente | Tecnologia Principal | Papel no Ecossistema |
| :--- | :--- | :--- |
| **Identity Provider** | Spring Authorization Server | Gestão de identidades e emissão de JWT. |
| **API Gateway** | Spring Cloud Gateway | Segurança centralizada e roteamento. |
| **Query Engine** | Spring Boot + GraphQL | Interface de dados flexível para o PCM. |
| **Event Consumer** | Quarkus | Processamento de mensagens de alta performance. |
| **Service Discovery** | Netflix Eureka | Descoberta dinâmica de instâncias de serviços. |

## Benefícios técnicos para equipes em escala:
 * **Ciclos de vida de desenvolvimento desacoplados:** As equipes podem iterar na lógica de negócios dentro do diretório `services/` sem depender da infraestrutura `core/`. Isso minimiza as refatorações que paralisam o sistema e reduz a disputa por pull requests.

 * **Expansão de domínio plug-and-play:** Novas equipes podem inicializar um [novo-microsserviço] usando os modelos pré-configurados de IAM e Service Discovery, garantindo que a segurança e a observabilidade de confiança zero sejam herdadas por padrão.

 * **Poligloto e flexibilidade arquitetural:** Ao separar a camada de leitura (pcm-spring-graphql) da camada de escrita (pcm-quarkus-consumer), diferentes equipes podem escolher a stack ideal (Spring ou Quarkus) para requisitos de desempenho específicos dentro do mesmo domínio de negócios.

 * **Governança de Infraestrutura como Código (IaC):** Os diretórios centralizados `.k8s/` e `.github/` permitem que uma equipe dedicada de DevOps/SRE gerencie padrões de implantação globais e patches de segurança em todos os serviços simultaneamente. 
 
  * **Autonomia do desenvolvedor local:** O arquivo docker-compose.yaml raiz fornece um "Ambiente Satélite", permitindo que os desenvolvedores criem todo o ecossistema localmente, garantindo testes de alta fidelidade antes de enviar para o pipeline de CI/CD compartilhado.

## 🤝 Contribuição e Governança

Este projeto segue o modelo de **Squads de Vertical e Plataforma**:
* Alterações na pasta `/infrastructure` requerem aprovação do time de **Arquitetura/Plataforma**.
* Novos serviços devem ser criados dentro de `/services` seguindo o padrão definido no `ADR-0001`.

**Última Atualização:** Março de 2026
**Status do Projeto:** POC em Desenvolvimento