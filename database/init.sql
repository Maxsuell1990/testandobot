-- Tabela de usuários
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de conversas
CREATE TABLE IF NOT EXISTS conversations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    message TEXT NOT NULL,
    response TEXT,
    intent VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);

-- Tabela de agendamentos
CREATE TABLE IF NOT EXISTS appointments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    service VARCHAR(100),
    appointment_date DATETIME,
    status VARCHAR(20) DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);

-- Tabela de vendas/pedidos
CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    product_name VARCHAR(100),
    quantity INTEGER DEFAULT 1,
    price DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);

-- Tabela de produtos (exemplo)
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2),
    stock INTEGER DEFAULT 0,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserir produtos de exemplo
INSERT OR IGNORE INTO products (name, description, price, stock) VALUES
('Produto A', 'Descrição do Produto A', 99.90, 10),
('Produto B', 'Descrição do Produto B', 149.90, 5),
('Produto C', 'Descrição do Produto C', 199.90, 8);

-- Tabela de FAQ/Base de Conhecimento
CREATE TABLE IF NOT EXISTS knowledge_base (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    category VARCHAR(50),
    keywords TEXT,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserir FAQs de exemplo
INSERT OR IGNORE INTO knowledge_base (question, answer, category, keywords) VALUES
('Como fazer um pedido?', 'Para fazer um pedido, basta me dizer qual produto você deseja e eu te ajudo com o processo de compra.', 'vendas', 'pedido,comprar,produto'),
('Qual o prazo de entrega?', 'O prazo de entrega é de 3 a 5 dias úteis para todo o Brasil.', 'vendas', 'entrega,prazo,envio'),
('Como cancelar um pedido?', 'Você pode cancelar seu pedido em até 24 horas após a confirmação. Entre em contato conosco.', 'suporte', 'cancelar,pedido'),
('Vocês fazem entrega?', 'Sim, fazemos entrega para todo o Brasil via correios.', 'vendas', 'entrega,envio'),
('Qual o horário de funcionamento?', 'Nosso atendimento funciona de segunda a sexta das 9h às 18h, e sábados das 9h às 12h.', 'geral', 'horário,funcionamento,atendimento');

