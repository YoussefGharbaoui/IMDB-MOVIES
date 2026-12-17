/*
							============================================
											SQL PRACTICE
										IMDb MOVIES PROJECT
							============================================

OBJECTIF DU PROJET :
Analyser un dataset IMDb contenant plus de 100 000 films
afin d'extraire des informations utiles pour une plateforme
de streaming fictive souhaitant sélectionner les 100 meilleurs
films à acquérir avec un budget limité.

--------------------------------------------------------
1. DATASET
--------------------------------------------------------

- Dataset IMDb contenant plus de 100 000 enregistrements.
- Environ 90 colonnes.
- Informations sur les films :
    * Titres et années de sortie.
    * Notes IMDb et nombre de votes.
    * Budget et revenus mondiaux.
    * Genres, réalisateurs et acteurs.
    * Pays d'origine et langues.
    * Informations supplémentaires sur les films.
    
Réalisation de plusieurs analyses :

- Calcul du nombre total de films.
- Identification des films les mieux notés.
- Analyse de la popularité selon le nombre de votes.
- Identification des films ayant généré les revenus
  mondiaux les plus élevés.
- Analyse du nombre de films par année de sortie.
- Répartition des films selon leurs catégories de notes.
- Analyse des budgets et des revenus mondiaux.
- Comparaison des notes et des votes avec leurs moyennes.
- Identification des films ayant des performances
  financières supérieures à la moyenne.
  
4. FINAL BUSINESS QUERY
--------------------------------------------------------

Construction d'une requête SQL permettant d'identifier
les 100 meilleurs films selon plusieurs critères :

- Note IMDb supérieure à la moyenne.
- Nombre de votes supérieur à la moyenne.
- Budget et revenus exprimés en USD.
- Revenus mondiaux supérieurs à la moyenne des revenus USD.
- Revenus mondiaux supérieurs au budget.
- Classement par note IMDb et nombre de votes.
--------------------------------------------------------
*/

create database if not exists imdb_movies;
USE imdb_movies;

# Objectif : Combien de films différents contient notre dataset
select count(distinct imdb_id) from all_data ;

# Objectif : Identifier les 10 films les mieux notés sur imdb .
select title , imdb_rating , imdb_votes from all_data order by imdb_rating desc limit 10 ;

-- Objectif : Identifier les 10 films les plus populaires sur IMDb.
select title , imdb_rating , imdb_votes from all_data where imdb_votes is not null 
order by imdb_votes desc limit 10;

-- Objectif : Identifier les films ayant généré plus de 100 millions.
select title , release_year , budget_amount , gross_worldwide_amount , gross_worldwide_currency 
from all_data where gross_worldwide_amount is not null and gross_worldwide_amount >  100000000 order by gross_worldwide_amount 
desc limit 10;

-- Objectif : Identifier les 10 années ayant enregistré le plus grand nombre de films.
select release_year , count(*) as total_movies from all_data 
where release_year is not null group by release_year 
order by total_movies desc 
limit 10;

-- Objectif : Analyser la répartition des films selon leur note IMDb.
select 
	case
		when imdb_rating < 4 then 'Faible'
        when imdb_rating < 6 then 'Moyenne'
        when imdb_rating < 8 then 'Bien'
        else 'Excellent'
	end as rating_category , count(*) as total_movies
    from all_data
    where imdb_rating is not null
    group by rating_category;

-- Objectif : Analyser la répartition des titres selon leur type.
select genres , count(*) as total_movies from all_data where title_type is not null 
group by genres order by total_movies desc;

-- Objectif : Identifier les films dont les revenus mondiaux
select title , budget_amount, budget_currency , gross_worldwide_amount , gross_worldwide_currency , gross_minus_budget
from all_data 
where
gross_worldwide_currency = budget_currency
and
gross_worldwide_amount > budget_amount;

-- Objectif : Identifier les catégories de genres présentes dans au moins 1 000 films.
select  genres , count(*) as total_movies from all_data
where title is not null
group by genres having count(*) >= 1000
order by total_movies desc limit 10;

-- Objectif : Identifier les années ayant plus de 500 films avec une note IMDb supérieure ou égale à 7.
select search_year , count(*) as total_movies from all_data
where search_year is not null
and imdb_rating > 5
group by search_year having count(*) > 500
order by total_movies desc limit 10;

-- Objectif : Identifier les films ayant une note IMDb supérieure
select title , imdb_rating from all_data 
where imdb_rating > (select avg(imdb_rating) from all_data)
order by imdb_rating desc;


-- Objectif : Identifier les films ayant un nombre de votes supérieur au nombre moyen de votes de tous les films.
select title , imdb_votes from all_data
where imdb_votes is not null
and imdb_votes > (select avg(imdb_votes) from all_data where imdb_votes is not null)
order by imdb_votes desc;

-- Objectif : Identifier les films ayant une note IMDb supérieure à la note IMDb maximale des films sortis en 2020.

select title , imdb_rating from all_data 
where title is not null
and 
imdb_rating > (select max(imdb_rating) from all_data where release_year = 2020)
order by imdb_rating desc limit 20;



-- Objectif : Identifier les films ayant un budget supérieur au budget moyen de tous les films.
select title , gross_worldwide_amount from all_data 
where gross_worldwide_amount is not null
and gross_worldwide_currency = 'usd'
and gross_worldwide_amount > (select avg(gross_worldwide_amount) 
from all_data where gross_worldwide_currency = 'usd' )
order by gross_worldwide_amount desc limit 10;

-- Objectif : Réaliser une analyse SQL complète afin d'identifier
-- les meilleurs films selon leur popularité, leur note IMDb
-- et leurs performances financières.

select title , release_year , imdb_rating ,imdb_votes , budget_amount ,gross_worldwide_amount from all_data
where title is not null
and imdb_rating is not null
and imdb_votes is not null
and budget_amount is not null
and gross_worldwide_amount is not null
and imdb_rating > (select avg(imdb_rating) from all_data)
and imdb_votes > (select avg(imdb_votes) from all_data)
AND budget_currency = 'USD'
AND gross_worldwide_currency = 'USD'
and gross_worldwide_amount > (select avg(gross_worldwide_amount) from all_data 
where gross_worldwide_currency = 'USD')
and gross_worldwide_amount > budget_amount
order by imdb_rating desc limit 100;


select title,imdb_rating , release_year ,gross_worldwide_amount,budget_amount, gross_minus_budget
from all_data
where budget_amount = 0;


use imdb_movies;

select * from all_data
where imdb_votes is not null
and budget_amount is not null
and gross_worldwide_amount is not null
and imdb_votes is not null 
and budget_currency = 'USD'
order by release_year asc;