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
/*Creating an Indicator variable for demcluster varaible*/
/*First take chisq*/

proc freq data=shan.gift1;
tables Demcluster*targetB/chisq;
run;

/* We know that only row separation matters*/
/*However, we also know that column % matters so that majority of the poulation is not concentrated in any one bucket */

proc freq data=shan.gift1;
tables Demcluster*targetB/nocol nofreq nocum
nopercent chisq;
run;


/* Let’s take this output to excel and check it */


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


/*demgender variable signifcance*/
proc freq data=shan.gift1;
tables demgender*targetb/ chisq;
run;

/*categorical variable conversion to indicator NOT REQUIRED*/
proc freq data=shan.gift1;
tables demhomeowner*targetb/ chisq;
run;
