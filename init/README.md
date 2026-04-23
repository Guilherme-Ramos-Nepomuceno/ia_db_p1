# 💾 Módulo de Dados - Core Database

Este diretório contém o coração do projeto: o esquema SQL de inicialização e as regras de integridade.

## 📝 Contexto
A funcionalidade deste módulo é garantir que o banco de dados nasça com a estrutura correta, relacionamentos íntegros e dados de teste básicos para homologação imediata.

---

## 🛠 Especificações Técnicas

*   **Motor**: InnoDB (Suporte a transações e chaves estrangeiras).
*   **Charset**: UTF8MB4.
*   **Componentes**:
    *   `schema.sql`: Script único contendo DDL e DML.
    *   `docker-entrypoint-initdb.d`: Ponto de montagem no container.

---

## ⚖ Regras de Negócio

| Entidade | Regra | Validação |
| :--- | :--- | :--- |
| **Aluno** | CPF Único | `cpf CHAR(11) UNIQUE` |
| **Matrícula** | Status Progressivo | Enum: `Ativo`, `Trancado`, `Concluído`, `Evadido` |
| **Nota** | Range de Valor | Trigger valida se `valor_nota` está entre `0.00` e `10.00` |
| **Exclusão** | Cascata | Ao deletar um curso, todas as disciplinas vinculadas são removidas. |

---

## 🏗 Estruturas Avançadas (Stored Objects)

### Functions
*   `status_aluno(media)`: Retorna 'Aprovado', 'Recuperação' ou 'Reprovado'.
*   `classificar_desempenho(media)`: Classifica em 'Excelente', 'Bom', 'Regular' ou 'Ruim'.

### Procedures
*   `media_aluno(id_aluno)`: Calcula a média ponderada/simples do aluno.
*   `boletim_aluno(id_aluno)`: Gera um relatório completo de notas e situações.

### Triggers
*   `tg_validar_nota_before_insert`: Interrompe o INSERT caso a nota seja inválida (SQLSTATE '45000').

---

## 🖥 Exemplo de Uso

Para consultar o boletim de um aluno via SQL:

```sql
CALL boletim_aluno(1);
```
