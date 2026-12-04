# 🔧 GerAutoTech — Banco de Dados para Oficina Mecânica

![MySQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![TiDB Cloud](https://img.shields.io/badge/Cloud-TiDB%20Cloud-E30C34?style=for-the-badge)
![Security](https://img.shields.io/badge/Seguran%C3%A7a-Menor%20Privil%C3%A9gio-16A34A?style=for-the-badge)

Projeto de banco de dados relacional desenvolvido para gerenciar as operações de uma **oficina mecânica de pequeno porte**, com foco em **modelagem relacional**, **integridade referencial (`PK`, `FK`, `UNIQUE`)** e **controle de acesso baseado no princípio do menor privilégio**.

---

## 📋 Índice

- [Sobre o Negócio](#-sobre-o-negócio)
- [Modelo Lógico (DER)](#-modelo-lógico-der)
- [Regras de Negócio e Integridade](#-regras-de-negócio-e-integridade)
- [Controle de Acesso (Usuários e Privilégios)](#-controle-de-acesso-usuários-e-privilégios)
- [Testes de Permissão e Integridade](#-testes-de-permissão-e-integridade)
- [Ferramentas Utilizadas](#-ferramentas-utilizadas)
- [Como Executar](#-como-executar)

---

## 🏢 Sobre o Negócio

Pequenas oficinas mecânicas que controlam atendimentos em cadernos ou planilhas soltas sofrem com perda de histórico dos veículos, cadastros duplicados, falhas no controle de peças/serviços e ausência de restrições sobre quem pode alterar ou apagar dados.

O banco **`GerAutoTech`** centraliza os cadastros essenciais da oficina para responder perguntas práticas do dia a dia:
- Qual é o faturamento por período?
- Quais serviços e peças têm maior saída?
- Quais clientes retornam com mais frequência?
- Qual é o status de cada atendimento em andamento?

---

## 🗂️ Modelo Lógico (DER)

O banco possui **4 tabelas** interligadas por chaves estrangeiras simples:

```mermaid
erDiagram
    Clientes ||--o{ Veiculos : "possui"
    Clientes ||--o{ Atendimentos : "realiza"
    Veiculos ||--o{ Atendimentos : "recebe"
    Servicos_pecas ||--o{ Atendimentos : "utilizado em"

    Clientes {
        int id_cliente PK
        varchar nome
        int cpf UK
        int telefone
    }

    Veiculos {
        int id_veiculo PK
        int id_cliente FK
        varchar placa UK
        varchar marca_modelo
        int ano
        int chassi UK
    }

    Servicos_pecas {
        int id_item PK
        varchar descricao
        varchar tipo
        int preco
        int estoque
    }

    Atendimentos {
        int id_atendimento PK
        int id_cliente FK
        int id_veiculo FK
        int id_item FK
        int quantidade
        date data_atendimento
        varchar status
    }
```

### Estrutura das Tabelas

| Tabela | Chave Primária (`PK`) | Chaves Estrangeiras (`FK`) | Regras `UNIQUE` |
| :--- | :--- | :--- | :--- |
| **`Clientes`** | `id_cliente` | — | `cpf` |
| **`Veiculos`** | `id_veiculo` | `id_cliente` → `Clientes(id_cliente)` | `placa`, `chassi` |
| **`Servicos_pecas`** | `id_item` | — | — |
| **`Atendimentos`** | `id_atendimento` | `id_cliente`, `id_veiculo`, `id_item` | — |

---

## 🛡️ Regras de Negócio e Integridade

1. **Unicidade de cadastros (`UNIQUE`):**
   - Não é permitido cadastrar dois clientes com o mesmo `cpf`.
   - Não é permitido cadastrar dois veículos com a mesma `placa` ou o mesmo `chassi`.
2. **Integridade referencial (`FOREIGN KEY`):**
   - Todo veículo precisa estar vinculado a um cliente existente.
   - Todo atendimento precisa referenciar um `id_cliente`, um `id_veiculo` e um `id_item` previamente cadastrados.
   - Registros que possuem vínculos ativos em tabelas filhas não podem ser excluídos diretamente, preservando o histórico da oficina.

---

## 🔐 Controle de Acesso (Usuários e Privilégios)

O acesso ao banco **`GerAutoTech`** segue o **princípio do menor privilégio**: cada perfil recebe apenas o que precisa ver e alterar.

| Perfil | O que pode VER (`SELECT`) | O que pode MUDAR (`INSERT` / `UPDATE` / `DELETE`) |
| :--- | :--- | :--- |
| **Gerente** | Todas as tabelas de `GerAutoTech` | Todos os privilégios (`ALL PRIVILEGES`) em `GerAutoTech.*` |
| **Atendente** | Todas as tabelas de `GerAutoTech` | `INSERT` e `UPDATE` em `Clientes`, `Veiculos` e `Atendimentos` |
| **Mecânico** | `Atendimentos`, `Veiculos` e `Servicos_pecas` | `UPDATE` em `Atendimentos` |
| **Contador** | Todas as tabelas de `GerAutoTech` | Nada (somente leitura) |

---

## 🧪 Testes de Permissão e Integridade

Todos os perfis foram validados na prática com operações de `SELECT`, `INSERT`, `UPDATE` e `DELETE` para confirmar tanto os acessos permitidos quanto os bloqueios esperados.

<details>
<summary><strong>1. Testes do Atendente</strong></summary>

- **Sucesso:** cadastrar cliente em `Clientes`, vincular veículo em `Veiculos` e registrar atendimento em `Atendimentos`.
- **Bloqueio por `UNIQUE` (`Error 1062`):** tentativa de inserir um `cpf` já cadastrado.
- **Bloqueio por `FOREIGN KEY`:** tentativa de vincular veículo a um `id_cliente` inexistente ou atendimento a um `id_item` inexistente.
- **Bloqueio por permissão:** tentativa de `UPDATE` em `Servicos_pecas` e `DELETE` em `Atendimentos`.

</details>

<details>
<summary><strong>2. Testes do Mecânico</strong></summary>

- **Sucesso:** consultar `Atendimentos`, `Veiculos` e `Servicos_pecas`, e atualizar o `status` em `Atendimentos`.
- **Bloqueio por permissão:** tentativa de `SELECT` em `Clientes`, `INSERT` em `Atendimentos` e `DELETE` em `Atendimentos` ou `Veiculos`.

</details>

<details>
<summary><strong>3. Testes do Contador</strong></summary>

- **Sucesso:** consultar (`SELECT`) todas as tabelas de `GerAutoTech`.
- **Bloqueio por permissão:** qualquer tentativa de `INSERT`, `UPDATE` ou `DELETE` em qualquer tabela.

</details>

<details>
<summary><strong>4. Testes do Gerente</strong></summary>

- **Sucesso:** `SELECT`, `INSERT`, `UPDATE` e `DELETE` em registros sem vínculos ativos (incluindo o cadastro do catálogo inicial de peças e serviços).
- **Bloqueio por `FOREIGN KEY` (`Error 1451`):** tentativa de excluir um cliente que já possui veículo ou atendimento vinculado — comprovando a proteção de integridade mesmo para um usuário com privilégio de `DELETE`.

</details>

---

## 🛠️ Ferramentas Utilizadas

- **TiDB Cloud (nuvem):** hospedagem e execução do banco de dados compatível com MySQL em ambiente de nuvem.
- **MySQL / SQL:** criação da estrutura do banco (`GerAutoTech`), chaves, restrições, usuários e permissões (`GRANT`).
- **Cliente SQL:** execução do script `Ger-auto-1.sql` e validação dos cenários de teste por conta de usuário.

---

## 🚀 Como Executar

1. Crie uma instância no **TiDB Cloud** (ou utilize um servidor **MySQL** local).
2. Execute o script `Ger-auto-1.sql` para criar o banco `GerAutoTech`, as 4 tabelas, os usuários e as permissões.
   > ⚠️ **Segurança:** antes de subir o script para um repositório público no GitHub, substitua senhas reais e prefixos de cluster por valores genéricos de exemplo.
3. Conecte-se com cada usuário (`atendente`, `mecanico`, `contador` e `gerente`) e rode os testes de `SELECT`, `INSERT`, `UPDATE` e `DELETE` para validar o controle de acesso.
