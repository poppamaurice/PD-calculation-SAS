/* Mock stand-in for Gift.xls (the PROC IMPORT source is a local Excel file that is not in the repo).
   100 deterministic rows with the same column names the script reads. */
data work.import;
	length DemCluster $2 StatusCat96NK $1 DemGender $1 DemHomeOwner $1;
	do i=1 to 100;
		u1=mod(i*37+11,101)/101;
		u2=mod(i*53+7,103)/103;
		u3=mod(i*29+5,107)/107;
		u4=mod(i*41+3,109)/109;
		u5=mod(i*17+19,113)/113;
		DemAge=18+floor(u1*65);
		if mod(i,9)=0 then DemAge=.;
		DemCluster=put(1+mod(i*7,53),z2.);
		DemGender=substr('FMU',1+mod(i,3),1);
		DemHomeOwner=substr('HU',1+mod(i,2),1);
		StatusCat96NK=substr('ASLNEF',1+mod(i*5,6),1);
		DemMedHomeValue=round(40000+u2*400000);
		DemMedIncome=round(20000+u3*80000);
		DemPctVeterans=round(u4*40);
		GiftCnt36=1+floor(u5*12);
		GiftCntAll=GiftCnt36+floor(u1*10);
		GiftCntCard36=floor(GiftCnt36*u2);
		GiftCntCardAll=GiftCntCard36+floor(u3*8);
		GiftAvg36=round(5+u3*45,0.01);
		GiftAvgAll=round(GiftAvg36*(0.7+u4*0.6),0.01);
		GiftAvgCard36=round(GiftAvg36*(0.5+u1),0.01);
		if mod(i,11)=0 then GiftAvgCard36=.;
		GiftAvgLast=round(GiftAvg36*(0.5+u2),0.01);
		GiftTimeFirst=12+floor(u4*120);
		GiftTimeLast=1+floor(u2*30);
		PromCnt12=floor(u3*12);
		PromCnt36=PromCnt12+floor(u4*20);
		PromCntAll=PromCnt36+floor(u5*30);
		PromCntCard12=floor(PromCnt12*u1);
		PromCntCard36=floor(PromCnt36*u2);
		PromCntCardAll=floor(PromCntAll*u3);
		StatusCatStarAll=(mod(i,4)=0);
		p=0.15+0.05*GiftCnt36-0.008*GiftTimeLast;
		TargetB=(u1*0.5+mod(i*61+23,127)/127*0.5 < p);
		if TargetB=1 then TargetD=round(5+u3*30,0.01); else TargetD=.;
		output;
	end;
	drop i u1-u5 p;
run;

libname shan '.';

data shan.gift;
	set work.import;
run; 
data shan.gift1;
set shan.gift;
	if DemAge=. then 
		do;
			DemAge=0;
			flagDemAge=1;
		end;
	else flagDemage=0;
	
	if GiftAvgCard36=. then 
		do;
		GiftAvgCard36=0;
		flagGiftAvgCard36=1;
		end;
	else flagGiftAvgCard36=0;
run;
data shan.gift1;
	set shan.gift1;
	ind_stcat96nk_E_or_S=0;
	ind_stcat96nk_A_L_N=0;
	if StatusCat96NK in ('E','S') then ind_stcat96nk_E_or_S=1;
	else if StatusCat96NK in ('A','L','N') then ind_stcat96nk_A_L_N=1;
run;
data shan.gift1;
set shan.gift1;
ind_demclus_1=0;
ind_demclus_2=0;
ind_demclus_3=0;
ind_demclus_4=0;
	If DemCluster  in  ( '32') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '10') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '47') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '44') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '52') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '06') then ind_demclus_1  = 1 ;
	If DemCluster  in  ( '30') then ind_demclus_1  = 1 ;
	else If DemCluster  in  ( '41') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '37') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '08') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '21') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '43') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '49') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '51') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '45') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '36') then ind_demclus_2  = 1 ;
	else If DemCluster  in  ( '25') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '15') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '17') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '09') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '05') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '12') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '31') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '19') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '33') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '48') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '50') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '27') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '26') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '14') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '39') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '34') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '16') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '02') then ind_demclus_3  = 1 ;
	else If DemCluster  in  ( '22') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '42') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '18') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '35') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '46') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '11') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '24') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '23') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '20') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '40') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '29') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '38') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '13') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '01') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '03') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '53') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '28') then ind_demclus_4  = 1 ;
	else If DemCluster  in  ( '07') then ind_demclus_4  = 1 ;
run;
data test val;
	set shan.gift1;
	if ranuni(1)<=0.7 then output test;
	else output val;
run;

/* log file*/
/*NOTE: There were 9686 observations read from the data set SHAN.GIFT1.
NOTE: The data set WORK.TEST has 6793 observations and 36 variables.
NOTE: The data set WORK.VAL has 2893 observations and 36 variables.*/

/* Knowing bi-variate strength of the independent variables in explaining the dependent variable*/
	proc logistic data = test ;
		model targetB = 
	DemAge
	DemMedHomeValue
	DemMedIncome
	DemPctVeterans
	GiftAvg36
	GiftAvgAll
	GiftAvgCard36
	GiftAvgLast
	GiftCnt36
	GiftCntAll
	GiftCntCard36
	GiftCntCardAll
	GiftTimeFirst
	GiftTimeLast
	PromCnt12
	PromCnt36
	PromCntAll
	PromCntCard12
	PromCntCard36
	PromCntCardAll
	StatusCatStarAll
	flagDemAge
	flagGiftAvgCard36
	ind_demclus_1
	ind_demclus_2
	ind_demclus_3
	ind_demclus_4
	ind_stcat96nk_A_L_N
	ind_stcat96nk_E_or_S/selection = stepwise maxstep=1 details;
	ods output EffectNotInModel = log_data ;
	run;

/* Multi collinearity treatment – step 01*/
/*Note – we also dropped some insignificant variables based on bi-variate strength*/


proc reg  data = test plots(maxpoints=none);
model targetB = 
DemAge
DemMedHomeValue
GiftAvg36
GiftAvgAll
GiftAvgLast
GiftCnt36
GiftCntAll
GiftCntCard36
GiftCntCardAll
GiftTimeFirst
GiftTimeLast
PromCnt12
PromCnt36
PromCntAll
PromCntCard12
PromCntCard36
PromCntCardAll
StatusCatStarAll
flagGiftAvgCard36
ind_demclus_1
ind_demclus_2
ind_demclus_4
ind_stcat96nk_A_L_N
ind_stcat96nk_E_or_S
/ vif collin; ODS OUTPUT CollinDiag = collin_data (drop = intercept) ParameterEstimates = para_data; run;

/* First cycle of VIF we removed promcntcardall*/
/* Close look at complete multi collinearity removal output*/


/*Final Model development*/
/*Final Model development*/
/*Final Model development*/

proc logistic data = test outmodel = model_1;
    model targetb(event  = '1') =
DemAge
DemMedHomeValue
GiftAvg36
GiftCnt36
GiftCntCardAll
GiftTimeLast
ind_demclus_1
ind_demclus_2
ind_demclus_4
ind_stcat96nk_E_or_S/
details;
ods output EffectNotInModel = log_data ;
run;


/***** final model variable selection using step wise regression ******/
/***** final model variable selection using step wise regression ******/
/***** final model variable selection using step wise regression ******/

proc logistic data = test outmodel = model_1;
    model targetb(event  = '1') =
DemAge
DemMedHomeValue
GiftAvg36
GiftCnt36
GiftCntCardAll
GiftTimeLast
ind_demclus_1
ind_demclus_2
ind_demclus_4
ind_stcat96nk_E_or_S/
selection = stepwise maxstep=8 details;
ods output EffectNotInModel = log_data ;
run;


/*****Developing final model variable coefficients on validation data set*****/
/*****Developing final model variable coefficients on validation data set*****/
/*****Developing final model variable coefficients on validation data set*****/
/*****Developing final model variable coefficients on validation data set*****/


proc logistic data = val ;
    model targetb(event  = '1') =
DemMedHomeValue
GiftAvg36
GiftCnt36
GiftCntCardAll
GiftTimeLast
ind_demclus_1
ind_demclus_2
ind_demclus_4
;
run;

/* Take a look at coefficient stability worksheet */
/* Take a look at coefficient stability worksheet */
/* Take a look at coefficient stability worksheet */
/* Take a look at coefficient stability worksheet */


/*//****Knowing model strength****//*/
/*//****Knowing model strength****//*/
/*//****Knowing model strength****//*/
/*//****Knowing model strength****//*/
/*Keeping model coefficients in a data set*/


proc logistic data = test outmodel = model_1;
    model targetb(event  = '1') =
DemMedHomeValue
GiftAvg36
GiftCnt36
GiftCntCardAll
GiftTimeLast
ind_demclus_1
ind_demclus_2
ind_demclus_4
;
run;

/* Predictions - Generating score in the test data */
/* Predictions - Generating score in the test data */
/* Predictions - Generating score in the test data */ /*In this sheet 'test'  is the training data */

proc logistic inmodel = model_1;
score data= test out = predicted; 
run;

/* Proc contents of test data just to see what extra fields were added */

proc contents data=predicted;
run;

/* Understand how proc logistic generates score in the dataset
And what is the score actually */

/* This section is just demonstrating the back calculation of PD through Odds */
data predicted; 
set predicted;
P_0_D = round(P_0*1000,0.1);
log_odds=0.2751	+
DemMedHomeValue*9.425E-7	+
GiftAvg36*-0.00915	+
GiftCnt36*0.0847	+
GiftCntCardAll*0.0273	+
GiftTimeLast*-0.0362	+
ind_demclus_1*-0.3611	+
ind_demclus_2*-0.2279	+
ind_demclus_4*0.1434	;
prob=exp(log_odds)/(1+exp(log_odds));

run;

/*P_0=Probability of '0' in the model
P_1=Probability of 1
prob =e(logs_odds/(1+exp(log_odds) this is the derived probability value using equation which should be equal to P_1 in the predicted dataset(almost equal)
P_0_D=It is P_0 Multiplied by 1000 to make it easier to read for the user*/

proc print data=predicted (obs=50);
var DemMedHomeValue
GiftAvg36
GiftCnt36
GiftCntCardAll
GiftTimeLast
ind_demclus_1
ind_demclus_2
ind_demclus_4
P_0
P_1
log_odds
Prob
P_0_D;
run;
/*Scoring the validation dataset – using coefficients obtained on development data*/
/*Scoring the validation dataset – using coefficients obtained on development data*/
proc logistic inmodel = model_1;
score data= val out = predicted; 
run;

data predicted; 
set predicted;
P_0_D = round(P_0*1000,0.1);
run;
