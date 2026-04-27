* Encoding: UTF-8.

SAVE OUTFILE= 'C:\Users\admin\OneDrive\Documents\Data Analyst\DHSProject\Pneumonia Vaccinatio\finalBIi_data.sav'
    /KEEP CASEID    B19 B2 BORD H2 H51 H53 H9 H54 H55 H56 H52 V102 V101 V106 V190 V012 M14 M15 V005 v001 v002 V003 BIDX.
EXECUTE.



*Recoding the vaccines.
RECODE H52 H2 H51 H53 H9 H54 H55 H56
    (0=0)
    (1 THRU 3 = 1)
    (8 = SYSMIS)
    INTO PentA2 BCG Penta1 Penta3 Measles PCV1 PCV2 PCV3.

*Applying weights.
Compute Weight = (v005/1000000).
execute.

*Computing dropout status for PCV vaccine.
Compute PCVDropout = $sysmis.
    if (PCV1 = 1 and PCV3=0) PCVDropout = 1.
    if (PCV1 = 1 and PCV3=1) PCVDropout = 0.

VARIABLE LABELS PCVDropout "PCV dropout status".

Value LABELS PCVDropout
1 "Dropped out"
0 "Completed".
execute.

*Computing dropout status for pent vaccine.
Compute PentaDropout = $sysmis.
    if (Penta1 = 1 and Penta3=0) PentaDropout = 1.
    if (Penta1 = 1 and Penta3=1) PentaDropout = 0.

VARIABLE LABELS PentaDropout "Pentavalent vaccine dropout status".

Value LABELS PentaDropout
1 "Dropped out"
0 "Completed".
execute.

*Filtering by age.
SELECT IF (b19 >= 12 AND b19 <= 23).
EXECUTE.

*Calculating Vaccination Completion index.
COMPUTE VCI = $SYSMIS.
    IF (BCG = 1 AND Penta3 = 1 AND PCV3 = 1 AND measles = 1) VCI = 1.
    IF (BCG <> 1 OR Penta3 <> 1 OR PCV3 <> 1 OR measles <> 1) VCI = 0.
VARIABLE LABELS VCI "Vaccination Completion index".
VALUE LABELS VCI
    0 "Not fully vaccinated"
    1 "Fully vaccinated".
EXECUTE.


FREQUENCIES VARIABLES=bord.

*Recoding Birth order number.
RECODE bord
  (1 = 1)
  (2 = 2)
  (3 = 3)
  (4 = 4)
  (5 thru highest = 5)
  INTO bord_group.

VARIABLE LABELS bord_group "Birth Order Group".

VALUE LABELS bord_group
  1 "First"
  2 "second"
  3 "third"
  4 "fourth"
  5 "Higher".
EXECUTE.

weight by weight.
execute.

*computing for zero dose vaccination.
compute ZeroDose = $sysmis.
if (penta1 =0 and penta2 = 0 and penta3=0 and pcv1=0 and pcv2=0 and pcv3=0 and measles=0 and BCg=0) ZeroDose = 1.
if  (penta1 =1 or penta2 = 1 or penta3=1 or pcv1=1 or pcv2=1 or pcv3=1 or measles=1 or BCg=1) ZeroDose = 0.
VARIABLE LABELS ZeroDose "Zero dose vaccination".
VALUE LABELS ZeroDose
    1 "Zero dose"
    0 "Not zero dose".
Execute.

*Creating ChidID.
STRING ChildID (A25).
COMPUTE ChildID = CONCAT(
  LTRIM(STRING(v001,F8.0)),"_",
  LTRIM(STRING(v002,F8.0)),"_",
  LTRIM(STRING(v003,F8.0)),"_",
  LTRIM(STRING(bidx,F2.0))
).
EXECUTE.

*Creating Mother's ID.
STRING MotherID (A25).
COMPUTE MotherID = CONCAT(
  LTRIM(STRING(v001,F8.0)),"_",
  LTRIM(STRING(v002,F8.0)),"_",
  LTRIM(STRING(v003,F8.0)),"_"
  ).
EXECUTE.

*creating location ID.
Compute ZoneID= v101.
compute ResidenceID=v102.
IF MISSING(v102) ResidenceID = $SYSMIS.
IF MISSING(v101) ZoneID = $SYSMIS.
Variable labels ZoneID "Zone ID".
Variable labels ResidenceID "Recidence ID".
EXECUTE.

Recode DeliveryLocation
(11 12 = 1)
(21 THRU 27 = 2)
(31 THRU 38 = 3)
(41 42 46 = 4)
(96 = 5)
into DeliveryPlaceGroup.

VARIABLE LABELS DeliveryPlaceGroup "Delivery Place Group".

VALUE LABELS DeliveryPlaceGroup
1 "Home"
2 "Public Sector"
3 "Private Medical"
4 "NGO Medical"
5 "Other".

Execute.
