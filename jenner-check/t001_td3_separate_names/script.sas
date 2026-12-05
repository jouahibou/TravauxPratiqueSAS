/*créer la table people*/
data People;
    input name $25.;
    datalines;
Andy_Lincoln_Bernard
Barry_Michael_Providence
Chad_Simpson_Smith
Derrick_Parson_Henry
Eric_Miller_Luc
Frank_Giovanni_Goodwill
;

run;

/*afficher la table people*/
proc print data=People;
run;
/*création de la table separate*/
data Separate;
    set People;
    Last=scan(name, 1, '_');
    First=scan(name, 2, '_');
    MI=scan(name, 3, '_');
run;
 
/*afficher la table separate*/
proc print data=Separate;
run;
