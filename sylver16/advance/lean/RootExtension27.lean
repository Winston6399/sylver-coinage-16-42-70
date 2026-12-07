import RootExtension26
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step6913 : meaning (3292670,false) :=
  row_sound (r:=⟨3292670,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step6914 : meaning (3309054,false) :=
  row_sound (r:=⟨3309054,false,[(21,0)]⟩)
    (pushSound (k:=(1211902,true)) (emptySound) step4584) (by decide +kernel)

theorem step6915 : meaning (540179966,true) :=
  row_sound (r:=⟨540179966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(20,13),(21,14),(29,15)]⟩)
    (pushSound (k:=(3309054,false)) (pushSound (k:=(538082814,false)) (pushSound (k:=(2260478,false)) (pushSound (k:=(540048894,false)) (pushSound (k:=(3292670,false)) (pushSound (k:=(3300862,false)) (pushSound (k:=(538078718,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(540048638,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(1207742,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4561) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step4579) RootLocalSteps.step332) step4542) step4667) step1014) step6911) FiniteStrategy.ThirteenCert.step2791) step6913) step5640) step6587) step4585) step6914) (by decide +kernel)

theorem step6916 : meaning (809139710,false) :=
  row_sound (r:=⟨809139710,false,[(19,0)]⟩)
    (pushSound (k:=(540179966,true)) (emptySound) step6915) (by decide +kernel)

theorem step6917 : meaning (70925822,false) :=
  row_sound (r:=⟨70925822,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step6918 : meaning (540573182,false) :=
  row_sound (r:=⟨540573182,false,[(6,0)]⟩)
    (pushSound (k:=(1600958,true)) (emptySound) step4942) (by decide +kernel)

theorem step6919 : meaning (69893630,false) :=
  row_sound (r:=⟨69893630,false,[(8,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step6920 : meaning (540704254,false) :=
  row_sound (r:=⟨540704254,false,[(19,0)]⟩)
    (pushSound (k:=(540179966,true)) (emptySound) step6915) (by decide +kernel)

theorem step6921 : meaning (3177726,false) :=
  row_sound (r:=⟨3177726,false,[(12,0)]⟩)
    (pushSound (k:=(27902,true)) (emptySound) step3843) (by decide +kernel)

theorem step6922 : meaning (68316670,false) :=
  row_sound (r:=⟨68316670,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step6923 : meaning (69369342,false) :=
  row_sound (r:=⟨69369342,false,[(7,0)]⟩)
    (pushSound (k:=(146814,true)) (emptySound) RootLocalSteps.step342) (by decide +kernel)

theorem step6924 : meaning (70417918,true) :=
  row_sound (r:=⟨70417918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(20,13),(21,14),(26,15)]⟩)
    (pushSound (k:=(3309054,false)) (pushSound (k:=(68320766,false)) (pushSound (k:=(69369342,false)) (pushSound (k:=(3177982,false)) (pushSound (k:=(70401534,false)) (pushSound (k:=(3300862,false)) (pushSound (k:=(68316670,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(3177726,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(68316606,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4561) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step4562) RootLocalSteps.step332) step6921) step4667) step1014) step6922) FiniteStrategy.ThirteenCert.step2791) step4555) step5874) step6923) step4586) step6914) (by decide +kernel)

theorem step6925 : meaning (70942206,false) :=
  row_sound (r:=⟨70942206,false,[(19,0)]⟩)
    (pushSound (k:=(70417918,true)) (emptySound) step6924) (by decide +kernel)

theorem step6926 : meaning (607813118,true) :=
  row_sound (r:=⟨607813118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(20,14),(21,15),(26,16),(29,17)]⟩)
    (pushSound (k:=(70942206,false)) (pushSound (k:=(540704254,false)) (pushSound (k:=(605715966,false)) (pushSound (k:=(69893630,false)) (pushSound (k:=(607288830,false)) (pushSound (k:=(540573182,false)) (pushSound (k:=(70925822,false)) (pushSound (k:=(3825150,false)) (pushSound (k:=(605711870,false)) (pushSound (k:=(2782718,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(68828542,false)) (pushSound (k:=(68840894,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4561) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step6906) RootLocalSteps.step492) step4161) step4667) step1676) step4838) FiniteStrategy.ThirteenCert.step2564) step6917) step6918) step4589) step6919) step6897) step6920) step6925) (by decide +kernel)

theorem step6927 : meaning (34967551486,false) :=
  row_sound (r:=⟨34967551486,false,[(35,0)]⟩)
    (pushSound (k:=(607813118,true)) (emptySound) step6926) (by decide +kernel)

theorem step6928 : meaning (34699116030,false) :=
  row_sound (r:=⟨34699116030,false,[(19,0)]⟩)
    (pushSound (k:=(70417918,true)) (emptySound) step6924) (by decide +kernel)

theorem step6929 : meaning (876248574,false) :=
  row_sound (r:=⟨876248574,false,[(28,0)]⟩)
    (pushSound (k:=(607813118,true)) (emptySound) step6926) (by decide +kernel)

theorem step6930 : meaning (35235986942,true) :=
  row_sound (r:=⟨35235986942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(20,14),(21,15),(26,16),(28,17),(29,18),(35,19)]⟩)
    (pushSound (k:=(876248574,false)) (pushSound (k:=(34699116030,false)) (pushSound (k:=(34967551486,false)) (pushSound (k:=(809139710,false)) (pushSound (k:=(35233889790,false)) (pushSound (k:=(338329086,false)) (pushSound (k:=(607288830,false)) (pushSound (k:=(809008638,false)) (pushSound (k:=(34430664190,false)) (pushSound (k:=(3825150,false)) (pushSound (k:=(605711870,false)) (pushSound (k:=(271218174,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(809008382,false)) (pushSound (k:=(68828542,false)) (pushSound (k:=(68840894,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4561) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step6906) RootLocalSteps.step492) step3806) step4667) step1662) step4838) FiniteStrategy.ThirteenCert.step2564) step6908) step6909) step4589) step6910) step6892) step6916) step6927) step6928) step6929) (by decide +kernel)

theorem step6931 : meaning (9482062755623683915774,false) :=
  row_sound (r:=⟨9482062755623683915774,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step6932 : meaning (2225029922686,false) :=
  row_sound (r:=⟨2225029922686,false,[(18,0)]⟩)
    (pushSound (k:=(203046782,true)) (emptySound) step3735) (by decide +kernel)

theorem step6933 : meaning (37041559508224999166,false) :=
  row_sound (r:=⟨37041559508224999166,false,[(49,0)]⟩)
    (pushSound (k:=(3393222776618750,true)) (emptySound) step4527) (by decide +kernel)

theorem step6934 : meaning (682261502,false) :=
  row_sound (r:=⟨682261502,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6935 : meaning (9003498494,false) :=
  row_sound (r:=⟨9003498494,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step6936 : meaning (9538796542,false) :=
  row_sound (r:=⟨9538796542,false,[(13,0)]⟩)
    (pushSound (k:=(135158782,true)) (emptySound) step6204) (by decide +kernel)

theorem step6937 : meaning (942570494,false) :=
  row_sound (r:=⟨942570494,false,[(11,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step6938 : meaning (9272458238,false) :=
  row_sound (r:=⟨9272458238,false,[(29,0)]⟩)
    (pushSound (k:=(8735587326,true)) (emptySound) step6550) (by decide +kernel)

theorem step6939 : meaning (277773278,false) :=
  row_sound (r:=⟨277773278,false,[(18,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6940 : meaning (548043774,false) :=
  row_sound (r:=⟨548043774,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6941 : meaning (279346174,false) :=
  row_sound (r:=⟨279346174,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step6942 : meaning (808352766,false) :=
  row_sound (r:=⟨808352766,false,[(11,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step6943 : meaning (816741374,true) :=
  row_sound (r:=⟨816741374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(28,17),(29,18)]⟩)
    (pushSound (k:=(279870462,false)) (pushSound (k:=(548305918,false)) (pushSound (k:=(808352766,false)) (pushSound (k:=(814644222,false)) (pushSound (k:=(279346174,false)) (pushSound (k:=(548043774,false)) (pushSound (k:=(816610302,false)) (pushSound (k:=(11418622,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(548301822,false)) (pushSound (k:=(814642174,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(277773278,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step6939) step4616) step3707) step4185) RootLocalSteps.step264) step1417) step4731) step4739) step4732) step5306) step6940) step6941) step4727) step6942) step4746) step6543) (by decide +kernel)

theorem step6944 : meaning (950959102,false) :=
  row_sound (r:=⟨950959102,false,[(27,0)]⟩)
    (pushSound (k:=(816741374,true)) (emptySound) step6943) (by decide +kernel)

theorem step6945 : meaning (9540893694,true) :=
  row_sound (r:=⟨9540893694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(27,17),(28,18),(29,19),(33,20)]⟩)
    (pushSound (k:=(950959102,false)) (pushSound (k:=(9004022782,false)) (pushSound (k:=(9272458238,false)) (pushSound (k:=(9406675966,false)) (pushSound (k:=(942570494,false)) (pushSound (k:=(9538796542,false)) (pushSound (k:=(9003498494,false)) (pushSound (k:=(682261502,false)) (pushSound (k:=(816610302,false)) (pushSound (k:=(8735570942,false)) (pushSound (k:=(137255934,false)) (pushSound (k:=(9138236414,false)) (pushSound (k:=(814642174,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(673872638,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4677) step4616) step3707) step3839) RootLocalSteps.step264) step1417) step4617) step6193) step6546) step5306) step6934) step6935) step6936) step6937) step4729) step6938) step6553) step6944) (by decide +kernel)

theorem step6946 : meaning (8805633915902,false) :=
  row_sound (r:=⟨8805633915902,false,[(43,0)]⟩)
    (pushSound (k:=(9540893694,true)) (emptySound) step6945) (by decide +kernel)

theorem step6948 : meaning (136208126,false) :=
  row_sound (r:=⟨136208126,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step6950 : meaning (8602406910,false) :=
  row_sound (r:=⟨8602406910,false,[(17,0)]⟩)
    (pushSound (k:=(12341246,true)) (emptySound) step4966) (by decide +kernel)

theorem step6951 : meaning (25782263806,false) :=
  row_sound (r:=⟨25782263806,false,[(17,0)]⟩)
    (pushSound (k:=(12328958,true)) (emptySound) step5001) (by decide +kernel)

theorem step6952 : meaning (68866039806,false) :=
  row_sound (r:=⟨68866039806,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step6963 : meaning (1449726,false) :=
  row_sound (r:=⟨1449726,false,[(17,0)]⟩)
    (pushSound (k:=(1318654,true)) (emptySound) step4981) (by decide +kernel)

theorem step6965 : meaning (11933694,false) :=
  row_sound (r:=⟨11933694,false,[(20,0)]⟩)
    (pushSound (k:=(10885118,true)) (emptySound) step6409) (by decide +kernel)

theorem step6966 : meaning (11931646,false) :=
  row_sound (r:=⟨11931646,false,[(17,0)]⟩)
    (pushSound (k:=(11800574,true)) (emptySound) step5017) (by decide +kernel)

theorem step6967 : meaning (10887166,false) :=
  row_sound (r:=⟨10887166,false,[(8,0)]⟩)
    (pushSound (k:=(401150,true)) (emptySound) step4083) (by decide +kernel)

theorem step6968 : meaning (1443838,false) :=
  row_sound (r:=⟨1443838,false,[(8,0)]⟩)
    (pushSound (k:=(395006,true)) (emptySound) step6247) (by decide +kernel)

theorem step6969 : meaning (1316862,true) :=
  row_sound (r:=⟨1316862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(18,10),(20,11)]⟩)
    (pushSound (k:=(268286,false)) (pushSound (k:=(1054718,false)) (pushSound (k:=(1312766,false)) (pushSound (k:=(267262,false)) (pushSound (k:=(5630,false)) (pushSound (k:=(1316606,false)) (pushSound (k:=(6014,false)) (pushSound (k:=(1982,false)) (pushSound (k:=(5086,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step586) FiniteStrategy.ThirteenCert.step709) FiniteStrategy.ThirteenCert.step1054) step677) FiniteStrategy.ThirteenCert.step656) step1289) step643) FiniteStrategy.ThirteenCert.step1111) step5327) (by decide +kernel)

theorem step6970 : meaning (1447934,false) :=
  row_sound (r:=⟨1447934,false,[(17,0)]⟩)
    (pushSound (k:=(1316862,true)) (emptySound) step6969) (by decide +kernel)

theorem step6971 : meaning (9836542,true) :=
  row_sound (r:=⟨9836542,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(17,10),(18,11),(20,12),(23,13)]⟩)
    (pushSound (k:=(1447934,false)) (pushSound (k:=(8787966,false)) (pushSound (k:=(9574398,false)) (pushSound (k:=(9705470,false)) (pushSound (k:=(1443838,false)) (pushSound (k:=(398334,false)) (pushSound (k:=(136702,false)) (pushSound (k:=(1447678,false)) (pushSound (k:=(137086,false)) (pushSound (k:=(1982,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step573) FiniteStrategy.ThirteenCert.step709) FiniteStrategy.ThirteenCert.step1594) step796) FiniteStrategy.ThirteenCert.step1605) step406) step6968) step2511) FiniteStrategy.ThirteenCert.step1367) step6406) step6970) (by decide +kernel)

theorem step6972 : meaning (9838590,false) :=
  row_sound (r:=⟨9838590,false,[(11,0)]⟩)
    (pushSound (k:=(9836542,true)) (emptySound) step6971) (by decide +kernel)

theorem step6974 : meaning (3545086,true) :=
  row_sound (r:=⟨3545086,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(17,10),(18,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1447934,false)) (pushSound (k:=(2496510,false)) (pushSound (k:=(3282942,false)) (pushSound (k:=(3414014,false)) (pushSound (k:=(3540990,false)) (pushSound (k:=(398334,false)) (pushSound (k:=(2233854,false)) (pushSound (k:=(1447678,false)) (pushSound (k:=(137086,false)) (pushSound (k:=(1982,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step573) FiniteStrategy.ThirteenCert.step709) FiniteStrategy.ThirteenCert.step1594) step796) FiniteStrategy.ThirteenCert.step1609) step406) step634) step2513) FiniteStrategy.ThirteenCert.step1142) step6408) step6970) (by decide +kernel)

theorem step6975 : meaning (3547134,false) :=
  row_sound (r:=⟨3547134,false,[(11,0)]⟩)
    (pushSound (k:=(3545086,true)) (emptySound) step6974) (by decide +kernel)

theorem step6976 : meaning (11935742,true) :=
  row_sound (r:=⟨11935742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(17,11),(18,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3547134,false)) (pushSound (k:=(9838590,false)) (pushSound (k:=(10887166,false)) (pushSound (k:=(11673598,false)) (pushSound (k:=(11804670,false)) (pushSound (k:=(11931646,false)) (pushSound (k:=(11933694,false)) (pushSound (k:=(2497534,false)) (pushSound (k:=(3284478,false)) (pushSound (k:=(1449726,false)) (pushSound (k:=(401278,false)) (pushSound (k:=(8523710,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step46) FiniteStrategy.ThirteenCert.step791) step3749) step6963) FiniteStrategy.ThirteenCert.step1150) step6677) step6965) step6966) step4997) FiniteStrategy.ThirteenCert.step1176) step6967) step6972) step6975) (by decide +kernel)

theorem step6977 : meaning (77455581182,false) :=
  row_sound (r:=⟨77455581182,false,[(14,0)]⟩)
    (pushSound (k:=(11935742,true)) (emptySound) step6976) (by decide +kernel)

theorem step6978 : meaning (17325514750,false) :=
  row_sound (r:=⟨17325514750,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6979 : meaning (8734531582,false) :=
  row_sound (r:=⟨8734531582,false,[(10,0)]⟩)
    (pushSound (k:=(135158782,true)) (emptySound) step6204) (by decide +kernel)

theorem step6980 : meaning (25908109310,false) :=
  row_sound (r:=⟨25908109310,false,[(11,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step6981 : meaning (1990398,false) :=
  row_sound (r:=⟨1990398,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step6982 : meaning (12472318,false) :=
  row_sound (r:=⟨12472318,false,[(17,0)]⟩)
    (pushSound (k:=(12341246,true)) (emptySound) step4966) (by decide +kernel)

theorem step6983 : meaning (17192329214,false) :=
  row_sound (r:=⟨17192329214,false,[(17,0)]⟩)
    (pushSound (k:=(12328958,true)) (emptySound) step5001) (by decide +kernel)

theorem step6984 : meaning (68731822078,false) :=
  row_sound (r:=⟨68731822078,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step6986 : meaning (68731428862,false) :=
  row_sound (r:=⟨68731428862,false,[(14,0)]⟩)
    (pushSound (k:=(11935742,true)) (emptySound) step6976) (by decide +kernel)

theorem step6987 : meaning (17191297022,false) :=
  row_sound (r:=⟨17191297022,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6988 : meaning (10379262,false) :=
  row_sound (r:=⟨10379262,false,[(11,0)]⟩)
    (pushSound (k:=(10377214,true)) (emptySound) step1499) (by decide +kernel)

theorem step6989 : meaning (17183956990,false) :=
  row_sound (r:=⟨17183956990,false,[(11,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step6990 : meaning (12460030,false) :=
  row_sound (r:=⟨12460030,false,[(17,0)]⟩)
    (pushSound (k:=(12328958,true)) (emptySound) step5001) (by decide +kernel)

theorem step6991 : meaning (12345342,false) :=
  row_sound (r:=⟨12345342,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step6992 : meaning (11952126,false) :=
  row_sound (r:=⟨11952126,false,[(14,0)]⟩)
    (pushSound (k:=(11935742,true)) (emptySound) step6976) (by decide +kernel)

theorem step6993 : meaning (11427838,false) :=
  row_sound (r:=⟨11427838,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6994 : meaning (4087806,false) :=
  row_sound (r:=⟨4087806,false,[(11,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step6995 : meaning (12476414,true) :=
  row_sound (r:=⟨12476414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17)]⟩)
    (pushSound (k:=(4087806,false)) (pushSound (k:=(10379262,false)) (pushSound (k:=(11427838,false)) (pushSound (k:=(11952126,false)) (pushSound (k:=(12214270,false)) (pushSound (k:=(12345342,false)) (pushSound (k:=(12460030,false)) (pushSound (k:=(12472318,false)) (pushSound (k:=(12474366,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(1990398,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) step6483) step6981) FiniteStrategy.ThirteenCert.step2828) step4739) step2543) step6982) step6990) step6991) FiniteStrategy.ThirteenCert.step2858) step6992) step6993) step6988) step6994) (by decide +kernel)

theorem step6996 : meaning (68731953150,false) :=
  row_sound (r:=⟨68731953150,false,[(36,0)]⟩)
    (pushSound (k:=(12476414,true)) (emptySound) step6995) (by decide +kernel)

theorem step6997 : meaning (17192345598,false) :=
  row_sound (r:=⟨17192345598,false,[(34,0)]⟩)
    (pushSound (k:=(12476414,true)) (emptySound) step6995) (by decide +kernel)

theorem step6998 : meaning (85911822334,true) :=
  row_sound (r:=⟨85911822334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(34,18),(36,19)]⟩)
    (pushSound (k:=(17192345598,false)) (pushSound (k:=(68731953150,false)) (pushSound (k:=(17183956990,false)) (pushSound (k:=(10379262,false)) (pushSound (k:=(17191297022,false)) (pushSound (k:=(68731428862,false)) (pushSound (k:=(12214270,false)) (pushSound (k:=(68731822078,false)) (pushSound (k:=(17192329214,false)) (pushSound (k:=(12472318,false)) (pushSound (k:=(17192343550,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(1990398,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) step6483) step6981) FiniteStrategy.ThirteenCert.step2828) step4739) step2486) step6982) step6983) step6984) FiniteStrategy.ThirteenCert.step2858) step6986) step6987) step6988) step6989) step6996) step6997) (by decide +kernel)

theorem step6999 : meaning (94501756926,false) :=
  row_sound (r:=⟨94501756926,false,[(33,0)]⟩)
    (pushSound (k:=(85911822334,true)) (emptySound) step6998) (by decide +kernel)

theorem step7000 : meaning (86046040062,false) :=
  row_sound (r:=⟨86046040062,false,[(27,0)]⟩)
    (pushSound (k:=(85911822334,true)) (emptySound) step6998) (by decide +kernel)

theorem step7001 : meaning (8602394622,false) :=
  row_sound (r:=⟨8602394622,false,[(17,0)]⟩)
    (pushSound (k:=(12328958,true)) (emptySound) step5001) (by decide +kernel)

theorem step7002 : meaning (77321363454,false) :=
  row_sound (r:=⟨77321363454,false,[(14,0)]⟩)
    (pushSound (k:=(11935742,true)) (emptySound) step6976) (by decide +kernel)

theorem step7003 : meaning (8600313854,false) :=
  row_sound (r:=⟨8600313854,false,[(11,0)]⟩)
    (pushSound (k:=(10377214,true)) (emptySound) step1499) (by decide +kernel)

theorem step7004 : meaning (8594022398,false) :=
  row_sound (r:=⟨8594022398,false,[(11,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step7005 : meaning (8602411006,false) :=
  row_sound (r:=⟨8602411006,false,[(33,0)]⟩)
    (pushSound (k:=(12476414,true)) (emptySound) step6995) (by decide +kernel)

theorem step7006 : meaning (77321887742,true) :=
  row_sound (r:=⟨77321887742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(33,18),(36,19)]⟩)
    (pushSound (k:=(8602411006,false)) (pushSound (k:=(68731953150,false)) (pushSound (k:=(8594022398,false)) (pushSound (k:=(8600313854,false)) (pushSound (k:=(11427838,false)) (pushSound (k:=(77321363454,false)) (pushSound (k:=(12214270,false)) (pushSound (k:=(68731822078,false)) (pushSound (k:=(8602394622,false)) (pushSound (k:=(8602406910,false)) (pushSound (k:=(12474366,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(1990398,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) step6483) step6981) FiniteStrategy.ThirteenCert.step2828) step4739) step2543) step6950) step7001) step6984) FiniteStrategy.ThirteenCert.step2858) step7002) step6993) step7003) step7004) step6996) step7005) (by decide +kernel)

theorem step7007 : meaning (77456105470,false) :=
  row_sound (r:=⟨77456105470,false,[(27,0)]⟩)
    (pushSound (k:=(77321887742,true)) (emptySound) step7006) (by decide +kernel)

theorem step7008 : meaning (8601886718,false) :=
  row_sound (r:=⟨8601886718,false,[(14,0)]⟩)
    (pushSound (k:=(11935742,true)) (emptySound) step6976) (by decide +kernel)

theorem step7009 : meaning (25773891582,false) :=
  row_sound (r:=⟨25773891582,false,[(11,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step7010 : meaning (25782280190,true) :=
  row_sound (r:=⟨25782280190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(33,18),(34,19)]⟩)
    (pushSound (k:=(8602411006,false)) (pushSound (k:=(17192345598,false)) (pushSound (k:=(25773891582,false)) (pushSound (k:=(8600313854,false)) (pushSound (k:=(17191297022,false)) (pushSound (k:=(8601886718,false)) (pushSound (k:=(12214270,false)) (pushSound (k:=(12345342,false)) (pushSound (k:=(25782263806,false)) (pushSound (k:=(8602406910,false)) (pushSound (k:=(17192343550,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(1990398,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) step6483) step6981) FiniteStrategy.ThirteenCert.step2828) step4739) step2486) step6950) step6951) step6991) FiniteStrategy.ThirteenCert.step2858) step7008) step6987) step7003) step7009) step6997) step7005) (by decide +kernel)

theorem step7011 : meaning (25916497918,false) :=
  row_sound (r:=⟨25916497918,false,[(27,0)]⟩)
    (pushSound (k:=(25782280190,true)) (emptySound) step7010) (by decide +kernel)

theorem step7012 : meaning (94635974654,true) :=
  row_sound (r:=⟨94635974654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(27,18),(33,19),(34,20),(36,21)]⟩)
    (pushSound (k:=(25916497918,false)) (pushSound (k:=(77456105470,false)) (pushSound (k:=(86046040062,false)) (pushSound (k:=(94501756926,false)) (pushSound (k:=(25908109310,false)) (pushSound (k:=(8734531582,false)) (pushSound (k:=(17325514750,false)) (pushSound (k:=(77455581182,false)) (pushSound (k:=(146431998,false)) (pushSound (k:=(68866039806,false)) (pushSound (k:=(25782263806,false)) (pushSound (k:=(8602406910,false)) (pushSound (k:=(17192343550,false)) (pushSound (k:=(137255934,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(136208126,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) step6483) step6948) FiniteStrategy.ThirteenCert.step2828) step6193) step2486) step6950) step6951) step6952) FiniteStrategy.ThirteenCert.step2851) step6977) step6978) step6979) step6980) step6999) step7000) step7007) step7011) (by decide +kernel)

theorem step7013 : meaning (563044622950398,false) :=
  row_sound (r:=⟨563044622950398,false,[(25,0)]⟩)
    (pushSound (k:=(94635974654,true)) (emptySound) step7012) (by decide +kernel)

theorem step7014 : meaning (565209353568254,false) :=
  row_sound (r:=⟨565209353568254,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step7015 : meaning (13298271289342,false) :=
  row_sound (r:=⟨13298271289342,false,[(11,0)]⟩)
    (pushSound (k:=(69302253566,true)) (emptySound) step1215) (by decide +kernel)

theorem step7016 : meaning (11030528425982,false) :=
  row_sound (r:=⟨11030528425982,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step7017 : meaning (4476408070142,false) :=
  row_sound (r:=⟨4476408070142,false,[(7,0)]⟩)
    (pushSound (k:=(169230206,true)) (emptySound) step3755) (by decide +kernel)

theorem step7018 : meaning (579497918,false) :=
  row_sound (r:=⟨579497918,false,[(14,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step7019 : meaning (2225433640702,false) :=
  row_sound (r:=⟨2225433640702,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step7020 : meaning (18030163966,false) :=
  row_sound (r:=⟨18030163966,false,[(21,0)]⟩)
    (pushSound (k:=(18028066814,true)) (emptySound) step2384) (by decide +kernel)

theorem step7021 : meaning (2208262156286,false) :=
  row_sound (r:=⟨2208262156286,false,[(13,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step7022 : meaning (17224851454,false) :=
  row_sound (r:=⟨17224851454,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step7023 : meaning (2199940399102,false) :=
  row_sound (r:=⟨2199940399102,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step7024 : meaning (9506815998,false) :=
  row_sound (r:=⟨9506815998,false,[(14,0)]⟩)
    (pushSound (k:=(111558654,true)) (emptySound) step6443) (by decide +kernel)

theorem step7025 : meaning (26685112318,false) :=
  row_sound (r:=⟨26685112318,false,[(10,0)]⟩)
    (pushSound (k:=(9404578814,true)) (emptySound) step4728) (by decide +kernel)

theorem step7026 : meaning (2225702076414,false) :=
  row_sound (r:=⟨2225702076414,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step7027 : meaning (26653655038,false) :=
  row_sound (r:=⟨26653655038,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step7028 : meaning (26620100606,false) :=
  row_sound (r:=⟨26620100606,false,[(17,0)]⟩)
    (pushSound (k:=(850165758,true)) (emptySound) step5356) (by decide +kernel)

theorem step7029 : meaning (548174846,false) :=
  row_sound (r:=⟨548174846,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step7030 : meaning (111964158,false) :=
  row_sound (r:=⟨111964158,false,[(14,0)]⟩)
    (pushSound (k:=(44838910,true)) (emptySound) step5119) (by decide +kernel)

theorem step7031 : meaning (111951870,false) :=
  row_sound (r:=⟨111951870,false,[(12,0)]⟩)
    (pushSound (k:=(44838910,true)) (emptySound) step5119) (by decide +kernel)

theorem step7032 : meaning (648314878,false) :=
  row_sound (r:=⟨648314878,false,[(13,0)]⟩)
    (pushSound (k:=(44326910,true)) (emptySound) step5605) (by decide +kernel)

theorem step7033 : meaning (646742014,false) :=
  row_sound (r:=⟨646742014,false,[(26,0)]⟩)
    (pushSound (k:=(579633150,true)) (emptySound) step5346) (by decide +kernel)

theorem step7034 : meaning (67649406,false) :=
  row_sound (r:=⟨67649406,false,[(6,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step7035 : meaning (539524094,false) :=
  row_sound (r:=⟨539524094,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step7036 : meaning (103313406,false) :=
  row_sound (r:=⟨103313406,false,[(8,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step7037 : meaning (36200446,false) :=
  row_sound (r:=⟨36200446,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step7038 : meaning (103301118,false) :=
  row_sound (r:=⟨103301118,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step7039 : meaning (639664126,false) :=
  row_sound (r:=⟨639664126,false,[(11,0)]⟩)
    (pushSound (k:=(35682302,true)) (emptySound) step891) (by decide +kernel)

theorem step7040 : meaning (638091262,false) :=
  row_sound (r:=⟨638091262,false,[(8,0)]⟩)
    (pushSound (k:=(556798,true)) (emptySound) step3960) (by decide +kernel)

theorem step7041 : meaning (606633982,false) :=
  row_sound (r:=⟨606633982,false,[(11,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step7042 : meaning (36204542,false) :=
  row_sound (r:=⟨36204542,false,[(8,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step7043 : meaning (36192254,false) :=
  row_sound (r:=⟨36192254,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step7044 : meaning (34111486,false) :=
  row_sound (r:=⟨34111486,false,[(8,0)]⟩)
    (pushSound (k:=(556798,true)) (emptySound) step3960) (by decide +kernel)

theorem step7045 : meaning (36208638,true) :=
  row_sound (r:=⟨36208638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(19,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(2654206,false)) (pushSound (k:=(34111486,false)) (pushSound (k:=(35684350,false)) (pushSound (k:=(36192254,false)) (pushSound (k:=(36200446,false)) (pushSound (k:=(36204542,false)) (pushSound (k:=(36206590,false)) (pushSound (k:=(2653182,false)) (pushSound (k:=(2653694,false)) (pushSound (k:=(2653950,false)) (pushSound (k:=(540542,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(555998,false)) (pushSound (k:=(28398,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3611) RootLocalSteps.step96) step4885) step5680) step5686) step5283) step5797) step892) step7042) step7037) step7043) step6612) step7044) step5285) (by decide +kernel)

theorem step7046 : meaning (573079550,false) :=
  row_sound (r:=⟨573079550,false,[(29,0)]⟩)
    (pushSound (k:=(36208638,true)) (emptySound) step7045) (by decide +kernel)

theorem step7047 : meaning (103317502,false) :=
  row_sound (r:=⟨103317502,false,[(26,0)]⟩)
    (pushSound (k:=(36208638,true)) (emptySound) step7045) (by decide +kernel)

theorem step7048 : meaning (640188414,true) :=
  row_sound (r:=⟨640188414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(19,13),(21,14),(25,15),(26,16),(29,17)]⟩)
    (pushSound (k:=(103317502,false)) (pushSound (k:=(573079550,false)) (pushSound (k:=(606633982,false)) (pushSound (k:=(638091262,false)) (pushSound (k:=(639664126,false)) (pushSound (k:=(103301118,false)) (pushSound (k:=(36200446,false)) (pushSound (k:=(103313406,false)) (pushSound (k:=(36206590,false)) (pushSound (k:=(539524094,false)) (pushSound (k:=(2653694,false)) (pushSound (k:=(539524862,false)) (pushSound (k:=(67649406,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(555998,false)) (pushSound (k:=(28398,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3611) RootLocalSteps.step96) step4885) step7034) step5681) step5283) step7035) step892) step7036) step7037) step7038) step7039) step7040) step7041) step7046) step7047) (by decide +kernel)

theorem step7049 : meaning (640450558,false) :=
  row_sound (r:=⟨640450558,false,[(18,0)]⟩)
    (pushSound (k:=(640188414,true)) (emptySound) step7048) (by decide +kernel)

theorem step7050 : meaning (78147582,false) :=
  row_sound (r:=⟨78147582,false,[(8,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step7051 : meaning (78135294,false) :=
  row_sound (r:=⟨78135294,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step7052 : meaning (612925438,false) :=
  row_sound (r:=⟨612925438,false,[(8,0)]⟩)
    (pushSound (k:=(556798,true)) (emptySound) step3960) (by decide +kernel)

theorem step7053 : meaning (615022590,true) :=
  row_sound (r:=⟨615022590,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(19,13),(21,14),(23,15),(26,16),(29,17)]⟩)
    (pushSound (k:=(78151678,false)) (pushSound (k:=(547913726,false)) (pushSound (k:=(606633982,false)) (pushSound (k:=(612925438,false)) (pushSound (k:=(614498302,false)) (pushSound (k:=(78135294,false)) (pushSound (k:=(11034622,false)) (pushSound (k:=(78147582,false)) (pushSound (k:=(11040766,false)) (pushSound (k:=(547912702,false)) (pushSound (k:=(11042302,false)) (pushSound (k:=(539524862,false)) (pushSound (k:=(67649406,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(555998,false)) (pushSound (k:=(28398,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3611) RootLocalSteps.step96) step5217) step7034) step5681) step5348) step5632) step906) step7050) step5683) step7051) step5721) step7052) step7041) step5690) step5806) (by decide +kernel)

theorem step7054 : meaning (615284734,false) :=
  row_sound (r:=⟨615284734,false,[(18,0)]⟩)
    (pushSound (k:=(615022590,true)) (emptySound) step7053) (by decide +kernel)

theorem step7055 : meaning (648839166,true) :=
  row_sound (r:=⟨648839166,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(23,16),(25,17),(26,18),(29,19)]⟩)
    (pushSound (k:=(111968254,false)) (pushSound (k:=(581730302,false)) (pushSound (k:=(615284734,false)) (pushSound (k:=(640450558,false)) (pushSound (k:=(646742014,false)) (pushSound (k:=(648314878,false)) (pushSound (k:=(648577022,false)) (pushSound (k:=(111951870,false)) (pushSound (k:=(44851198,false)) (pushSound (k:=(111964158,false)) (pushSound (k:=(581728254,false)) (pushSound (k:=(548174846,false)) (pushSound (k:=(11042302,false)) (pushSound (k:=(606895870,false)) (pushSound (k:=(101465982,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(9206750,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4933) step4885) step6480) step3946) step5348) step7029) step1200) step7030) step5307) step7031) step5784) step7032) step7033) step7049) step7054) step5347) step6817) (by decide +kernel)

theorem step7056 : meaning (2225442029566,false) :=
  row_sound (r:=⟨2225442029566,false,[(17,0)]⟩)
    (pushSound (k:=(648839166,true)) (emptySound) step7055) (by decide +kernel)

theorem step7057 : meaning (2217120530430,false) :=
  row_sound (r:=⟨2217120530430,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step7058 : meaning (9230515966,false) :=
  row_sound (r:=⟨9230515966,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step7059 : meaning (9238900734,false) :=
  row_sound (r:=⟨9238900734,false,[(13,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step7060 : meaning (917143550,false) :=
  row_sound (r:=⟨917143550,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step7061 : meaning (9505243134,false) :=
  row_sound (r:=⟨9505243134,false,[(8,0)]⟩)
    (pushSound (k:=(8691547902,true)) (emptySound) step4118) (by decide +kernel)

theorem step7062 : meaning (9498951678,false) :=
  row_sound (r:=⟨9498951678,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step7063 : meaning (9473785854,false) :=
  row_sound (r:=⟨9473785854,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step7064 : meaning (9440231422,false) :=
  row_sound (r:=⟨9440231422,false,[(17,0)]⟩)
    (pushSound (k:=(850165758,true)) (emptySound) step5356) (by decide +kernel)

theorem step7065 : meaning (9238904830,false) :=
  row_sound (r:=⟨9238904830,false,[(11,0)]⟩)
    (pushSound (k:=(581859326,true)) (emptySound) step1488) (by decide +kernel)

theorem step7066 : meaning (917405694,false) :=
  row_sound (r:=⟨917405694,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step7067 : meaning (9507340286,true) :=
  row_sound (r:=⟨9507340286,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(26,19),(28,20),(29,21),(33,22)]⟩)
    (pushSound (k:=(917405694,false)) (pushSound (k:=(8970469374,false)) (pushSound (k:=(9238904830,false)) (pushSound (k:=(9440231422,false)) (pushSound (k:=(9473785854,false)) (pushSound (k:=(9498951678,false)) (pushSound (k:=(9505243134,false)) (pushSound (k:=(9506815998,false)) (pushSound (k:=(917143550,false)) (pushSound (k:=(917274622,false)) (pushSound (k:=(8702017534,false)) (pushSound (k:=(44982270,false)) (pushSound (k:=(9238900734,false)) (pushSound (k:=(850294782,false)) (pushSound (k:=(9406675966,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(9230515966,false)) (pushSound (k:=(8691531646,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3616) step4677) step7018) step6488) step7058) step6174) step4729) step1489) step7059) step6815) step6816) step5741) step7060) step7024) step7061) step7062) step7063) step7064) step7065) step6560) step7066) (by decide +kernel)

theorem step7068 : meaning (2208530595838,false) :=
  row_sound (r:=⟨2208530595838,false,[(41,0)]⟩)
    (pushSound (k:=(9507340286,true)) (emptySound) step7067) (by decide +kernel)

theorem step7069 : meaning (26687209470,false) :=
  row_sound (r:=⟨26687209470,false,[(34,0)]⟩)
    (pushSound (k:=(9507340286,true)) (emptySound) step7067) (by decide +kernel)

theorem step7070 : meaning (2225710465022,true) :=
  row_sound (r:=⟨2225710465022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(26,19),(28,20),(29,21),(33,22),(34,23),(41,24)]⟩)
    (pushSound (k:=(26687209470,false)) (pushSound (k:=(2208530595838,false)) (pushSound (k:=(2217120530430,false)) (pushSound (k:=(2225173594110,false)) (pushSound (k:=(2225442029566,false)) (pushSound (k:=(26620100606,false)) (pushSound (k:=(26653655038,false)) (pushSound (k:=(2225702076414,false)) (pushSound (k:=(26685112318,false)) (pushSound (k:=(9506815998,false)) (pushSound (k:=(2199940399102,false)) (pushSound (k:=(917274622,false)) (pushSound (k:=(8702017534,false)) (pushSound (k:=(17224851454,false)) (pushSound (k:=(2208262156286,false)) (pushSound (k:=(18030163966,false)) (pushSound (k:=(9406675966,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(2225433640702,false)) (pushSound (k:=(8691531646,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3616) step4677) step7018) step6488) step7019) step6174) step4729) step7020) step7021) step7022) step6816) step5741) step7023) step7024) step7025) step7026) step7027) step7028) step7056) step6881) step7057) step7068) step7069) (by decide +kernel)

theorem step7071 : meaning (573971891126270,false) :=
  row_sound (r:=⟨573971891126270,false,[(27,0)]⟩)
    (pushSound (k:=(2225710465022,true)) (emptySound) step7070) (by decide +kernel)

theorem step7072 : meaning (1691110063636478,false) :=
  row_sound (r:=⟨1691110063636478,false,[(9,0)]⟩)
    (pushSound (k:=(35242278398,true)) (emptySound) step6904) (by decide +kernel)

theorem step7073 : meaning (37041559508224999422,false) :=
  row_sound (r:=⟨37041559508224999422,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step7074 : meaning (2265123821355006,false) :=
  row_sound (r:=⟨2265123821355006,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step7075 : meaning (34940284862,false) :=
  row_sound (r:=⟨34940284862,false,[(14,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step7076 : meaning (35536766,false) :=
  row_sound (r:=⟨35536766,false,[(18,0)]⟩)
    (pushSound (k:=(1720190,true)) (emptySound) step3732) (by decide +kernel)

theorem step7077 : meaning (546991550,false) :=
  row_sound (r:=⟨546991550,false,[(13,0)]⟩)
    (pushSound (k:=(9588158,true)) (emptySound) FiniteStrategy.ThirteenCert.step528) (by decide +kernel)

theorem step7078 : meaning (546991614,false) :=
  row_sound (r:=⟨546991614,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step7079 : meaning (3816958,false) :=
  row_sound (r:=⟨3816958,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step7080 : meaning (9596350,false) :=
  row_sound (r:=⟨9596350,false,[(14,0)]⟩)
    (pushSound (k:=(142782,true)) (emptySound) RootLocalSteps.step314) (by decide +kernel)

theorem step7081 : meaning (9596414,false) :=
  row_sound (r:=⟨9596414,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step7082 : meaning (11697662,true) :=
  row_sound (r:=⟨11697662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3309054,false)) (pushSound (k:=(9600510,false)) (pushSound (k:=(10649086,false)) (pushSound (k:=(11566590,false)) (pushSound (k:=(3292670,false)) (pushSound (k:=(11689470,false)) (pushSound (k:=(9596414,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(3177726,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(9596350,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4590) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step7080) RootLocalSteps.step332) step6921) RootLocalSteps.step264) step304) step7081) FiniteStrategy.ThirteenCert.step1821) step6913) step5724) step6577) step4597) step6914) (by decide +kernel)

theorem step7083 : meaning (12221950,false) :=
  row_sound (r:=⟨12221950,false,[(19,0)]⟩)
    (pushSound (k:=(11697662,true)) (emptySound) step7082) (by decide +kernel)

theorem step7084 : meaning (549092862,true) :=
  row_sound (r:=⟨549092862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(20,14),(21,15),(23,16),(29,17)]⟩)
    (pushSound (k:=(12221950,false)) (pushSound (k:=(540704254,false)) (pushSound (k:=(546995710,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(548568574,false)) (pushSound (k:=(548961790,false)) (pushSound (k:=(3816958,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(546991614,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(1719678,false)) (pushSound (k:=(546991550,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4590) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step7077) RootLocalSteps.step496) step4161) RootLocalSteps.step264) step1443) step7078) FiniteStrategy.ThirteenCert.step2828) step7079) step5780) step4599) step6649) step6898) step6920) step7083) (by decide +kernel)

theorem step7085 : meaning (817528318,false) :=
  row_sound (r:=⟨817528318,false,[(28,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step7086 : meaning (546467774,false) :=
  row_sound (r:=⟨546467774,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step7087 : meaning (9162878718,false) :=
  row_sound (r:=⟨9162878718,false,[(9,0)]⟩)
    (pushSound (k:=(27902,true)) (emptySound) step3843) (by decide +kernel)

theorem step7088 : meaning (8600841214,false) :=
  row_sound (r:=⟨8600841214,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step7089 : meaning (8601882622,false) :=
  row_sound (r:=⟨8601882622,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) FiniteStrategy.ThirteenCert.step44) (by decide +kernel)

theorem step7090 : meaning (45494270,false) :=
  row_sound (r:=⟨45494270,false,[(8,0)]⟩)
    (pushSound (k:=(36056830,true)) (emptySound) step6379) (by decide +kernel)

theorem step7091 : meaning (582119422,false) :=
  row_sound (r:=⟨582119422,false,[(14,0)]⟩)
    (pushSound (k:=(45232126,true)) (emptySound) step4832) (by decide +kernel)

theorem step7092 : meaning (9171267582,false) :=
  row_sound (r:=⟨9171267582,false,[(17,0)]⟩)
    (pushSound (k:=(44331006,true)) (emptySound) step5198) (by decide +kernel)

theorem step7093 : meaning (580284414,false) :=
  row_sound (r:=⟨580284414,false,[(17,0)]⟩)
    (pushSound (k:=(43282430,true)) (emptySound) step5755) (by decide +kernel)

theorem step7094 : meaning (9163927550,false) :=
  row_sound (r:=⟨9163927550,false,[(17,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step7095 : meaning (9138761726,false) :=
  row_sound (r:=⟨9138761726,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step7096 : meaning (9596862,false) :=
  row_sound (r:=⟨9596862,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step7097 : meaning (36073214,false) :=
  row_sound (r:=⟨36073214,false,[(9,0)]⟩)
    (pushSound (k:=(27902,true)) (emptySound) step3843) (by decide +kernel)

theorem step7098 : meaning (10906622,false) :=
  row_sound (r:=⟨10906622,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step7099 : meaning (11948030,false) :=
  row_sound (r:=⟨11948030,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) FiniteStrategy.ThirteenCert.step44) (by decide +kernel)

theorem step7100 : meaning (45248510,false) :=
  row_sound (r:=⟨45248510,false,[(14,0)]⟩)
    (pushSound (k:=(45232126,true)) (emptySound) step4832) (by decide +kernel)

theorem step7101 : meaning (44462078,false) :=
  row_sound (r:=⟨44462078,false,[(17,0)]⟩)
    (pushSound (k:=(44331006,true)) (emptySound) step5198) (by decide +kernel)

theorem step7102 : meaning (43413502,false) :=
  row_sound (r:=⟨43413502,false,[(17,0)]⟩)
    (pushSound (k:=(43282430,true)) (emptySound) step5755) (by decide +kernel)

theorem step7103 : meaning (37122046,false) :=
  row_sound (r:=⟨37122046,false,[(17,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step7104 : meaning (11956222,false) :=
  row_sound (r:=⟨11956222,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step7105 : meaning (45510654,true) :=
  row_sound (r:=⟨45510654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(25,17)]⟩)
    (pushSound (k:=(11956222,false)) (pushSound (k:=(37122046,false)) (pushSound (k:=(43413502,false)) (pushSound (k:=(44462078,false)) (pushSound (k:=(45248510,false)) (pushSound (k:=(45379582,false)) (pushSound (k:=(45494270,false)) (pushSound (k:=(11948030,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(10906622,false)) (pushSound (k:=(9596414,false)) (pushSound (k:=(36073214,false)) (pushSound (k:=(35008382,false)) (pushSound (k:=(9596862,false)) (pushSound (k:=(8678366,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step4204) step5007) step7096) step3708) step7097) step7081) step7098) step1169) step7099) step7090) step5074) step7100) step7101) step7102) step7103) step7104) (by decide +kernel)

theorem step7106 : meaning (8635445246,false) :=
  row_sound (r:=⟨8635445246,false,[(33,0)]⟩)
    (pushSound (k:=(45510654,true)) (emptySound) step7105) (by decide +kernel)

theorem step7107 : meaning (582381566,false) :=
  row_sound (r:=⟨582381566,false,[(29,0)]⟩)
    (pushSound (k:=(45510654,true)) (emptySound) step7105) (by decide +kernel)

theorem step7108 : meaning (9172316158,true) :=
  row_sound (r:=⟨9172316158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(25,17),(29,18),(33,19)]⟩)
    (pushSound (k:=(582381566,false)) (pushSound (k:=(8635445246,false)) (pushSound (k:=(9138761726,false)) (pushSound (k:=(9163927550,false)) (pushSound (k:=(580284414,false)) (pushSound (k:=(9171267582,false)) (pushSound (k:=(582119422,false)) (pushSound (k:=(45379582,false)) (pushSound (k:=(45494270,false)) (pushSound (k:=(8601882622,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(8600841214,false)) (pushSound (k:=(546467326,false)) (pushSound (k:=(9162878718,false)) (pushSound (k:=(35008382,false)) (pushSound (k:=(546467774,false)) (pushSound (k:=(8678366,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3616) step5007) step7086) step3708) step7087) step4593) step7088) step1091) step7089) step7090) step5074) step7091) step7092) step7093) step7094) step7095) step7106) step7107) (by decide +kernel)

theorem step7109 : meaning (43532578814,false) :=
  row_sound (r:=⟨43532578814,false,[(19,0)]⟩)
    (pushSound (k:=(9172316158,true)) (emptySound) step7108) (by decide +kernel)

theorem step7115 : meaning (10637310,false) :=
  row_sound (r:=⟨10637310,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) FiniteStrategy.ThirteenCert.step44) (by decide +kernel)

theorem step7117 : meaning (44195838,true) :=
  row_sound (r:=⟨44195838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(10641406,false)) (pushSound (k:=(35807230,false)) (pushSound (k:=(42098686,false)) (pushSound (k:=(44064766,false)) (pushSound (k:=(44179454,false)) (pushSound (k:=(10637310,false)) (pushSound (k:=(44193790,false)) (pushSound (k:=(2251774,false)) (pushSound (k:=(10640894,false)) (pushSound (k:=(33709822,false)) (pushSound (k:=(139134,false)) (pushSound (k:=(8540094,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step523) FiniteStrategy.ThirteenCert.step249) FiniteStrategy.ThirteenCert.step54) FiniteStrategy.ThirteenCert.step754) FiniteStrategy.ThirteenCert.step1148) FiniteStrategy.ThirteenCert.step1964) step6507) FiniteStrategy.ThirteenCert.step1825) FiniteStrategy.ThirteenCert.step1601) step7115) FiniteStrategy.ThirteenCert.step1167) FiniteStrategy.ThirteenCert.step1538) step6725) step6611) FiniteStrategy.ThirteenCert.step1828) (by decide +kernel)

theorem step7118 : meaning (44720126,false) :=
  row_sound (r:=⟨44720126,false,[(19,0)]⟩)
    (pushSound (k:=(44195838,true)) (emptySound) step7117) (by decide +kernel)

theorem step7135 : meaning (37380094,false) :=
  row_sound (r:=⟨37380094,false,[(21,0)]⟩)
    (pushSound (k:=(35282942,true)) (emptySound) FiniteStrategy.ThirteenCert.step2440) (by decide +kernel)

theorem step7136 : meaning (45768702,true) :=
  row_sound (r:=⟨45768702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(21,15),(23,16),(25,17)]⟩)
    (pushSound (k:=(12214270,false)) (pushSound (k:=(37380094,false)) (pushSound (k:=(43671550,false)) (pushSound (k:=(44720126,false)) (pushSound (k:=(45244414,false)) (pushSound (k:=(45637630,false)) (pushSound (k:=(45752318,false)) (pushSound (k:=(12210174,false)) (pushSound (k:=(45766654,false)) (pushSound (k:=(2776062,false)) (pushSound (k:=(12213758,false)) (pushSound (k:=(35282686,false)) (pushSound (k:=(663422,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step2) FiniteStrategy.ThirteenCert.step249) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step1819) FiniteStrategy.ThirteenCert.step2398) FiniteStrategy.ThirteenCert.step431) FiniteStrategy.ThirteenCert.step2828) FiniteStrategy.ThirteenCert.step2952) FiniteStrategy.ThirteenCert.step606) step4784) FiniteStrategy.ThirteenCert.step1178) step5781) FiniteStrategy.ThirteenCert.step1800) step7118) FiniteStrategy.ThirteenCert.step2441) step7135) FiniteStrategy.ThirteenCert.step2858) (by decide +kernel)

theorem step7137 : meaning (94535311358,false) :=
  row_sound (r:=⟨94535311358,false,[(18,0)]⟩)
    (pushSound (k:=(45768702,true)) (emptySound) step7136) (by decide +kernel)

theorem step7138 : meaning (60175564798,false) :=
  row_sound (r:=⟨60175564798,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step7139 : meaning (103930429438,false) :=
  row_sound (r:=⟨103930429438,false,[(11,0)]⟩)
    (pushSound (k:=(69302253566,true)) (emptySound) step1215) (by decide +kernel)

theorem step7140 : meaning (35210821630,false) :=
  row_sound (r:=⟨35210821630,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step7141 : meaning (78160232446,false) :=
  row_sound (r:=⟨78160232446,false,[(12,0)]⟩)
    (pushSound (k:=(9172316158,true)) (emptySound) step7108) (by decide +kernel)

theorem step7142 : meaning (60978790398,false) :=
  row_sound (r:=⟨60978790398,false,[(10,0)]⟩)
    (pushSound (k:=(9404578814,true)) (emptySound) step4728) (by decide +kernel)

theorem step7143 : meaning (37511166,false) :=
  row_sound (r:=⟨37511166,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step7144 : meaning (34397241342,false) :=
  row_sound (r:=⟨34397241342,false,[(8,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step7145 : meaning (842563582,false) :=
  row_sound (r:=⟨842563582,false,[(11,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step7146 : meaning (842301438,false) :=
  row_sound (r:=⟨842301438,false,[(12,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step7147 : meaning (35200466942,false) :=
  row_sound (r:=⟨35200466942,false,[(14,0)]⟩)
    (pushSound (k:=(35405822,true)) (emptySound) step5763) (by decide +kernel)

theorem step7148 : meaning (103888486398,false) :=
  row_sound (r:=⟨103888486398,false,[(12,0)]⟩)
    (pushSound (k:=(3960830,true)) (emptySound) step5390) (by decide +kernel)

theorem step7149 : meaning (68756994046,false) :=
  row_sound (r:=⟨68756994046,false,[(18,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step7150 : meaning (37257214,false) :=
  row_sound (r:=⟨37257214,false,[(11,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step7151 : meaning (36995070,false) :=
  row_sound (r:=⟨36995070,false,[(12,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step7152 : meaning (34395160574,false) :=
  row_sound (r:=⟨34395160574,false,[(11,0)]⟩)
    (pushSound (k:=(35420158,true)) (emptySound) step6045) (by decide +kernel)

theorem step7153 : meaning (103083180030,false) :=
  row_sound (r:=⟨103083180030,false,[(12,0)]⟩)
    (pushSound (k:=(3960830,true)) (emptySound) step5390) (by decide +kernel)

theorem step7154 : meaning (37502974,false) :=
  row_sound (r:=⟨37502974,false,[(8,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step7155 : meaning (3964926,false) :=
  row_sound (r:=⟨3964926,false,[(12,0)]⟩)
    (pushSound (k:=(3960830,true)) (emptySound) step5390) (by decide +kernel)

theorem step7156 : meaning (37519358,true) :=
  row_sound (r:=⟨37519358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(21,16),(25,17)]⟩)
    (pushSound (k:=(3964926,false)) (pushSound (k:=(35422206,false)) (pushSound (k:=(36470782,false)) (pushSound (k:=(36995070,false)) (pushSound (k:=(37257214,false)) (pushSound (k:=(37502974,false)) (pushSound (k:=(37511166,false)) (pushSound (k:=(37515262,false)) (pushSound (k:=(37517310,false)) (pushSound (k:=(2915326,false)) (pushSound (k:=(3702270,false)) (pushSound (k:=(3964670,false)) (pushSound (k:=(35405694,false)) (pushSound (k:=(35155902,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5742) step5743) step4174) step5796) step5284) step1210) step5392) step7143) step7154) step7150) step7151) step5352) step5770) step7155) (by decide +kernel)

theorem step7157 : meaning (68756996094,false) :=
  row_sound (r:=⟨68756996094,false,[(36,0)]⟩)
    (pushSound (k:=(37519358,true)) (emptySound) step7156) (by decide +kernel)

theorem step7158 : meaning (34397257726,false) :=
  row_sound (r:=⟨34397257726,false,[(35,0)]⟩)
    (pushSound (k:=(37519358,true)) (emptySound) step7156) (by decide +kernel)

theorem step7159 : meaning (103116734462,true) :=
  row_sound (r:=⟨103116734462,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(21,16),(25,17),(35,18),(36,19)]⟩)
    (pushSound (k:=(34397257726,false)) (pushSound (k:=(68756996094,false)) (pushSound (k:=(103083180030,false)) (pushSound (k:=(34395160574,false)) (pushSound (k:=(36470782,false)) (pushSound (k:=(36995070,false)) (pushSound (k:=(37257214,false)) (pushSound (k:=(34397241342,false)) (pushSound (k:=(37511166,false)) (pushSound (k:=(37515262,false)) (pushSound (k:=(68756994046,false)) (pushSound (k:=(2915326,false)) (pushSound (k:=(3702270,false)) (pushSound (k:=(3964670,false)) (pushSound (k:=(35405694,false)) (pushSound (k:=(35155902,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5742) step5743) step4174) step5796) step5284) step7149) step5392) step7143) step7144) step7150) step7151) step5352) step7152) step7153) step7157) step7158) (by decide +kernel)

theorem step7160 : meaning (103653605374,false) :=
  row_sound (r:=⟨103653605374,false,[(29,0)]⟩)
    (pushSound (k:=(103116734462,true)) (emptySound) step7159) (by decide +kernel)

theorem step7161 : meaning (103385169918,false) :=
  row_sound (r:=⟨103385169918,false,[(28,0)]⟩)
    (pushSound (k:=(103116734462,true)) (emptySound) step7159) (by decide +kernel)

theorem step7162 : meaning (574128126,false) :=
  row_sound (r:=⟨574128126,false,[(11,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step7163 : meaning (573865982,false) :=
  row_sound (r:=⟨573865982,false,[(12,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step7164 : meaning (2629118,false) :=
  row_sound (r:=⟨2629118,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step7166 : meaning (794622,false) :=
  row_sound (r:=⟨794622,false,[(10,0)]⟩)
    (pushSound (k:=(793598,true)) (emptySound) step4990) (by decide +kernel)

theorem step7167 : meaning (2891774,true) :=
  row_sound (r:=⟨2891774,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(18,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(794622,false)) (pushSound (k:=(2367486,false)) (pushSound (k:=(2629630,false)) (pushSound (k:=(2887678,false)) (pushSound (k:=(2889726,false)) (pushSound (k:=(2890750,false)) (pushSound (k:=(2629118,false)) (pushSound (k:=(794366,false)) (pushSound (k:=(794494,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(7134,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step50) FiniteStrategy.ThirteenCert.step768) step4995) step4026) step7164) step4975) step4985) step5227) FiniteStrategy.ThirteenCert.step1294) step5407) step7166) (by decide +kernel)

end Sylver.RootExtensions
