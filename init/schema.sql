CREATE DATABASE IF NOT EXISTS instituicao_ensino;
USE instituicao_ensino;

CREATE TABLE Aluno (
    id_aluno INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    email VARCHAR(100),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_Aluno PRIMARY KEY (id_aluno)
) ENGINE=InnoDB;

CREATE TABLE Curso (
    id_curso INT AUTO_INCREMENT,
    nome_curso VARCHAR(100) NOT NULL,
    duracao_semestres INT,
    area VARCHAR(50),
    CONSTRAINT PK_Curso PRIMARY KEY (id_curso)
) ENGINE=InnoDB;

CREATE TABLE Professor (
    id_professor INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    email VARCHAR(100),
    CONSTRAINT PK_Professor PRIMARY KEY (id_professor)
) ENGINE=InnoDB;

CREATE TABLE Disciplina (
    id_disciplina INT AUTO_INCREMENT,
    nome_disciplina VARCHAR(100) NOT NULL,
    carga_horaria INT,
    fk_id_curso INT NOT NULL,
    CONSTRAINT PK_Disciplina PRIMARY KEY (id_disciplina),
    CONSTRAINT FK_Disciplina_Curso FOREIGN KEY (fk_id_curso) REFERENCES Curso(id_curso) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Matricula (
    id_matricula INT AUTO_INCREMENT,
    fk_id_aluno INT NOT NULL,
    fk_id_disciplina INT NOT NULL,
    semestre_ano VARCHAR(10) NOT NULL,
    status ENUM('Ativo', 'Trancado', 'Concluído', 'Evadido') DEFAULT 'Ativo',
    CONSTRAINT PK_Matricula PRIMARY KEY (id_matricula),
    CONSTRAINT FK_Matricula_Aluno FOREIGN KEY (fk_id_aluno) REFERENCES Aluno(id_aluno),
    CONSTRAINT FK_Matricula_Disciplina FOREIGN KEY (fk_id_disciplina) REFERENCES Disciplina(id_disciplina)
) ENGINE=InnoDB;

CREATE TABLE Nota (
    id_nota INT AUTO_INCREMENT,
    fk_id_matricula INT NOT NULL,
    valor_nota DECIMAL(4,2),
    tipo_avaliacao ENUM('P1', 'P2', 'Trabalho') NOT NULL,
    data_lancamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_Nota PRIMARY KEY (id_nota),
    CONSTRAINT FK_Nota_Matricula FOREIGN KEY (fk_id_matricula) REFERENCES Matricula(id_matricula) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Curso (nome_curso, duracao_semestres, area) VALUES 
('Engenharia de Software', 8, 'Exatas'),
('Ciência de Dados', 8, 'Exatas'),
('Sistemas de Informação', 8, 'Exatas');

INSERT INTO Aluno (nome, cpf, data_nascimento, email) VALUES 
('Guilherme Santos', '12345678901', '2000-01-01', 'guilherme@email.com'),
('Ana Costa', '22345678901', '1999-05-15', 'ana@email.com'),
('Carlos Lima', '32345678901', '2001-02-20', 'carlos@email.com'),
('Beatriz Silva', '42345678901', '2000-11-30', 'beatriz@email.com'),
('Eduardo Rocha', '52345678901', '1998-08-10', 'eduardo@email.com'),
('Fernanda Souza', '62345678901', '2002-03-05', 'fernanda@email.com'),
('Gabriel Mendes', '72345678901', '2000-12-12', 'gabriel@email.com'),
('Heloisa Paiva', '82345678901', '1997-09-25', 'heloisa@email.com'),
('Igor Oliveira', '92345678901', '2001-06-18', 'igor@email.com'),
('Julia Martins', '02345678901', '1999-04-22', 'julia@email.com');

INSERT INTO Disciplina (nome_disciplina, carga_horaria, fk_id_curso) VALUES 
('Algoritmos', 80, 1),
('Banco de Dados', 60, 1),
('Estatística', 60, 2),
('Machine Learning', 80, 2),
('Sistemas Operacionais', 60, 3);

DELIMITER $$

CREATE FUNCTION status_aluno(media DECIMAL(4,2)) RETURNS VARCHAR(20) DETERMINISTIC
BEGIN
    IF media >= 7 THEN RETURN 'Aprovado';
    ELSEIF media >= 5 THEN RETURN 'Recuperação';
    ELSE RETURN 'Reprovado';
    END IF;
END $$

CREATE FUNCTION classificar_desempenho(media DECIMAL(4,2)) RETURNS VARCHAR(20) DETERMINISTIC
BEGIN
    IF media >= 9 THEN RETURN 'Excelente';
    ELSEIF media >= 7 THEN RETURN 'Bom';
    ELSEIF media >= 6 THEN RETURN 'Regular';
    ELSE RETURN 'Ruim';
    END IF;
END $$

CREATE PROCEDURE media_aluno(IN p_id_aluno INT, OUT p_media DECIMAL(4,2))
BEGIN
    SELECT AVG(valor_nota) INTO p_media
    FROM Nota n
    JOIN Matricula m ON n.fk_id_matricula = m.id_matricula
    WHERE m.fk_id_aluno = p_id_aluno;
END $$

CREATE PROCEDURE boletim_aluno(p_id_aluno INT)
BEGIN
    SELECT a.nome, d.nome_disciplina, n.valor_nota, n.tipo_avaliacao, status_aluno(n.valor_nota) as situacao
    FROM Aluno a
    JOIN Matricula m ON a.id_aluno = m.fk_id_aluno
    JOIN Disciplina d ON m.fk_id_disciplina = d.id_disciplina
    JOIN Nota n ON m.id_matricula = n.fk_id_matricula
    WHERE a.id_aluno = p_id_aluno;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER tg_validar_nota_before_insert
BEFORE INSERT ON Nota
FOR EACH ROW
BEGIN
    IF NEW.valor_nota < 0 OR NEW.valor_nota > 10 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Nota inválida! Valor deve ser entre 0 e 10.';
    END IF;
END $$

DELIMITER ;