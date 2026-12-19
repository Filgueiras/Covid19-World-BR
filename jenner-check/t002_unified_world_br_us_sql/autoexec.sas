/* cap input rows for the captured run */
options obs=100;

/* init_covid_conf.sas points this libname at C:\Dados\Covid\DB_COVID; here it is the run's working folder */
libname covid19 ".";

/* small stand-ins for the work tables that dadosMundo / dadosBrasil / dadosUS leave behind */
data work.base_confirmed_data;
	length Province_State $ 40 Country_Region $ 40;
	format snapshot ddmmyy10.;
	input Province_State $ Country_Region $ Lat Long confirmed snapshot :mmddyy10.;
	infile datalines dlm='|' dsd;
	datalines;
|Brazil|-14.235|-51.9253|2|03/10/2020
|Brazil|-14.235|-51.9253|4|03/11/2020
|US|37.0902|-95.7129|1000|03/10/2020
|US|37.0902|-95.7129|1500|03/11/2020
|Italy|43.0|12.0|9172|03/10/2020
|Italy|43.0|12.0|10149|03/11/2020
|Czechia|49.8175|15.473|116|03/10/2020
|Czechia|49.8175|15.473|141|03/11/2020
|Korea, South|36.0|128.0|7513|03/10/2020
|Korea, South|36.0|128.0|7755|03/11/2020
|Kosovo|42.6026|20.903|2|03/10/2020
|Kosovo|42.6026|20.903|2|03/11/2020
|West Bank and Gaza|31.9522|35.2332|25|03/10/2020
|West Bank and Gaza|31.9522|35.2332|38|03/11/2020
|Diamond Princess|0|0|696|03/10/2020
|Diamond Princess|0|0|696|03/11/2020
Hubei|China|30.9756|112.2707|67760|03/10/2020
Hubei|China|30.9756|112.2707|67773|03/11/2020
Beijing|China|40.1824|116.4142|428|03/10/2020
Beijing|China|40.1824|116.4142|428|03/11/2020
Alberta|Canada|53.9333|-116.5765|23|03/10/2020
Alberta|Canada|53.9333|-116.5765|29|03/11/2020
Recovered|Canada|0|0|9|03/10/2020
Recovered|Canada|0|0|9|03/11/2020
;
run;

data covid19.covid_br_confirmed;
	length Province_State $ 40 Country_Region $ 40 Lat $ 15 Long $ 15;
	format snapshot ddmmyy10.;
	infile datalines dlm='|' dsd;
	input Province_State $ Country_Region $ Lat $ Long $ Confirmed snapshot :mmddyy10.;
	datalines;
Sao Paulo|Brazil|-23.5505|-46.6333|30|03/10/2020
Sao Paulo|Brazil|-23.5505|-46.6333|36|03/11/2020
Rio de Janeiro|Brazil|-22.9068|-43.1729|11|03/10/2020
Rio de Janeiro|Brazil|-22.9068|-43.1729|13|03/11/2020
Amazonas|Brazil|-3.4168|-65.8561|1|03/10/2020
Amazonas|Brazil|-3.4168|-65.8561|1|03/11/2020
;
run;

data work.original_dataus;
	length Province_State $ 40 Country_Region $ 40;
	format snapshot ddmmyy10.;
	infile datalines dlm='|' dsd;
	input Province_State $ Country_Region $ Lat Long confirmed snapshot :mmddyy10.;
	datalines;
Alabama|US|32.3182|-86.9023|12|03/10/2020
Alabama|US|32.3182|-86.9023|20|03/11/2020
Texas|US|31.9686|-99.9018|40|03/10/2020
Texas|US|31.9686|-99.9018|55|03/11/2020
Hawaii|US|19.8968|-155.5828|2|03/10/2020
Hawaii|US|21.3069|-157.8583|3|03/10/2020
Hawaii|US|19.8968|-155.5828|2|03/11/2020
Hawaii|US|21.3069|-157.8583|4|03/11/2020
New York|US|40.7128|-74.006|220|03/10/2020
New York|US|40.7891|-73.1350|40|03/10/2020
New York|US|40.7128|-74.006|310|03/11/2020
New York|US|40.7891|-73.1350|62|03/11/2020
Guam|US|13.4443|144.7937|3|03/10/2020
Guam|US|13.4443|144.7937|3|03/11/2020
Puerto Rico|US|18.2208|-66.5901|0|03/10/2020
Puerto Rico|US|18.2208|-66.5901|1|03/11/2020
;
run;

/* tables the script drops at the end */
data work.covid_us_confirmed; x = 1; run;
data work.death_datajh; x = 1; run;
data work.confirmed_br_unofficial; x = 1; run;
