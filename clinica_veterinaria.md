
```mermaid
erDiagram
    clientes {
        INT id_cliente PK "AUTO_INCREMENT"
        VARCHAR nome "NOT NULL"
        VARCHAR telefone "NOT NULL"
        VARCHAR email "NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    animais {
        INT id_animal PK "AUTO_INCREMENT"
        INT id_cliente FK "NOT NULL"
        VARCHAR nome "NOT NULL"
        VARCHAR especie "NOT NULL"
        VARCHAR raca "NULL"
        YEAR data_nasc "NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    consultas {
        INT id_consulta PK "AUTO_INCREMENT"
        INT id_animal FK "NOT NULL"
        DATE data_consulta "NOT NULL"
        VARCHAR descricao "NOT NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    clientes ||--|{ animais : "possui"
    animais ||--|{ consultas : "realiza"

```
# Dicionário de Dados

## 1. Tabela: clientes
- **id_cliente** (INT): Chave Primária [PK], Auto-incremento. Identificador único do cliente.
- **nome** (VARCHAR 100): Não Nulo. Nome completo do cliente.
- **telefone** (VARCHAR 15): Não Nulo. Telefone de contato do cliente.
- **email** (VARCHAR 150): Nulo (Opcional). Endereço de e-mail do cliente.
- **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual (`CURRENT_TIMESTAMP`). Data do cadastro.

## 2. Tabela: animais
- **id_animal** (INT): Chave Primária [PK], Auto-incremento. Identificador único do animal.
- **id_cliente** (INT): Chave Estrangeira [FK] (Referencia `clientes.id_cliente`), Não Nulo. Identifica o dono do animal.
- **nome** (VARCHAR 50): Não Nulo. Nome do animal.
- **especie** (VARCHAR 20): Não Nulo. Espécie do animal (ex: Cão, Gato).
- **raca** (VARCHAR 30): Nulo (Opcional). Raça do animal.
- **data_nasc** (YEAR): Nulo (Opcional). Ano de nascimento do animal.
- **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual (`CURRENT_TIMESTAMP`). Data do cadastro.

## 3. Tabela: consultas
- **id_consulta** (INT): Chave Primária [PK], Auto-incremento. Identificador único da consulta.
- **id_animal** (INT): Chave Estrangeira [FK] (Referencia `animais.id_animal`), Não Nulo. Identifica o animal atendido.
- **data_consulta** (DATE): Não Nulo. Data agendada/realizada da consulta.
- **descricao** (VARCHAR 250): Não Nulo. Detalhes ou motivo da consulta.
- **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual (`CURRENT_TIMESTAMP`). Data do registro da consulta.

---