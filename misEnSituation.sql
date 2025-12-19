-- Niveau Débutant
--1
use workshop;
select * from participants;
--2
select nom , prenom from participants where nationalite = 'marocaine';
--3
select count(*) from participants;
--4
select * from participants where date_naissance > '1995-12-29';
--5
select * from participants 
order by prenom DESC;

-------------------------------------------
-- Niveau Intermédiaire

--6
select nationalite , count(*) from participants
group by nationalite ;
--7
select nationalite from participants 
group by nationalite 
having count(*)> 2; 
--8
select avg(TIMESTAMPDIFF(year, 
            date_naissance, curdate())) as moyenAge from participants;

--9
-- le plus jeune
select * from participants
order by date_naissance
LIMIT 1;
-- le plus agé
select * from participants
order by date_naissance DESC
LIMIT 1;

--10
select * from participants
order by date_naissance
LIMIT 3;
--------------------------------------------
-- Niveau Avancé

--11
select p.nom,p.prenom, f.nom_formation from participants p
inner join participant_formation pf on p.id = pf.participant_id
inner join formations f on f.id = pf.formation_id;

--12
select f.nom_formation , count(p.nom) from formations f 
inner join participant_formation pf on f.id = pf.formation_id
inner join participants p on p.id = pf.participant_id
group by f.nom_formation;

--13
select f.nom_formation from formations f
inner join participant_formation pf on f.id=pf.formation_id
INNER join participants p on p.id= pf.participant_id

group by f.nom_formation
having count(*)>3;

--14
select distinct p.nationalite from participants p
inner join participant_formation pf on pf.participant_id =  p.id
inner join formations f on f.id = pf.formation_id
where f.nom_formation like 'Workshop Carte ID';

--15
select f.nom_formation , avg(TIMESTAMPDIFF(year, date_naissance , CURDATE())) as moyenAge from formations f
inner join participant_formation pf on f.id= pf.formation_id
inner join participants p on p.id= pf.participant_id
group by f.nom_formation
order by moyenAge DESC;