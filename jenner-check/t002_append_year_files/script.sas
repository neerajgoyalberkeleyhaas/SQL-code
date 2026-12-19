/* Mock yearly tables standing in for pmdata.Act_Data_<year> */
libname pmdata '.';

%macro mock(year);
data pmdata.Act_Data_&year;
  id_rssd=1001; dt=&year.1231; rcfd2170=1500; output;
  id_rssd=1002; dt=&year.1231; rcfd2170=800;  output;
run;
%mend;
%mock(1976)
%mock(1977)
%mock(1978)
%mock(1979)

%macro append(file);
proc append 
	base = pmdata.Act_Data_1976
	data = &file;
run;
%mend;
%append(pmdata.act_data_1977)
%append(pmdata.act_data_1978)
%append(pmdata.act_data_1979)

proc print data=pmdata.Act_Data_1976; run;
