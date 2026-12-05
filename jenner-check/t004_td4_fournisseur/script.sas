/*Exercice 1*/
/* 1. Utilisez PROC MEANS afin de construire une table SAS dans laquelle vous disposerez du
montant commandé auprès de chaque fournisseur */
proc means data= sasuser.fournisseur noprint SUM nonobs;
class fournisseur;
var achat ;
output out=Montant SUM=achat;
run;
/*Afficher la table*/
proc print data=Montant;
run;
/* 2. Ajoutez à cette table la part que présente chaque fournisseur dans les achats de cette entreprise*/

proc tabulate data=sasuser.fournisseur;
class fournisseur;
var achat ;
table ALL (achat)*(SUM MEAN PCTSUM),(fournisseur ALL)
;

run;

/**3. Le directeur de cette entreprise souhaite connaître le prix moyen des produits achetés
en 2013. Une simple moyenne sur la variable PRIX ne donnera pas un résultat correct
puisqu’il faudrait pondérer par les quantités;*/
proc means data= sasuser.fournisseur  MEAN nonobs;
var Prix/WEIGHT= quantite;
output out=Moyenne_Prix;
run;

/* 4. Construisez une table SAS dans laquelle vous présentez les achats effectués chaque mois
par cette entreprise*/
/*création de la variable mois*/
data Mois;
set sasuser.fournisseur;
month=month(date);
run;
/* Calculs du montant par Mois*/
proc means data= Mois  SUM nonobs;
class month;
var achat ;
output out=Mois_Achat;
run;

/* 5.Au moyen de PROC MEANS, construisez une table SAS vous indiquant le nombre de
commandes effectuées, le nombre d’unités commandées et le montant total des achats
effectués pour l’année 2013 et pour chaque référence. ;*/
proc means data= sasuser.fournisseur sum;
class reference;
var quantite achat/ weight=quantite;
output out=Stat ;
run;

* EXERCICE 2;
* 1.Utilisez PROC FREQ afin de construire un tableau croisé donnant, pour chaque fournisseur
et chaque mois, le nombre de commandes effectuées;
proc freq data = Mois;
tables  reference*month/nocol norow nopercent;
run;

/* 2. Á l’intérieur de ce tableau, vous indiquerez le nombre de commande effectuées, 
ainsi que les montants de ces commandes*/

proc tabulate data=Mois;
class month fournisseur;
var achat ;
table ALL ( month*achat)*(N sum), (fournisseur ALL)
;
run;

/*3. Á l’intérieur du tableau, exprimez les
montants moyens commandés, ainsi que la part de chaque fournisseur pour les achats du
mois.*/
proc tabulate data=Mois;
class month fournisseur;
var achat ;
table ALL ( month*achat)*(SUM COLPCTSUM),(fournisseur ALL)
;

run;

/*4.Estimez un modèle linéaire de régression de la quantité commande en fonction du prix
unitaire*/

proc Reg data=sasuser.fournisseur;
	title "Regression linéaire";
	model quantite = prix;
	run;


