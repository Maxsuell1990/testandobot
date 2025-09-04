# WhatsApp Chatbot Multifuncional

Um chatbot inteligente para WhatsApp com funcionalidades de atendimento ao cliente, vendas, suporte técnico, agendamento e coleta de dados.

## Estrutura do Projeto

```
whatsapp-chatbot/
├── gateway/          # Gateway de mensagens (Node.js)
├── orchestrator/     # Orquestrador principal (Python)
├── modules/          # Módulos de funcionalidade
│   ├── sales/        # Módulo de vendas
│   ├── scheduling/   # Módulo de agendamento
│   ├── support/      # Módulo de suporte/FAQ
│   └── data_collection/ # Módulo de coleta de dados
├── database/         # Scripts e configurações do banco de dados
└── docs/            # Documentação do projeto
```

## Tecnologias Utilizadas

- **Gateway:** Node.js + Express.js + whatsapp-web.js
- **Orquestrador:** Python + FastAPI
- **Banco de Dados:** SQLite (inicial) / PostgreSQL (produção)
- **Agendamento:** Google Calendar API

## Instalação e Configuração

### Pré-requisitos

- Node.js (v16 ou superior)
- Python 3.8 ou superior
- npm ou yarn

### Configuração do Ambiente

1. Clone o repositório
2. Configure o gateway (Node.js)
3. Configure o orquestrador (Python)
4. Configure as variáveis de ambiente
5. Execute os serviços

## Funcionalidades

- ✅ Atendimento ao cliente 24/7
- ✅ Sistema de vendas integrado
- ✅ Suporte técnico automatizado
- ✅ Agendamento de compromissos
- ✅ Coleta de dados de contato
- 🔄 Integração com IA (em desenvolvimento)
- 🔄 Interface para agentes humanos (planejado)

## Status do Desenvolvimento

- [x] Planejamento e arquitetura
- [ ] Gateway de mensagens
- [ ] Orquestrador principal
- [ ] Módulos de funcionalidade
- [ ] Testes e integração
- [ ] Documentação final

