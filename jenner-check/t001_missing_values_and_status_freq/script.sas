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

PROC CONTENTS DATA=WORK.IMPORT; RUN;
libname shan '.';

data shan.gift;
	set work.import;
run; 
PROC CONTENTS DATA=shan.gift; RUN;
/* Proc Means to check the values of variable TargetD for distinct values of variable TargetB */
proc means data=shan.gift;
var TargetD;
class TargetB;
run;

/* Checking  for  missing value count*/
data  shan.chk;
	set shan.gift;
	where GiftAvgCard36=.;
run;
/*NOTE: There were 1780 observations read from the data set SHAN.GIFT. WHERE GiftAvgCard36=.; */
/*NOTE: The data set WORK.CHK has 1780 observations and 28 variables.*/

/*missing values for age*/

data  shan.chk;
	set shan.gift;
	where DemAge=.;
run;

/*NOTE: There were 2407 observations read from the data set SHAN.GIFT. */
      /*WHERE DemAge=.;*/
/*NOTE: The data set WORK.CHK has 2407 observations and 28 variables.*/

/* This course had missed on this following wonderful piece of code for summrizing missing values*/
proc means data=shan.gift NMISS N;
run;

/*missing value treatment*/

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

/*NOTE: There were 9686 observations read from the data set SHAN.GIFT.*/
/*NOTE: The data set SHAN.GIFT1 has 9686 observations and 30 variables.*/

/* Spotting the character variables*/
proc contents data=shan.gift1; run;

/*Find the significance of character variables on the dependent variable*/

proc freq data=shan.gift1;
tables StatusCat96NK*TargetB/chisq;
run;

/* combine E and S of the output cross tablulation*/
/*A L and N can be combined of cross tab to reduce no of distinct categories in categorical variable*/
/*Please remove the categorical variable in the dataset once indicator variables are created*/

data shan.gift1;
	set shan.gift1;
	ind_stcat96nk_E_or_S=0;
	ind_stcat96nk_A_L_N=0;
	if StatusCat96NK in ('E','S') then ind_stcat96nk_E_or_S=1;
	else if StatusCat96NK in ('A','L','N') then ind_stcat96nk_A_L_N=1;
run;



proc freq data=shan.gift1;
tables ind_stcat96nk_E_or_S*StatusCat96NK ind_stcat96nk_A_L_N*StatusCat96NK/norow nocol nocum
nopercent chisq;
run;
