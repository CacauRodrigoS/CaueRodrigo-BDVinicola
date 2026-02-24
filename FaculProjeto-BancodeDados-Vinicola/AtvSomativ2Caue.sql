CREATE SCHEMA `asdois` ;

CREATE TABLE asdois.Regiao(
codRegiao BIGINT PRIMARY KEY AUTO_INCREMENT,
nomeRegiao VARCHAR(100) NOT NULL,
descricaoRegiao TEXT
);

CREATE TABLE asdois.Vinicola(
codVinicola BIGINT PRIMARY KEY AUTO_INCREMENT,
nomeVinicola VARCHAR(100) NOT NULL,
descricaoVinicola TEXT,
foneVinicola VARCHAR(15),
emailVinicola VARCHAR(15), 
codRegiao BIGINT,
FOREIGN KEY (codRegiao) REFERENCES asdois.Regiao(codRegiao)
);

CREATE TABLE asdois.Vinho(
codVinho BIGINT PRIMARY KEY AUTO_INCREMENT,
nomeVinho VARCHAR(50) NOT NULL,
tipoVinho VARCHAR(30) NOT NULL,
anoVinho INT NOT NULL,
descricaoVinho TEXT,
codVinicola BIGINT,
FOREIGN KEY (codVinicola) REFERENCES asdois.Vinicola(codVinicola)
);

INSERT INTO asdois.Regiao VALUES (
1, "Sul", "Uma região fria com bons vinhos"
);

INSERT INTO asdois.Regiao VALUES (
2, "Sudeste", "Uma região amena com bons vinhos"
);

INSERT INTO asdois.Regiao VALUES (
3, "Centro-Oeste", "Uma região quente com bons vinhos"
);

INSERT INTO asdois.Regiao VALUES (
4, "Nordeste", "Uma região bem quente com bons vinhos"
);

INSERT INTO asdois.Regiao VALUES (
5, "Norte", "Uma região muito quente com bons vinhos"
);

INSERT INTO asdois.Vinicola VALUES(
1, "PrimeiraVinicola", "Uma vinícola especial", "+55 41 12345678",
"1vnic@gmail.com", "1"
);

INSERT INTO asdois.Vinicola VALUES(
2, "SegundaVinicola", "Uma vinícola muito legal", "+55 11 12345677",
"2vnic@gmail.com", "2"
);

INSERT INTO asdois.Vinicola VALUES(
3, "TerceiraVinicola", "Uma vinícola profissional", "+55 67 12345777",
"3vnic@gmail.com", "3"
);

INSERT INTO asdois.Vinicola VALUES(
4, "QuartaVinicola", "Uma vinícola sem igual", "+55 82 12347777",
"4vnic@gmail.com", "4"
);

INSERT INTO asdois.Vinicola VALUES(
5, "QuintaVinicola", "Uma vinícola muito uau", "+55 96 12377777",
"5vnic@gmail.com", "5"
);

INSERT INTO asdois.Vinho VALUES(
1, "SulVinho", "Vinho Branco", "1987", "Um vinho muito gostoso", 1
);

INSERT INTO asdois.Vinho VALUES(
2, "SudeVinho", "Vinho Tinto", "1973", "Um vinho muito bom", 2
);

INSERT INTO asdois.Vinho VALUES(
3, "CentroVinho", "Vinho de Mesa", "1996", "Um vinho muito saboroso", 3
);

INSERT INTO asdois.Vinho VALUES(
4, "NordeVinho", "Vinho Espumante", "1951", "Um vinho muito cheiroso", 4
);

INSERT INTO asdois.Vinho VALUES(
5, "NorteVinho", "Vinho Rosé", "2002", "Um ótimo vinho", 5
);

CREATE USER 'Somellier'@'localhost';
GRANT SELECT ON asdois.Vinho to 'Somellier'@'localhost';
GRANT SELECT(codVinicola, nomeVinicola) ON asdois.Vinicola TO 'Somellier'@'localhost';
ALTER USER 'Somellier'@'localhost' WITH MAX_QUERIES_PER_HOUR 40;

SELECT 
	asdois.Vinho.nomeVinho, 
	asdois.Vinho.anoVinho, 
	asdois.Vinicola.nomeVinicola,
	asdois.Regiao.nomeRegiao
FROM asdois.Vinho
INNER JOIN asdois.Vinicola ON asdois.Vinho.codVinicola = asdois.Vinicola.codVinicola
INNER JOIN asdois.Regiao ON asdois.Vinicola.codRegiao = asdois.Regiao.codRegiao