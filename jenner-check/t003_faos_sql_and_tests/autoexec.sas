/* cap input rows for the captured run */
options obs=100;

/* small deterministic sample of the FAOS and BASELINE tables the script reads */
libname mylib "./";
data mylib.baseline;
  do Patient_ID = 1 to 20;
    Triage_DT = '01JAN2019'd + Patient_ID * 3;
    output;
  end;
  format Triage_DT date9.;
run;
data mylib.faos;
  do Patient_ID = 1 to 20;
    length TreatmentGroup $7;
    if mod(Patient_ID, 2) = 0 then TreatmentGroup = 'Physio';
    else TreatmentGroup = 'Control';
    base = 40 + mod(Patient_ID * 7, 23);
    do Month = 0, 6;
      Assessment_DT = '01JAN2019'd + Patient_ID * 3 + Month * 30 + 2;
      FAOS = base + Month / 6 * (4 + mod(Patient_ID * 5, 9)) * (1 + (TreatmentGroup = 'Physio') * 0.8);
      if Patient_ID = 7 and Month = 6 then FAOS = .;
      if Patient_ID = 12 and Month = 0 then Assessment_DT = '01JAN2019'd;
      if Patient_ID = 15 and Month = 6 then Assessment_DT = '01JAN2019'd + Patient_ID * 3 + 1;
      output;
    end;
  end;
  drop base;
  format Assessment_DT date9.;
run;
