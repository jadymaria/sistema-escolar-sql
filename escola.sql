-- 2.1 Criar e selecionar o banco de dados
CREATE DATABASE escola;
USE escola;

-- 1.2 Criar a tabela PROFESSORES
CREATE TABLE professores (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    `e-mail` VARCHAR(100) NOT NULL UNIQUE,
    disciplina VARCHAR(50) NOT NULL,
    telefone VARCHAR(15)
);

-- 1.3 Criar a tabela TURMAS
CREATE TABLE turmas (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    série VARCHAR(20) NOT NULL,
    turno VARCHAR(10) NOT NULL
);

-- 1.4 Criar a tabela ALUNOS (criada depois de turmas)
CREATE TABLE alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    responsável VARCHAR(100) NOT NULL,
    telefone_responsavel VARCHAR(15),
    id_turma INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
);

-- 1.5 Criar a tabela PROFESSORES_TURMAS
CREATE TABLE professores_turmas (
    id_professor INT NOT NULL,
    id_turma INT NOT NULL,
    PRIMARY KEY (id_professor, id_turma),
    FOREIGN KEY (id_professor) REFERENCES professores(id_professor),
    FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
);

-- Conferir se todas as tabelas foram criadas
SHOW TABLES;
DESCRIBE professores;
DESCRIBE turmas;
DESCRIBE alunos;
DESCRIBE professores_turmas;
CREATE TABLE turmas (
    id_turma INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    série VARCHAR(20) NOT NULL,
    turno VARCHAR(10) NOT NULL
);

DESCRIBE turmas;
CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    responsável VARCHAR(100) NOT NULL,
    telefone_responsavel VARCHAR(15),
    id_turma INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
);

DESCRIBE alunos;
-- 1.5 Criar a tabela PROFESSORES_TURMAS
CREATE TABLE professores_turmas (
    id_professor INT NOT NULL,
    id_turma INT NOT NULL,
    PRIMARY KEY (id_professor, id_turma),
    FOREIGN KEY (id_professor) REFERENCES professores(id_professor),
    FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
);

-- Verificar se a tabela foi criada e listar todas
SHOW TABLES;
DESCRIBE professores_turmas;
-- 3.1 Inserir Professores
INSERT INTO professores (nome, `e-mail`, disciplina, telefone) VALUES
('Carlos Silva', 'carlos.silva@escola.com', 'Matemática', '11987654321'),
('Maria Santos', 'maria.santos@escola.com', 'Português', '11976543210'),
('João Oliveira', 'joao.oliveira@escola.com', 'História', '11965432109'),
('Ana Costa', 'ana.costa@escola.com', 'Ciências', '11954321098'),
('Paulo Lima', 'paulo.lima@escola.com', 'Educação Física', '11943210987');

-- Verificar os dados inseridos
SELECT * FROM professores;
-- 3.2 Inserir Turmas
INSERT INTO turmas (nome, série, turno) VALUES
('6A', '6º ano', 'manhã'),
('7B', '7º ano', 'tarde'),
('8A', '8º ano', 'manhã'),
('9C', '9º ano', 'tarde');

-- Verificar os dados inseridos
SELECT * FROM turmas;
-- 3.3 Inserir Alunos
INSERT INTO alunos (nome, data_nascimento, responsável, telefone_responsavel, id_turma) VALUES
('Pedro Alves', '2010-03-15', 'Roberto Alves', '11999887766', 1),
('Júlia Mendes', '2010-05-20', 'Carla Mendes', '11988776655', 1),
('Lucas Rocha', '2010-08-10', 'Fernanda Rocha', '11977665544', 1),
('Beatriz Souza', '2009-02-28', 'Marcos Souza', '11966554433', 2),
('Gabriel Lima', '2009-07-12', 'Patrícia Lima', '11955443322', 2),
('Mariana Costa', '2009-11-05', 'José Costa', '11944332211', 2),
('Rafael Santos', '2008-01-18', 'Ana Santos', '11933221100', 3),
('Larissa Oliveira', '2008-04-22', 'Paulo Oliveira', '11922110099', 3),
('Felipe Martins', '2008-09-30', 'Sandra Martins', '11911009988', 3),
('Camila Ferreira', '2008-12-15', 'Ricardo Ferreira', '11900998877', 3),
('Thiago Ribeiro', '2007-03-08', 'Juliana Ribeiro', '11899887766', 4),
('Amanda Silva', '2007-06-25', 'Carlos Silva', '11888776655', 4),
('Bruno Carvalho', '2007-10-14', 'Márcia Carvalho', '11877665544', 4),
('Isabela Gomes', '2007-12-20', 'Fernando Gomes', '11866554433', 4),
('Vitor Pereira', '2008-02-11', 'Lúcia Pereira', '11855443322', 4);

-- Verificar se foram inseridos os 15 alunos
SELECT COUNT(*) FROM alunos;
-- 3.4 Associar Professores às Turmas
INSERT INTO professores_turmas (id_professor, id_turma) VALUES
(1, 1), -- Carlos (Matemática) na turma 6A
(2, 1), -- Maria (Português) na turma 6A
(4, 1), -- Ana (Ciências) na turma 6A
(1, 2), -- Carlos (Matemática) na turma 7B
(2, 2), -- Maria (Português) na turma 7B
(3, 2), -- João (História) na turma 7B
(1, 3), -- Carlos (Matemática) na turma 8A
(3, 3), -- João (História) na turma 8A
(5, 3), -- Paulo (Ed. Física) na turma 8A
(2, 4), -- Maria (Português) na turma 9C
(3, 4), -- João (História) na turma 9C
(4, 4); -- Ana (Ciências) na turma 9C

-- Verificar as associações inseridas
SELECT * FROM professores_turmas;
-- 4.1 Aluno Mudou de Turma
UPDATE alunos SET id_turma = 2 WHERE id_aluno = 1;

-- Verificar a alteração
SELECT nome, id_turma FROM alunos WHERE id_aluno = 1;
-- 4.2 Professor Atualizou o Telefone
UPDATE professores SET telefone = '11999999999' WHERE id_professor = 1;

-- Verificar a alteração
SELECT nome, telefone FROM professores WHERE id_professor = 1;
-- 4.3 Turma Mudou de Turno
UPDATE turmas SET turno = 'tarde' WHERE id_turma = 3;

-- Verificar a alteração
SELECT * FROM turmas WHERE id_turma = 3;
-- 5.1 Remover um Aluno
DELETE FROM alunos WHERE id_aluno = 15;

-- Verificar se sobraram 14 alunos
SELECT COUNT(*) FROM alunos;
-- 5.2 Remover Associação Professor-Turma
DELETE FROM professores_turmas WHERE id_professor = 5 AND id_turma = 3;

-- Verificar se a associação foi removida
SELECT * FROM professores_turmas WHERE id_professor = 5;
-- 5.3 Tentar Deletar a Turma 6A (Vai gerar erro de chave estrangeira)
DELETE FROM turmas WHERE id_turma = 1;
-- 6.1 Criar View de Lista de Alunos
CREATE VIEW vw_lista_alunos AS
SELECT 
    t.nome AS turma,
    t.série,
    a.nome AS aluno
FROM alunos a
INNER JOIN turmas t ON a.id_turma = t.id_turma
ORDER BY t.nome, a.nome;

-- Testar a visualização criada
SELECT * FROM vw_lista_alunos;
-- 6.2 Criar View de Professores por Turma
CREATE VIEW vw_professores_turmas AS
SELECT 
    t.nome AS turma,
    p.nome AS professor,
    p.disciplina
FROM professores_turmas pt
INNER JOIN professores p ON pt.id_professor = p.id_professor
INNER JOIN turmas t ON pt.id_turma = t.id_turma
ORDER BY t.nome, p.nome;

-- Testar a visualização criada
SELECT * FROM vw_professores_turmas;
-- 6.3 Criar View de Total de Alunos por Turma
CREATE VIEW vw_total_alunos_turma AS
SELECT 
    t.nome AS turma,
    t.série,
    t.turno,
    COUNT(a.id_aluno) AS total_alunos
FROM turmas t
LEFT JOIN alunos a ON t.id_turma = a.id_turma
GROUP BY t.id_turma, t.nome, t.série, t.turno
ORDER BY t.nome;

-- Testar a visualização criada
SELECT * FROM vw_total_alunos_turma;
-- 6.4 Criar View de Alunos Menores de Idade
CREATE VIEW vw_alunos_menores AS
SELECT 
    nome AS aluno,
    data_nascimento,
    TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE()) AS idade,
    responsável,
    telefone_responsavel
FROM alunos
WHERE TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE()) < 18
ORDER BY nome;

-- Testar a visualização criada
SELECT * FROM vw_alunos_menores;