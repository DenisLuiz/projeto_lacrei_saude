# 🩺 Projeto Lacrei Saúde – Modelagem de Dados em PostgreSQL

Este repositório apresenta duas propostas de modelagem de dados para a plataforma **Lacrei Saúde**, simulando o cadastro de profissionais da saúde e os planos que eles aceitam. A estrutura foi desenvolvida para **PostgreSQL 15+**, utilizando recursos nativos como `UUID`, `ENUM`, `jsonb` e a extensão `pgcrypto`.

---

## 🧱 Propostas de Modelagem

### 🔹 Proposta 1 – Modelagem Relacional Normalizada

- Três tabelas: `profissional`, `plano_saude`, `profissional_plano`.
- Uso de chaves estrangeiras e relacionamentos explícitos.
- Enum para tipos de plano (`Individual`, `Familiar`, `Empresarial`).
- Ideal para integridade relacional e consultas estruturadas.

**Script:** `scripts/proposta1_postgresql.sql`  
**Banco:** `lacrei_saude`

---

### 🔸 Proposta 2 – Modelagem com `jsonb`

- Tabela única: `profissional`.
- Campo `planos_aceitos` do tipo `jsonb` que armazena os planos diretamente.
- Mais flexível, permite variação de atributos por profissional.
- Índice GIN criado para consultas eficientes no campo `jsonb`.

**Script:** `scripts/proposta2_jsonb.sql`  
**Banco:** `lacrei_saude_jsonb`

---

## ⚙️ Como Executar

1. Instale o **PostgreSQL 15+** e o **pgAdmin 4**.
2. Crie os bancos:
   - `lacrei_saude` → para a Proposta 1.
   - `lacrei_saude_jsonb` → para a Proposta 2.
3. Abra o **Query Tool** no pgAdmin.
4. Execute os scripts localizados em `scripts/`.
5. Verifique a criação das tabelas e índices em cada banco.

---

## 📊 Comparativo Técnico

| Critério                  | Proposta 1 (Relacional) | Proposta 2 (`jsonb`)         |
|---------------------------|-------------------------|------------------------------|
| Estrutura                 | Normalizada             | Semiestruturada              |
| Número de tabelas         | 3                       | 1                            |
| Integridade referencial   | Alta                    | Baixa                       |
| Flexibilidade             | Média                   | Alta                        |
| Facilidade de manutenção  | Alta                    | Média                       |
| Consultas                 | SQL padrão              | Requer operadores `jsonb`    |
| Performance em joins      | Boa                     | Evita joins                 |

---

## 🧱 Dicionário de Dados (Proposta 1)

| Tabela            | Campo            | Tipo           | Restrição                          |
|-------------------|------------------|----------------|----------------------------------|
| profissional      | id               | UUID           | PK, gerado por `gen_random_uuid()` |
|                   | nome             | VARCHAR(100)   | NOT NULL                         |
|                   | email            | VARCHAR(100)   | NOT NULL, UNIQUE                 |
| plano_saude       | id               | UUID           | PK, gerado por `gen_random_uuid()` |
|                   | nome             | VARCHAR(100)   | NOT NULL, UNIQUE                 |
|                   | tipo             | ENUM tipo_plano| NOT NULL                        |
| profissional_plano| profissional_id   | UUID           | PK, FK para profissional(id)    |
|                   | plano_id         | UUID           | PK, FK para plano_saude(id)     |
|                   | data_aceite      | DATE           | NOT NULL                       |

---

## 🎛️ Enum vs Tabela de Domínio

Nesta modelagem, foi utilizado um `ENUM` chamado `tipo_plano` para representar os possíveis tipos de planos: `Individual`, `Familiar`, `Empresarial`.

**Motivos para usar ENUM:**

- Valores limitados, fixos e bem definidos.
- Raramente mudam, com pouca necessidade de manutenção.
- Melhora a legibilidade e integridade diretamente no schema.
- Performance em leitura levemente superior a uma tabela de domínio.

**Alternativa: tabela de domínio**

Se fosse necessário armazenar descrições adicionais, histórico de alterações ou ativar/desativar tipos, uma tabela de domínio seria mais adequada, trazendo maior flexibilidade para cenários dinâmicos.

Neste cenário, o uso de `ENUM` foi suficiente, por se tratar de um conjunto fechado e estável de valores.

---

## 🧠 Reflexão sobre uso de `jsonb` (Proposta 2)

Nesta proposta, os planos aceitos por cada profissional foram armazenados diretamente em um campo `jsonb`, permitindo uma estrutura flexível e sem necessidade de múltiplas tabelas.

**Vantagens do uso de `jsonb`:**

- Flexibilidade para armazenar dados com atributos variáveis (ex.: planos com coberturas, abrangência etc.).
- Redução de joins e simplificação de consultas em alguns cenários.
- Suporte a indexação GIN para melhorar performance de busca.

**Desvantagens:**

- Perda de integridade referencial.
- Validação de estrutura e valores mais frágil.
- Consultas e filtros mais complexos e menos performáticos.
- Dificuldade para garantir consistência sem lógica adicional na aplicação.

**Quando usar `jsonb`:**

- Dados altamente variáveis e não rígidos.
- Estrutura dos planos pode variar por profissional.
- Agilidade e flexibilidade são prioritárias.

**Quando evitar:**

- Necessidade de integridade referencial forte.
- Regras de negócio específicas ou histórico detalhado.
- Dados altamente relacionáveis e usados em relatórios complexos.

---

## 📚 Exemplo de conteúdo no campo `planos_aceitos`

```json
[
  {
    "nome": "Amil",
    "tipo": "Individual",
    "abrangencia": "Nacional"
  },
  {
    "nome": "Unimed",
    "tipo": "Familiar"
  }
]
