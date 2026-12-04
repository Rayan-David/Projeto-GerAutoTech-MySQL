# Documentação do Projeto — Banco de Dados da Oficina Mecânica (`GerAutoTech`)

## 1. Visão Geral do Negócio e Problema Resolvido

### 1.1 O que a empresa oferece e quem são os clientes

O projeto modela uma **oficina mecânica de pequeno porte** (`GerAutoTech`), voltada para serviços de manutenção preventiva e corretiva (como troca de óleo, freios, revisão e diagnósticos), além da venda/aplicação de peças automotivas. Os clientes são proprietários de veículos que buscam atendimento rápido, histórico confiável e transparência nos serviços realizados.

### 1.2 Problemas sem banco de dados

Sem um banco de dados estruturado, a operação baseada em anotações avulsas, cadernos ou planilhas sofre com:

* Perda ou rasura de informações de clientes, veículos e histórico de manutenções.

* Dificuldade para saber quais peças ou serviços têm maior saída ou qual o estoque disponível.

* Risco de inconsistência cadastral (ex.: duplicidade de CPF ou placa) e falta de controle sobre quem pode alterar preços, cadastros ou excluir registros.

### 1.3 Perguntas que o dono quer responder com os dados

Com os dados armazenados no banco, o gestor/dono pode responder a perguntas como:

* Quanto a oficina faturou em determinado período (somando `quantidade * preco` dos atendimentos)?

* Quais serviços e peças mais saem ou geram mais receita?

* Quais clientes possuem mais atendimentos ou retornam com mais frequência?

* Quais atendimentos ainda estão abertos, em andamento ou já foram concluídos?

## 2. Regras de Negócio

As regras abaixo orientam o comportamento dos dados e o fluxo operacional no banco:

1. **Identificação única de cliente por CPF:** não podem existir dois cadastros de clientes com o mesmo `cpf` (`UNIQUE`).

2. **Identificação única de veículo por placa e chassi:** cada veículo cadastrado na oficina deve possuir `placa` única (`UNIQUE`) e `chassi` único (`UNIQUE`).

3. **Vínculo obrigatório de veículo ao cliente:** todo veículo precisa estar associado a um cliente existente em `Clientes` (`FOREIGN KEY`).

4. **Registro de atendimentos vinculados:** cada atendimento (`Atendimentos`) deve referenciar obrigatoriamente um cliente (`Clientes`), um veículo (`Veiculos`) e um item do catálogo (`Servicos_pecas`) previamente cadastrados (`FOREIGN KEY`).

5. **Catálogo de serviços e peças:** cada item possui descrição, classificação (`tipo`, como `'SERVICO'` ou `'PECA'`), `preco` e `estoque`.

6. **Integridade referencial na exclusão/alteração:** registros referenciados por outras tabelas (ex.: um cliente com veículos/atendimentos vinculados, ou um item usado em atendimentos) não podem ser excluídos diretamente sem respeitar as chaves estrangeiras, preservando o histórico.

7. **Princípio do menor privilégio:** cada perfil de acesso recebe apenas as permissões necessárias para executar suas funções no sistema/banco, bloqueando operações indevidas no nível do SGBD.

## 3. Modelo Lógico de Dados (`GerAutoTech`)

O modelo lógico é composto por **4 tabelas principais**, ligadas por **chaves estrangeiras (`FK`)** e protegidas por **chaves primárias (`PK`)**, **`NOT NULL`** e restrições **`UNIQUE`**:

### 3.1 Tabela `Clientes`

* **Chave Primária (`PK`):** `id_cliente` (`INT`, `AUTO_INCREMENT`, `NOT NULL`)

* **Colunas:**

  * `nome` (`VARCHAR(20)`, `NOT NULL`)

  * `cpf` (`INT`, `UNIQUE`)

  * `telefone` (`INT`, `NOT NULL`)

### 3.2 Tabela `Veiculos`

* **Chave Primária (`PK`):** `id_veiculo` (`INT`, `AUTO_INCREMENT`, `NOT NULL`)

* **Chave Estrangeira (`FK`):** `id_cliente` (`INT`, `NOT NULL`) $\rightarrow$ referencia `Clientes(id_cliente)`

* **Colunas:**

  * `placa` (`VARCHAR(7)`, `NOT NULL`, `UNIQUE`)

  * `marca_modelo` (`VARCHAR(20)`, `NOT NULL`)

  * `ano` (`INT`, `NOT NULL`)

  * `chassi` (`INT`, `NOT NULL`, `UNIQUE`)

### 3.3 Tabela `Servicos_pecas`

* **Chave Primária (`PK`):** `id_item` (`INT`, `AUTO_INCREMENT`, `NOT NULL`)

* **Colunas:**

  * `descricao` (`VARCHAR(100)`, `NOT NULL`)

  * `tipo` (`VARCHAR(10)`, `NOT NULL`)

  * `preco` (`INT`, `NOT NULL`)

  * `estoque` (`INT`, `NOT NULL`)

### 3.4 Tabela `Atendimentos`

* **Chave Primária (`PK`):** `id_atendimento` (`INT`, `AUTO_INCREMENT`, `NOT NULL`)

* **Chaves Estrangeiras (`FK`):**

  * `id_cliente` (`INT`, `NOT NULL`) $\rightarrow$ referencia `Clientes(id_cliente)`

  * `id_veiculo` (`INT`, `NOT NULL`) $\rightarrow$ referencia `Veiculos(id_veiculo)`

  * `id_item` (`INT`, `NOT NULL`) $\rightarrow$ referencia `Servicos_pecas(id_item)`

* **Colunas:**

  * `quantidade` (`INT`, `NOT NULL`)

  * `data_atendimento` (`DATE`, `NOT NULL`)

  * `status` (`VARCHAR(15)`, `NOT NULL`)

### 3.5 Relacionamentos (Visão Lógica)

* `Clientes (1)` $\longrightarrow$ `(N) Veiculos` via `Veiculos.id_cliente`

* `Clientes (1)` $\longrightarrow$ `(N) Atendimentos` via `Atendimentos.id_cliente`

* `Veiculos (1)` $\longrightarrow$ `(N) Atendimentos` via `Atendimentos.id_veiculo`

* `Servicos_pecas (1)` $\longrightarrow$ `(N) Atendimentos` via `Atendimentos.id_item`

> **Observação técnica registrada durante o desenvolvimento:** no script `Ger-auto-1.sql`, os nomes das tabelas foram criados com inicial maiúscula (`Clientes`, `Veiculos`, `Servicos_pecas`, `Atendimentos`), enquanto alguns comandos `GRANT` usaram letras minúsculas. Em ambientes sensíveis a caixa alta/baixa no nome de tabelas, padronizar a grafia evita erros de tabela não encontrada.

## 4. Controles de Acesso, Papéis e Testes Realizados

Foram criados **4 usuários** no banco `GerAutoTech` com senhas próprias e permissões distintas:

| Usuário | Função / Papel | Privilégios Configurados (`GerAutoTech`) | O que foi validado nos testes | 
| ----- | ----- | ----- | ----- | 
| `2F7DYrA7WyUrNXo.atendente` | Atendente / Recepção | `SELECT` em `GerAutoTech.*`; `INSERT, UPDATE` em `clientes`, `veiculos`, `atendimentos` | Cadastra cliente e veículo; respeita `UNIQUE` e `FK`; é bloqueado ao tentar inserir/alterar `Servicos_pecas` ou executar `DELETE`. | 
| `2F7DYrA7WyUrNXo.mecanico` | Mecânico | `SELECT` em `atendimentos`, `veiculos`, `servicos_pecas`; `UPDATE` em `atendimentos` | Consulta atendimentos, veículos e itens e atualiza `status` do atendimento; é bloqueado ao tentar ler `Clientes`, inserir atendimento ou fazer `DELETE`. | 
| `2F7DYrA7WyUrNXo.contador` | Contador / Consulta | `SELECT` em `GerAutoTech.*` | Consegue consultar todas as tabelas; é bloqueado em `INSERT`, `UPDATE` e `DELETE`. | 
| `2F7DYrA7WyUrNXo.gerente` | Gerente | `ALL PRIVILEGES` em `GerAutoTech.*` | Executa `SELECT`, `INSERT`, `UPDATE` e `DELETE` no banco; sofre bloqueio apenas quando viola `UNIQUE` (ex.: `Error Code: 1062` em `Clientes.cpf`) ou `FOREIGN KEY` (ex.: `Error Code: 1451` ao tentar excluir registro pai com filhos vinculados). | 

## 5. Ferramentas Utilizadas

* **TIbd em nuvem:** ambiente/serviço em nuvem utilizado para hospedar/gerenciar o banco de dados do projeto e apoiar a criação e os testes de usuários e permissões.

* **SGBD Relacional (MySQL):** utilizado para criação do banco `GerAutoTech`, definição de tabelas, chaves primárias/estrangeiras, restrições `UNIQUE`, gerenciamento de usuários (`CREATE USER`, `GRANT`) e execução dos testes de DML (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).

* **Cliente / Ambiente SQL:** utilizado para executar os scripts (`.sql`), inspecionar usuários (`mysql.user`, `USER()`) e validar mensagens de erro e sucesso.

* **Editor de Scripts SQL (`Ger-auto-1.sql`):** utilizado para versionar e organizar a estrutura das tabelas, relacionamentos e comandos de permissão do projeto.