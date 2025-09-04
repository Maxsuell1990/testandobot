#!/bin/bash

# Script para executar o WhatsApp Chatbot

echo "🤖 Iniciando WhatsApp Chatbot..."

# Verificar se Node.js está instalado
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não encontrado. Por favor, instale o Node.js primeiro."
    exit 1
fi

# Verificar se Python está instalado
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 não encontrado. Por favor, instale o Python3 primeiro."
    exit 1
fi

# Função para instalar dependências do Gateway (Node.js)
install_gateway_deps() {
    echo "📦 Instalando dependências do Gateway..."
    cd gateway
    if [ ! -d "node_modules" ]; then
        npm install
    fi
    cd ..
}

# Função para instalar dependências do Orquestrador (Python)
install_orchestrator_deps() {
    echo "📦 Instalando dependências do Orquestrador..."
    cd orchestrator
    if [ ! -d "venv" ]; then
        python3 -m venv venv
    fi
    source venv/Scripts/activate
    pip install -r requirements.txt
    cd ..
}

# Função para inicializar banco de dados
init_database() {
    echo "🗄️ Inicializando banco de dados..."
    if [ ! -f "database/chatbot.db" ]; then
        sqlite3 database/chatbot.db < database/init.sql
        echo "✅ Banco de dados criado com sucesso!"
    else
        echo "ℹ️ Banco de dados já existe."
    fi
}

# Função para criar arquivos .env se não existirem
setup_env_files() {
    echo "⚙️ Configurando arquivos de ambiente..."
    
    if [ ! -f "gateway/.env" ]; then
        cp gateway/.env.example gateway/.env
        echo "✅ Arquivo gateway/.env criado. Configure as variáveis necessárias."
    fi
    
    if [ ! -f "orchestrator/.env" ]; then
        cp orchestrator/.env.example orchestrator/.env
        echo "✅ Arquivo orchestrator/.env criado. Configure as variáveis necessárias."
    fi
}

# Função para executar o orquestrador
run_orchestrator() {
    echo "🐍 Iniciando Orquestrador (Python)..."
    cd orchestrator
    source venv/Scripts/activate
    python main.py &
    ORCHESTRATOR_PID=$!
    echo "✅ Orquestrador iniciado (PID: $ORCHESTRATOR_PID)"
    cd ..
}

# Função para executar o gateway
run_gateway() {
    echo "🟢 Iniciando Gateway (Node.js)..."
    cd gateway
    node server.js &
    GATEWAY_PID=$!
    echo "✅ Gateway iniciado (PID: $GATEWAY_PID)"
    cd ..
}

# Função para parar os serviços
cleanup() {
    echo ""
    echo "🛑 Parando serviços..."
    if [ ! -z "$ORCHESTRATOR_PID" ]; then
        kill $ORCHESTRATOR_PID 2>/dev/null
        echo "✅ Orquestrador parado"
    fi
    if [ ! -z "$GATEWAY_PID" ]; then
        kill $GATEWAY_PID 2>/dev/null
        echo "✅ Gateway parado"
    fi
    echo "👋 Chatbot encerrado!"
    exit 0
}

# Capturar Ctrl+C para parar os serviços
trap cleanup SIGINT

# Menu principal
case "$1" in
    "install")
        echo "📦 Instalando dependências..."
        install_gateway_deps
        install_orchestrator_deps
        init_database
        setup_env_files
        echo "✅ Instalação concluída!"
        echo ""
        echo "📝 Próximos passos:"
        echo "1. Configure os arquivos .env em gateway/ e orchestrator/"
        echo "2. Execute: ./run.sh start"
        ;;
    "start")
        echo "🚀 Iniciando todos os serviços..."
        init_database
        run_orchestrator
        sleep 3  # Aguardar orquestrador iniciar
        run_gateway
        
        echo ""
        echo "🎉 Chatbot iniciado com sucesso!"
        echo "📱 Escaneie o QR Code que aparecerá para conectar ao WhatsApp"
        echo "🌐 Orquestrador: http://localhost:8000"
        echo "🌐 Gateway: http://localhost:3000"
        echo ""
        echo "Pressione Ctrl+C para parar os serviços"
        
        # Aguardar indefinidamente
        wait
        ;;
    "stop")
        echo "🛑 Parando serviços..."
        pkill -f "python main.py"
        pkill -f "node server.js"
        echo "✅ Serviços parados!"
        ;;
    "status")
        echo "📊 Status dos serviços:"
        echo ""
        if pgrep -f "python main.py" > /dev/null; then
            echo "🐍 Orquestrador: ✅ Rodando"
        else
            echo "🐍 Orquestrador: ❌ Parado"
        fi
        
        if pgrep -f "node server.js" > /dev/null; then
            echo "🟢 Gateway: ✅ Rodando"
        else
            echo "🟢 Gateway: ❌ Parado"
        fi
        ;;
    *)
        echo "🤖 WhatsApp Chatbot - Sistema de Gerenciamento"
        echo ""
        echo "Uso: ./run.sh [comando]"
        echo ""
        echo "Comandos disponíveis:"
        echo "  install  - Instalar dependências e configurar o projeto"
        echo "  start    - Iniciar todos os serviços"
        echo "  stop     - Parar todos os serviços"
        echo "  status   - Verificar status dos serviços"
        echo ""
        echo "Exemplo:"
        echo "  ./run.sh install  # Primeira execução"
        echo "  ./run.sh start    # Iniciar o chatbot"
        ;;
esac

