CREATE DATABASE IF NOT EXISTS workshop;
USE workshop;

CREATE TABLE participants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    date_naissance DATE,
    nationalite VARCHAR(50),
    adresse VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE formations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom_formation VARCHAR(100),
    date_debut DATE,
    date_fin DATE
);

CREATE TABLE participant_formation (
    participant_id INT,
    formation_id INT,
    PRIMARY KEY (participant_id, formation_id),
    FOREIGN KEY (participant_id) REFERENCES participants(id),
    FOREIGN KEY (formation_id) REFERENCES formations(id)
);

 
INSERT INTO participants (nom, prenom, date_naissance, nationalite, adresse, email) VALUES
('El Idrissi', 'Ali', '1995-03-12', 'Marocaine', 'Rabat', 'ali@mail.com'),
('Benchekroun', 'Sara', '1997-07-05', 'Marocaine', 'Casablanca', 'sara@mail.com'),
('Smith', 'John', '1990-11-22', 'Américaine', 'New York', 'john@mail.com'),
('Dupont', 'Claire', '1992-01-18', 'Française', 'Paris', 'claire@mail.com'),
('Khalifa', 'Amir', '1989-06-09', 'Marocaine', 'Marrakech', 'amir@mail.com'),
('Tarek', 'Omar', '1996-12-15', 'Tunisienne', 'Tunis', 'omar@mail.com'),
('Nguyen', 'Linh', '1994-09-21', 'Vietnamienne', 'Hanoi', 'linh@mail.com'),
('Almeida', 'Lucas', '1993-02-10', 'Portugaise', 'Lisbonne', 'lucas@mail.com'),
('Chen', 'Mei', '1998-05-30', 'Chinoise', 'Beijing', 'mei@mail.com');

INSERT INTO formations (nom_formation, date_debut, date_fin) VALUES
('Workshop Carte ID', '2025-12-20', '2025-12-22'),
('JavaScript DOM', '2025-12-23', '2025-12-27');

INSERT INTO participant_formation VALUES
(1,1),
(2,1),
(5,1),
(6,1),
(9,1),
(3,2),
(4,2),
(7,2),
(8,2);