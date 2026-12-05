/* Creation de la table Adresses avec contant*/
data Adresses;
input contant $25.;
datalines;
Erica_25_Ruelle_110_Rennes
Fleur_27_Ruela_111_Caens
Jacob_78_Ruems_120_Lille
;

run;
/*Nom doit prendre le
nom votre contact, Numero, le numéro de la rue dans laquelle il habite, RUE, le nom de la rue, CP, le
code postale et Ville le nom de la ville.*/

data Adress;
set Adresses;
 Nom=scan(contant, 1, '_');
    Numero=scan(contant, 2, '_');
    RUE=scan(contant, 3, '_');
    CP=scan(contant, 4, '_');
    Ville=scan(contant, 5, '_');
    run;
