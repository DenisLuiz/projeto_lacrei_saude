-- Ativa a extensão pgcrypto para geração segura de UUIDs
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Criação do tipo ENUM para os tipos de plano
CREATE TYPE tipo_plano AS ENUM ('Individual', 'Familiar', 'Empresarial');

-- Tabela de profissionais de saúde
CREATE TABLE profissional (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Tabela de planos de saúde
CREATE TABLE plano_saude (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL UNIQUE,
    tipo tipo_plano NOT NULL
);

-- Tabela de associação entre profissionais e planos aceitos
CREATE TABLE profissional_plano (
    profissional_id UUID NOT NULL,
    plano_id UUID NOT NULL,
    data_aceite DATE NOT NULL,
    PRIMARY KEY (profissional_id, plano_id),
    FOREIGN KEY (profissional_id) REFERENCES profissional(id) ON DELETE CASCADE,
    FOREIGN KEY (plano_id) REFERENCES plano_saude(id) ON DELETE CASCADE
);





