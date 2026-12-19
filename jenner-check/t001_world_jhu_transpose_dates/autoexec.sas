/* cap input rows for the captured run */
options obs=100;

/* dadosMundo-covid19.sas imports three JHU time-series CSVs with PROC IMPORT; this script starts at
   the PROC TRANSPOSE that follows, so the autoexec supplies the imported tables (same layout, with
   VALIDVARNAME=V7 column names such as _3_1_20) for six locations and twelve dates, copied from
   the repo's data/Johns_Hopkins-US files */

data work.original_dataJH;
	length Province_State $ 40 Country_Region $ 40 Lat 8 Long 8;
	infile datalines dlm='|' dsd truncover;
	input Province_State $ Country_Region $ Lat Long _3_1_20 _3_2_20 _3_3_20 _3_4_20 _3_5_20 _3_6_20 _3_7_20 _3_8_20 _3_9_20 _3_10_20 _3_11_20 _3_12_20;
	datalines;
|Austria|47.5162|14.5501|14|18|21|29|41|55|79|104|131|182|246|302
|Brazil|-14.235|-51.9253|2|2|2|4|4|13|13|20|25|31|38|52
Hubei|China|30.9756|112.2707|66907|67103|67217|67332|67466|67592|67666|67707|67743|67760|67773|67781
|Germany|51.0|9.0|130|159|196|262|482|670|799|1040|1176|1457|1908|2078
|Italy|43.0|12.0|1694|2036|2502|3089|3858|4636|5883|7375|9172|10149|12462|12462
|Portugal|39.3999|-8.2245|0|2|2|5|8|13|20|30|30|41|59|59
;
run;

data work.death_dataJH;
	length Province_State $ 40 Country_Region $ 40 Lat 8 Long 8;
	infile datalines dlm='|' dsd truncover;
	input Province_State $ Country_Region $ Lat Long _3_1_20 _3_2_20 _3_3_20 _3_4_20 _3_5_20 _3_6_20 _3_7_20 _3_8_20 _3_9_20 _3_10_20 _3_11_20 _3_12_20;
	datalines;
|Austria|47.5162|14.5501|0|0|0|0|0|0|0|0|0|0|0|1
|Brazil|-14.235|-51.9253|0|0|0|0|0|0|0|0|0|0|0|0
Hubei|China|30.9756|112.2707|2761|2803|2835|2871|2902|2931|2959|2986|3008|3024|3046|3056
|Germany|51.0|9.0|0|0|0|0|0|0|0|0|2|2|3|3
|Italy|43.0|12.0|34|52|79|107|148|197|233|366|463|631|827|827
|Portugal|39.3999|-8.2245|0|0|0|0|0|0|0|0|0|0|0|0
;
run;

data work.recover_dataJH;
	length Province_State $ 40 Country_Region $ 40 Lat 8 Long 8;
	infile datalines dlm='|' dsd truncover;
	input Province_State $ Country_Region $ Lat Long _3_1_20 _3_2_20 _3_3_20 _3_4_20 _3_5_20 _3_6_20 _3_7_20 _3_8_20 _3_9_20 _3_10_20 _3_11_20 _3_12_20;
	datalines;
|Austria|47.5162|14.5501|0|0|0|0|0|0|0|0|2|4|4|4
|Brazil|-14.235|-51.9253|0|0|0|0|0|0|0|0|0|0|0|0
Hubei|China|30.9756|112.2707|31536|33934|36208|38557|40592|42033|43500|45235|46488|47743|49134|50318
|Germany|51.0|9.0|16|16|16|16|16|17|18|18|18|18|25|25
|Italy|43.0|12.0|83|149|160|276|414|523|589|622|724|724|1045|1045
|Portugal|39.3999|-8.2245|0|0|0|0|0|0|0|0|0|0|0|0
;
run;
