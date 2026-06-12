/* Adapted from 10create_metadata.sas (agalecki-work/SASutils).
   Exercises the repo's lib_vtable / lib_vcolumn metadata macros
   (defined in macros/create_lib_vdata.sas, inlined in autoexec.sas).

   The original reads a ./testdata library built by 01create_testdata.sas;
   here we build the same `classx` and `classx_long` datasets directly in
   WORK and harvest metadata from the WORK library so the bundle runs
   standalone. The macro logic and the metadata views it reads are
   unchanged. */

data classx (label = "Created from `sashelp.class`");
 format ssid;
 set sashelp.class;
 ssid = _n_;
 label ssid = "Subject id";
 weight_kg = weight*0.454;
run;

data classx_long (label = "Data with multiple rows/events per subject");
  set classx (keep = ssid age);
  length event_no 3;
  length event_name $20;
  do event_no=1 to 2;
    select(event_no);
      when (1) event_name = "Current age";
      when (2) event_name = "Next year age";
    end;
    age_long = age + event_no -1;
    label age_long = "Age at a given event";
    output;
  end;
  drop age;
run;

/* Harvest metadata for everything in the WORK library */
%lib_vtable(libname = WORK);
%lib_vcolumn(libname = WORK);

Title "List of datasets";
proc print data = lib_vtable;
run;

Title "List of variables";
proc print data = lib_vcolumn;
run;
