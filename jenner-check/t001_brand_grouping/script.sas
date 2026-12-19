/* Sample rows standing in for the merged panel/product table (combined1) that the original builds from local files */
data combined1;
  length L5 $60;
  input L5 & dollars;
  datalines;
SCHICK  12.56
BIC LADY SHAVER  33.13
VALET  22.91
TREET  17.78
GILLETTE MACH3  27.94
GILLETTE VENUS  38.39
BIC LADY SHAVER  5.15
BIC LADY SHAVER  10.81
BIC PLUS  2.46
VALET  24.39
GILLETTE  12.71
BIC LADY SHAVER  17.92
GILLETTE MACH3  25.17
GILLETTE MACH3  38.22
TREET  34.65
SCHICK SILK EFFECTS  26.89
TREET  4.05
GEM  35.1
VALET  27.86
SCHICK  16.91
GILLETTE VENUS  16.98
GILLETTE SENSOR EXCEL WOMEN  26.1
BIC  9.24
BIC PLUS  18.74
BIC CLASSIC ORIGINAL  14.92
BIC  5.89
SCHICK SILK EFFECTS  7.75
BIC CLASSIC ORIGINAL  38.06
SCHICK SILK EFFECTS  2.97
VALET  9.9
GILLETTE VENUS  7.64
GILLETTE  38.31
SCHICK SILK EFFECTS  15.84
BIC CLASSIC ORIGINAL  6.38
GILLETTE SENSOR EXCEL WOMEN  39.74
GILLETTE SENSOR EXCEL WOMEN  20.26
GILLETTE  5.26
BIC CLASSIC ORIGINAL  30.49
TREET  12.06
VALET  28.3
SCHICK  2.88
SCHICK  15.75
TREET  22.64
BIC  30.81
GILLETTE  39.18
VALET  5.46
VALET  11.92
GILLETTE MACH3  36.51
GILLETTE MACH3  31.33
SCHICK  22.58
SCHICK  14.53
BIC PLUS  25.3
PAL  39.43
VALET  9.42
BIC PLUS  33.1
TREET  32.53
BIC PLUS  21.67
GILLETTE MACH3  29.78
BIC  32.02
GILLETTE SENSOR EXCEL WOMEN  11.85
;
run;

data a1;
set combined1;
if L5='BIC' then brand=1;
else if L5='BIC CLASSIC ORIGINAL' then brand=1;
else if L5='BIC CLASSIC SENSITIVE' then brand=1;
else if L5='BIC LADY SHAVER' then brand=1;
else if L5='BIC METAL' then brand=1;
else if L5='BIC PASTEL' then brand=1;
else if L5='BIC PLUS' then brand=1;
else if L5='BIC SOFTWIN' then brand=1;
else if L5='BIC TWIN SELECT SENSITIVE SKI' then brand=1;
else if L5='BIC TWIN SELECT SILKY TOUCH' then brand=1;
else if L5='BIC TWIN SELECT TOUGH BEARD' then brand=1;
else if L5='FLICKER' then brand=0;
else if L5='GEM' then brand=0;
else if L5='GILLETTE' then brand=2;
else if L5='GILLETTE AGILITY' then brand=2;
else if L5='GILLETTE ATRA' then brand=2;
else if L5='GILLETTE ATRA PLUS' then brand=2;
else if L5='GILLETTE CUSTOM PLUS' then brand=2;
else if L5='GILLETTE CUSTOM PLUS FOR WOME' then brand=2;
else if L5='GILLETTE DAISY PLUS' then brand=2;
else if L5='GILLETTE GOOD NEWS' then brand=2;
else if L5='GILLETTE GOOD NEWS PIVOT PLUS' then brand=2;
else if L5='GILLETTE GOOD NEWS PLUS' then brand=2;
else if L5='GILLETTE MACH3' then brand=2;
else if L5='GILLETTE SENSOR' then brand=2;
else if L5='GILLETTE SENSOR EXCEL' then brand=2;
else if L5='GILLETTE SENSOR EXCEL WOMEN' then brand=2;
else if L5='GILLETTE SENSOR FOR WOMEN' then brand=2;
else if L5='GILLETTE TRAC II' then brand=2;
else if L5='GILLETTE TRAC II PLUS' then brand=2;
else if L5='GILLETTE VENUS' then brand=2;
else if L5='PAL' then brand=0;
else if L5='SCHICK' then brand=3;
else if L5='SCHICK FX DIAMOND' then brand=3;
else if L5='SCHICK INJECTOR' then brand=3;
else if L5='SCHICK PERSONAL TOUCH' then brand=3;
else if L5='SCHICK PROTECTOR' then brand=3;
else if L5='SCHICK SILK EFFECTS' then brand=3;
else if L5='SCHICK SILK EFFECTS PLUS' then brand=3;
else if L5='SCHICK SLIM TWIN' then brand=3;
else if L5='SCHICK SUPER II' then brand=3;
else if L5='SCHICK TRACER' then brand=3;
else if L5='SCHICK TRACER FX' then brand=3;
else if L5='SCHICK TRACER FX SPORT' then brand=3;
else if L5='SCHICK XTREME III' then brand=3;
else if L5='TREET' then brand=0;
else brand = 0;
run;

proc freq data=a1;
table brand; run;

data a1;
set a1;
if brand = 0 then delete; run;

data a1;
set a1;
if L5='BIC' then gender= "unisex";
else if L5='BIC CLASSIC ORIGINAL' then gender="male";
else if L5='BIC CLASSIC SENSITIVE' then gender="male";
else if L5='BIC LADY SHAVER' then gender="female";
else if L5='BIC METAL' then gender="male";
else if L5='BIC PASTEL' then gender="female";
else if L5='BIC PLUS' then gender="male";
else if L5='BIC SOFTWIN' then gender="unisex";
else if L5='BIC TWIN SELECT SENSITIVE SKI' then gender="male";
else if L5='BIC TWIN SELECT SILKY TOUCH' then gender="female";
else if L5='BIC TWIN SELECT TOUGH BEARD' then gender="male";
else if L5='FLICKER' then gender="unisex";
else if L5='GEM' then gender="male";
else if L5='GILLETTE' then gender="unisex";
else if L5='GILLETTE AGILITY' then gender="female";
else if L5='GILLETTE ATRA' then gender="male";
else if L5='GILLETTE ATRA PLUS' then gender="male";
else if L5='GILLETTE CUSTOM PLUS' then gender="male";
else if L5='GILLETTE CUSTOM PLUS FOR WOME' then gender="female";
else if L5='GILLETTE DAISY PLUS' then gender="female";
else if L5='GILLETTE GOOD NEWS' then gender="male";
else if L5='GILLETTE GOOD NEWS PIVOT PLUS' then gender="male";
else if L5='GILLETTE GOOD NEWS PLUS' then gender="male";
else if L5='GILLETTE MACH3' then gender="male";
else if L5='GILLETTE SENSOR' then gender="male";
else if L5='GILLETTE SENSOR EXCEL' then gender="male";
else if L5='GILLETTE SENSOR EXCEL WOMEN' then gender="female";
else if L5='GILLETTE SENSOR FOR WOMEN' then gender="female";
else if L5='GILLETTE TRAC II' then gender="male";
else if L5='GILLETTE TRAC II PLUS' then gender="male";
else if L5='GILLETTE VENUS' then gender="female";
else if L5='PAL' then gender="male";
else if L5='SCHICK' then gender="unisex";
else if L5='SCHICK FX DIAMOND' then gender="unisex";
else if L5='SCHICK INJECTOR' then gender="male";
else if L5='SCHICK PERSONAL TOUCH' then gender="female";
else if L5='SCHICK PROTECTOR' then gender="male";
else if L5='SCHICK SILK EFFECTS' then gender="female";
else if L5='SCHICK SILK EFFECTS PLUS' then gender="female";
else if L5='SCHICK SLIM TWIN' then gender="unisex";
else if L5='SCHICK SUPER II' then gender="male";
else if L5='SCHICK TRACER' then gender="male";
else if L5='SCHICK TRACER FX' then gender="unisex";
else if L5='SCHICK TRACER FX SPORT' then gender="male";
else if L5='SCHICK XTREME III' then gender="unisex";
else if L5='TREET' then gender="male";
else if L5='VALET' then gender="male";
else gender=0;
drop L5;
run;

proc print data=a1 (obs=10);run;
