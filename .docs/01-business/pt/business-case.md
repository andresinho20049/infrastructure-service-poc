[Voltar](/.docs/README.pt-br.md)

# Business Case: Sistema de Gestão de Mudanças Técnicas (CHG)

## 1. Visão Geral
Este projeto é uma **Demonstração de Solução (POC)** desenvolvida para o Bloco II da RFP da Telefônica. O objetivo principal é validar a viabilidade técnica e arquitetural de um ecossistema distribuído para a gestão de mudanças técnicas e orquestração de deploys.

## 2. O Problema (Contexto de Negócio)
Atualmente, o fluxo corporativo de gestão de mudanças enfrenta desafios de alta complexidade técnica e necessidade de integração entre múltiplos domínios. A falta de um fluxo padronizado e assíncrono para a criação de **Mudanças Técnicas (CHG)** e sua posterior validação pós-deploy pode gerar gargalos operacionais e falta de rastreabilidade.

## 3. Objetivos da POC
Conforme as diretrizes da seção 2 e 21 da especificação, esta solução foca em:
*   **Padronização:** Criar uma interface única (API e UI) para registro de mudanças.
*   **Desacoplamento:** Utilizar Event-Driven Architecture (EDA) para separar a criação da mudança da execução do deploy.
*   **Confiabilidade:** Garantir que cada deploy seja validado e seu status retroalimentado automaticamente para a CHG.
*   **Observabilidade:** Prover rastreabilidade completa do ciclo de vida da mudança através de logs estruturados.

## 4. Escopo da Solução
A solução aborda dois cenários críticos (Vertical Slices):
1.  **Cenário 1:** Registro de mudança, validação de dados obrigatórios e publicação do evento `ChangePreparedEvent`.
2.  **Cenário 2:** Consumo do evento `DeployFinishedEvent`, orquestração da validação pós-execução e encerramento da mudança (`ChangeCompletedEvent`).

## 5. Valor Agregado para a Telefônica
*   **Escalabilidade:** Arquitetura pronta para suportar o elevado volume de dados da CONTRATANTE.
*   **Segurança:** Implementação de *Secure Coding* e autenticação desde o design.
*   **Agilidade:** Redução do acoplamento entre os times de desenvolvimento e infraestrutura através de contratos de eventos bem definidos.

## 6. Critérios de Sucesso
*   Sucesso na integração síncrona (API) com publicação assíncrona (Eventos).
*   Demonstração clara de trade-offs arquiteturais nas decisões técnicas.
*   Código limpo (Clean Code) e testável, focado em qualidade e não apenas em volume de funções.
