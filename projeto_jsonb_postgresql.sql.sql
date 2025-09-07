-- Ativa a extensão pgcrypto para geração segura de UUIDs
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Criação do tipo ENUM para os tipos de plano
CREATE TYPE tipo_plano AS ENUM ('Individual', 'Familiar', 'Empresarial');

-- Tabela de profissionais com campo jsonb para planos aceitos
CREATE TABLE profissional (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    planos_aceitos jsonb NOT NULL
);

CREATE INDEX idx_profissional_planos_aceitos
ON profissional
USING GIN (planos_aceitos);


