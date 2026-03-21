[Voltar](/.docs/README.pt-br.md)

# Glossário de Termos (Linguagem Ubíqua)

Este documento estabelece a terminologia comum utilizada na POC, garantindo a consistência entre os requisitos de negócio da CONTRATANTE e a implementação técnica.

## 1. Entidades de Negócio
*   **Mudança Técnica (CHG - Change):** Registro formal de uma alteração em um componente de software. É a entidade central da POC (Cenário 1).
*   **Componente Técnico:** Ativo de software (microserviço, biblioteca, banco de dados) sobre o qual a mudança é aplicada.
*   **Deploy (Implantação):** O ato técnico de instanciar uma versão específica de um componente em um ambiente. Na POC, o deploy é simulado por um evento assíncrono (Cenário 2).
*   **Solicitante:** Usuário ou sistema que inicia o fluxo de criação da mudança técnica.

## 2. Estados e Ciclo de Vida (CHG Status)
*   **PENDING_PLANNING:** Estado inicial após a criação da CHG, aguardando a preparação técnica.
*   **READY_FOR_DEPLOY:** Estado após a validação bem-sucedida, indicando que o evento `ChangePreparedEvent` foi emitido.
*   **IN_PROGRESS:** Estado durante a execução do deploy.
*   **COMPLETED:** Estado final após validação pós-deploy com sucesso.
*   **FAILED_VALIDATION:** Estado final quando o deploy ocorre, mas as validações de saúde (health checks) falham.

## 3. Termos de Arquitetura e Integração
*   **Evento de Domínio (Domain Event):** Um fato relevante que ocorreu no negócio (ex: `ChangePreparedEvent`). Na nossa arquitetura, é propagado via Kafka/RabbitMQ.
*   **Comando Síncrono:** Requisição via API REST (Request/Response) que exige processamento imediato antes do retorno ao cliente.
*   **Orquestração baseada em Eventos:** Fluxo onde um serviço reage a eventos de outros sem necessidade de acoplamento direto ou chamada de API síncrona.
*   **Correlation ID:** Identificador único gerado no Gateway que acompanha uma transação através de múltiplos microserviços (Spring e Quarkus) para rastreabilidade e observabilidade.
*   **Vertical Slice (Recorte Funcional):** Abordagem de desenvolvimento que implementa uma funcionalidade de ponta a ponta (UI > Backend > DB > Eventos), conforme exigido no item 21.1 do edital.

## 4. Infraestrutura Técnica
*   **Boilerplate (Core):** Conjunto de serviços base (Auth, Discovery, Gateway) que provê a infraestrutura estável para a execução dos serviços de negócio.
*   **Services-Lambda (Serverless):** Microserviços desenvolvidos em Quarkus com foco em baixo consumo e alta escalabilidade, responsáveis pela lógica de negócio da CHG.
*   **Authorization Server:** Componente cético responsável pela emissão de tokens JWT e garantia da segurança perimetral da solução.
