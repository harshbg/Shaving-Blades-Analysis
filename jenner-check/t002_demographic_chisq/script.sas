/* Sample rows standing in for a4 (demographics joined to purchases) */
data a4;
  input brand age_group_male age_group_female education_level_male education_level_female occupation_code_male occupation_code_female;
  datalines;
3 5 3 4 3 3 1
1 1 2 4 2 3 2
2 5 5 1 4 6 3
3 1 6 1 4 6 2
2 2 4 3 1 6 4
2 4 6 1 2 2 2
1 2 5 4 2 5 5
2 6 3 2 5 5 2
1 1 6 1 5 6 2
2 2 2 1 3 2 3
3 2 5 3 3 5 4
1 1 6 3 4 6 5
3 4 5 2 5 2 5
3 1 4 2 5 1 2
1 2 4 5 1 5 1
2 6 5 5 5 4 1
3 1 2 2 3 1 1
3 4 5 1 1 4 3
3 5 5 5 2 6 3
2 5 5 4 5 2 6
3 3 5 2 4 2 4
1 4 4 3 1 6 2
2 1 2 3 1 2 6
3 6 3 2 3 2 4
1 6 1 4 4 2 6
1 2 6 4 5 4 3
2 2 3 3 1 6 3
1 3 5 4 4 6 1
2 3 5 5 3 5 1
1 2 1 1 3 3 1
1 3 2 4 3 4 2
3 5 5 4 3 1 3
1 6 2 4 1 3 1
3 1 3 1 5 2 1
2 1 4 1 3 5 4
2 5 2 1 5 6 2
1 2 3 1 2 2 3
3 3 5 2 3 4 5
3 2 3 3 1 3 1
1 1 6 5 5 2 5
2 2 4 1 4 6 4
3 4 5 3 2 2 3
1 6 6 2 4 3 1
1 1 1 3 4 2 1
1 6 4 5 3 5 2
3 3 1 4 2 2 3
2 1 3 3 3 5 3
1 1 3 2 3 2 1
2 4 1 4 3 5 6
1 2 5 1 1 3 1
1 4 5 1 4 1 3
2 6 2 1 5 5 2
3 6 5 4 3 6 4
1 3 6 5 2 1 6
3 6 4 5 2 5 5
3 1 6 5 2 1 1
1 2 6 3 1 4 4
3 1 6 1 5 6 2
2 3 1 4 1 6 5
3 1 6 5 1 6 6
2 3 1 3 2 6 2
1 6 6 4 4 4 1
2 6 3 1 5 6 6
1 1 5 2 3 3 6
3 6 3 5 5 2 1
2 1 4 3 1 6 2
3 4 3 5 3 4 4
2 1 5 2 3 1 4
1 3 4 1 5 4 3
2 2 2 1 5 1 2
3 5 3 3 2 5 6
3 3 1 3 2 4 4
2 1 2 1 4 6 4
2 3 6 2 4 3 4
2 1 3 1 3 3 4
1 2 6 1 3 3 3
1 4 4 5 1 3 4
2 1 3 1 1 6 3
3 2 2 3 4 5 3
1 3 4 1 4 5 5
;
run;

data a4;
set a4;
length brand_name $10.;
if brand = 3 then brand_name = 'Schick';
if brand = 2 then brand_name = 'Gillette';
if brand = 1 then brand_name = 'BIC';
run;

data chi1;
set a4;
run;

proc freq data=chi1;
tables brand_name*age_group_male / chisq;
run;

proc freq data=chi1;
tables brand_name*age_group_female / chisq;
run;

data chi2;
set chi1;
if education_level_male = 1 then education_level_male = 2;
if education_level_female = 1 then education_level_female = 2;
run;

proc freq data=chi2;
tables brand_name*education_level_male / chisq;
run;

proc freq data=chi2;
tables brand_name*education_level_female / chisq;
run;

proc freq data=chi2;
tables brand_name*occupation_code_male / chisq;
run;

proc freq data=chi2;
tables brand_name*occupation_code_female / chisq;
run;
