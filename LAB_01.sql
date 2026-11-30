CREATE DATABASE IF NOT EXISTS midia_social_db;
USE midia_social_db;

-- Tabela com os dados dos usuários da GenSocial
DROP TABLE IF EXISTS dados_usuarios;

CREATE TABLE dados_usuarios (
    id_usuario     INT AUTO_INCREMENT PRIMARY KEY,  -- identificador único do usuário
    nome_conta     VARCHAR(100),                    -- nome da conta (@) na rede social
    nome_usuario   VARCHAR(100),                    -- nome completo da pessoa
    idade          INT,                             -- idade em anos
    genero         VARCHAR(10),                     -- Feminino, Masculino ou Outro
    data_ingresso  DATE,                            -- data de entrada na rede (AAAA-MM-DD)
    publicacoes    INT,                             -- quantidade de publicações feitas
    curtidas       INT,                             -- quantidade de curtidas recebidas
    seguidores     INT,                             -- quantidade de seguidores
    seguindo       INT                              -- quantidade de contas que o usuário segue
);

INSERT INTO dados_usuarios (id_usuario, nome_conta, nome_usuario, idade, genero, data_ingresso, publicacoes, curtidas, seguidores, seguindo)
VALUES
(1, 'starlight_dancer', 'Emma Johnson',  28, 'Feminino',  '2020-05-15', 120, 450, 200, 150),
(2, 'zen_master',       'Chris Roberts', 30, 'Masculino', '2019-12-20',  80, 300, 150, 180),
(3, 'neon_ninja',       'Jordan Lee',    25, 'Outro',     '2021-02-10',  95, 600, 250, 220),
(4, 'sky_wanderer',     'Alex Smith',    32, 'Masculino', '2018-11-04', 200, 900, 350, 300),
(5, 'sunset_lover',     'Taylor Brown',  27, 'Feminino',  '2017-09-01', 150, 800, 400, 380);

SELECT NOME_CONTA, SEGUIDORES
FROM DADOS_USUARIOS
ORDER BY SEGUIDORES DESC;

SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino'
AND data_ingresso < '2020-01-01';

SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE PUBLICACOES >100 AND CURTIDAS < 500;

SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';

SELECT genero, SUM(CURTIDAS) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;

SELECT AVG(CURTIDAS) AS media_curtidas
FROM dados_usuarios
WHERE SEGUIDORES > 200
GROUP BY seguidores;

SELECT NOME_CONTA, CURTIDAS
FROM DADOS_USUARIOS
ORDER BY CURTIDAS DESC
LIMIT 3;





