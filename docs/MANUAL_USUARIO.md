# Manual do Usuário - WhatsApp Chatbot Multifuncional

## 📋 Índice

1. [Visão Geral](#visão-geral)
2. [Instalação](#instalação)
3. [Configuração](#configuração)
4. [Como Usar](#como-usar)
5. [Funcionalidades](#funcionalidades)
6. [Solução de Problemas](#solução-de-problemas)
7. [Expansões Futuras](#expansões-futuras)

## 🎯 Visão Geral

Este chatbot foi desenvolvido para automatizar o atendimento ao cliente via WhatsApp, oferecendo funcionalidades de:

- **Atendimento 24/7**: Resposta automática a qualquer hora
- **Vendas**: Apresentação de produtos e coleta de pedidos
- **Agendamento**: Marcação de compromissos e consultas
- **Suporte Técnico**: Resolução de dúvidas e problemas
- **Coleta de Dados**: Cadastro de informações de contato

### Arquitetura

O sistema é composto por dois componentes principais:

- **Gateway (Node.js)**: Conecta-se ao WhatsApp e gerencia mensagens
- **Orquestrador (Python)**: Processa mensagens e determina respostas

## 🚀 Instalação

### Pré-requisitos

- Node.js (versão 16 ou superior)
- Python 3.8 ou superior
- npm ou yarn

### Passo a Passo

1. **Clone ou baixe o projeto**
   ```bash
   # Se você tem o código em um repositório
   git clone [URL_DO_REPOSITORIO]
   cd whatsapp-chatbot
   ```

2. **Execute a instalação automática**
   ```bash
   ./run.sh install
   ```

   Este comando irá:
   - Instalar dependências do Node.js
   - Criar ambiente virtual Python
   - Instalar dependências Python
   - Criar banco de dados SQLite
   - Configurar arquivos de ambiente

## ⚙️ Configuração

### 1. Configurar Variáveis de Ambiente

Edite os arquivos `.env` criados:

**gateway/.env:**
```env
PORT=3000
ORCHESTRATOR_URL=http://localhost:8000
```

**orchestrator/.env:**
```env
PORT=8000
DEBUG=True
DATABASE_URL=sqlite:///./database/chatbot.db
```

### 2. Personalizar Respostas

Edite o arquivo `orchestrator/main.py` para personalizar:

- Mensagens de resposta
- Produtos disponíveis
- Horários de funcionamento
- Informações da empresa

## 🎮 Como Usar

### Iniciar o Chatbot

```bash
./run.sh start
```

### Conectar ao WhatsApp

1. Execute o comando acima
2. Um QR Code aparecerá no terminal
3. Abra o WhatsApp no seu celular
4. Vá em **Dispositivos Conectados** > **Conectar um dispositivo**
5. Escaneie o QR Code
6. Aguarde a confirmação de conexão

### Parar o Chatbot

```bash
# Pressione Ctrl+C no terminal onde está rodando
# OU
./run.sh stop
```

### Verificar Status

```bash
./run.sh status
```

## 🛠️ Funcionalidades

### 1. Saudações e Boas-vindas

**Palavras-chave:** oi, olá, bom dia, boa tarde, boa noite

**Resposta:** Menu principal com opções disponíveis

### 2. Vendas

**Palavras-chave:** produto, comprar, preço, valor, catálogo

**Funcionalidades:**
- Lista de produtos disponíveis
- Informações de preços
- Coleta de pedidos

### 3. Agendamento

**Palavras-chave:** agendar, marcar, consulta, horário

**Funcionalidades:**
- Verificação de disponibilidade
- Marcação de horários
- Confirmação de agendamentos

### 4. Suporte Técnico

**Palavras-chave:** ajuda, problema, erro, suporte

**Funcionalidades:**
- FAQ automatizado
- Orientações técnicas
- Encaminhamento para atendimento humano

### 5. Coleta de Dados

**Palavras-chave:** contato, telefone, email, cadastro

**Funcionalidades:**
- Coleta de informações pessoais
- Cadastro para newsletter
- Armazenamento seguro de dados

## 🔧 Solução de Problemas

### Problema: QR Code não aparece

**Solução:**
1. Verifique se o Node.js está instalado
2. Certifique-se de que as dependências foram instaladas
3. Execute `./run.sh install` novamente

### Problema: Erro de conexão com WhatsApp

**Solução:**
1. Verifique sua conexão com a internet
2. Tente escanear o QR Code novamente
3. Reinicie o chatbot com `./run.sh stop` e `./run.sh start`

### Problema: Mensagens não são processadas

**Solução:**
1. Verifique se o orquestrador está rodando na porta 8000
2. Teste a API: `curl http://localhost:8000/health`
3. Verifique os logs no terminal

### Problema: Banco de dados não funciona

**Solução:**
1. Verifique se o arquivo `database/chatbot.db` existe
2. Execute o script de criação do banco manualmente
3. Verifique permissões de escrita na pasta

## 🚀 Expansões Futuras

### 1. Integração com IA

Para conversas mais naturais, você pode integrar com APIs de IA:

```python
# Adicionar no orchestrator/main.py
import openai

def generate_ai_response(message):
    response = openai.ChatCompletion.create(
        model="gpt-3.5-turbo",
        messages=[{"role": "user", "content": message}]
    )
    return response.choices[0].message.content
```

### 2. Interface Web para Agentes

Criar uma interface web onde agentes humanos podem assumir conversas:

- Dashboard de conversas ativas
- Histórico de mensagens
- Transferência bot → humano

### 3. Integração com APIs Externas

- **Google Calendar**: Para agendamentos reais
- **Sistemas de Pagamento**: Para processar vendas
- **CRM**: Para gerenciar leads
- **E-commerce**: Para consultar produtos e estoque

### 4. Análise e Relatórios

- Métricas de atendimento
- Relatórios de vendas
- Análise de satisfação
- Dashboard de performance

## 📞 Suporte

Para dúvidas ou problemas:

1. Consulte este manual
2. Verifique os logs do sistema
3. Teste os endpoints da API
4. Entre em contato com o desenvolvedor

---

**Desenvolvido por:** Manus AI  
**Versão:** 1.0.0  
**Data:** Agosto 2025

