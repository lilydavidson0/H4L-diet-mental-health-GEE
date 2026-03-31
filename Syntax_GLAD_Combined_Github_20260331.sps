* Encoding: UTF-8.

*Author: Dr Lily Davidson
*Date: 31 March 2026
*Institution: University of Syndey
*Dataset: Health4Life
*Dataset name: T1-T5_h4l_master_merged140423_LD20241029
*Description: "Longitudinal Associations between Dietary Intake and Common Mental Disorders among Adolescents in Australia": Study looking at the longitudinal association between dietary factors (fruit, veg, sugar sweetened beverage (SSB)
*consumption and depression (phq) and anxiety (promisa) over time (baseline to 1,2,3- year follows ups) with the Health4Life Dataset (Matilda Centre, University of Sydney). 

*All models included fixed variables for timepoint (1 ‘baseline’ to 4 ‘3-year follow-up’), trial group (intervention, control), exposure by timepoint, and exposure by trial group. 
*We fitted three models for each of the dependent variables: 1) minimally unadjusted, 2) adjusted for sex at birth, age (dob_yrs), SES (fas_total) and physical activity (MVPA_Typical), and 3) subgroup stratified analysis by sex at birth.


*****PRELIMINARY ANALYSES AND RECODING VARIABLES *******

*Recode Diet Variables into Grams Per Day

*Fruit: Recode original Fruit variable into variable reflecting actual serves per day (0-7+ serves; 1 serve in the H4L survey was 150 grams in accordance with AUST guidelines below)
    * See Aust Gov: https://www.eatforhealth.gov.au/food-essentials/how-much-do-we-need-each-day/serve-sizes#:~:text=A%20standard%20serve%20is%20about%20150g%20(350kJ)%20or%3A,canned%20fruit%20(no%20added%20sugar)

RECODE T1_Fruit (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T1_Fruitr2.
VARIABLE LABELS  T1_Fruitr2 'T1_Fruit recoded as serves per day - 1 serve is 150 grams (GLAD taskforce)'.
Value Labels T1_Fruitr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T2_Fruit (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T2_Fruitr2.
VARIABLE LABELS  T2_Fruitr2 'T2_Fruit recoded as serves per day - 1 serve is 150 grams (GLAD taskforce)'.
Value Labels T2_Fruitr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T3_Fruit (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T3_Fruitr2.
VARIABLE LABELS  T3_Fruitr2 'T3_Fruit recoded as serves per day - 1 serve is 150 grams  (GLAD taskforce)'.
Value Labels T3_Fruitr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T4_Fruit (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T4_Fruitr2.
VARIABLE LABELS  T4_Fruitr2 'T4_Fruit recoded as serves per day - 1 serve is 150 grams (GLAD taskforce)'.
Value Labels T4_Fruitr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T5_Fruit (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T5_Fruitr2.
VARIABLE LABELS  T5_Fruitr2 'T5_Fruit recoded as serves per day - 1 serve is 150 grams (GLAD taskforce)'.
Value Labels T5_Fruitr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.


*Vegetables: Recode original Vegetables variable into variable reflecting actual serves per day (0-7+ serves;1 serve in the H4L survey was 75 grams in accordance with AUST guidelines below)
    * See Aust Gov: https://www.eatforhealth.gov.au/food-essentials/how-much-do-we-need-each-day/serve-sizes#:~:text=A%20standard%20serve%20is%20about%20150g%20(350kJ)%20or%3A,canned%20fruit%20(no%20added%20sugar)

RECODE T1_Vegetables (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T1_Vegetablesr2.
VARIABLE LABELS  T1_Vegetablesr2 'T1_Vegetables recoded as serves per day - 1 serve is 75 grams (GLAD taskforce)'.
Value Labels T1_Vegetablesr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T2_Vegetables (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T2_Vegetablesr2.
VARIABLE LABELS  T2_Vegetablesr2 'T2_Vegetables recoded as serves per day - 1 serve is 75 grams (GLAD taskforce)'.
Value Labels T2_Vegetablesr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T3_Vegetables (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T3_Vegetablesr2.
VARIABLE LABELS  T3_Vegetablesr2 'T3_Vegetables recoded as serves per day - 1 serve is 75 grams (GLAD taskforce)'.
Value Labels T3_Vegetablesr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T4_Vegetables (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T4_Vegetablesr2.
VARIABLE LABELS  T4_Vegetablesr2 'T4_Vegetables recoded as serves per day - 1 serve is 75 grams (GLAD taskforce)'.
Value Labels T4_Vegetablesr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.

RECODE T5_Vegetables (0=0) (1=0) (2=1) (3=2) (4=3) (5=4) (6=5) (7=6) (8=7) (9=SYSMIS) INTO T5_Vegetablesr2.
VARIABLE LABELS  T5_Vegetablesr2 'T5_Vegetables recoded as serves per day - 1 serve is 75 grams (GLAD taskforce)'.
Value Labels T5_Vegetablesr2 0 '0 serves' 1 '1 serve' 2 '2 serves' 3 '3 serves' 4 '4 serves'  5 '5 serves'  6 '6 serves'  7 '7+ serves'. 
EXECUTE.


*SSB (soft drink – real not diet): Recode original SSB (soft drink) variable into variable reflecting actual cups per day
   *Never/ Rarely drink = 0 cups/day 
   1 cup or less a WEEK	= 0.14 cups/day (1 cup/7 days in a week)
   2 to 4 cups a WEEK = 0.43 cups/day (3 cups/7 days in a week)
   5 to 6 cups a WEEK = 0.79 cups/day (5 cups/7 days in a week)	
   1 cup a DAY = 1 cup/day	
   1½ cups or more a DAY = 1.5 cups/day	
   2 or more cups a DAY = 2 cups/day


RECODE T1_SSB (0=0) (1=0.14) (2=0.43) (3=0.79) (4=1) (5=1.5) (6=2) INTO T1_SSBr.
VARIABLE LABELS  T1_SSBr 'T1_SSB recoded as cups per day - 1 cup = 250mL (GLAD taskforce)'.
EXECUTE.


RECODE T2_SSB (0=0) (1=0.14) (2=0.43) (3=0.79) (4=1) (5=1.5) (6=2) INTO T2_SSBr.
VARIABLE LABELS T2_SSBr 'T2_SSB recoded as serves per day - 1 cup = 250mL (GLAD taskforce)'.
EXECUTE.


RECODE T3_SSB (0=0) (1=0.14) (2=0.43) (3=0.79) (4=1) (5=1.5) (6=2) INTO T3_SSBr.
VARIABLE LABELS T3_SSBr 'T3_SSB recoded as serves per day - 1 cup = 250mL (GLAD taskforce)'.
EXECUTE.


RECODE T4_SSB (0=0) (1=0.14) (2=0.43) (3=0.79) (4=1) (5=1.5) (6=2) INTO T4_SSBr.
VARIABLE LABELS  T4_SSBr 'T4_SSB recoded as serves per day - 1 cup = 250mL (GLAD taskforce)'.
EXECUTE.

RECODE T5_SSB (0=0) (1=0.14) (2=0.43) (3=0.79) (4=1) (5=1.5) (6=2) INTO T5_SSBr.
VARIABLE LABELS  T5_SSBr 'T5_SSB recoded as serves per day - 1 cup = 250mL (GLAD taskforce)'.
EXECUTE.


*Recode PROMIS ANXIETY SEVERAL CODES INTO BINARY (0=NO/SLIGHT ANXIETY AND 1=MILD-SEVERE ANXIETY)


RECODE t1_promisa_sev (1=0) (2=0) (3=1) (4=1) (SYSMIS=SYSMIS) INTO t1_promisa_bin.
Value Labels t1_promisa_bin 0 'None to slight anxiety or mild anxiety' 1 'moderate or severe anxiety'.
EXECUTE.

RECODE t2_promisa_sev (1=0) (2=0) (3=1) (4=1) (SYSMIS=SYSMIS) INTO t2_promisa_bin.
Value Labels t2_promisa_bin 0 'None to slight anxiety or mild anxiety' 1 'moderate or severe anxiety'.
EXECUTE.

RECODE t3_promisa_sev (1=0) (2=0) (3=1) (4=1) (SYSMIS=SYSMIS) INTO t3_promisa_bin.
Value Labels t3_promisa_bin 0 'None to slight anxiety or mild anxiety' 1 'moderate or severe anxiety'.
EXECUTE.

RECODE t4_promisa_sev (1=0) (2=0) (3=1) (4=1) (SYSMIS=SYSMIS) INTO t4_promisa_bin.
Value Labels t4_promisa_bin 0 'None to slight anxiety or mild anxiety' 1 'moderate or severe anxiety'.
EXECUTE.

RECODE t5_promisa_sev (1=0) (2=0) (3=1) (4=1) (SYSMIS=SYSMIS) INTO t5_promisa_bin.
Value Labels t5_promisa_bin 0 'None to slight anxiety or mild anxiety' 1 'moderate or severe anxiety'.
EXECUTE.


*PREPARING COVARIATES 

* SEX: Recode Sex 'prefer not to say' to missing data
    
RECODE T1_SexBirth (0=0) (1=1) (2=SYSMIS) INTO T1_SexBirthr.
VARIABLE LABELS  T1_SexBirthr "Recoded so 'prefer not to say' = missing data (GLAD taskforce)".
Value Labels T1_SexBirthr 0 'Male' 1 'Female'.
EXECUTE.

*Age: use T1_dob_years

*SES: use family affluence scale total (FAS)
*create the FAMILY AFFLUENCE SCALE TOTAL SCORE FOR BL

COMPUTE T1_fas_total=T1_FAS1 + T1_FAS2 + T1_FAS3 + T1_FAS4 + T1_FAS5 + T1_FAS6.
VARIABLE LABELS T1_fas_total 'Total for all items on the family affluence scale'.
EXECUTE.


*****RESTRUCTURE THE DATA FROM WIDE TO LONG*******
    
* First, create a copy of the PHQ and PROMIS binary baseline variables, as you will need these to exclude the participants who had depression or anxiety at BL, before running models.

RECODE t1_phq8_bin (1=1) (SYSMIS=SYSMIS) (0=0) INTO t1_phq8_bin_keep.
Value Labels t1_phq8_bin_keep 1 'exclude from analyses' 0 'keep in analyses'.
VARIABLE LABELS  t1_phq8_bin_keep 'renaming to keep in long dataset'.
EXECUTE.

RECODE t1_promisa_bin (1=1) (SYSMIS=SYSMIS) (0=0) INTO t1_promisa_bin_keep.
Value Labels t1_promisa_bin_keep 1 'exclude from analyses' 0 'keep in analyses'.
VARIABLE LABELS  t1_promisa_bin_keep 'renaming to keep in long dataset'.
EXECUTE.


*Create the long dataset 

VARSTOCASES
  /ID=ContactID
/MAKE promisa_bin FROM t1_promisa_bin t3_promisa_bin t4_promisa_bin t5_promisa_bin 
/MAKE Vegetables_spd FROM T1_Vegetablesr2 T3_Vegetablesr2 T4_Vegetablesr2 T5_Vegetablesr2
 /MAKE Fruit_spd FROM T1_Fruitr2 T3_Fruitr2 T4_Fruitr2 T5_Fruitr2
/MAKE SSB_spd FROM T1_SSBr T3_SSBr T4_SSBr T5_SSBr
/MAKE phq8_bin FROM t1_phq8_bin t3_phq8_bin t4_phq8_bin t5_phq8_bin
/MAKE dob_yrs FROM t1_dob_yrs t3_dob_yrs t4_dob_yrs t5_dob_yrs
/MAKE MVPA_Typical FROM T1_MVPA_Typical T3_MVPA_Typical T4_MVPA_Typical T5_MVPA_Typical
 /INDEX=Time(4) 
/KEEP= T1_SexBirth t1_phq8_bin_keep t1_promisa_bin_keep T1_trialgrp T1_fas_total
/NULL=KEEP.

* INDEX = time tells SPSS to create a new variable named time to identify the occassion of measurement.
* LIST displays the strucutre of the file. Having generated this long data file, all specified variables are listed in the Output window to make sure that all reshaping went as planned.

variable labels 
/ promisa_bin 'PROMIS BINARY SCORE'
/ Vegetables_spd 'VEGETABLE IN SERVES PER DAY (75 GRAMS PER SERVE)'
/ Fruit_spd  'FRUIT IN SERVES PER DAY (150 GRAMS PER SERVE)'
/ SSB_spd  'SOFT DRINK IN SERVES PER DAY (250 ML PER CUP/SERVE; assume grams and mL same weight as per water)'
/ phq8_bin 'DEPRESSION BINARY >=10 IS DEPRESSED'
/ dob_yrs 'AGE IN YEARS'
/ MVPA_Typical 'Days in typical week engage in moderate to vigorous physical activity for a total of at least 60 mins per day - Physical activity can be accumulated over the entire day - eg in multiple different blocks of 10 minutes'
/ Time 'At which timepoint was the data collected?'.
execute.

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
****************************************************************************************************************
Check for Violation of Assumption Poisson Regression 
****************************************************************************************************************.

*1. Checking for No multi-collinearity 
*Note: looking for high VIF (eigenvalue) scores
*Small VIF values, VIF < 3, indicate low correlation among variables under ideal conditions. 
*The default VIF cutoff value is 5; only variables with a VIF less than 5 will be included in the model. However, note that many sources say that a VIF of less than 10 is acceptable.

*DEPRESSION (remove px with baseline depression, as per models for depression DV, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  

REGRESSION
/STATISTICS COEFF CI(95) COLLIN TOL
/DEPENDENT phq8_bin
/METHOD=ENTER Vegetables_spd Fruit_spd SSB_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time

*ANXIETY (remove px with baseline anxiety, as per models for anxiety DV and px who reported Sex at Birth as 'prefer not to say')

FILTER OFF.
USE ALL.
EXECUTE.

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

REGRESSION
/STATISTICS COEFF CI(95) COLLIN TOL
/DEPENDENT promisa_bin
/METHOD=ENTER Vegetables_spd Fruit_spd SSB_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time


*2. Checking for outliers or influential observations 

*DEPRESSION (remove px with baseline depression, as per models for depression DV and px who reported Sex at Birth as 'prefer not to say')    

USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  

LOGISTIC REGRESSION phq8_bin with Vegetables_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)

LOGISTIC REGRESSION phq8_bin with Fruit_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)

LOGISTIC REGRESSION phq8_bin with SSB_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)


*ANXIETY (remove px with baseline anxiety, as per models for anxiety DV and px who reported Sex at Birth as 'prefer not to say')

FILTER OFF.
USE ALL.
EXECUTE.

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  
LOGISTIC REGRESSION promisa_bin with Vegetables_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)

LOGISTIC REGRESSION promisa_bin with Fruit_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)

LOGISTIC REGRESSION promisa_bin with SSB_spd T1_SexBirth T1_fas_total  dob_yrs T1_trialgrp Time
/PRINT = ci(95)
/CASEWISE OUTLIER(3)


*3. Checking for Linearity in the logit 
*Code for assessing linearity in the logit by using the Box-Tidwell test

FILTER OFF.
USE ALL.
EXECUTE.

*create a variable that is the natural log of the exposure variables
    
compute Vegetables_spd_log = ln(Vegetables_spd).
execute.

compute Fruit_spd_log = ln(Fruit_spd).
execute.

compute SSB_spd_log = ln(SSB_spd).
execute.

*DEPRESSION (remove px with baseline depression, as per models for depression DV and px who reported Sex at Birth as 'prefer not to say')
    
USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

*run the check for linearity in the log for each of the exposures (IVs) for DV of depression.

logistic regression phq8_bin with Vegetables_spd*Vegetables_spd_log T1_SexBirth
/print = ci(95)

logistic regression phq8_bin with Fruit_spd*Fruit_spd_log T1_SexBirth
/print = ci(95)

logistic regression phq8_bin with SSB_spd*SSB_spd_log T1_SexBirth
/print = ci(95)

*SSB variable (natural log) - Check for linearity in the logit (using the SSB natural log variable) by plotting the predicted against the residuals:

LOGISTIC REGRESSION VARIABLES phq8_bin
  /METHOD=ENTER SSB_spd_log T1_SexBirth
  /SAVE PRED(PredictedValues) RESID(Residuals).

*plot the STANDARDISED residuals against the predicted values  

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT phq8_bin
  /METHOD=ENTER SSB_spd_log
  /SCATTERPLOT=(*ZRESID ,*ZPRED).


*ANXIETY (remove px with baseline anxiety, as per models for anxiety DV) + remove cases cases with Sex at Birth 'prefer not to say' (n=94)

FILTER OFF.
USE ALL.
EXECUTE.

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth~= 2).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  

*run the check for linearity in the log for each of the exposures (IVs) for DV of anxiety

logistic regression promisa_bin with Vegetables_spd*Vegetables_spd_log T1_SexBirth
/print = ci(95)

logistic regression promisa_bin with Fruit_spd*Fruit_spd_log T1_SexBirth
/print = ci(95)

logistic regression promisa_bin with SSB_spd*SSB_spd_log T1_SexBirth
/print = ci(95)


*SSB variable (natural log) - Check for linearity in the logit (using the SSB natural log variable) by plotting the predicted against the residuals:

LOGISTIC REGRESSION VARIABLES promisa_bin
  /METHOD=ENTER SSB_spd_log T1_SexBirth
  /SAVE PRED(PredictedValues) RESID(Residuals).


*plot the STANDARDISED residuals against the predicted values  
    
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT promisa_bin
  /METHOD=ENTER SSB_spd_log
  /SCATTERPLOT=(*ZRESID ,*ZPRED).


*4. CHECK FOR NON-ZERO VARIANCE        

SORT CASES  BY Time.
SPLIT FILE SEPARATE BY Time.

DESCRIPTIVES VARIABLES=T1_fas_total dob_yrs
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.


*********MISSING VALUES ANALYSIS*********
    *missing values on the key variables ‘vegetable, fruit, SSB, depression, anxiety, age, MVPA, SES’ at all timepoints in this study from the h4l full dataset (1,3,4,5), when including all px (N=6639).
   
* % of missing data (21.59% of all possible datapoints in study dataset). 

COMPUTE nmiss=NMISS(T1_Fruitr2,T3_Fruitr2,T4_Fruitr2,T5_Fruitr2,T1_Vegetablesr2,T3_Vegetablesr2,
    T4_Vegetablesr2,T5_Vegetablesr2,T1_SSBr,T3_SSBr,T4_SSBr,T5_SSBr,t1_promisa_bin,
    t3_promisa_bin,t4_promisa_bin,t5_promisa_bin,t1_phq8_bin,T3_phq8_bin,T4_phq8_bin,T5_phq8_bin,
    T1_fas_total,t1_dob_yrs,T3_dob_yrs,T4_dob_yrs,T5_dob_yrs, T1_MVPA_Typical, T3_MVPA_Typical, T4_MVPA_Typical, T5_MVPA_Typical).
EXECUTE.

*Lost to follow up on key study variables at FUs 1, 2 and 3 years
*At follow up timepoints (1-, 2-and 3-year follow-up), all core study variables had some missing data, due to loss to follow-up (~28% was the percentage of missing data across a on core study variables, across follow up timepoints 1-3). 

COMPUTE nmiss5=NMISS(T3_Fruitr2,T4_Fruitr2,T5_Fruitr2, T3_Vegetablesr2,
    T4_Vegetablesr2,T5_Vegetablesr2, T3_SSBr,T4_SSBr,T5_SSBr,
    t3_promisa_bin,t4_promisa_bin,t5_promisa_bin,T3_phq8_bin,T4_phq8_bin,T5_phq8_bin,
T3_dob_yrs,T4_dob_yrs,T5_dob_yrs, T3_MVPA_Typical, T4_MVPA_Typical, T5_MVPA_Typical).
EXECUTE.



***************POISSON REGRESSION MODELS (MAIN ANALYSES)***************
***********************************************************************************************

   
***************MINIMALLY ADJUSTED MODELS  *******************
***************************************************************************
*note: Adjusted for T1_trialgrp Time Time*exposure T1_trialgrp*exposure  (Model 1 in Table 3 in the Main Manuscript [revised manuscript version 1, March 31 2026]) 


*DEPRESSION (filter out px with baseline depression, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth <= 1).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*Vegetable Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time
/MODEL Vegetables_spd Time T1_trialgrp Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*Fruit Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time
/MODEL Fruit_spd Time T1_trialgrp Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN phq8_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time
/MODEL SSB_spd_log Time T1_trialgrp Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*ANXIETY
    
*REMOVING BASELINE PX WITH ANXIETY SCORE MILD-SEVERE ON PROMIS (i.e. select if t1_promisa_bin = 0 - i.e. no or slight anxiety at T1, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

    
*Vegetable Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time
/MODEL Vegetables_spd Time T1_trialgrp Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time
/MODEL Fruit_spd Time T1_trialgrp Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN promisa_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time
/MODEL SSB_spd_log Time T1_trialgrp Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


***************MAIN MODEL IN MANUSCRIPT: MAXIMALLY ADJUSTED MODELS  *******************
************************************************************************************************************
*note: Adjusted for sex, age, SES and MVPA typical [typical weekly moderate to vigorous physical activity] (Model 2 in Table 3 in the Main Manuscript [revised manuscript version 1, March 31 2026]) 

*DEPRESSION (filter out px with baseline depression, and px who reported Sex at Birth as 'prefer not to say')
    
USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*Vegetable Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN phq8_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*ANXIETY
    
*REMOVING BASELINE PX WITH ANXIETY SCORE MILD-SEVERE ON PROMIS (i.e. select if t1_promisa_bin = 0 - i.e. no or slight anxiety at T1, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

*Vegetable Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN promisa_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time T1_SexBirth dob_yrs T1_fas_total MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp  T1_SexBirth dob_yrs T1_fas_total MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

    
*************** MAXIMALLY ADJUSTED MODELS BY SUBGROUP: SEX*******************
***********************************************************
*note: same as adjusted models above by subgroup of SEX (adjusting for age, SES and MVPA Typical; sex as subgrouping variable not covariate)

* PRESENT MODELS IN MAIN PAPER (Model 3 in Table 3 in the Main Manuscript [revised manuscript version 1, March 31 2026]) 

*DEPRESSION (filter out px with baseline depression, and px who reported Sex at Birth as 'prefer not to say')
    
USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

    
*Vegetable Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.   
GENLIN phq8_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time dob_yrs T1_fas_total MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp dob_yrs T1_fas_total MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.   
GENLIN phq8_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time dob_yrs T1_fas_total MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp  dob_yrs T1_fas_total MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN phq8_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time  dob_yrs T1_fas_total MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp dob_yrs T1_fas_total MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*ANXIETY
    
*REMOVING BASELINE PX WITH ANXIETY SCORE MILD-SEVERE ON PROMIS (i.e. select if t1_promisa_bin = 0 - i.e. no or slight anxiety at T1) and BL sex 'prefer not to say'

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

 
*Vegetable Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.  
GENLIN promisa_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time  dob_yrs T1_fas_total MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp dob_yrs T1_fas_total MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time dob_yrs T1_fas_total MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp dob_yrs T1_fas_total MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN promisa_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time dob_yrs T1_fas_total MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp dob_yrs T1_fas_total MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST  MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).



***************ADJUSTED MODELS INCLUDING ONLY SEX AND PHYSICAL ACTIVITY (MVPA) AS COVARIATES (SUPPLEMENTARY TABLE S3) *******************
************************************************************************************************************
* PRESENT MODELS in Supplementary Table S3 (Model 2 in Table S3 [revised doc version 1, March 31 2026]) 


*DEPRESSION (filter out px with baseline depression, and px who reported Sex at Birth as 'prefer not to say')
    
USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth<=1).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*Vegetable Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time T1_SexBirth MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp T1_SexBirth MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 
    
GENLIN phq8_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time  T1_SexBirth MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp  T1_SexBirth MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN phq8_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time  T1_SexBirth MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp  T1_SexBirth MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*ANXIETY
    
*REMOVING BASELINE PX WITH ANXIETY SCORE MILD-SEVERE ON PROMIS-AP (i.e. select if t1_promisa_bin = 0 - i.e. no or slight anxiety at T1, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
    
*Vegetable Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time  T1_SexBirth MVPA_Typical
/MODEL Vegetables_spd Time T1_trialgrp  T1_SexBirth MVPA_Typical Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 
    
GENLIN promisa_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time T1_SexBirth MVPA_Typical
/MODEL Fruit_spd Time T1_trialgrp  T1_SexBirth MVPA_Typical Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

GENLIN promisa_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time T1_SexBirth MVPA_Typical
/MODEL SSB_spd_log Time T1_trialgrp  T1_SexBirth MVPA_Typical Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

********RE-RUN THE ABOVE MODELS BY SEX (SUBGROUP ANALYSES)*******
    * PRESENT MODELS IN Supplementary Table S3 (Model 3 in Table S3 [revised doc version 1, March 31 2026]) 
    
****SUBGROUP: SEX (no longer included as covariate) ***
    
*DEPRESSION (filter out px with baseline depression, and px who reported Sex at Birth as 'prefer not to say')
    
USE ALL.
COMPUTE filter_$=(t1_phq8_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_phq8_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

    
*Vegetable Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN phq8_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time MVPA_Typical
/MODEL Vegetables_spd Time MVPA_Typical T1_trialgrp Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN phq8_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time MVPA_Typical
/MODEL Fruit_spd Time MVPA_Typical T1_trialgrp Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN phq8_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time MVPA_Typical
/MODEL SSB_spd_log Time MVPA_Typical T1_trialgrp Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*ANXIETY

*REMOVING BASELINE PX WITH ANXIETY SCORE MILD-SEVERE ON PROMIS (i.e. select if t1_promisa_bin = 0 - i.e. no or slight anxiety at T1, and px who reported Sex at Birth as 'prefer not to say')

USE ALL.
COMPUTE filter_$=(t1_promisa_bin_keep = 0 &  T1_SexBirth<= 1).
VARIABLE LABELS filter_$ 't1_promisa_bin_keep = 0 &  T1_SexBirth<= 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

        
*Vegetable Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.   
GENLIN promisa_bin (REFERENCE=FIRST) WITH Vegetables_spd
T1_trialgrp Time MVPA_Typical
/MODEL Vegetables_spd Time MVPA_Typical T1_trialgrp Time*Vegetables_spd T1_trialgrp*Vegetables_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).


*Fruit Intake 

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.  
GENLIN promisa_bin (REFERENCE=FIRST) WITH Fruit_spd
T1_trialgrp Time MVPA_Typical
/MODEL Fruit_spd Time MVPA_Typical T1_trialgrp Time*Fruit_spd T1_trialgrp*Fruit_spd   INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

*SSB (soft drink only) intake

SORT CASES BY T1_SexBirth.
SPLIT FILE LAYERED BY T1_SexBirth.
GENLIN promisa_bin (REFERENCE=FIRST) WITH SSB_spd_log
T1_trialgrp Time MVPA_Typical
/MODEL SSB_spd_log Time MVPA_Typical T1_trialgrp Time*SSB_spd_log T1_trialgrp*SSB_spd_log  INTERCEPT=YES
DISTRIBUTION=POISSON LINK=LOG
/REPEATED SUBJECT=ContactID SORT=YES CORRTYPE=INDEPENDENT ADJUSTCORR=YES COVB=ROBUST
   MAXITERATIONS=100 PCONVERGE=1E-006(ABSOLUTE) UPDATECORR=1
 /CRITERIA METHOD=FISHER(1) SCALE=1 COVB=ROBUST MAXITERATIONS=100 MAXSTEPHALVING=5 
     PCONVERGE=1E-006(ABSOLUTE) SINGULAR=1E-012 ANALYSISTYPE=3(WALD) CILEVEL=95 CITYPE=WALD 
    LIKELIHOOD=FULL
      /MISSING CLASSMISSING=INCLUDE
/PRINT CPS DESCRIPTIVES MODELINFO FIT SUMMARY SOLUTION (EXPONENTIATED).

SPLIT FILE OFF.


********TABLES 1 AND 2: GET DESCRIPTIVES FOR TABLES IN MAIN TEXT********************
    
* Encoding: UTF-8.
*Table 1 

*Decriptive Stats - Full Sample N=6639
    
*OG Dataset (Baseline Frequencies)


FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin
  /ORDER=ANALYSIS.

FREQUENCIES VARIABLES=T1_Fruitr2 T1_Vegetablesr2 T1_SSBr
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL
    

DESCRIPTIVES VARIABLES=t1_promisatot t1_phq8tot
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

*MI Dataset (Baseline Descriptives)

*Split file by time to get BL data


SORT CASES  BY Time.
SPLIT FILE SEPARATE BY Time.


DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.




****Decriptive Stats - Analytic Sample N=6537

*OG Dataset (Baseline Frequencies)
    
*Exclude px not male or female
    
USE ALL.
COMPUTE filter_$=((T1_SexBirth=1) OR (T1_SexBirth=0)).
VARIABLE LABELS filter_$ '(T1_SexBirth=1) OR (T1_SexBirth=0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=t1_promisatot t1_phq8tot
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

*Frequencies for meeting guidelines 

FREQUENCIES VARIABLES=T1_Fruitr2 T1_Vegetablesr2 T1_SSBr
  /ORDER=ANALYSIS.


*MI Dataset (Baseline Descriptives)

*Exclude px not male or female
    

USE ALL.
COMPUTE filter_$=((T1_SexBirth = 1) OR (T1_SexBirth = 0)).
VARIABLE LABELS filter_$ '(T1_SexBirth = 1) OR (T1_SexBirth = 0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*Split file by time to get BL data


SORT CASES  BY Time.
SPLIT FILE SEPARATE BY Time.


DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.


FREQUENCIES VARIABLES=phq8_bin promisa_bin
  /STATISTICS=SKEWNESS SESKEW KURTOSIS SEKURT
  /ORDER=ANALYSIS.


*Split file by Time AND SEX to get BL data for males and females separately (keep sex filter on)
    
SORT CASES  BY Time T1_SexBirth.
SPLIT FILE SEPARATE BY Time T1_SexBirth.

DATASET ACTIVATE DataSet3.
DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

DATASET ACTIVATE DataSet7.
FREQUENCIES VARIABLES=phq8_bin promisa_bin
  /STATISTICS=SKEWNESS SESKEW KURTOSIS SEKURT
  /ORDER=ANALYSIS.


*Select px with sex 'Prefer not to Say' to get stats at each timepoint for this subgroup
    

USE ALL.
COMPUTE filter_$=((T1_SexBirth = 2)).
VARIABLE LABELS filter_$ '(T1_SexBirth = 2) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.


FREQUENCIES VARIABLES=phq8_bin promisa_bin
  /STATISTICS=SKEWNESS SESKEW KURTOSIS SEKURT
  /ORDER=ANALYSIS.

****Decriptive Stats - Anxiety Cases n=5120

*OG Dataset (Baseline Frequencies)
    
*Exclude px not male/female AND who had anxiety at baseline
    
USE ALL.
COMPUTE filter_$=((T1_SexBirth=1 OR T1_SexBirth=0) AND (t1_promisa_bin = 0)).
VARIABLE LABELS filter_$ '(T1_SexBirth=1 OR T1_SexBirth=0) AND (t1_promisa_bin = 0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.



FREQUENCIES VARIABLES=T1_SexBirth 
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=t1_promisatot t1_phq8tot
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

*Frequencies for meeting guidelines 

FREQUENCIES VARIABLES=T1_Fruitr2 T1_Vegetablesr2 T1_SSBr
  /ORDER=ANALYSIS.

*Frequencies - how many depression cases within the depression models sample?


FREQUENCIES VARIABLES=t1_promisa_bin_keep t1_phq8_bin_keep
  /ORDER=ANALYSIS.

*MI Dataset (Baseline Descriptives)


USE ALL.
COMPUTE filter_$=((T1_SexBirth <= 1 & t1_promisa_bin_keep = 0)).
VARIABLE LABELS filter_$ '(T1_SexBirth <= 1 & t1_promisa_bin_keep = 0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

*Split file by time to get BL data

SORT CASES  BY Time.
SPLIT FILE SEPARATE BY Time.


DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.


****Decriptive Stats - Depression Cases N=5097 

*OG Dataset (Baseline Frequencies)
    
*Exclude px not male/female AND who had depression at baseline
    

USE ALL.
COMPUTE filter_$=((T1_SexBirth=1 OR T1_SexBirth=0) AND (t1_phq8_bin = 0)).
VARIABLE LABELS filter_$ '(T1_SexBirth=1 OR T1_SexBirth=0) AND (t1_phq8_bin = 0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.



FREQUENCIES VARIABLES=T1_SexBirth 
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=t1_promisatot t1_phq8tot
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

*Frequencies - how many anxiety cases within the depression models sample


FREQUENCIES VARIABLES=t1_promisa_bin_keep t1_phq8_bin_keep
  /ORDER=ANALYSIS.

*Frequencies for meeting guidelines 

FREQUENCIES VARIABLES=T1_Fruitr2 T1_Vegetablesr2 T1_SSBr
  /ORDER=ANALYSIS.

*MI Dataset (Baseline Descriptives)


USE ALL.
COMPUTE filter_$=((T1_SexBirth <= 1 & t1_phq8_bin_keep = 0)).
VARIABLE LABELS filter_$ '(T1_SexBirth <= 1 & t1_phq8_bin_keep = 0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

*Split file by time to get BL data


SORT CASES  BY Time.
SPLIT FILE SEPARATE BY Time.


DESCRIPTIVES VARIABLES=dob_yrs T1_fas_total Fruit_spd Vegetables_spd SSB_spd SSB_spd_log
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.



*****SUPPLEMENTARY DESCRIPTIVE TABLES USING OG DATA****

****Decriptive Stats - Analytic Sample N=6537

*OG Dataset (Baseline Frequencies)
    
*Exclude px not male or female


USE ALL.
COMPUTE filter_$=((T1_SexBirth=1) OR (T1_SexBirth=0)).
VARIABLE LABELS filter_$ '(T1_SexBirth=1) OR (T1_SexBirth=0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin  t3_phq8_bin t3_promisa_bin  t4_phq8_bin t4_promisa_bin  t5_phq8_bin t5_promisa_bin
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=T1_Fruitr2 T3_Fruitr2 T4_Fruitr2 T5_Fruitr2 T1_Vegetablesr2 T3_Vegetablesr2 T4_Vegetablesr2 T5_Vegetablesr2 T1_SSBr T3_SSBr T4_SSBr T5_SSBr
 t1_dob_yrs T3_dob_yrs T4_dob_yrs T5_dob_yrs T1_fas_total t1_phq8tot t1_promisatot
 /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.



*Exclude px unless female


USE ALL.
COMPUTE filter_$=((T1_SexBirth=1)).
VARIABLE LABELS filter_$ '(T1_SexBirth=1) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin  t3_phq8_bin t3_promisa_bin  t4_phq8_bin t4_promisa_bin  t5_phq8_bin t5_promisa_bin
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=T1_Fruitr2 T3_Fruitr2 T4_Fruitr2 T5_Fruitr2 T1_Vegetablesr2 T3_Vegetablesr2 T4_Vegetablesr2 T5_Vegetablesr2 T1_SSBr T3_SSBr T4_SSBr T5_SSBr
 t1_dob_yrs T3_dob_yrs T4_dob_yrs T5_dob_yrs T1_fas_total
 /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.


*Exclude px unless male


USE ALL.
COMPUTE filter_$=((T1_SexBirth=0)).
VARIABLE LABELS filter_$ '(T1_SexBirth=0) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin  t3_phq8_bin t3_promisa_bin  t4_phq8_bin t4_promisa_bin  t5_phq8_bin t5_promisa_bin
  /ORDER=ANALYSIS.


*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=T1_Fruitr2 T3_Fruitr2 T4_Fruitr2 T5_Fruitr2 T1_Vegetablesr2 T3_Vegetablesr2 T4_Vegetablesr2 T5_Vegetablesr2 T1_SSBr T3_SSBr T4_SSBr T5_SSBr
 t1_dob_yrs T3_dob_yrs T4_dob_yrs T5_dob_yrs T1_fas_total
 /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

*Exclude px unless 'prefer not to say'


USE ALL.
COMPUTE filter_$=((T1_SexBirth=2)).
VARIABLE LABELS filter_$ '(T1_SexBirth=2) (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


FREQUENCIES VARIABLES=T1_SexBirth t1_phq8_bin t1_promisa_bin  t3_phq8_bin t3_promisa_bin  t4_phq8_bin t4_promisa_bin  t5_phq8_bin t5_promisa_bin
  /ORDER=ANALYSIS.

*Descriptives for Dep and Anx Continuous Scores at BL


DESCRIPTIVES VARIABLES=T1_Fruitr2 T3_Fruitr2 T4_Fruitr2 T5_Fruitr2 T1_Vegetablesr2 T3_Vegetablesr2 T4_Vegetablesr2 T5_Vegetablesr2 T1_SSBr T3_SSBr T4_SSBr T5_SSBr
 t1_dob_yrs T3_dob_yrs T4_dob_yrs T5_dob_yrs T1_fas_total t1_phq8tot t1_promisatot
 /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

 
********COMPUTE RELIABILITY STATS FOR MEASURES IN THE STUDY**************

*select analytic sample (not sex=2)

USE ALL.
COMPUTE filter_$=(T1_SexBirth ~= 2).
VARIABLE LABELS filter_$ 'T1_SexBirth ~= 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*RELIABILITY ANALYSIS FOR PROMSEA


RELIABILITY
  /VARIABLES=T1_PROMISEA1 T1_PROMISEA2 T1_PROMISEA3 T1_PROMISEA4 T1_PROMISEA5 T1_PROMISEA6 
    T1_PROMISEA7 T1_PROMISEA8 T1_PROMISEA9 T1_PROMISEA10 T1_PROMISEA11 T1_PROMISEA12 T1_PROMISEA13
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T3_PROMISEA1 T3_PROMISEA2 T3_PROMISEA3 T3_PROMISEA4 T3_PROMISEA5 T3_PROMISEA6 
    T3_PROMISEA7 T3_PROMISEA8 T3_PROMISEA9 T3_PROMISEA10 T3_PROMISEA11 T3_PROMISEA12 T3_PROMISEA13
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T4_PROMISEA1 T4_PROMISEA2 T4_PROMISEA3 T4_PROMISEA4 T4_PROMISEA5 T4_PROMISEA6 
    T4_PROMISEA7 T4_PROMISEA8 T4_PROMISEA9 T4_PROMISEA10 T4_PROMISEA11 T4_PROMISEA12 T4_PROMISEA13
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T5_PROMISEA1 T5_PROMISEA2 T5_PROMISEA3 T5_PROMISEA4 T5_PROMISEA5 T5_PROMISEA6 
    T5_PROMISEA7 T5_PROMISEA8 T5_PROMISEA9 T5_PROMISEA10 T5_PROMISEA11 T5_PROMISEA12 T5_PROMISEA13
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*RELIABILITY ANALYSIS FOR PHQ8A
    


RELIABILITY
  /VARIABLES=T1_PHQ1 T1_PHQ2 T1_PHQ3 T1_PHQ4 T1_PHQ5 T1_PHQ6 
    T1_PHQ7 T1_PHQ8 
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T3_PHQ1 T3_PHQ2 T3_PHQ3 T3_PHQ4 T3_PHQ5 T3_PHQ6 
    T3_PHQ7 T3_PHQ8 
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T4_PHQ1 T4_PHQ2 T4_PHQ3 T4_PHQ4 T4_PHQ5 T4_PHQ6 
    T4_PHQ7 T4_PHQ8 
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


RELIABILITY
  /VARIABLES=T5_PHQ1 T5_PHQ2 T5_PHQ3 T5_PHQ4 T5_PHQ5 T5_PHQ6 
    T5_PHQ7 T5_PHQ8 
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


