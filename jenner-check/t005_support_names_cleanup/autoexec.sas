/* cap input rows for the captured run */
options obs=100;

/* dadosSuporte.sas imports the IBGE csv and the world population workbook with PROC IMPORT; this script
   starts at the cleanup DATA steps that follow, so the autoexec supplies the imported tables: six rows
   copied from support_data/BR_IBGE/demographicData-20200403.csv and a few world-population rows, with the
   numbers left as text the way the xlsx import returns them */

data work.SUPPORT_BRAZIL_DATA;
	length uf $ 30 governador_2019 $ 60 gentilico $ 30 capital_2010 $ 30;
	infile datalines dlm='|' dsd;
	input uf $ gentilico $ governador_2019 $ capital_2010 $;
	datalines;
Acre|acriano|GLADSON DE LIMA CAMELI|Rio Branco
Amapa;|amapaense|ANTONIO WALDEZ G&Oacute;ES DA SILVA|Macap&aacute;
Ceara;|cearense|CAMILO SOBREIRA DE SANTANA|Fortaleza
Maranhao|maranhense|FL&Aacute;VIO DINO DE CASTRO E COSTA|S&atilde;o Lu&iacute;s
Rio de Janeiro|fluminense|WILSON JOS&Eacute; WITZEL|Rio de Janeiro
Sao Paulo|paulista|JO&Atilde;O AGRIPINO DA COSTA DORIA JUNIOR|S&atilde;o Paulo
;
run;

data work.SUPPORT_WORLD_DATA;
	length country_name $ 40 population_2020 $ 15 net_change $ 12 land_area $ 12;
	infile datalines dlm='|' dsd;
	input country_name $ population_2020 $ net_change $ land_area $;
	datalines;
Myanmar|54,409,800|211,000|653,290
Congo|5,518,087|146,000|341,500
DR Congo|89,561,403|2,770,836|2,267,050
Côte d'Ivoire|26,378,274|661,730|318,000
Taiwan|23,816,775|57,539|35,410
Brazil|212,559,417|1,509,890|8,358,140
;
run;
