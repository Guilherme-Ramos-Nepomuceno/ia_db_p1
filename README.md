# 🏫 Sistema de Gestão Acadêmica - Database Engine

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Status](https://img.shields.io/badge/Status-Development-green?style=for-the-badge)

Este projeto consiste em um ecossistema de banco de dados relacional para gestão de instituições de ensino, containerizado via Docker para garantir paridade de ambiente e portabilidade imediata.

---

## 🚀 Quick Start (Rodar em < 2 minutos)

Certifique-se de ter o **Docker Desktop** instalado.

1. Clone o repositório:
   ```bash
   git clone https://github.com/Guilherme-Ramos-Nepomuceno/ia_db_p1.git
   cd ia_db_p1
   ```

2. Suba o container:
   ```bash
   docker-compose up -d
   ```

3. O banco estará disponível em `localhost:3306` com os dados de teste já populados.

---

## 🏗 Architecture Graph

O fluxo de dados e infraestrutura segue o padrão de inicialização automática (Entrypoint Seed):

```mermaid
graph TD
    A[Docker Compose] --> B[Container MySQL 8.0]
    B --> C[(Volume: mysql_data)]
    D[./init/schema.sql] -- Mapeado em --> E[/docker-entrypoint-initdb.d/]
    E -- Execução Automática --> F[Banco: instituicao_ensino]
    F --> G[Tabelas: Aluno, Curso, Disciplina...]
```

---

## ⚙ Environment Variables

As configurações de ambiente são injetadas diretamente via `docker-compose.yml`:

| Key | Description | Required | Default |
| :--- | :--- | :---: | :--- |
| `MYSQL_DATABASE` | Nome do banco inicial criado | **Y** | `instituicao_ensino` |
| `MYSQL_ROOT_PASSWORD` | Senha do usuário root | **Y** | `root` |

---

## 📂 Index de Funcionalidades (Módulos do Banco)

A lógica de negócio está segmentada no [Schema de Inicialização](./init/README.md):

*   **[Core/Alunos](./init/README.md#aluno)**: Cadastro e gestão de dados sensíveis dos discentes.
*   **[Core/Cursos](./init/README.md#curso)**: Estrutura acadêmica e áreas de conhecimento.
*   **[Core/Professores](./init/README.md#professor)**: Corpo docente e especialidades.
*   **[Academic/Matriculas](./init/README.md#matricula)**: Relacionamento entre alunos e disciplinas.
*   **[Evaluation/Notas](./init/README.md#nota)**: Lógica de avaliação, triggers de validação e procedures de cálculo.

---

> [!IMPORTANT]
> A porta padrão configurada é a `3306`. Certifique-se de que não há outro serviço de banco de dados rodando localmente nesta porta para evitar conflitos.
