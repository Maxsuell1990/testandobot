# Manual Técnico - WhatsApp Chatbot Multifuncional

## 📋 Índice

1. [Arquitetura do Sistema](#arquitetura-do-sistema)
2. [Componentes](#componentes)
3. [APIs


# Manual Técnico - WhatsApp Chatbot Multifuncional

## 📋 Índice

1. [Arquitetura do Sistema](#arquitetura-do-sistema)
2. [Componentes](#componentes)
3. [APIs e Endpoints](#apis-e-endpoints)
4. [Banco de Dados](#banco-de-dados)
5. [Fluxo de Mensagens](#fluxo-de-mensagens)
6. [Configuração Avançada](#configuração-avançada)
7. [Monitoramento e Logs](#monitoramento-e-logs)
8. [Deployment](#deployment)

## 🏗️ Arquitetura do Sistema

### Visão Geral

O sistema segue uma arquitetura de microsserviços com dois componentes principais:

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   WhatsApp      │    │    Gateway      │    │  Orquestrador   │
│   (Cliente)     │◄──►│   (Node.js)     │◄──►│   (Python)      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                              │                        │
                              ▼                        ▼
                       ┌─────────────────┐    ┌─────────────────┐
                       │   Logs/Cache    │    │  Banco SQLite   │
                       │    (Futuro)     │    │   (Atual)       │
                       └─────────────────┘    └─────────────────┘
```

### Princípios de Design

- **Separação de Responsabilidades**: Gateway cuida da comunicação, Orquestrador da lógica
- **Escalabilidade**: Componentes independentes podem ser escalados separadamente
- **Manutenibilidade**: Código modular e bem documentado
- **Extensibilidade**: Fácil adição de novos módulos e funcionalidades

## 🔧 Componentes

### 1. Gateway (Node.js)

**Localização:** `gateway/`

**Responsabilidades:**
- Conexão com WhatsApp Web via `whatsapp-web.js`
- Recepção e envio de mensagens
- Autenticação e gerenciamento de sessão
- Proxy para o Orquestrador

**Principais Arquivos:**
- `server.js`: Servidor principal
- `package.json`: Dependências e scripts
- `.env`: Configurações

**Dependências Principais:**
```json
{
  "express": "^4.18.2",
  "whatsapp-web.js": "^1.22.2",
  "axios": "^1.5.0",
  "cors": "^2.8.5"
}
```

### 2. Orquestrador (Python)

**Localização:** `orchestrator/`

**Responsabilidades:**
- Processamento de linguagem natural (básico)
- Detecção de intenções via regex
- Geração de respostas contextuais
- Gerenciamento de sessões de usuário
- Interface com banco de dados

**Principais Arquivos:**
- `main.py`: Aplicação FastAPI principal
- `requirements.txt`: Dependências Python
- `.env`: Configurações

**Dependências Principais:**
```txt
fastapi==0.116.1
uvicorn==0.35.0
pydantic==2.11.7
sqlalchemy==2.0.23
```

## 🌐 APIs e Endpoints

### Gateway (Porta 3000)

#### GET /health
Verifica status do gateway e conexão WhatsApp.

**Resposta:**
```json
{
  "status": "ok",
  "whatsapp_ready": true,
  "timestamp": "2025-08-23T12:42:36.374Z"
}
```

#### POST /send-message
Envia mensagem via WhatsApp.

**Payload:**
```json
{
  "to": "5511999999999@c.us",
  "message": "Olá! Como posso ajudar?"
}
```

#### GET /status
Status detalhado do serviço.

### Orquestrador (Porta 8000)

#### GET /health
Verifica status do orquestrador.

**Resposta:**
```json
{
  "status": "healthy",
  "active_sessions": 0,
  "active_conversations": 0,
  "timestamp": "2025-08-23T12:42:36.374Z"
}
```

#### POST /process-message
Processa mensagem e retorna resposta.

**Payload:**
```json
{
  "from": "5511999999999@c.us",
  "body": "Olá",
  "timestamp": 1692789756,
  "type": "text"
}
```

**Resposta:**
```json
{
  "reply": "Olá! 👋 Bem-vindo(a)!...",
  "action": "greeting",
  "data": {
    "intent": "greeting",
    "user_id": "5511999999999@c.us"
  }
}
```

#### GET /sessions
Lista sessões ativas (debug).

#### DELETE /sessions/{user_id}
Limpa sessão de usuário específico.

## 🗄️ Banco de Dados

### Estrutura SQLite

**Localização:** `database/chatbot.db`

#### Tabela: users
```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Tabela: conversations
```sql
CREATE TABLE conversations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    message TEXT NOT NULL,
    response TEXT,
    intent VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
```

#### Tabela: appointments
```sql
CREATE TABLE appointments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    service VARCHAR(100),
    appointment_date DATETIME,
    status VARCHAR(20) DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
```

#### Tabela: orders
```sql
CREATE TABLE orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    product_name VARCHAR(100),
    quantity INTEGER DEFAULT 1,
    price DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
```

#### Tabela: products
```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2),
    stock INTEGER DEFAULT 0,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Tabela: knowledge_base
```sql
CREATE TABLE knowledge_base (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    category VARCHAR(50),
    keywords TEXT,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## 🔄 Fluxo de Mensagens

### 1. Recepção de Mensagem

```
WhatsApp → Gateway → Orquestrador → Banco de Dados
```

1. **WhatsApp**: Usuário envia mensagem
2. **Gateway**: Recebe via `whatsapp-web.js`
3. **Gateway**: Faz POST para `/process-message`
4. **Orquestrador**: Detecta intenção via regex
5. **Orquestrador**: Gera resposta baseada na intenção
6. **Orquestrador**: Salva interação no banco (futuro)
7. **Orquestrador**: Retorna resposta para Gateway
8. **Gateway**: Envia resposta via WhatsApp

### 2. Detecção de Intenções

O sistema usa regex para detectar intenções:

```python
self.intents = {
    "greeting": [
        r"oi|olá|ola|hey|e aí|eai|bom dia|boa tarde|boa noite",
        r"hello|hi|hey there"
    ],
    "sales": [
        r"produto|comprar|preço|valor|quanto custa|catálogo|loja",
        r"quero comprar|estou interessado|gostaria de adquirir"
    ],
    # ... mais intenções
}
```

### 3. Geração de Respostas

Respostas são templates pré-definidos:

```python
self.responses = {
    "greeting": [
        "Olá! 👋 Bem-vindo(a)! Sou seu assistente virtual.",
        "Como posso ajudá-lo(a) hoje?",
        # ... mais linhas
    ]
}
```

## ⚙️ Configuração Avançada

### Variáveis de Ambiente

#### Gateway (.env)
```env
PORT=3000                           # Porta do servidor
ORCHESTRATOR_URL=http://localhost:8000  # URL do orquestrador
NODE_ENV=production                 # Ambiente (development/production)
```

#### Orquestrador (.env)
```env
PORT=8000                          # Porta do servidor
DEBUG=True                         # Modo debug
DATABASE_URL=sqlite:///./database/chatbot.db  # URL do banco
OPENAI_API_KEY=sk-...             # Chave da OpenAI (futuro)
```

### Personalização de Respostas

Edite o arquivo `orchestrator/main.py`:

```python
# Adicionar nova intenção
self.intents["nova_intencao"] = [
    r"palavra1|palavra2|palavra3"
]

# Adicionar resposta correspondente
self.responses["nova_intencao"] = [
    "Resposta linha 1",
    "Resposta linha 2"
]
```

### Adição de Novos Produtos

Edite o banco de dados ou adicione no script de inicialização:

```sql
INSERT INTO products (name, description, price, stock) VALUES
('Novo Produto', 'Descrição do produto', 299.90, 15);
```

## 📊 Monitoramento e Logs

### Logs do Gateway

O Gateway registra:
- Conexões/desconexões do WhatsApp
- Mensagens recebidas e enviadas
- Erros de comunicação

### Logs do Orquestrador

O Orquestrador registra:
- Mensagens processadas
- Intenções detectadas
- Erros de processamento

### Métricas Disponíveis

- Número de sessões ativas
- Conversas em andamento
- Status dos serviços
- Tempo de resposta

## 🚀 Deployment

### Desenvolvimento Local

```bash
./run.sh install  # Primeira vez
./run.sh start    # Iniciar serviços
```

### Produção

#### Opção 1: VPS/Servidor Dedicado

1. **Instalar dependências do sistema:**
   ```bash
   sudo apt update
   sudo apt install nodejs npm python3 python3-pip sqlite3
   ```

2. **Clonar e configurar projeto:**
   ```bash
   git clone [REPO_URL]
   cd whatsapp-chatbot
   ./run.sh install
   ```

3. **Configurar como serviço (systemd):**
   ```bash
   # Criar arquivo de serviço
   sudo nano /etc/systemd/system/whatsapp-chatbot.service
   ```

   ```ini
   [Unit]
   Description=WhatsApp Chatbot
   After=network.target

   [Service]
   Type=forking
   User=ubuntu
   WorkingDirectory=/home/ubuntu/whatsapp-chatbot
   ExecStart=/home/ubuntu/whatsapp-chatbot/run.sh start
   Restart=always

   [Install]
   WantedBy=multi-user.target
   ```

4. **Ativar serviço:**
   ```bash
   sudo systemctl enable whatsapp-chatbot
   sudo systemctl start whatsapp-chatbot
   ```

#### Opção 2: Docker (Futuro)

```dockerfile
# Dockerfile para o projeto completo
FROM node:16-alpine AS gateway
WORKDIR /app/gateway
COPY gateway/package*.json ./
RUN npm install
COPY gateway/ ./

FROM python:3.11-alpine AS orchestrator
WORKDIR /app/orchestrator
COPY orchestrator/requirements.txt ./
RUN pip install -r requirements.txt
COPY orchestrator/ ./

# Multi-stage final
FROM alpine:latest
# ... configuração final
```

### Considerações de Segurança

1. **Firewall**: Abrir apenas portas necessárias
2. **HTTPS**: Usar proxy reverso (nginx) com SSL
3. **Autenticação**: Implementar tokens de API
4. **Rate Limiting**: Limitar requisições por IP
5. **Backup**: Backup regular do banco de dados

### Escalabilidade

Para alta demanda:

1. **Load Balancer**: Distribuir carga entre instâncias
2. **Banco de Dados**: Migrar para PostgreSQL
3. **Cache**: Implementar Redis para sessões
4. **Filas**: Usar RabbitMQ para processamento assíncrono

---

**Desenvolvido por:** Manus AI  
**Versão:** 1.0.0  
**Data:** Agosto 2025

