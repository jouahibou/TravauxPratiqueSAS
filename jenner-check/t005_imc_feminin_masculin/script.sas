data SAS.IMC;
SET SAS.base;
format date_entree date_naissance date_apr date9.;
date_entree = MDY(2,17,1997);
date_naissance=intnx('YEAR',date_entree,-an,'S');
date_apr = intnx('MONTH',date_naissance,-mois,'S');
CODE = cats('33-',put(date_apr,date9.));
DROP date_entree date_naissance date_apr;
run;
proc print data = SAS.IMC;
run;
* 3. A partir de cette table, créer la table feminin qui contient les données des individus 
dont la variable SEXE vaut F. De la même manière, créer la table masculin qui 
contient les données des individus dont la variable SEXE vaut G. La variable SEXE 
sera supprimée des tables feminin et masculin;
*table féminin;
data SAS.feminin;
set SAS.IMC;
where SEXE='F';
drop SEXE;
run;
proc print data = SAS.feminin;
run;

*table masculin;
data SAS.masculin;
set SAS.IMC;
where SEXE='G';
drop SEXE;
run;
proc print data = SAS.masculin;
run;

* 4 .Créer  la  table  zep  qui  contient  les  individus  en  zone  ZEP.;
data SAS.Zep;
set SAS.IMC;
where ZEP='O';
run;
proc print data = SAS.Zep;
run;

 * 5. Créer  la  table  selection1  qui  contient  les  individus  ayant  un  poids  strictement  supé- 
rieur  à  14  et  une  taille  strictement  inférieure  à  100; 

data SAS.selection1;
set SAS.IMC;
IF (poids < 14 AND taille < 100 ) ;
run;
proc print data = SAS.selection1;
run;

* 6. Fusionner   les   deux   tables   zep   et   selection1   en   fonction   du   numéro   d’identi?cation 
(ID) ; 
Proc sort data=SAS.zep; by ID ; run ;
Proc sort data=SAS.selection1; by ID ; run ;
Data SAS.fusion;
Merge SAS.zep SAS.selection1 ;
By ID ;
Run ;
proc print data = SAS.fusion;
run;

