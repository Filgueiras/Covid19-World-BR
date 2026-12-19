/* cap input rows for the captured run */
options obs=100;

/* init_covid_conf.sas points this libname at C:\Dados\Covid\DB_COVID; here it is the run's working folder */
libname covid19 ".";

/* region groups, as created in reportConfirmed-covid19.sas */
proc sql;
	create table covid19.subAreaGroup
	(
		group_name char(10),
		group_description char(40),
		country_region char(40),
		province_state char(40),
		flg_active char(1)
	);
	insert into covid19.subAreaGroup(group_name, group_description, country_region, province_state, flg_active)
	values('BRLSE','Brasil Sudeste','Brazil','Sao Paulo','Y')
	values('BRLSE','Brasil Sudeste','Brazil','Rio de Janeiro','Y')
	values('BRLNE','Brasil Nordeste','Brazil','Pernambuco','Y')
	values('BRLNE','Brasil Nordeste','Brazil','Ceara','Y');
quit;

/* small stand-in for covid19.covid_world_death (see deathData-UnifyingWorld_BR.sas);
   column order as that script creates it: country, province, lat, long, confirmed, snapshot */
data covid19.covid_world_death;
	length Country_Region $ 40 Province_State $ 40 Lat $ 15 Long $ 15 Confirmed 8 Snapshot 8;
	format Snapshot ddmmyy10.;
	Lat = '0'; Long = '0';
	do Snapshot = '10MAR2020'd to '14MAR2020'd;
		d = Snapshot - '09MAR2020'd;
		Province_State = '';
		Country_Region = 'Brazil';   Confirmed = d - 1;             output;
		Country_Region = 'Italy';    Confirmed = 631 + 150*d*d/4;   output;
		Country_Region = 'Austria';  Confirmed = floor(d*d/3);      output;
		Country_Region = 'Canada';   Province_State = 'Alberta';    Confirmed = floor(d/2); output;
		Country_Region = 'Canada';   Province_State = 'Ontario';    Confirmed = floor(d/3); output;
		Country_Region = 'Brazil';
		Province_State = 'Sao Paulo';       Confirmed = d - 1;      output;
		Province_State = 'Rio de Janeiro';  Confirmed = floor(d/3); output;
		Province_State = 'Pernambuco';      Confirmed = floor(d/4); output;
		Province_State = 'Ceara';           Confirmed = floor(d/5); output;
	end;
	drop d;
run;
