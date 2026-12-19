/* cap input rows for the captured run */
options obs=100;

/* init_covid_conf.sas points this libname at C:\Dados\Covid\DB_COVID; here it is the run's working folder */
libname covid19 ".";

/* small stand-ins for the death tables built by deathData-UnifyingWorld_BR.sas:
   Province_State, Country_Region, Lat, Long, Confirmed (cumulative deaths), Snapshot */
data covid19.covid_world_death;
	length Province_State $ 40 Country_Region $ 40 Lat $ 15 Long $ 15;
	format Snapshot ddmmyy10.;
	Lat = '0'; Long = '0';
	do Snapshot = '10MAR2020'd to '16MAR2020'd;
		d = Snapshot - '09MAR2020'd;
		Province_State = '';
		Country_Region = 'Brazil';   Confirmed = d - 1;             output;
		Country_Region = 'Italy';    Confirmed = 631 + 150*d*d/4;   output;
		Country_Region = 'Austria';  Confirmed = floor(d*d/3);      output;
		Country_Region = 'Germany';  Confirmed = 2 + 3*d*d;         output;
		Country_Region = 'Portugal'; Confirmed = floor(d/2);        output;
		Country_Region = 'Turkey';   Confirmed = 0;                 output;
		Country_Region = 'Brazil';
		Province_State = 'Sao Paulo';       Confirmed = d - 1;      output;
		Province_State = 'Rio de Janeiro';  Confirmed = floor(d/3); output;
		Province_State = 'Pernambuco';      Confirmed = floor(d/4); output;
		Province_State = 'Brasil sem SP';   Confirmed = floor(d/2); output;
	end;
	drop d;
run;

data covid19.covid_br_death;
	length Province_State $ 40 Country_Region $ 40 Lat $ 15 Long $ 15;
	format Snapshot ddmmyy10.;
	Country_Region = 'Brazil'; Lat = '0'; Long = '0';
	do Snapshot = '10MAR2020'd to '16MAR2020'd;
		d = Snapshot - '09MAR2020'd;
		Province_State = 'Sao Paulo';       Confirmed = d - 1;      output;
		Province_State = 'Rio de Janeiro';  Confirmed = floor(d/3); output;
		Province_State = 'Ceara';           Confirmed = floor(d/5); output;
		Province_State = 'Amazonas';        Confirmed = floor(d/6); output;
		Province_State = 'Pernambuco';      Confirmed = floor(d/4); output;
	end;
	drop d;
run;
