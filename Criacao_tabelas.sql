DROP TABLE IF EXISTS Presenca CASCADE;
DROP TABLE IF EXISTS Graduacao CASCADE;
DROP TABLE IF EXISTS Mensalidade CASCADE;
DROP TABLE IF EXISTS Turma CASCADE;
DROP TABLE IF EXISTS Aluno CASCADE;

CREATE TABLE Aluno (
    ID_Aluno INT PRIMARY KEY,
    Nome_Completo VARCHAR(100) NOT NULL,
    Data_Nascimento DATE NOT NULL,
    Data_Inicio DATE NOT NULL,
    Faixa_Atual VARCHAR(20) NOT NULL
);

CREATE TABLE Turma (
    ID_Turma INT PRIMARY KEY,
    Dias_da_Semana VARCHAR(50) NOT NULL,
    Horarios VARCHAR(50) NOT NULL,
    Capacidade_Maxima INT NOT NULL
);

CREATE TABLE Mensalidade (
    ID_Mensalidade SERIAL PRIMARY KEY,
    Valor_Devido DECIMAL(10, 2) NOT NULL,
    Mes_Ano_Referencia VARCHAR(7) NOT NULL,
    Data_Vencimento DATE NOT NULL,
    Data_Pagamento DATE,
    Status_Mensalidade VARCHAR(20) NOT NULL,
    ID_Aluno INT NOT NULL,
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno)
);

CREATE TABLE Graduacao (
    ID_Graduacao SERIAL PRIMARY KEY,
    Faixa_Recebida VARCHAR(20) NOT NULL,
    Grau_Recebido VARCHAR(10),
    Data_Graduacao DATE NOT NULL,
    ID_Aluno INT NOT NULL,
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno)
);

CREATE TABLE Presenca (
    ID_Presenca SERIAL PRIMARY KEY,
    Data_Aula DATE NOT NULL,
    Status_Presenca VARCHAR(20) NOT NULL,
    ID_Aluno INT NOT NULL,
    ID_Turma INT NOT NULL,
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno),
    FOREIGN KEY (ID_Turma) REFERENCES Turma(ID_Turma)
);