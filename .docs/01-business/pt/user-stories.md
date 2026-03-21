[Voltar](/.docs/README.pt-br.md)

# User Stories: Gestão de Mudanças e Orquestração de Deploy

Este documento detalha os requisitos funcionais e técnicos da POC, mapeados diretamente dos cenários 21.2 e 21.3 da especificação da CONTRATANTE.

## US01 - Criação e Preparação de Mudança Técnica (CHG)
**ID: BUS-001 | Cenário: 21.2**

Como **Analista de Operações**, desejo registrar uma nova Mudança Técnica (CHG) via API ou Interface, para que o sistema valide os dados e notifique os orquestradores de deploy que uma nova carga está pronta.

### Critérios de Aceite Funcionais:
1. **Entrada de Dados:** O sistema deve aceitar `componente_tecnico`, `descricao`, `tipo_mudanca` e `solicitante`.
2. **Validação:** Não permitir a criação de CHG sem o mapeamento de um componente técnico existente.
3. **Persistência:** O estado inicial da mudança deve ser armazenado como `PENDING_PLANNING`.

### Critérios de Aceite Técnicos (Arquiteturais):
1. **Contrato Síncrono:** A API REST deve retornar `201 Created` com o payload da CHG e o `Location` header.
2. **Emissão de Evento:** Após a persistência (Transaction Outbox pattern sugerido), o sistema **deve** publicar o evento `ChangePreparedEvent` no broker.
3. **Payload do Evento:** O evento deve conter `chg_id`, `timestamp`, `correlation_id` e o snapshot dos dados técnicos.
4. **Segurança:** A requisição deve ser rejeitada com `401 Unauthorized` se não contiver um JWT válido emitido pelo `authorization-server`.

## US02 - Orquestração e Validação Pós-Deploy
**ID: BUS-002 | Cenário: 21.3**

Como **Sistema de Orquestração**, desejo reagir à finalização de um deploy para conduzir validações automáticas e encerrar o ciclo de vida da mudança técnica de forma assíncrona.

### Critérios de Aceite Funcionais:
1. **Reação a Eventos:** O sistema deve iniciar o processamento imediatamente após consumir o evento `DeployFinishedEvent`.
2. **Avaliação de Resultado:** 
   - Se o deploy foi `SUCCESS`, executar suite de testes de fumaça (simulado).
   - Se o deploy foi `FAILURE`, marcar a CHG como `FAILED` e disparar alerta.
3. **Encerramento:** Atualizar o estado final da CHG para `COMPLETED` ou `FAILED_VALIDATION`.

### Critérios de Aceite Técnicos (Arquiteturais):
1. **Idempotência:** O consumidor de eventos deve ser capaz de processar o mesmo `DeployFinishedEvent` múltiplas vezes sem corromper o estado da CHG (verificação por `chg_id` + `status`).
2. **Rastreabilidade (Observabilidade):** Cada etapa da orquestração deve gerar um log estruturado contendo o `correlation_id` original da US01.
3. **Tratamento de Falhas:** Implementar estratégia de *Retry* com *Exponential Backoff* para falhas de comunicação com o banco de dados.
4. **Evento de Saída:** Publicar `ChangeCompletedEvent` ou `ChangeFailedEvent` para notificação de sistemas externos (simulando integração com Portais Corporativos).

## Definição de Pronto (DoR/DoD) para a POC

Para que estas histórias sejam consideradas entregues conforme a RFP, devem cumprir:


| Requisito | Evidência Esperada |
| :--- | :--- |
| **Arquitetura** | Diagrama de sequência demonstrando o fluxo Event-Driven entre US01 e US02. |
| **Qualidade** | Cobertura de testes unitários nos serviços de domínio (Quarkus/Spring). |
| **Segurança** | Token JWT validado pelo Gateway antes de chegar ao serviço Lambda/Serverless. |
| **Documentação** | Contrato OpenApi (Swagger) e Schema do Evento (AsyncAPI/JSON Schema). |
