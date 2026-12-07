import RootExtension38
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step9984 : meaning (550488670206,false) :=
  row_sound (r:=⟨550488670206,false,[(39,0)]⟩)
    (pushSound (k:=(732856318,true)) (emptySound) step9983) (by decide +kernel)

theorem step9985 : meaning (17912725502,false) :=
  row_sound (r:=⟨17912725502,false,[(34,0)]⟩)
    (pushSound (k:=(732856318,true)) (emptySound) step9983) (by decide +kernel)

theorem step9986 : meaning (567668539390,true) :=
  row_sound (r:=⟨567668539390,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(27,20),(29,21),(34,22),(39,23)]⟩)
    (pushSound (k:=(17912725502,false)) (pushSound (k:=(550488670206,false)) (pushSound (k:=(567131668478,false)) (pushSound (k:=(567534321662,false)) (pushSound (k:=(567634984958,false)) (pushSound (k:=(17895948286,false)) (pushSound (k:=(17904336894,false)) (pushSound (k:=(567666442238,false)) (pushSound (k:=(732332030,false)) (pushSound (k:=(550488408062,false)) (pushSound (k:=(732725246,false)) (pushSound (k:=(549951782910,false)) (pushSound (k:=(17375846398,false)) (pushSound (k:=(581857278,false)) (pushSound (k:=(17778505726,false)) (pushSound (k:=(567634983934,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(707690238,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(567498669022,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3901) step4730) step7018) step6663) step7681) step6649) step9725) step2862) step7682) step6259) step9957) step5360) step9970) step9971) step9972) step9973) step9853) step9974) step9975) step9124) step9984) step9985) (by decide +kernel)

theorem step9987 : meaning (2766758903806,false) :=
  row_sound (r:=⟨2766758903806,false,[(26,0)]⟩)
    (pushSound (k:=(567668539390,true)) (emptySound) step9986) (by decide +kernel)

theorem step9988 : meaning (2801117593598,false) :=
  row_sound (r:=⟨2801117593598,false,[(8,0)]⟩)
    (pushSound (k:=(51776487166,true)) (emptySound) step4382) (by decide +kernel)

theorem step9989 : meaning (188375038,false) :=
  row_sound (r:=⟨188375038,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step9990 : meaning (20592638,false) :=
  row_sound (r:=⟨20592638,false,[(10,0)]⟩)
    (pushSound (k:=(668670,true)) (emptySound) step1436) (by decide +kernel)

theorem step9992 : meaning (255344638,false) :=
  row_sound (r:=⟨255344638,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step9993 : meaning (254951422,false) :=
  row_sound (r:=⟨254951422,false,[(20,0)]⟩)
    (pushSound (k:=(253902846,true)) (emptySound) step6793) (by decide +kernel)

theorem step9994 : meaning (254427134,false) :=
  row_sound (r:=⟨254427134,false,[(19,0)]⟩)
    (pushSound (k:=(253902846,true)) (emptySound) step6793) (by decide +kernel)

theorem step9995 : meaning (671358,false) :=
  row_sound (r:=⟨671358,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step9996 : meaning (33701630,false) :=
  row_sound (r:=⟨33701630,false,[(10,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step9997 : meaning (34225918,true) :=
  row_sound (r:=⟨34225918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(17,11),(19,12),(25,13)]⟩)
    (pushSound (k:=(671486,false)) (pushSound (k:=(33701630,false)) (pushSound (k:=(540414,false)) (pushSound (k:=(34217726,false)) (pushSound (k:=(34221822,false)) (pushSound (k:=(145150,false)) (pushSound (k:=(670462,false)) (pushSound (k:=(539902,false)) (pushSound (k:=(671358,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(137950,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3610) FiniteStrategy.ThirteenCert.step276) step3660) step9995) step4024) step4687) step931) step3881) FiniteStrategy.ThirteenCert.step286) step3958) step9996) step6337) (by decide +kernel)

theorem step9998 : meaning (168443646,false) :=
  row_sound (r:=⟨168443646,false,[(27,0)]⟩)
    (pushSound (k:=(34225918,true)) (emptySound) step9997) (by decide +kernel)

theorem step9999 : meaning (34222078,false) :=
  row_sound (r:=⟨34222078,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step10000 : meaning (50995198,false) :=
  row_sound (r:=⟨50995198,false,[(10,0)]⟩)
    (pushSound (k:=(662526,true)) (emptySound) FiniteStrategy.ThirteenCert.step1139) (by decide +kernel)

theorem step10001 : meaning (252198910,false) :=
  row_sound (r:=⟨252198910,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step10002 : meaning (134364158,false) :=
  row_sound (r:=⟨134364158,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step10003 : meaning (145406,false) :=
  row_sound (r:=⟨145406,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step10004 : meaning (201474046,false) :=
  row_sound (r:=⟨201474046,false,[(13,0)]⟩)
    (pushSound (k:=(139262,true)) (emptySound) FiniteStrategy.ThirteenCert.step1163) (by decide +kernel)

theorem step10005 : meaning (33701886,true) :=
  row_sound (r:=⟨33701886,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(25,13)]⟩)
    (pushSound (k:=(147454,false)) (pushSound (k:=(33570814,false)) (pushSound (k:=(33693694,false)) (pushSound (k:=(33697790,false)) (pushSound (k:=(145406,false)) (pushSound (k:=(146430,false)) (pushSound (k:=(146942,false)) (pushSound (k:=(33701630,false)) (pushSound (k:=(147326,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3610) RootLocalSteps.step95) step4816) step6349) step9996) step6329) step6330) step10003) step4826) FiniteStrategy.ThirteenCert.step1164) step5330) step6334) (by decide +kernel)

theorem step10006 : meaning (167919614,false) :=
  row_sound (r:=⟨167919614,false,[(27,0)]⟩)
    (pushSound (k:=(33701886,true)) (emptySound) step10005) (by decide +kernel)

theorem step10007 : meaning (100810750,false) :=
  row_sound (r:=⟨100810750,false,[(26,0)]⟩)
    (pushSound (k:=(33701886,true)) (emptySound) step10005) (by decide +kernel)

theorem step10008 : meaning (235028478,true) :=
  row_sound (r:=⟨235028478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(25,13),(26,14),(27,15)]⟩)
    (pushSound (k:=(100810750,false)) (pushSound (k:=(167919614,false)) (pushSound (k:=(201474046,false)) (pushSound (k:=(234897406,false)) (pushSound (k:=(33693694,false)) (pushSound (k:=(33697790,false)) (pushSound (k:=(145406,false)) (pushSound (k:=(134364158,false)) (pushSound (k:=(67255806,false)) (pushSound (k:=(33701630,false)) (pushSound (k:=(147326,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3610) RootLocalSteps.step95) step4816) step6349) step9996) step6438) step10002) step10003) step4826) FiniteStrategy.ThirteenCert.step1164) step5411) step10004) step10006) step10007) (by decide +kernel)

theorem step10009 : meaning (235552766,false) :=
  row_sound (r:=⟨235552766,false,[(19,0)]⟩)
    (pushSound (k:=(235028478,true)) (emptySound) step10008) (by decide +kernel)

theorem step10010 : meaning (218775550,false) :=
  row_sound (r:=⟨218775550,false,[(26,0)]⟩)
    (pushSound (k:=(151666686,true)) (emptySound) step6343) (by decide +kernel)

theorem step10011 : meaning (185221118,false) :=
  row_sound (r:=⟨185221118,false,[(25,0)]⟩)
    (pushSound (k:=(151666686,true)) (emptySound) step6343) (by decide +kernel)

theorem step10012 : meaning (118112254,false) :=
  row_sound (r:=⟨118112254,false,[(8,0)]⟩)
    (pushSound (k:=(34225918,true)) (emptySound) step9997) (by decide +kernel)

theorem step10013 : meaning (252329982,true) :=
  row_sound (r:=⟨252329982,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(19,13),(24,14),(25,15),(26,16),(27,17)]⟩)
    (pushSound (k:=(118112254,false)) (pushSound (k:=(185221118,false)) (pushSound (k:=(218775550,false)) (pushSound (k:=(235552766,false)) (pushSound (k:=(251805694,false)) (pushSound (k:=(252198910,false)) (pushSound (k:=(50995198,false)) (pushSound (k:=(34222078,false)) (pushSound (k:=(17446910,false)) (pushSound (k:=(134888446,false)) (pushSound (k:=(67780094,false)) (pushSound (k:=(168443646,false)) (pushSound (k:=(84557694,false)) (pushSound (k:=(34222014,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3610) RootLocalSteps.step95) step3684) step3774) step9998) step8891) step6323) step6324) step9999) step10000) step10001) step6786) step10009) step10010) step10011) step10012) (by decide +kernel)

theorem step10014 : meaning (253378558,false) :=
  row_sound (r:=⟨253378558,false,[(20,0)]⟩)
    (pushSound (k:=(252329982,true)) (emptySound) step10013) (by decide +kernel)

theorem step10015 : meaning (238698494,false) :=
  row_sound (r:=⟨238698494,false,[(7,0)]⟩)
    (pushSound (k:=(203046782,true)) (emptySound) step3735) (by decide +kernel)

theorem step10016 : meaning (2764798,false) :=
  row_sound (r:=⟨2764798,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step10018 : meaning (220741630,false) :=
  row_sound (r:=⟨220741630,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step10019 : meaning (203440126,false) :=
  row_sound (r:=⟨203440126,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step10020 : meaning (69353470,false) :=
  row_sound (r:=⟨69353470,false,[(26,0)]⟩)
    (pushSound (k:=(2244606,true)) (emptySound) step6602) (by decide +kernel)

theorem step10021 : meaning (203571198,true) :=
  row_sound (r:=⟨203571198,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(21,13),(26,14),(27,15)]⟩)
    (pushSound (k:=(69353470,false)) (pushSound (k:=(136462334,false)) (pushSound (k:=(201474046,false)) (pushSound (k:=(203440126,false)) (pushSound (k:=(2236414,false)) (pushSound (k:=(2240510,false)) (pushSound (k:=(2242558,false)) (pushSound (k:=(136461310,false)) (pushSound (k:=(69352958,false)) (pushSound (k:=(2244350,false)) (pushSound (k:=(147326,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(2240238,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3606) RootLocalSteps.step95) step4816) step6349) step6267) step6268) step6781) step6600) step6601) FiniteStrategy.ThirteenCert.step1173) step10019) step10004) step6603) step10020) (by decide +kernel)

theorem step10022 : meaning (204095486,false) :=
  row_sound (r:=⟨204095486,false,[(19,0)]⟩)
    (pushSound (k:=(203571198,true)) (emptySound) step10021) (by decide +kernel)

theorem step10023 : meaning (220872702,true) :=
  row_sound (r:=⟨220872702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(19,13),(21,14),(24,15),(26,16),(27,17)]⟩)
    (pushSound (k:=(86654974,false)) (pushSound (k:=(153763838,false)) (pushSound (k:=(204095486,false)) (pushSound (k:=(218775550,false)) (pushSound (k:=(220348414,false)) (pushSound (k:=(220741630,false)) (pushSound (k:=(19537918,false)) (pushSound (k:=(2764798,false)) (pushSound (k:=(19544062,false)) (pushSound (k:=(136985598,false)) (pushSound (k:=(69877246,false)) (pushSound (k:=(136986366,false)) (pushSound (k:=(84557694,false)) (pushSound (k:=(667582,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(2240238,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3606) RootLocalSteps.step95) step6320) step3774) step6314) step9219) step6219) step1613) step10016) FiniteStrategy.ThirteenCert.step2639) step10018) step6291) step10010) step10022) step6345) step9220) (by decide +kernel)

theorem step10024 : meaning (221921278,false) :=
  row_sound (r:=⟨221921278,false,[(20,0)]⟩)
    (pushSound (k:=(220872702,true)) (emptySound) step10023) (by decide +kernel)

theorem step10025 : meaning (188366846,false) :=
  row_sound (r:=⟨188366846,false,[(7,0)]⟩)
    (pushSound (k:=(152715134,true)) (emptySound) step3770) (by decide +kernel)

theorem step10026 : meaning (121257982,false) :=
  row_sound (r:=⟨121257982,false,[(7,0)]⟩)
    (pushSound (k:=(85606270,true)) (emptySound) step3775) (by decide +kernel)

theorem step10027 : meaning (255475710,true) :=
  row_sound (r:=⟨255475710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(19,13),(20,14),(21,15),(24,16),(25,17),(26,18),(27,19)]⟩)
    (pushSound (k:=(121257982,false)) (pushSound (k:=(188366846,false)) (pushSound (k:=(221921278,false)) (pushSound (k:=(238698494,false)) (pushSound (k:=(253378558,false)) (pushSound (k:=(254427134,false)) (pushSound (k:=(254951422,false)) (pushSound (k:=(255344638,false)) (pushSound (k:=(54140926,false)) (pushSound (k:=(37367806,false)) (pushSound (k:=(20592638,false)) (pushSound (k:=(136985598,false)) (pushSound (k:=(70925822,false)) (pushSound (k:=(171589374,false)) (pushSound (k:=(219823998,false)) (pushSound (k:=(34222014,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(35794670,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3867) RootLocalSteps.step95) step3684) step3736) step3984) step6917) step6219) step9990) step4891) FiniteStrategy.ThirteenCert.step1147) step9992) step9993) step9994) step10014) step10015) step10024) step10025) step10026) (by decide +kernel)

theorem step10028 : meaning (34615214078,false) :=
  row_sound (r:=⟨34615214078,false,[(35,0)]⟩)
    (pushSound (k:=(255475710,true)) (emptySound) step10027) (by decide +kernel)

theorem step10029 : meaning (792231934,false) :=
  row_sound (r:=⟨792231934,false,[(13,0)]⟩)
    (pushSound (k:=(188243966,true)) (emptySound) step8427) (by decide +kernel)

theorem step10030 : meaning (68317118,false) :=
  row_sound (r:=⟨68317118,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step10031 : meaning (540180222,false) :=
  row_sound (r:=⟨540180222,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step10041 : meaning (154296318,false) :=
  row_sound (r:=⟨154296318,false,[(27,0)]⟩)
    (pushSound (k:=(20078590,true)) (emptySound) FiniteStrategy.ThirteenCert.step2798) (by decide +kernel)

theorem step10042 : meaning (1195646,false) :=
  row_sound (r:=⟨1195646,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step10043 : meaning (3161342,false) :=
  row_sound (r:=⟨3161342,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step10044 : meaning (2240254,false) :=
  row_sound (r:=⟨2240254,false,[(13,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) FiniteStrategy.ThirteenCert.step212) (by decide +kernel)

theorem step10045 : meaning (3161854,false) :=
  row_sound (r:=⟨3161854,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step10046 : meaning (1195774,false) :=
  row_sound (r:=⟨1195774,false,[(10,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step10047 : meaning (3292926,true) :=
  row_sound (r:=⟨3292926,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(17,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1195774,false)) (pushSound (k:=(2244350,false)) (pushSound (k:=(3161854,false)) (pushSound (k:=(1187582,false)) (pushSound (k:=(2240254,false)) (pushSound (k:=(3290878,false)) (pushSound (k:=(2243326,false)) (pushSound (k:=(3161342,false)) (pushSound (k:=(1195646,false)) (pushSound (k:=(143038,false)) (pushSound (k:=(137950,false)) (pushSound (k:=(2240238,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3606) FiniteStrategy.ThirteenCert.step276) step3658) step10042) step10043) step3835) step798) step10044) FiniteStrategy.ThirteenCert.step350) step10045) step6267) step10046) (by decide +kernel)

theorem step10048 : meaning (221396990,false) :=
  row_sound (r:=⟨221396990,false,[(8,0)]⟩)
    (pushSound (k:=(3292926,true)) (emptySound) step10047) (by decide +kernel)

theorem step10049 : meaning (758153214,false) :=
  row_sound (r:=⟨758153214,false,[(24,0)]⟩)
    (pushSound (k:=(741375998,true)) (emptySound) step7648) (by decide +kernel)

theorem step10050 : meaning (539131646,false) :=
  row_sound (r:=⟨539131646,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step10051 : meaning (539127806,false) :=
  row_sound (r:=⟨539127806,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step10052 : meaning (689995774,false) :=
  row_sound (r:=⟨689995774,false,[(11,0)]⟩)
    (pushSound (k:=(18905086,true)) (emptySound) step896) (by decide +kernel)

theorem step10053 : meaning (688029694,false) :=
  row_sound (r:=⟨688029694,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10054 : meaning (555909118,false) :=
  row_sound (r:=⟨555909118,false,[(29,0)]⟩)
    (pushSound (k:=(19038206,true)) (emptySound) step6627) (by decide +kernel)

theorem step10055 : meaning (690126846,true) :=
  row_sound (r:=⟨690126846,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(21,14),(24,15),(27,16),(29,17)]⟩)
    (pushSound (k:=(153255934,false)) (pushSound (k:=(555909118,false)) (pushSound (k:=(673349630,false)) (pushSound (k:=(688029694,false)) (pushSound (k:=(689995774,false)) (pushSound (k:=(153239550,false)) (pushSound (k:=(153247742,false)) (pushSound (k:=(539127806,false)) (pushSound (k:=(19036158,false)) (pushSound (k:=(153254910,false)) (pushSound (k:=(2260478,false)) (pushSound (k:=(539131646,false)) (pushSound (k:=(16924542,false)) (pushSound (k:=(159678,false)) (pushSound (k:=(162782,false)) (pushSound (k:=(2256622,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3613) RootLocalSteps.step97) step4886) step6266) step10050) step6587) step6221) step1185) step10051) step6620) step6621) step10052) step10053) step9963) step10054) step6629) (by decide +kernel)

theorem step10056 : meaning (757235710,false) :=
  row_sound (r:=⟨757235710,false,[(26,0)]⟩)
    (pushSound (k:=(690126846,true)) (emptySound) step10055) (by decide +kernel)

theorem step10057 : meaning (756187134,false) :=
  row_sound (r:=⟨756187134,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10058 : meaning (741507070,false) :=
  row_sound (r:=⟨741507070,false,[(17,0)]⟩)
    (pushSound (k:=(741375998,true)) (emptySound) step7648) (by decide +kernel)

theorem step10059 : meaning (691175422,false) :=
  row_sound (r:=⟨691175422,false,[(9,0)]⟩)
    (pushSound (k:=(540179966,true)) (emptySound) step6915) (by decide +kernel)

theorem step10060 : meaning (624066558,false) :=
  row_sound (r:=⟨624066558,false,[(13,0)]⟩)
    (pushSound (k:=(20078590,true)) (emptySound) FiniteStrategy.ThirteenCert.step2798) (by decide +kernel)

theorem step10061 : meaning (221413374,false) :=
  row_sound (r:=⟨221413374,false,[(9,0)]⟩)
    (pushSound (k:=(70417918,true)) (emptySound) step6924) (by decide +kernel)

theorem step10062 : meaning (758284286,true) :=
  row_sound (r:=⟨758284286,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(20,14),(21,15),(24,16),(26,17),(27,18),(29,19)]⟩)
    (pushSound (k:=(221413374,false)) (pushSound (k:=(624066558,false)) (pushSound (k:=(691175422,false)) (pushSound (k:=(741507070,false)) (pushSound (k:=(756187134,false)) (pushSound (k:=(757235710,false)) (pushSound (k:=(758153214,false)) (pushSound (k:=(221396990,false)) (pushSound (k:=(154296318,false)) (pushSound (k:=(607285246,false)) (pushSound (k:=(20084734,false)) (pushSound (k:=(153254910,false)) (pushSound (k:=(607288830,false)) (pushSound (k:=(540180222,false)) (pushSound (k:=(152190846,false)) (pushSound (k:=(68317118,false)) (pushSound (k:=(162782,false)) (pushSound (k:=(2256622,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3613) RootLocalSteps.step97) step10030) step3761) step10031) step4589) step6221) step1117) step4865) step10041) step10048) step10049) step10056) step10057) step10058) step10059) step10060) step10061) (by decide +kernel)

theorem step10063 : meaning (791838718,false) :=
  row_sound (r:=⟨791838718,false,[(25,0)]⟩)
    (pushSound (k:=(758284286,true)) (emptySound) step10062) (by decide +kernel)

theorem step10064 : meaning (791314430,false) :=
  row_sound (r:=⟨791314430,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step10065 : meaning (35150004222,false) :=
  row_sound (r:=⟨35150004222,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10066 : meaning (35135324158,false) :=
  row_sound (r:=⟨35135324158,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step10067 : meaning (35118546942,false) :=
  row_sound (r:=⟨35118546942,false,[(12,0)]⟩)
    (pushSound (k:=(607809534,true)) (emptySound) step4879) (by decide +kernel)

theorem step10068 : meaning (35084992510,false) :=
  row_sound (r:=⟨35084992510,false,[(7,0)]⟩)
    (pushSound (k:=(152715134,true)) (emptySound) step3770) (by decide +kernel)

theorem step10069 : meaning (35017883646,false) :=
  row_sound (r:=⟨35017883646,false,[(7,0)]⟩)
    (pushSound (k:=(85606270,true)) (emptySound) step3775) (by decide +kernel)

theorem step10070 : meaning (792363006,false) :=
  row_sound (r:=⟨792363006,false,[(9,0)]⟩)
    (pushSound (k:=(607813118,true)) (emptySound) step6926) (by decide +kernel)

theorem step10071 : meaning (35152101374,true) :=
  row_sound (r:=⟨35152101374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(20,15),(21,16),(24,17),(25,18),(26,19),(27,20),(29,21),(35,22)]⟩)
    (pushSound (k:=(792363006,false)) (pushSound (k:=(34615230462,false)) (pushSound (k:=(35017883646,false)) (pushSound (k:=(35084992510,false)) (pushSound (k:=(35118546942,false)) (pushSound (k:=(35135324158,false)) (pushSound (k:=(35150004222,false)) (pushSound (k:=(791314430,false)) (pushSound (k:=(791838718,false)) (pushSound (k:=(792231934,false)) (pushSound (k:=(34615214078,false)) (pushSound (k:=(188375038,false)) (pushSound (k:=(641363966,false)) (pushSound (k:=(34413901822,false)) (pushSound (k:=(690650110,false)) (pushSound (k:=(34967551486,false)) (pushSound (k:=(35068215038,false)) (pushSound (k:=(219823998,false)) (pushSound (k:=(102395838,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(572681966,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3981) RootLocalSteps.step92) step4899) step3736) step4229) step6927) step8500) step9110) step4880) step9989) step10028) step10029) step10063) step10064) step10065) step10066) step10067) step10068) step10069) step8740) step10070) (by decide +kernel)

theorem step10072 : meaning (2320074964990,false) :=
  row_sound (r:=⟨2320074964990,false,[(18,0)]⟩)
    (pushSound (k:=(35152101374,true)) (emptySound) step10071) (by decide +kernel)

theorem step10073 : meaning (2320066576382,false) :=
  row_sound (r:=⟨2320066576382,false,[(10,0)]⟩)
    (pushSound (k:=(682523646,true)) (emptySound) step7385) (by decide +kernel)

theorem step10074 : meaning (670782357502,false) :=
  row_sound (r:=⟨670782357502,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10075 : meaning (670748803070,false) :=
  row_sound (r:=⟨670748803070,false,[(9,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step10076 : meaning (2869302296574,false) :=
  row_sound (r:=⟨2869302296574,false,[(18,0)]⟩)
    (pushSound (k:=(2783402688510,true)) (emptySound) step9185) (by decide +kernel)

theorem step10077 : meaning (2852659298302,false) :=
  row_sound (r:=⟨2852659298302,false,[(7,0)]⟩)
    (pushSound (k:=(253640574,true)) (emptySound) step3783) (by decide +kernel)

theorem step10078 : meaning (2749042933758,false) :=
  row_sound (r:=⟨2749042933758,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10079 : meaning (2199823876094,false) :=
  row_sound (r:=⟨2199823876094,false,[(11,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step10080 : meaning (550556041214,false) :=
  row_sound (r:=⟨550556041214,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10081 : meaning (673873662,false) :=
  row_sound (r:=⟨673873662,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step10082 : meaning (615149566,false) :=
  row_sound (r:=⟨615149566,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step10083 : meaning (766017534,false) :=
  row_sound (r:=⟨766017534,false,[(11,0)]⟩)
    (pushSound (k:=(27817982,true)) (emptySound) step6308) (by decide +kernel)

theorem step10084 : meaning (765624318,false) :=
  row_sound (r:=⟨765624318,false,[(11,0)]⟩)
    (pushSound (k:=(27424766,true)) (emptySound) step9238) (by decide +kernel)

theorem step10085 : meaning (764051454,false) :=
  row_sound (r:=⟨764051454,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10086 : meaning (757759998,false) :=
  row_sound (r:=⟨757759998,false,[(14,0)]⟩)
    (pushSound (k:=(220872702,true)) (emptySound) step10023) (by decide +kernel)

theorem step10087 : meaning (749371390,false) :=
  row_sound (r:=⟨749371390,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step10088 : meaning (550454853630,false) :=
  row_sound (r:=⟨550454853630,false,[(14,0)]⟩)
    (pushSound (k:=(162152446,true)) (emptySound) step6359) (by decide +kernel)

theorem step10089 : meaning (550387744766,false) :=
  row_sound (r:=⟨550387744766,false,[(14,0)]⟩)
    (pushSound (k:=(95043582,true)) (emptySound) step9224) (by decide +kernel)

theorem step10090 : meaning (766148606,false) :=
  row_sound (r:=⟨766148606,false,[(10,0)]⟩)
    (pushSound (k:=(699038718,true)) (emptySound) step9721) (by decide +kernel)

theorem step10091 : meaning (550521962494,true) :=
  row_sound (r:=⟨550521962494,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(21,15),(23,16),(24,17),(26,18),(27,19),(29,20),(39,21)]⟩)
    (pushSound (k:=(766148606,false)) (pushSound (k:=(549985091582,false)) (pushSound (k:=(550387744766,false)) (pushSound (k:=(550454853630,false)) (pushSound (k:=(749371390,false)) (pushSound (k:=(757759998,false)) (pushSound (k:=(764051454,false)) (pushSound (k:=(765624318,false)) (pushSound (k:=(766017534,false)) (pushSound (k:=(229261310,false)) (pushSound (k:=(162160638,false)) (pushSound (k:=(615149566,false)) (pushSound (k:=(27949054,false)) (pushSound (k:=(550454852606,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(673873662,false)) (pushSound (k:=(84557694,false)) (pushSound (k:=(545943486,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(2256622,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3613) RootLocalSteps.step92) step7918) step3774) step10081) step6362) step9722) step6363) step10082) step6265) step6305) step10083) step10084) step10085) step10086) step10087) step10088) step10089) step6372) step10090) (by decide +kernel)

theorem step10092 : meaning (2749578772478,false) :=
  row_sound (r:=⟨2749578772478,false,[(25,0)]⟩)
    (pushSound (k:=(550521962494,true)) (emptySound) step10091) (by decide +kernel)

theorem step10093 : meaning (2199821910014,false) :=
  row_sound (r:=⟨2199821910014,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10094 : meaning (2199807229950,false) :=
  row_sound (r:=⟨2199807229950,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step10095 : meaning (550523011070,false) :=
  row_sound (r:=⟨550523011070,false,[(20,0)]⟩)
    (pushSound (k:=(550521962494,true)) (emptySound) step10091) (by decide +kernel)

theorem step10096 : meaning (550489456638,false) :=
  row_sound (r:=⟨550489456638,false,[(7,0)]⟩)
    (pushSound (k:=(152715134,true)) (emptySound) step3770) (by decide +kernel)

theorem step10097 : meaning (2749445603326,false) :=
  row_sound (r:=⟨2749445603326,false,[(7,0)]⟩)
    (pushSound (k:=(85606270,true)) (emptySound) step3775) (by decide +kernel)

theorem step10098 : meaning (2199824007166,false) :=
  row_sound (r:=⟨2199824007166,false,[(10,0)]⟩)
    (pushSound (k:=(699038718,true)) (emptySound) step9721) (by decide +kernel)

theorem step10099 : meaning (550556565502,false) :=
  row_sound (r:=⟨550556565502,false,[(12,0)]⟩)
    (pushSound (k:=(649752574,true)) (emptySound) step4915) (by decide +kernel)

theorem step10100 : meaning (2749579821054,true) :=
  row_sound (r:=⟨2749579821054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(26,20),(27,21),(29,22),(39,23),(41,24)]⟩)
    (pushSound (k:=(550556565502,false)) (pushSound (k:=(2199824007166,false)) (pushSound (k:=(2749042950142,false)) (pushSound (k:=(2749445603326,false)) (pushSound (k:=(550489456638,false)) (pushSound (k:=(550523011070,false)) (pushSound (k:=(2199807229950,false)) (pushSound (k:=(792363006,false)) (pushSound (k:=(2199821910014,false)) (pushSound (k:=(2749578772478,false)) (pushSound (k:=(550556041214,false)) (pushSound (k:=(2199823876094,false)) (pushSound (k:=(2749042933758,false)) (pushSound (k:=(196763646,false)) (pushSound (k:=(2199673008126,false)) (pushSound (k:=(62552062,false)) (pushSound (k:=(550454852606,false)) (pushSound (k:=(616201726,false)) (pushSound (k:=(708476670,false)) (pushSound (k:=(219823998,false)) (pushSound (k:=(647655358,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(572681966,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3981) RootLocalSteps.step92) step4907) step3736) step4002) step7606) step9722) step3272) step4916) step8725) step10078) step10079) step10080) step10092) step10093) step10070) step10094) step10095) step10096) step10097) step9183) step10098) step10099) (by decide +kernel)

theorem step10101 : meaning (2835479429118,false) :=
  row_sound (r:=⟨2835479429118,false,[(18,0)]⟩)
    (pushSound (k:=(2749579821054,true)) (emptySound) step10100) (by decide +kernel)

theorem step10102 : meaning (2801119690750,false) :=
  row_sound (r:=⟨2801119690750,false,[(11,0)]⟩)
    (pushSound (k:=(52139292670,true)) (emptySound) step3580) (by decide +kernel)

theorem step10103 : meaning (17955716862,false) :=
  row_sound (r:=⟨17955716862,false,[(29,0)]⟩)
    (pushSound (k:=(17418845950,true)) (emptySound) step4331) (by decide +kernel)

theorem step10104 : meaning (17879170046,false) :=
  row_sound (r:=⟨17879170046,false,[(18,0)]⟩)
    (pushSound (k:=(699038718,true)) (emptySound) step9721) (by decide +kernel)

theorem step10105 : meaning (2216467251198,false) :=
  row_sound (r:=⟨2216467251198,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10106 : meaning (2268543614974,false) :=
  row_sound (r:=⟨2268543614974,false,[(5,0)]⟩)
    (pushSound (k:=(562854878,true)) (emptySound) step4935) (by decide +kernel)

theorem step10107 : meaning (69519966206,false) :=
  row_sound (r:=⟨69519966206,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10108 : meaning (260980734,false) :=
  row_sound (r:=⟨260980734,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10109 : meaning (797736958,false) :=
  row_sound (r:=⟨797736958,false,[(5,0)]⟩)
    (pushSound (k:=(562854878,true)) (emptySound) step4935) (by decide +kernel)

theorem step10110 : meaning (797605886,false) :=
  row_sound (r:=⟨797605886,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step10111 : meaning (797343742,false) :=
  row_sound (r:=⟨797343742,false,[(8,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step10112 : meaning (17969348606,false) :=
  row_sound (r:=⟨17969348606,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step10113 : meaning (17960959998,false) :=
  row_sound (r:=⟨17960959998,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step10114 : meaning (17944182782,false) :=
  row_sound (r:=⟨17944182782,false,[(12,0)]⟩)
    (pushSound (k:=(613314558,true)) (emptySound) step7920) (by decide +kernel)

theorem step10115 : meaning (17910628350,false) :=
  row_sound (r:=⟨17910628350,false,[(12,0)]⟩)
    (pushSound (k:=(579760126,true)) (emptySound) step7690) (by decide +kernel)

theorem step10116 : meaning (17440866302,false) :=
  row_sound (r:=⟨17440866302,false,[(12,0)]⟩)
    (pushSound (k:=(109998078,true)) (emptySound) step6474) (by decide +kernel)

theorem step10117 : meaning (797868030,false) :=
  row_sound (r:=⟨797868030,false,[(10,0)]⟩)
    (pushSound (k:=(697203710,true)) (emptySound) step8267) (by decide +kernel)

theorem step10118 : meaning (17977737214,true) :=
  row_sound (r:=⟨17977737214,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(23,16),(24,17),(25,18),(26,19),(27,20),(29,21),(34,22)]⟩)
    (pushSound (k:=(797868030,false)) (pushSound (k:=(17440866302,false)) (pushSound (k:=(17843519486,false)) (pushSound (k:=(17910628350,false)) (pushSound (k:=(17944182782,false)) (pushSound (k:=(17960959998,false)) (pushSound (k:=(17969348606,false)) (pushSound (k:=(797343742,false)) (pushSound (k:=(797605886,false)) (pushSound (k:=(797736958,false)) (pushSound (k:=(260980734,false)) (pushSound (k:=(193880062,false)) (pushSound (k:=(646868990,false)) (pushSound (k:=(17776408574,false)) (pushSound (k:=(17877072894,false)) (pushSound (k:=(76185086,false)) (pushSound (k:=(17415700222,false)) (pushSound (k:=(118374270,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(17742855134,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step4774) step7018) step3778) step4378) step6896) step8269) step9754) step9745) step8273) step10108) step10109) step10110) step10111) step10112) step10113) step10114) step10115) step9772) step10116) step10117) (by decide +kernel)

theorem step10119 : meaning (2217003089918,false) :=
  row_sound (r:=⟨2217003089918,false,[(21,0)]⟩)
    (pushSound (k:=(17977737214,true)) (emptySound) step10118) (by decide +kernel)

theorem step10120 : meaning (2217002041342,false) :=
  row_sound (r:=⟨2217002041342,false,[(9,0)]⟩)
    (pushSound (k:=(614104574,true)) (emptySound) step6900) (by decide +kernel)

theorem step10121 : meaning (2285715226622,false) :=
  row_sound (r:=⟨2285715226622,false,[(9,0)]⟩)
    (pushSound (k:=(607813118,true)) (emptySound) step6926) (by decide +kernel)

theorem step10122 : meaning (2285706838014,false) :=
  row_sound (r:=⟨2285706838014,false,[(10,0)]⟩)
    (pushSound (k:=(682523646,true)) (emptySound) step7385) (by decide +kernel)

theorem step10123 : meaning (86666805246,false) :=
  row_sound (r:=⟨86666805246,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10124 : meaning (86633250814,false) :=
  row_sound (r:=⟨86633250814,false,[(9,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step10125 : meaning (2199672221694,false) :=
  row_sound (r:=⟨2199672221694,false,[(13,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step10126 : meaning (128860158,false) :=
  row_sound (r:=⟨128860158,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10127 : meaning (2199688871934,false) :=
  row_sound (r:=⟨2199688871934,false,[(5,0)]⟩)
    (pushSound (k:=(562854878,true)) (emptySound) step4935) (by decide +kernel)

theorem step10128 : meaning (2199688740862,false) :=
  row_sound (r:=⟨2199688740862,false,[(19,0)]⟩)
    (pushSound (k:=(664961022,true)) (emptySound) step9240) (by decide +kernel)

theorem step10129 : meaning (665223166,false) :=
  row_sound (r:=⟨665223166,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step10130 : meaning (2216860483582,false) :=
  row_sound (r:=⟨2216860483582,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step10131 : meaning (2216852094974,false) :=
  row_sound (r:=⟨2216852094974,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step10132 : meaning (17812062206,false) :=
  row_sound (r:=⟨17812062206,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10133 : meaning (581599230,false) :=
  row_sound (r:=⟨581599230,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step10134 : meaning (581337086,false) :=
  row_sound (r:=⟨581337086,false,[(29,0)]⟩)
    (pushSound (k:=(44466174,true)) (emptySound) step7351) (by decide +kernel)

theorem step10135 : meaning (17759633406,false) :=
  row_sound (r:=⟨17759633406,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step10136 : meaning (17753341950,false) :=
  row_sound (r:=⟨17753341950,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step10137 : meaning (17728176126,false) :=
  row_sound (r:=⟨17728176126,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10138 : meaning (581861374,false) :=
  row_sound (r:=⟨581861374,false,[(11,0)]⟩)
    (pushSound (k:=(581859326,true)) (emptySound) step1488) (by decide +kernel)

theorem step10139 : meaning (17761730558,true) :=
  row_sound (r:=⟨17761730558,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(29,19),(34,20)]⟩)
    (pushSound (k:=(581861374,false)) (pushSound (k:=(17224859646,false)) (pushSound (k:=(17728176126,false)) (pushSound (k:=(17753341950,false)) (pushSound (k:=(17759633406,false)) (pushSound (k:=(581337086,false)) (pushSound (k:=(581599230,false)) (pushSound (k:=(581730302,false)) (pushSound (k:=(44974078,false)) (pushSound (k:=(17224851454,false)) (pushSound (k:=(581857278,false)) (pushSound (k:=(17761728510,false)) (pushSound (k:=(548305918,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(573472510,false)) (pushSound (k:=(34488190,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(9337822,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3901) step4716) step7018) step6486) step9933) step6649) step4746) step7238) step7682) step7022) step7344) step5347) step10133) step10134) step10135) step10136) step10137) step6750) step10138) (by decide +kernel)

theorem step10140 : meaning (17778507774,false) :=
  row_sound (r:=⟨17778507774,false,[(24,0)]⟩)
    (pushSound (k:=(17761730558,true)) (emptySound) step10139) (by decide +kernel)

theorem step10141 : meaning (17283579646,false) :=
  row_sound (r:=⟨17283579646,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step10142 : meaning (128745470,false) :=
  row_sound (r:=⟨128745470,false,[(11,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step10143 : meaning (128614398,false) :=
  row_sound (r:=⟨128614398,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step10144 : meaning (128352254,false) :=
  row_sound (r:=⟨128352254,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step10145 : meaning (17306648574,false) :=
  row_sound (r:=⟨17306648574,false,[(12,0)]⟩)
    (pushSound (k:=(109998078,true)) (emptySound) step6474) (by decide +kernel)

theorem step10146 : meaning (17291968510,false) :=
  row_sound (r:=⟨17291968510,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step10147 : meaning (17275191294,false) :=
  row_sound (r:=⟨17275191294,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10148 : meaning (128876542,false) :=
  row_sound (r:=⟨128876542,false,[(26,0)]⟩)
    (pushSound (k:=(61767678,true)) (emptySound) step6758) (by decide +kernel)

theorem step10149 : meaning (17308745726,true) :=
  row_sound (r:=⟨17308745726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(34,21)]⟩)
    (pushSound (k:=(128876542,false)) (pushSound (k:=(17241636862,false)) (pushSound (k:=(17275191294,false)) (pushSound (k:=(17291968510,false)) (pushSound (k:=(17300357118,false)) (pushSound (k:=(17306648574,false)) (pushSound (k:=(128352254,false)) (pushSound (k:=(128614398,false)) (pushSound (k:=(128745470,false)) (pushSound (k:=(128860158,false)) (pushSound (k:=(17241628670,false)) (pushSound (k:=(112095230,false)) (pushSound (k:=(17241634814,false)) (pushSound (k:=(17208081406,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(17283579646,false)) (pushSound (k:=(118374270,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step3778) step10141) step6362) step4753) step2882) step7504) step6666) step10126) step10142) step10143) step10144) step10145) step9037) step10146) step10147) step6760) step10148) (by decide +kernel)

theorem step10150 : meaning (2216332001278,false) :=
  row_sound (r:=⟨2216332001278,false,[(41,0)]⟩)
    (pushSound (k:=(17308745726,true)) (emptySound) step10149) (by decide +kernel)

theorem step10151 : meaning (2199689003006,false) :=
  row_sound (r:=⟨2199689003006,false,[(10,0)]⟩)
    (pushSound (k:=(565083134,true)) (emptySound) step4760) (by decide +kernel)

theorem step10152 : meaning (17845616638,false) :=
  row_sound (r:=⟨17845616638,false,[(29,0)]⟩)
    (pushSound (k:=(17308745726,true)) (emptySound) step10149) (by decide +kernel)

theorem step10153 : meaning (2216868872190,true) :=
  row_sound (r:=⟨2216868872190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(29,21),(34,22),(41,23)]⟩)
    (pushSound (k:=(17845616638,false)) (pushSound (k:=(2199689003006,false)) (pushSound (k:=(2216332001278,false)) (pushSound (k:=(17778507774,false)) (pushSound (k:=(17812062206,false)) (pushSound (k:=(2216852094974,false)) (pushSound (k:=(2216860483582,false)) (pushSound (k:=(17843519486,false)) (pushSound (k:=(665223166,false)) (pushSound (k:=(2199688740862,false)) (pushSound (k:=(2199688871934,false)) (pushSound (k:=(128860158,false)) (pushSound (k:=(17241628670,false)) (pushSound (k:=(2199672221694,false)) (pushSound (k:=(17778505726,false)) (pushSound (k:=(17744952318,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(17820450558,false)) (pushSound (k:=(118374270,false)) (pushSound (k:=(579497918,false)) (pushSound (k:=(17742855134,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3901) step4774) step7018) step3778) step4423) step6362) step4762) step2862) step10125) step6666) step10126) step10127) step10128) step10129) step9772) step10130) step10131) step10132) step10140) step10150) step10151) step10152) (by decide +kernel)

theorem step10154 : meaning (2285589397502,false) :=
  row_sound (r:=⟨2285589397502,false,[(20,0)]⟩)
    (pushSound (k:=(2216868872190,true)) (emptySound) step10153) (by decide +kernel)

theorem step10155 : meaning (2285186744318,false) :=
  row_sound (r:=⟨2285186744318,false,[(9,0)]⟩)
    (pushSound (k:=(79330814,true)) (emptySound) step7295) (by decide +kernel)

theorem step10156 : meaning (2268543746046,false) :=
  row_sound (r:=⟨2268543746046,false,[(7,0)]⟩)
    (pushSound (k:=(253640574,true)) (emptySound) step3783) (by decide +kernel)

theorem step10157 : meaning (17443995646,false) :=
  row_sound (r:=⟨17443995646,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10158 : meaning (800751614,false) :=
  row_sound (r:=⟨800751614,false,[(10,0)]⟩)
    (pushSound (k:=(699038718,true)) (emptySound) step9721) (by decide +kernel)

theorem step10159 : meaning (800489470,false) :=
  row_sound (r:=⟨800489470,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10160 : meaning (17979834366,false) :=
  row_sound (r:=⟨17979834366,false,[(21,0)]⟩)
    (pushSound (k:=(17977737214,true)) (emptySound) step10118) (by decide +kernel)

theorem step10161 : meaning (17978785790,false) :=
  row_sound (r:=⟨17978785790,false,[(9,0)]⟩)
    (pushSound (k:=(614104574,true)) (emptySound) step6900) (by decide +kernel)

theorem step10162 : meaning (17972494334,false) :=
  row_sound (r:=⟨17972494334,false,[(9,0)]⟩)
    (pushSound (k:=(607813118,true)) (emptySound) step6926) (by decide +kernel)

theorem step10163 : meaning (17964105726,false) :=
  row_sound (r:=⟨17964105726,false,[(10,0)]⟩)
    (pushSound (k:=(682523646,true)) (emptySound) step7385) (by decide +kernel)

theorem step10164 : meaning (17947328510,false) :=
  row_sound (r:=⟨17947328510,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10165 : meaning (17913774078,false) :=
  row_sound (r:=⟨17913774078,false,[(9,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step10166 : meaning (17225900030,false) :=
  row_sound (r:=⟨17225900030,false,[(18,0)]⟩)
    (pushSound (k:=(45768702,true)) (emptySound) step7136) (by decide +kernel)

theorem step10167 : meaning (17293000702,false) :=
  row_sound (r:=⟨17293000702,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10168 : meaning (649756670,false) :=
  row_sound (r:=⟨649756670,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step10169 : meaning (649494526,false) :=
  row_sound (r:=⟨649494526,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10170 : meaning (17828839422,false) :=
  row_sound (r:=⟨17828839422,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step10171 : meaning (17827790846,false) :=
  row_sound (r:=⟨17827790846,false,[(9,0)]⟩)
    (pushSound (k:=(614104574,true)) (emptySound) step6900) (by decide +kernel)

theorem step10172 : meaning (17821499390,false) :=
  row_sound (r:=⟨17821499390,false,[(10,0)]⟩)
    (pushSound (k:=(539917310,true)) (emptySound) step4745) (by decide +kernel)

theorem step10173 : meaning (17796333566,false) :=
  row_sound (r:=⟨17796333566,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10174 : meaning (17762779134,false) :=
  row_sound (r:=⟨17762779134,false,[(9,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step10175 : meaning (17293017086,false) :=
  row_sound (r:=⟨17293017086,false,[(10,0)]⟩)
    (pushSound (k:=(11435006,true)) (emptySound) step6225) (by decide +kernel)

theorem step10176 : meaning (650018814,false) :=
  row_sound (r:=⟨650018814,false,[(8,0)]⟩)
    (pushSound (k:=(641629950,true)) (emptySound) step4240) (by decide +kernel)

theorem step10177 : meaning (17829887998,true) :=
  row_sound (r:=⟨17829887998,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(26,20),(29,21),(34,22)]⟩)
    (pushSound (k:=(650018814,false)) (pushSound (k:=(17293017086,false)) (pushSound (k:=(17762779134,false)) (pushSound (k:=(17796333566,false)) (pushSound (k:=(17821499390,false)) (pushSound (k:=(17827790846,false)) (pushSound (k:=(17828839422,false)) (pushSound (k:=(649494526,false)) (pushSound (k:=(649756670,false)) (pushSound (k:=(649887742,false)) (pushSound (k:=(17293000702,false)) (pushSound (k:=(17225900030,false)) (pushSound (k:=(650014718,false)) (pushSound (k:=(17762777086,false)) (pushSound (k:=(548305918,false)) (pushSound (k:=(616201726,false)) (pushSound (k:=(17821499134,false)) (pushSound (k:=(102645630,false)) (pushSound (k:=(647655358,false)) (pushSound (k:=(9337822,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step4716) step4907) step7585) step4425) step7606) step4746) step2719) step7510) step10166) step10167) step5812) step10168) step10169) step10170) step10171) step10172) step10173) step10174) step10175) step10176) (by decide +kernel)

theorem step10178 : meaning (17846665214,false) :=
  row_sound (r:=⟨17846665214,false,[(24,0)]⟩)
    (pushSound (k:=(17829887998,true)) (emptySound) step10177) (by decide +kernel)

theorem step10179 : meaning (17444012030,false) :=
  row_sound (r:=⟨17444012030,false,[(9,0)]⟩)
    (pushSound (k:=(79330814,true)) (emptySound) step7295) (by decide +kernel)

theorem step10180 : meaning (801013758,false) :=
  row_sound (r:=⟨801013758,false,[(7,0)]⟩)
    (pushSound (k:=(253640574,true)) (emptySound) step3783) (by decide +kernel)

theorem step10181 : meaning (17980882942,true) :=
  row_sound (r:=⟨17980882942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(29,23),(34,24)]⟩)
    (pushSound (k:=(801013758,false)) (pushSound (k:=(17444012030,false)) (pushSound (k:=(17846665214,false)) (pushSound (k:=(17913774078,false)) (pushSound (k:=(17947328510,false)) (pushSound (k:=(17964105726,false)) (pushSound (k:=(17972494334,false)) (pushSound (k:=(17978785790,false)) (pushSound (k:=(17979834366,false)) (pushSound (k:=(800489470,false)) (pushSound (k:=(800751614,false)) (pushSound (k:=(800882686,false)) (pushSound (k:=(17443995646,false)) (pushSound (k:=(17376894974,false)) (pushSound (k:=(650014718,false)) (pushSound (k:=(17779554302,false)) (pushSound (k:=(17879170046,false)) (pushSound (k:=(616201726,false)) (pushSound (k:=(17955716862,false)) (pushSound (k:=(17433509758,false)) (pushSound (k:=(647655358,false)) (pushSound (k:=(17742855134,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step4774) step4907) step3784) step10103) step7606) step10104) step3277) step7510) step9119) step10157) step6148) step10158) step10159) step10160) step10161) step10162) step10163) step10164) step10165) step10178) step10179) step10180) (by decide +kernel)

theorem step10182 : meaning (2217004138494,false) :=
  row_sound (r:=⟨2217004138494,false,[(41,0)]⟩)
    (pushSound (k:=(17980882942,true)) (emptySound) step10181) (by decide +kernel)

theorem step10183 : meaning (86700359678,false) :=
  row_sound (r:=⟨86700359678,false,[(36,0)]⟩)
    (pushSound (k:=(17980882942,true)) (emptySound) step10181) (by decide +kernel)

theorem step10184 : meaning (2285723615230,true) :=
  row_sound (r:=⟨2285723615230,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(29,23),(34,24),(36,25),(41,26)]⟩)
    (pushSound (k:=(86700359678,false)) (pushSound (k:=(2217004138494,false)) (pushSound (k:=(2268543746046,false)) (pushSound (k:=(2285186744318,false)) (pushSound (k:=(2285589397502,false)) (pushSound (k:=(86633250814,false)) (pushSound (k:=(86666805246,false)) (pushSound (k:=(2285706838014,false)) (pushSound (k:=(2285715226622,false)) (pushSound (k:=(2217002041342,false)) (pushSound (k:=(2217003089918,false)) (pushSound (k:=(69519966206,false)) (pushSound (k:=(2199824007166,false)) (pushSound (k:=(2268543614974,false)) (pushSound (k:=(2216467251198,false)) (pushSound (k:=(86096371710,false)) (pushSound (k:=(2199673270270,false)) (pushSound (k:=(86499031038,false)) (pushSound (k:=(17879170046,false)) (pushSound (k:=(616201726,false)) (pushSound (k:=(17955716862,false)) (pushSound (k:=(2216456765310,false)) (pushSound (k:=(647655358,false)) (pushSound (k:=(17742855134,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step4774) step4907) step9017) step10103) step7606) step10104) step2806) step7535) step9741) step10105) step10106) step10098) step10107) step10119) step10120) step10121) step10122) step10123) step10124) step10154) step10155) step10156) step10182) step10183) (by decide +kernel)

theorem step10185 : meaning (2320083353598,false) :=
  row_sound (r:=⟨2320083353598,false,[(35,0)]⟩)
    (pushSound (k:=(2285723615230,true)) (emptySound) step10184) (by decide +kernel)

theorem step10186 : meaning (670815911934,false) :=
  row_sound (r:=⟨670815911934,false,[(12,0)]⟩)
    (pushSound (k:=(35009753086,true)) (emptySound) step7511) (by decide +kernel)

theorem step10187 : meaning (2869839167486,true) :=
  row_sound (r:=⟨2869839167486,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(29,23),(34,24),(35,25),(36,26),(39,27),(41,28)]⟩)
    (pushSound (k:=(670815911934,false)) (pushSound (k:=(2320083353598,false)) (pushSound (k:=(2801119690750,false)) (pushSound (k:=(2835479429118,false)) (pushSound (k:=(2852659298302,false)) (pushSound (k:=(2869302296574,false)) (pushSound (k:=(2869704949758,false)) (pushSound (k:=(670748803070,false)) (pushSound (k:=(670782357502,false)) (pushSound (k:=(2320066576382,false)) (pushSound (k:=(2320074964990,false)) (pushSound (k:=(2801117593598,false)) (pushSound (k:=(2766758903806,false)) (pushSound (k:=(619275780094,false)) (pushSound (k:=(2783939559422,false)) (pushSound (k:=(2302903353342,false)) (pushSound (k:=(2800582803454,false)) (pushSound (k:=(86096371710,false)) (pushSound (k:=(2234033008638,false)) (pushSound (k:=(120858769406,false)) (pushSound (k:=(567634983934,false)) (pushSound (k:=(34975940094,false)) (pushSound (k:=(52315455230,false)) (pushSound (k:=(2216456765310,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(567498669022,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step4730) step3687) step9017) step4431) step7564) step9725) step2855) step7325) step9741) step9742) step9290) step9955) step9956) step9987) step9988) step10072) step10073) step10074) step10075) step9269) step10076) step10077) step10101) step10102) step10185) step10186) (by decide +kernel)

theorem step10188 : meaning (144122455961534462,false) :=
  row_sound (r:=⟨144122455961534462,false,[(42,0)]⟩)
    (pushSound (k:=(2869839167486,true)) (emptySound) step10187) (by decide +kernel)

theorem step10189 : meaning (145257151692963838,false) :=
  row_sound (r:=⟨145257151692963838,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10190 : meaning (432361611294834686,false) :=
  row_sound (r:=⟨432361611294834686,false,[(7,0)]⟩)
    (pushSound (k:=(253640574,true)) (emptySound) step3783) (by decide +kernel)

theorem step10191 : meaning (288246406039109630,false) :=
  row_sound (r:=⟨288246406039109630,false,[(11,0)]⟩)
    (pushSound (k:=(636523280382,true)) (emptySound) step2818) (by decide +kernel)

theorem step10192 : meaning (145257083510358014,false) :=
  row_sound (r:=⟨145257083510358014,false,[(17,0)]⟩)
    (pushSound (k:=(15428591845374,true)) (emptySound) step6168) (by decide +kernel)

theorem step10193 : meaning (433486978625732606,false) :=
  row_sound (r:=⟨433486978625732606,false,[(11,0)]⟩)
    (pushSound (k:=(121127204862,true)) (emptySound) step8689) (by decide +kernel)

theorem step10194 : meaning (289370141282435070,false) :=
  row_sound (r:=⟨289370141282435070,false,[(12,0)]⟩)
    (pushSound (k:=(35009753086,true)) (emptySound) step7511) (by decide +kernel)

theorem step10195 : meaning (1137566107467774,false) :=
  row_sound (r:=⟨1137566107467774,false,[(8,0)]⟩)
    (pushSound (k:=(8917396389630,true)) (emptySound) step4447) (by decide +kernel)

theorem step10196 : meaning (145248356136812542,false) :=
  row_sound (r:=⟨145248356136812542,false,[(17,0)]⟩)
    (pushSound (k:=(6701218299902,true)) (emptySound) step9436) (by decide +kernel)

theorem step10197 : meaning (432361628474703870,false) :=
  row_sound (r:=⟨432361628474703870,false,[(27,0)]⟩)
    (pushSound (k:=(2869973385214,true)) (emptySound) step9275) (by decide +kernel)

theorem step10198 : meaning (15497311322110,false) :=
  row_sound (r:=⟨15497311322110,false,[(36,0)]⟩)
    (pushSound (k:=(15428591845374,true)) (emptySound) step6168) (by decide +kernel)

theorem step10199 : meaning (15978347528190,false) :=
  row_sound (r:=⟨15978347528190,false,[(12,0)]⟩)
    (pushSound (k:=(2234032746494,true)) (emptySound) step4918) (by decide +kernel)

theorem step10200 : meaning (13813683748862,false) :=
  row_sound (r:=⟨13813683748862,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10201 : meaning (1141414389776382,false) :=
  row_sound (r:=⟨1141414389776382,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step10202 : meaning (1141414381387774,false) :=
  row_sound (r:=⟨1141414381387774,false,[(13,0)]⟩)
    (pushSound (k:=(86079594494,true)) (emptySound) step7323) (by decide +kernel)

theorem step10203 : meaning (7267885678590,false) :=
  row_sound (r:=⟨7267885678590,false,[(42,0)]⟩)
    (pushSound (k:=(2869839167486,true)) (emptySound) step10187) (by decide +kernel)

theorem step10204 : meaning (1141963617107966,false) :=
  row_sound (r:=⟨1141963617107966,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10205 : meaning (16047067267070,false) :=
  row_sound (r:=⟨16047067267070,false,[(7,0)]⟩)
    (pushSound (k:=(253640574,true)) (emptySound) step3783) (by decide +kernel)

theorem step10206 : meaning (16029887397886,false) :=
  row_sound (r:=⟨16029887397886,false,[(11,0)]⟩)
    (pushSound (k:=(636523280382,true)) (emptySound) step2818) (by decide +kernel)

theorem step10207 : meaning (1141895434502142,false) :=
  row_sound (r:=⟨1141895434502142,false,[(17,0)]⟩)
    (pushSound (k:=(15428591845374,true)) (emptySound) step6168) (by decide +kernel)

theorem step10208 : meaning (1141414398164990,false) :=
  row_sound (r:=⟨1141414398164990,false,[(11,0)]⟩)
    (pushSound (k:=(121127204862,true)) (emptySound) step8689) (by decide +kernel)

theorem step10209 : meaning (1139765130723326,false) :=
  row_sound (r:=⟨1139765130723326,false,[(12,0)]⟩)
    (pushSound (k:=(35009753086,true)) (emptySound) step7511) (by decide +kernel)

theorem step10210 : meaning (1133168060956670,false) :=
  row_sound (r:=⟨1133168060956670,false,[(17,0)]⟩)
    (pushSound (k:=(6701218299902,true)) (emptySound) step9436) (by decide +kernel)

theorem step10211 : meaning (16064247136254,false) :=
  row_sound (r:=⟨16064247136254,false,[(27,0)]⟩)
    (pushSound (k:=(2869973385214,true)) (emptySound) step9275) (by decide +kernel)

theorem step10212 : meaning (1141964153978878,true) :=
  row_sound (r:=⟨1141964153978878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(28,23),(29,24),(34,25),(35,26),(36,27),(39,28),(41,29),(42,30),(43,31),(50,32)]⟩)
    (pushSound (k:=(16064247136254,false)) (pushSound (k:=(1133168060956670,false)) (pushSound (k:=(1137566107467774,false)) (pushSound (k:=(1139765130723326,false)) (pushSound (k:=(1141414398164990,false)) (pushSound (k:=(1141895434502142,false)) (pushSound (k:=(16029887397886,false)) (pushSound (k:=(16047067267070,false)) (pushSound (k:=(1141963617107966,false)) (pushSound (k:=(7267885678590,false)) (pushSound (k:=(1128769880227838,false)) (pushSound (k:=(1135367017103358,false)) (pushSound (k:=(13865190326270,false)) (pushSound (k:=(1141414381387774,false)) (pushSound (k:=(1141414389776382,false)) (pushSound (k:=(1128701292871678,false)) (pushSound (k:=(11563120361470,false)) (pushSound (k:=(13813683748862,false)) (pushSound (k:=(15978347528190,false)) (pushSound (k:=(15497311322110,false)) (pushSound (k:=(2800582803454,false)) (pushSound (k:=(86096371710,false)) (pushSound (k:=(2234033008638,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(567903419390,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(1139215349743358,false)) (pushSound (k:=(2216456765310,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(567767104478,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step8168) step3687) step9017) step4530) step4608) step9740) step1515) step7325) step9741) step9742) step10198) step10199) step10200) step9798) step9799) step10201) step10202) step9802) step9954) step9277) step10203) step10204) step10205) step10206) step10207) step10208) step10209) step10195) step10210) step10211) (by decide +kernel)

theorem step10213 : meaning (289372340305690622,false) :=
  row_sound (r:=⟨289372340305690622,false,[(58,0)]⟩)
    (pushSound (k:=(1141964153978878,true)) (emptySound) step10212) (by decide +kernel)

theorem step10214 : meaning (145257152229834750,false) :=
  row_sound (r:=⟨145257152229834750,false,[(57,0)]⟩)
    (pushSound (k:=(1141964153978878,true)) (emptySound) step10212) (by decide +kernel)

theorem step10215 : meaning (433487528381546494,true) :=
  row_sound (r:=⟨433487528381546494,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(28,23),(29,24),(34,25),(35,26),(36,27),(39,28),(41,29),(42,30),(43,31),(50,32),(57,33),(58,34)]⟩)
    (pushSound (k:=(145257152229834750,false)) (pushSound (k:=(289372340305690622,false)) (pushSound (k:=(432361628474703870,false)) (pushSound (k:=(145248356136812542,false)) (pushSound (k:=(1137566107467774,false)) (pushSound (k:=(289370141282435070,false)) (pushSound (k:=(433486978625732606,false)) (pushSound (k:=(145257083510358014,false)) (pushSound (k:=(288246406039109630,false)) (pushSound (k:=(432361611294834686,false)) (pushSound (k:=(145257151692963838,false)) (pushSound (k:=(144122455961534462,false)) (pushSound (k:=(1128769880227838,false)) (pushSound (k:=(1135367017103358,false)) (pushSound (k:=(13865190326270,false)) (pushSound (k:=(289371790533099518,false)) (pushSound (k:=(433486978617343998,false)) (pushSound (k:=(1128701292871678,false)) (pushSound (k:=(11563120361470,false)) (pushSound (k:=(288244189835460606,false)) (pushSound (k:=(144131166423384062,false)) (pushSound (k:=(288245873463033854,false)) (pushSound (k:=(2800582803454,false)) (pushSound (k:=(86096371710,false)) (pushSound (k:=(2234033008638,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(567903419390,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(289369591501455102,false)) (pushSound (k:=(2216456765310,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(567767104478,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3901) step8168) step3687) step9017) step9739) step4608) step9740) step1515) step7325) step9741) step9742) step6169) step6170) step9743) step9798) step9799) step9800) step9801) step9802) step9954) step9277) step10188) step10189) step10190) step10191) step10192) step10193) step10194) step10195) step10196) step10197) step10213) step10214) (by decide +kernel)

theorem step10216 : meaning (433487536971481086,false) :=
  row_sound (r:=⟨433487536971481086,false,[(33,0)]⟩)
    (pushSound (k:=(433487528381546494,true)) (emptySound) step10215) (by decide +kernel)

theorem step10217 : meaning (1128160110215166,false) :=
  row_sound (r:=⟨1128160110215166,false,[(9,0)]⟩)
    (pushSound (k:=(35242278398,true)) (emptySound) step6904) (by decide +kernel)

theorem step10218 : meaning (291623598928330750,false) :=
  row_sound (r:=⟨291623598928330750,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step10219 : meaning (1141422434451454,false) :=
  row_sound (r:=⟨1141422434451454,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10220 : meaning (291623590346784766,false) :=
  row_sound (r:=⟨291623590346784766,false,[(13,0)]⟩)
    (pushSound (k:=(86079594494,true)) (emptySound) step7323) (by decide +kernel)

theorem step10221 : meaning (1141354251845630,false) :=
  row_sound (r:=⟨1141354251845630,false,[(13,0)]⟩)
    (pushSound (k:=(25950052350,true)) (emptySound) step7551) (by decide +kernel)

theorem step10222 : meaning (289369600091389694,false) :=
  row_sound (r:=⟨289369600091389694,false,[(12,0)]⟩)
    (pushSound (k:=(9230511870,true)) (emptySound) step3912) (by decide +kernel)

theorem step10223 : meaning (1125961086959614,false) :=
  row_sound (r:=⟨1125961086959614,false,[(9,0)]⟩)
    (pushSound (k:=(35242278398,true)) (emptySound) step6904) (by decide +kernel)

theorem step10224 : meaning (289369600091389950,false) :=
  row_sound (r:=⟨289369600091389950,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step10225 : meaning (288243700159381502,false) :=
  row_sound (r:=⟨288243700159381502,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10226 : meaning (1139223411195902,false) :=
  row_sound (r:=⟨1139223411195902,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10227 : meaning (289369591509843966,false) :=
  row_sound (r:=⟨289369591509843966,false,[(12,0)]⟩)
    (pushSound (k:=(35009753086,true)) (emptySound) step7511) (by decide +kernel)

theorem step10228 : meaning (288243665833197566,false) :=
  row_sound (r:=⟨288243665833197566,false,[(26,0)]⟩)
    (pushSound (k:=(8891567865854,true)) (emptySound) step8012) (by decide +kernel)

theorem step10229 : meaning (1139155228590078,false) :=
  row_sound (r:=⟨1139155228590078,false,[(13,0)]⟩)
    (pushSound (k:=(25950052350,true)) (emptySound) step7551) (by decide +kernel)

theorem step10230 : meaning (1134825901555710,false) :=
  row_sound (r:=⟨1134825901555710,false,[(34,0)]⟩)
    (pushSound (k:=(8908814843902,true)) (emptySound) step7706) (by decide +kernel)

theorem step10231 : meaning (1130427855044606,false) :=
  row_sound (r:=⟨1130427855044606,false,[(10,0)]⟩)
    (pushSound (k:=(9540893694,true)) (emptySound) step6945) (by decide +kernel)

theorem step10232 : meaning (288243700192935934,false) :=
  row_sound (r:=⟨288243700192935934,false,[(58,0)]⟩)
    (pushSound (k:=(13324041224190,true)) (emptySound) step8133) (by decide +kernel)

theorem step10233 : meaning (289369600099778558,true) :=
  row_sound (r:=⟨289369600099778558,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(26,20),(27,21),(28,22),(29,23),(33,24),(34,25),(35,26),(36,27),(42,28),(43,29),(50,30),(58,31)]⟩)
    (pushSound (k:=(1139223948066814,false)) (pushSound (k:=(288243700192935934,false)) (pushSound (k:=(1130427855044606,false)) (pushSound (k:=(1134825901555710,false)) (pushSound (k:=(1139155228590078,false)) (pushSound (k:=(288243665833197566,false)) (pushSound (k:=(13306861355006,false)) (pushSound (k:=(289369591509843966,false)) (pushSound (k:=(1139223411195902,false)) (pushSound (k:=(4527679766526,false)) (pushSound (k:=(1126029674315774,false)) (pushSound (k:=(8925927604222,false)) (pushSound (k:=(288243700159381502,false)) (pushSound (k:=(289369600091389950,false)) (pushSound (k:=(1125961086959614,false)) (pushSound (k:=(8822914449406,false)) (pushSound (k:=(4476408070142,false)) (pushSound (k:=(8831505170430,false)) (pushSound (k:=(13298271289342,false)) (pushSound (k:=(60376891390,false)) (pushSound (k:=(94669529086,false)) (pushSound (k:=(43599687678,false)) (pushSound (k:=(86750689278,false)) (pushSound (k:=(8805633915902,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(289369600091389694,false)) (pushSound (k:=(26006667134,false)) (pushSound (k:=(35007393726,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step4677) step7493) step3758) step10222) step4608) step6946) step2740) step7554) step7934) step7935) step7015) step7556) step7017) step7936) step10223) step10224) step10225) step8125) step7562) step8126) step10226) step10227) step8129) step10228) step10229) step10230) step10231) step10232) step8144) (by decide +kernel)

theorem step10234 : meaning (291621399913463806,false) :=
  row_sound (r:=⟨291621399913463806,false,[(51,0)]⟩)
    (pushSound (k:=(289369600099778558,true)) (emptySound) step10233) (by decide +kernel)

theorem step10235 : meaning (2242220277758,false) :=
  row_sound (r:=⟨2242220277758,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step10236 : meaning (11004757835774,false) :=
  row_sound (r:=⟨11004757835774,false,[(26,0)]⟩)
    (pushSound (k:=(8805667471358,true)) (emptySound) step7699) (by decide +kernel)

theorem step10237 : meaning (2243023503358,false) :=
  row_sound (r:=⟨2243023503358,false,[(9,0)]⟩)
    (pushSound (k:=(35242278398,true)) (emptySound) step6904) (by decide +kernel)

theorem step10238 : meaning (2262907643396094,false) :=
  row_sound (r:=⟨2262907643396094,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step10239 : meaning (2260708594974718,false) :=
  row_sound (r:=⟨2260708594974718,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

end Sylver.RootExtensions
