SELECT A.Nome_Completo, M.Mes_Ano_Referencia, M.Valor_Devido, M.Status_Mensalidade
FROM Aluno A
INNER JOIN Mensalidade M ON A.ID_Aluno = M.ID_Aluno
WHERE M.Mes_Ano_Referencia = '11/2023'
ORDER BY M.Status_Mensalidade ASC;

-- ============================================================================
-- 2. Censo da Academia (Função de Agregação + GROUP BY)
-- Objetivo: Contar quantos alunos existem em cada faixa (Demografia da academia).
-- ============================================================================
SELECT Faixa_Atual, COUNT(*) AS Total_Alunos
FROM Aluno
GROUP BY Faixa_Atual
ORDER BY Total_Alunos DESC;

-- ============================================================================
-- 3. Turmas com Alta Frequência (GROUP BY + HAVING + JOIN)
-- Objetivo: Identificar turmas que tiveram mais de 2 presenças num único dia (Lotação).
-- ============================================================================
SELECT T.Dias_da_Semana, T.Horarios, P.Data_Aula, COUNT(P.ID_Aluno) AS Total_Presentes
FROM Turma T
JOIN Presenca P ON T.ID_Turma = P.ID_Turma
WHERE P.Status_Presenca = 'Presente'
GROUP BY T.ID_Turma, T.Dias_da_Semana, T.Horarios, P.Data_Aula
HAVING COUNT(P.ID_Aluno) > 2;

-- ============================================================================
-- 4. Alunos com Histórico de Atraso (EXISTS)
-- Objetivo: Listar alunos que possuem pelo menos uma mensalidade "Atrasada" no histórico.
-- ============================================================================
SELECT Nome_Completo, Faixa_Atual
FROM Aluno A
WHERE EXISTS (
    SELECT 1
    FROM Mensalidade M
    WHERE M.ID_Aluno = A.ID_Aluno
    AND M.Status_Mensalidade = 'Atrasado'
);

-- ============================================================================
-- 5. Alunos Sem Graduação Registada (LEFT JOIN + IS NULL)
-- Objetivo: Encontrar alunos sem histórico na tabela de graduação (Novatos ou erro de registo).
-- ============================================================================
SELECT A.Nome_Completo, A.Data_Inicio
FROM Aluno A
LEFT JOIN Graduacao G ON A.ID_Aluno = G.ID_Aluno
WHERE G.ID_Graduacao IS NULL;

-- ============================================================================
-- 6. Mensalidades Acima da Média (Subquery Simples + AVG)
-- Objetivo: Listar mensalidades cujo valor é superior à média cobrada pela academia.
-- ============================================================================
SELECT ID_Mensalidade, Valor_Devido, Status_Mensalidade
FROM Mensalidade
WHERE Valor_Devido > (
    SELECT AVG(Valor_Devido) FROM Mensalidade
);

-- ============================================================================
-- 7. Alunos Graduados Recentemente ou Avançados (IN)
-- Objetivo: Filtrar alunos que estão nas faixas mais avançadas usando uma lista.
-- ============================================================================
SELECT Nome_Completo, Faixa_Atual
FROM Aluno
WHERE Faixa_Atual IN ('Roxa', 'Marrom', 'Preta');

-- ============================================================================
-- 8. Análise de Valores (Operador ANY)
-- Objetivo: Encontrar mensalidades pagas que foram mais baratas que qualquer mensalidade atrasada.
-- ============================================================================
SELECT ID_Mensalidade, Valor_Devido
FROM Mensalidade
WHERE Status_Mensalidade = 'Pago'
AND Valor_Devido < ANY (
    SELECT Valor_Devido
    FROM Mensalidade
    WHERE Status_Mensalidade = 'Atrasado'
);

-- ============================================================================
-- 9. Relatório de Presença Detalhado (Múltiplos JOINs)
-- Objetivo: Mostrar quem foi à aula, qual a faixa do aluno e o horário da turma.
-- ============================================================================
SELECT P.Data_Aula, A.Nome_Completo, A.Faixa_Atual, T.Horarios
FROM Presenca P
INNER JOIN Aluno A ON P.ID_Aluno = A.ID_Aluno
INNER JOIN Turma T ON P.ID_Turma = T.ID_Turma
WHERE P.Status_Presenca = 'Presente'
ORDER BY P.Data_Aula DESC
LIMIT 20; -- Limitado a 20 para facilitar a visualização

-- ============================================================================
-- 10. Alunos Fiéis (Subquery no FROM / Tabela Derivada)
-- Objetivo: Listar alunos que têm mais de 3 presenças registadas no sistema.
-- ============================================================================
SELECT Tabela_Frequencia.Nome_Completo, Tabela_Frequencia.Total_Aulas
FROM (
    SELECT A.Nome_Completo, COUNT(P.ID_Presenca) as Total_Aulas
    FROM Aluno A
    JOIN Presenca P ON A.ID_Aluno = P.ID_Aluno
    GROUP BY A.Nome_Completo
) AS Tabela_Frequencia
WHERE Tabela_Frequencia.Total_Aulas > 3;