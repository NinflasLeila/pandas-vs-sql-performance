-- Créer la base de données
CREATE DATABASE bank_db;

-- Se connecter à la base
\c bank_db;

-- Créer la table
CREATE TABLE bank_marketing (
    age INT,
    job VARCHAR(50),
    marital VARCHAR(20),
    education VARCHAR(50),
    default_status VARCHAR(5),
    balance INT,
    housing VARCHAR(5),
    loan VARCHAR(5),
    contact VARCHAR(20),
    day INT,
    month VARCHAR(10),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome VARCHAR(20),
    deposit VARCHAR(5)
);

-- Copier le dataset vers la DB 
-- Copier le fichier dans /tmp ,puis dans PostgreSQL :

\copy bank_marketing FROM '/tmp/bank.csv' DELIMITER ',' CSV HEADER;