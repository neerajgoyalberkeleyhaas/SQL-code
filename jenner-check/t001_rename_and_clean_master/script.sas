/* Mock inputs standing in for the mainframe pull (pmdata.act_data_1976) */
libname pmdata '.';
libname Q4s '.';

data pmdata.act_data_1976;
  input id_rssd dt nm_short $ nm_lgl $ dt_open city $ state_cd zip_cd insur_pri_cd
        chtr_type_cd reg_hh_1_id reg_hh_1_pct id_fdic_cert rcfd2170;
  datalines;
1001 19761231 FIRSTNAT FIRSTNATIONAL 19500101 BOSTON 25 02101 1 200 5001 100 9001 1500.5
1001 19760630 FIRSTNAT FIRSTNATIONAL 19500101 BOSTON 25 02101 1 200 5001 100 9001 1400.0
1002 19761231 RIVERBK RIVERBANK 19600101 ALBANY 36 12201 0 200 5002 100 9002 800.0
1003 19761231 PLAINS PLAINSBANK 19700101 TULSA 40 74101 1 200 5003 100 9003 .
1004 19761231 ISLE ISLEBANK 19700101 SANJUAN 72 00901 1 200 5004 100 9004 300.0
1005 19761231 LAKE LAKEBANK 19800101 CHICAGO 17 60601 2 200 5005 100 9005 2200.0
;
run;

/*Just renaming some of the attribute variables to their RSSD number equivalents*/

data pmdata.Master_dataset;
rename id_rssd = rssd9001
nm_lgl = rssd9017 
dt_open = rssd9950 
city = rssd9130 
state_cd = rssd9210 
zip_cd = rssd9220 
insur_pri_cd = rssd9424 
reg_hh_1_id = rssd9348 
reg_hh_1_pct = rssd9349 
chtr_type_cd = rssd9048
nm_short = rssd9010
id_fdic_cert = rssd9050; 
set pmdata.act_data_1976;
run;

data Q4s.Master_data_Q4; 
set pmdata.Master_dataset;
Year_end=substrn(dt,5,4);
if year_end = 1231;
if rssd9424 ^=0; /*Dropping observations if No Insurer is found */
if rssd9210 > 0 and rssd9210 <57;  /*Dropping observations that are not in 1 of the 50 states*/
if rcfd2170 in (0,.) then delete; *and Need to figure out what else Pablo wanted to condition on*/;
run;

data Q4s.Master_data; 
set pmdata.Master_dataset;
Year_end=substrn(dt,5,4);
if rssd9424 ^=0; /*Dropping observations if No Insurer is found */
if rssd9210 > 0 and rssd9210 <57;  /*Dropping observations that are not in 1 of the 50 states*/
if rcfd2170 in (0,.) then delete; *and Need to figure out what else Pablo wanted to condition on*/;
run;

proc print data=Q4s.Master_data_Q4; run;
proc print data=Q4s.Master_data; run;
