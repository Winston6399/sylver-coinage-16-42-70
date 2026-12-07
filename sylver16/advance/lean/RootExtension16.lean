import RootExtension15
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step4096 : meaning (34242302,false) :=
  row_sound (r:=⟨34242302,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4097 : meaning (950014,false) :=
  row_sound (r:=⟨950014,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4098 : meaning (34504446,true) :=
  row_sound (r:=⟨34504446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(25,15)]⟩)
    (pushSound (k:=(950014,false)) (pushSound (k:=(33980158,false)) (pushSound (k:=(34242302,false)) (pushSound (k:=(818942,false)) (pushSound (k:=(34488062,false)) (pushSound (k:=(34496254,false)) (pushSound (k:=(34500350,false)) (pushSound (k:=(33978110,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(556286,false)) (pushSound (k:=(34487934,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4070) step3944) step4092) step934) step3905) step4093) step4094) step4095) step4096) step4063) step4097) (by decide +kernel)

theorem step4099 : meaning (8624439038,false) :=
  row_sound (r:=⟨8624439038,false,[(33,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step4100 : meaning (168722174,false) :=
  row_sound (r:=⟨168722174,false,[(27,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step4101 : meaning (8758656766,true) :=
  row_sound (r:=⟨8758656766,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(25,15),(27,16),(33,17)]⟩)
    (pushSound (k:=(168722174,false)) (pushSound (k:=(8624439038,false)) (pushSound (k:=(135167742,false)) (pushSound (k:=(8623914750,false)) (pushSound (k:=(168460030,false)) (pushSound (k:=(135036670,false)) (pushSound (k:=(8758640382,false)) (pushSound (k:=(168713982,false)) (pushSound (k:=(34500350,false)) (pushSound (k:=(33978110,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(556286,false)) (pushSound (k:=(34487934,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4070) step3944) step4010) step934) step3905) step4087) step4088) step4089) step4090) step4058) step4091) step4099) step4100) (by decide +kernel)

theorem step4102 : meaning (8825765630,false) :=
  row_sound (r:=⟨8825765630,false,[(26,0)]⟩)
    (pushSound (k:=(8758656766,true)) (emptySound) step4101) (by decide +kernel)

theorem step4103 : meaning (34831499006,false) :=
  row_sound (r:=⟨34831499006,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4104 : meaning (43387879166,false) :=
  row_sound (r:=⟨43387879166,false,[(19,0)]⟩)
    (pushSound (k:=(8893398782,true)) (emptySound) step4068) (by decide +kernel)

theorem step4105 : meaning (8691531390,false) :=
  row_sound (r:=⟨8691531390,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4106 : meaning (8691531518,false) :=
  row_sound (r:=⟨8691531518,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4107 : meaning (33963646,false) :=
  row_sound (r:=⟨33963646,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4108 : meaning (101084926,false) :=
  row_sound (r:=⟨101084926,false,[(9,0)]⟩)
    (pushSound (k:=(27902,true)) (emptySound) step3843) (by decide +kernel)

theorem step4109 : meaning (33971966,false) :=
  row_sound (r:=⟨33971966,false,[(9,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) FiniteStrategy.ThirteenCert.step240) (by decide +kernel)

theorem step4110 : meaning (101072638,false) :=
  row_sound (r:=⟨101072638,false,[(10,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step4111 : meaning (67403518,false) :=
  row_sound (r:=⟨67403518,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4112 : meaning (33718014,false) :=
  row_sound (r:=⟨33718014,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4113 : meaning (67534590,false) :=
  row_sound (r:=⟨67534590,false,[(26,0)]⟩)
    (pushSound (k:=(425726,true)) (emptySound) step4057) (by decide +kernel)

theorem step4114 : meaning (101089022,true) :=
  row_sound (r:=⟨101089022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(33980158,false)) (pushSound (k:=(67534590,false)) (pushSound (k:=(33718014,false)) (pushSound (k:=(67403518,false)) (pushSound (k:=(101072638,false)) (pushSound (k:=(33971966,false)) (pushSound (k:=(101084926,false)) (pushSound (k:=(33978110,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(31998,false)) (pushSound (k:=(33963646,false)) (pushSound (k:=(143038,false)) (pushSound (k:=(154334,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step357) step3658) step4107) step4051) step3837) step934) step4108) step4109) step4110) step4111) step4112) step4113) step4063) (by decide +kernel)

theorem step4115 : meaning (8691023614,false) :=
  row_sound (r:=⟨8691023614,false,[(33,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step4116 : meaning (68058878,false) :=
  row_sound (r:=⟨68058878,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4117 : meaning (101613310,false) :=
  row_sound (r:=⟨101613310,false,[(19,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step4118 : meaning (8691547902,true) :=
  row_sound (r:=⟨8691547902,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(25,15),(26,16),(33,17)]⟩)
    (pushSound (k:=(101613310,false)) (pushSound (k:=(8624439038,false)) (pushSound (k:=(68058878,false)) (pushSound (k:=(8691023614,false)) (pushSound (k:=(34242302,false)) (pushSound (k:=(67927806,false)) (pushSound (k:=(8691531518,false)) (pushSound (k:=(34496254,false)) (pushSound (k:=(101609214,false)) (pushSound (k:=(33978110,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(556286,false)) (pushSound (k:=(8691531390,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4105) step3944) step4092) step934) step3899) step4093) step4106) step3963) step4096) step4115) step4116) step4099) step4117) (by decide +kernel)

theorem step4119 : meaning (2207984287486,false) :=
  row_sound (r:=⟨2207984287486,false,[(20,0)]⟩)
    (pushSound (k:=(8691547902,true)) (emptySound) step4118) (by decide +kernel)

theorem step4120 : meaning (8826797822,false) :=
  row_sound (r:=⟨8826797822,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4121 : meaning (34562932478,false) :=
  row_sound (r:=⟨34562932478,false,[(18,0)]⟩)
    (pushSound (k:=(135823102,true)) (emptySound) step4020) (by decide +kernel)

theorem step4122 : meaning (34529246974,false) :=
  row_sound (r:=⟨34529246974,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4123 : meaning (67530494,false) :=
  row_sound (r:=⟨67530494,false,[(9,0)]⟩)
    (pushSound (k:=(27902,true)) (emptySound) step3843) (by decide +kernel)

theorem step4124 : meaning (1466110,false) :=
  row_sound (r:=⟨1466110,false,[(12,0)]⟩)
    (pushSound (k:=(413438,true)) (emptySound) step4045) (by decide +kernel)

theorem step4125 : meaning (68566782,false) :=
  row_sound (r:=⟨68566782,false,[(10,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step4126 : meaning (1212158,false) :=
  row_sound (r:=⟨1212158,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4127 : meaning (68583166,true) :=
  row_sound (r:=⟨68583166,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(26,15)]⟩)
    (pushSound (k:=(1474302,false)) (pushSound (k:=(67534590,false)) (pushSound (k:=(1212158,false)) (pushSound (k:=(68452094,false)) (pushSound (k:=(68566782,false)) (pushSound (k:=(1466110,false)) (pushSound (k:=(67530494,false)) (pushSound (k:=(1472254,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(1080574,false)) (pushSound (k:=(1457790,false)) (pushSound (k:=(143038,false)) (pushSound (k:=(154334,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step357) step3658) step3747) step4041) step3837) step1138) step4123) step4124) step4125) step3962) step4126) step4113) step4064) (by decide +kernel)

theorem step4128 : meaning (8692072190,false) :=
  row_sound (r:=⟨8692072190,false,[(25,0)]⟩)
    (pushSound (k:=(68583166,true)) (emptySound) step4127) (by decide +kernel)

theorem step4129 : meaning (34563063550,false) :=
  row_sound (r:=⟨34563063550,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4130 : meaning (43119443710,false) :=
  row_sound (r:=⟨43119443710,false,[(20,0)]⟩)
    (pushSound (k:=(8758656766,true)) (emptySound) step4101) (by decide +kernel)

theorem step4131 : meaning (8692596478,false) :=
  row_sound (r:=⟨8692596478,false,[(17,0)]⟩)
    (pushSound (k:=(68976382,true)) (emptySound) step3965) (by decide +kernel)

theorem step4132 : meaning (169762558,false) :=
  row_sound (r:=⟨169762558,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step4133 : meaning (236863230,false) :=
  row_sound (r:=⟨236863230,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4134 : meaning (169508606,false) :=
  row_sound (r:=⟨169508606,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4135 : meaning (102137598,false) :=
  row_sound (r:=⟨102137598,false,[(20,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step4136 : meaning (235831038,false) :=
  row_sound (r:=⟨235831038,false,[(19,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step4137 : meaning (203325182,false) :=
  row_sound (r:=⟨203325182,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4138 : meaning (169770750,false) :=
  row_sound (r:=⟨169770750,false,[(19,0)]⟩)
    (pushSound (k:=(35028734,true)) (emptySound) step4065) (by decide +kernel)

theorem step4139 : meaning (102661886,false) :=
  row_sound (r:=⟨102661886,false,[(17,0)]⟩)
    (pushSound (k:=(68976382,true)) (emptySound) step3965) (by decide +kernel)

theorem step4140 : meaning (236879614,true) :=
  row_sound (r:=⟨236879614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17),(27,18)]⟩)
    (pushSound (k:=(102661886,false)) (pushSound (k:=(169770750,false)) (pushSound (k:=(203325182,false)) (pushSound (k:=(235831038,false)) (pushSound (k:=(102137598,false)) (pushSound (k:=(169508606,false)) (pushSound (k:=(203194110,false)) (pushSound (k:=(236863230,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(101609214,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(1604862,false)) (pushSound (k:=(236863102,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step3777) step3947) step4010) step1149) step3899) step4132) step4133) step4037) step4134) step4135) step4136) step4137) step4138) step4139) (by decide +kernel)

theorem step4141 : meaning (34596617982,false) :=
  row_sound (r:=⟨34596617982,false,[(35,0)]⟩)
    (pushSound (k:=(236879614,true)) (emptySound) step4140) (by decide +kernel)

theorem step4142 : meaning (8826814206,false) :=
  row_sound (r:=⟨8826814206,false,[(33,0)]⟩)
    (pushSound (k:=(236879614,true)) (emptySound) step4140) (by decide +kernel)

theorem step4143 : meaning (43186552574,true) :=
  row_sound (r:=⟨43186552574,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17),(27,18),(33,19),(35,20)]⟩)
    (pushSound (k:=(8826814206,false)) (pushSound (k:=(34596617982,false)) (pushSound (k:=(8692596478,false)) (pushSound (k:=(43119443710,false)) (pushSound (k:=(34563063550,false)) (pushSound (k:=(8825765630,false)) (pushSound (k:=(8692072190,false)) (pushSound (k:=(34529246974,false)) (pushSound (k:=(34562932478,false)) (pushSound (k:=(8826797822,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(101609214,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(1604862,false)) (pushSound (k:=(8826797694,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4008) step3947) step4010) step1149) step3899) step3914) step4120) step4121) step4122) step4128) step4102) step4129) step4130) step4131) step4141) step4142) (by decide +kernel)

theorem step4144 : meaning (2242209808126,false) :=
  row_sound (r:=⟨2242209808126,false,[(41,0)]⟩)
    (pushSound (k:=(43186552574,true)) (emptySound) step4143) (by decide +kernel)

theorem step4145 : meaning (102645374,false) :=
  row_sound (r:=⟨102645374,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4146 : meaning (35544830,false) :=
  row_sound (r:=⟨35544830,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step4147 : meaning (102645502,false) :=
  row_sound (r:=⟨102645502,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4148 : meaning (370573054,false) :=
  row_sound (r:=⟨370573054,false,[(20,0)]⟩)
    (pushSound (k:=(101089022,true)) (emptySound) step4114) (by decide +kernel)

theorem step4149 : meaning (337542910,false) :=
  row_sound (r:=⟨337542910,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4150 : meaning (303988478,false) :=
  row_sound (r:=⟨303988478,false,[(20,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step4151 : meaning (371097342,true) :=
  row_sound (r:=⟨371097342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17),(28,18)]⟩)
    (pushSound (k:=(102661886,false)) (pushSound (k:=(303988478,false)) (pushSound (k:=(337542910,false)) (pushSound (k:=(101613310,false)) (pushSound (k:=(370573054,false)) (pushSound (k:=(303726334,false)) (pushSound (k:=(337411838,false)) (pushSound (k:=(102645502,false)) (pushSound (k:=(35544830,false)) (pushSound (k:=(101609214,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(270040318,false)) (pushSound (k:=(102645374,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4145) step4009) step4092) step1158) step3899) step4146) step4147) step3966) step3997) step4148) step4117) step4149) step4150) step4139) (by decide +kernel)

theorem step4152 : meaning (34865053438,false) :=
  row_sound (r:=⟨34865053438,false,[(27,0)]⟩)
    (pushSound (k:=(371097342,true)) (emptySound) step4151) (by decide +kernel)

theorem step4153 : meaning (2208118505214,false) :=
  row_sound (r:=⟨2208118505214,false,[(17,0)]⟩)
    (pushSound (k:=(471629566,true)) (emptySound) step4038) (by decide +kernel)

theorem step4154 : meaning (43454988030,false) :=
  row_sound (r:=⟨43454988030,false,[(28,0)]⟩)
    (pushSound (k:=(43186552574,true)) (emptySound) step4143) (by decide +kernel)

theorem step4155 : meaning (2242478243582,true) :=
  row_sound (r:=⟨2242478243582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17),(27,18),(28,19),(33,20),(35,21),(41,22)]⟩)
    (pushSound (k:=(43454988030,false)) (pushSound (k:=(2208118505214,false)) (pushSound (k:=(34865053438,false)) (pushSound (k:=(2242209808126,false)) (pushSound (k:=(2207984287486,false)) (pushSound (k:=(43387879166,false)) (pushSound (k:=(34831499006,false)) (pushSound (k:=(8825765630,false)) (pushSound (k:=(8960507646,false)) (pushSound (k:=(34797682430,false)) (pushSound (k:=(34831367934,false)) (pushSound (k:=(2207850053374,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(101609214,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(270040318,false)) (pushSound (k:=(8826797694,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4008) step4009) step4010) step1158) step3899) step3914) step4011) step4039) step4040) step4069) step4102) step4103) step4104) step4119) step4144) step4152) step4153) step4154) (by decide +kernel)

theorem step4156 : meaning (565209611534078,false) :=
  row_sound (r:=⟨565209611534078,false,[(34,0)]⟩)
    (pushSound (k:=(2242478243582,true)) (emptySound) step4155) (by decide +kernel)

theorem step4157 : meaning (2265115223031550,false) :=
  row_sound (r:=⟨2265115223031550,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4158 : meaning (169754238,false) :=
  row_sound (r:=⟨169754238,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4159 : meaning (43121524478,false) :=
  row_sound (r:=⟨43121524478,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4160 : meaning (136068734,false) :=
  row_sound (r:=⟨136068734,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4161 : meaning (540572926,false) :=
  row_sound (r:=⟨540572926,false,[(13,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step4162 : meaning (34497904382,false) :=
  row_sound (r:=⟨34497904382,false,[(27,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step4163 : meaning (674791166,false) :=
  row_sound (r:=⟨674791166,false,[(12,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step4164 : meaning (540311294,false) :=
  row_sound (r:=⟨540311294,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4165 : meaning (674004734,false) :=
  row_sound (r:=⟨674004734,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4166 : meaning (34495823614,false) :=
  row_sound (r:=⟨34495823614,false,[(12,0)]⟩)
    (pushSound (k:=(814846,true)) (emptySound) step3953) (by decide +kernel)

theorem step4167 : meaning (540835582,false) :=
  row_sound (r:=⟨540835582,false,[(14,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step4168 : meaning (3702014,false) :=
  row_sound (r:=⟨3702014,false,[(13,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step4169 : meaning (138166014,false) :=
  row_sound (r:=⟨138166014,false,[(27,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step4170 : meaning (137920254,false) :=
  row_sound (r:=⟨137920254,false,[(12,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step4171 : meaning (3440382,false) :=
  row_sound (r:=⟨3440382,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4172 : meaning (137133822,false) :=
  row_sound (r:=⟨137133822,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4173 : meaning (136085246,false) :=
  row_sound (r:=⟨136085246,false,[(12,0)]⟩)
    (pushSound (k:=(814846,true)) (emptySound) step3953) (by decide +kernel)

theorem step4174 : meaning (3964670,false) :=
  row_sound (r:=⟨3964670,false,[(14,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step4175 : meaning (138182398,true) :=
  row_sound (r:=⟨138182398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(27,16)]⟩)
    (pushSound (k:=(3964670,false)) (pushSound (k:=(136085246,false)) (pushSound (k:=(137133822,false)) (pushSound (k:=(3440382,false)) (pushSound (k:=(137920254,false)) (pushSound (k:=(138166014,false)) (pushSound (k:=(136077054,false)) (pushSound (k:=(2911998,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(2652926,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(136068734,false)) (pushSound (k:=(536254,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3607) FiniteStrategy.ThirteenCert.step47) step3657) step4160) step4168) step3970) step257) step3903) step4013) step4169) step4170) step4171) step4172) step4173) step4174) (by decide +kernel)

theorem step4176 : meaning (34497920766,false) :=
  row_sound (r:=⟨34497920766,false,[(35,0)]⟩)
    (pushSound (k:=(138182398,true)) (emptySound) step4175) (by decide +kernel)

theorem step4177 : meaning (675053310,false) :=
  row_sound (r:=⟨675053310,false,[(29,0)]⟩)
    (pushSound (k:=(138182398,true)) (emptySound) step4175) (by decide +kernel)

theorem step4178 : meaning (35034791678,true) :=
  row_sound (r:=⟨35034791678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(27,16),(29,17),(35,18)]⟩)
    (pushSound (k:=(675053310,false)) (pushSound (k:=(34497920766,false)) (pushSound (k:=(540835582,false)) (pushSound (k:=(34495823614,false)) (pushSound (k:=(674004734,false)) (pushSound (k:=(540311294,false)) (pushSound (k:=(674791166,false)) (pushSound (k:=(34497904382,false)) (pushSound (k:=(136077054,false)) (pushSound (k:=(2911998,false)) (pushSound (k:=(540309246,false)) (pushSound (k:=(539523838,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(136068734,false)) (pushSound (k:=(536254,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3607) FiniteStrategy.ThirteenCert.step47) step3657) step4160) step4161) step3917) step207) step3903) step4013) step4162) step4163) step4164) step4165) step4166) step4167) step4176) step4177) (by decide +kernel)

theorem step4179 : meaning (104022703870,false) :=
  row_sound (r:=⟨104022703870,false,[(28,0)]⟩)
    (pushSound (k:=(35034791678,true)) (emptySound) step4178) (by decide +kernel)

theorem step4180 : meaning (35336650494,false) :=
  row_sound (r:=⟨35336650494,false,[(35,0)]⟩)
    (pushSound (k:=(976912126,true)) (emptySound) step4004) (by decide +kernel)

theorem step4181 : meaning (78151843582,false) :=
  row_sound (r:=⟨78151843582,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4182 : meaning (9297624830,false) :=
  row_sound (r:=⟨9297624830,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4183 : meaning (104022834942,false) :=
  row_sound (r:=⟨104022834942,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4184 : meaning (35536510,false) :=
  row_sound (r:=⟨35536510,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4185 : meaning (539654910,false) :=
  row_sound (r:=⟨539654910,false,[(19,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4186 : meaning (8625479422,false) :=
  row_sound (r:=⟨8625479422,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) FiniteStrategy.ThirteenCert.step243) (by decide +kernel)

theorem step4187 : meaning (8627568382,false) :=
  row_sound (r:=⟨8627568382,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4188 : meaning (809271038,false) :=
  row_sound (r:=⟨809271038,false,[(14,0)]⟩)
    (pushSound (k:=(3948286,true)) (emptySound) step3934) (by decide +kernel)

theorem step4189 : meaning (9432366846,false) :=
  row_sound (r:=⟨9432366846,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4190 : meaning (9163407102,false) :=
  row_sound (r:=⟨9163407102,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4191 : meaning (8893923070,false) :=
  row_sound (r:=⟨8893923070,false,[(19,0)]⟩)
    (pushSound (k:=(8893398782,true)) (emptySound) step4068) (by decide +kernel)

theorem step4192 : meaning (809402110,false) :=
  row_sound (r:=⟨809402110,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4193 : meaning (8625471230,false) :=
  row_sound (r:=⟨8625471230,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4194 : meaning (35290878,false) :=
  row_sound (r:=⟨35290878,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4195 : meaning (1998590,false) :=
  row_sound (r:=⟨1998590,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4196 : meaning (35553022,false) :=
  row_sound (r:=⟨35553022,false,[(19,0)]⟩)
    (pushSound (k:=(35028734,true)) (emptySound) step4065) (by decide +kernel)

theorem step4197 : meaning (8625487614,true) :=
  row_sound (r:=⟨8625487614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(33,17)]⟩)
    (pushSound (k:=(35553022,false)) (pushSound (k:=(1998590,false)) (pushSound (k:=(8624439038,false)) (pushSound (k:=(8624963326,false)) (pushSound (k:=(35290878,false)) (pushSound (k:=(1867518,false)) (pushSound (k:=(8625471230,false)) (pushSound (k:=(8625479422,false)) (pushSound (k:=(34500350,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(1604862,false)) (pushSound (k:=(35536510,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4184) step3947) step4092) step1149) step3905) step4186) step4193) step3964) step4194) step4066) step4099) step4195) step4196) (by decide +kernel)

theorem step4198 : meaning (9164455678,false) :=
  row_sound (r:=⟨9164455678,false,[(21,0)]⟩)
    (pushSound (k:=(8625487614,true)) (emptySound) step4197) (by decide +kernel)

theorem step4199 : meaning (8896020222,false) :=
  row_sound (r:=⟨8896020222,false,[(18,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4200 : meaning (842956542,false) :=
  row_sound (r:=⟨842956542,false,[(12,0)]⟩)
    (pushSound (k:=(573468414,true)) (emptySound) step3908) (by decide +kernel)

theorem step4201 : meaning (9432891134,true) :=
  row_sound (r:=⟨9432891134,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(28,18),(29,19),(33,20)]⟩)
    (pushSound (k:=(842956542,false)) (pushSound (k:=(8896020222,false)) (pushSound (k:=(9164455678,false)) (pushSound (k:=(809402110,false)) (pushSound (k:=(8893923070,false)) (pushSound (k:=(9163407102,false)) (pushSound (k:=(9432366846,false)) (pushSound (k:=(842694398,false)) (pushSound (k:=(809271038,false)) (pushSound (k:=(8627568382,false)) (pushSound (k:=(8625479422,false)) (pushSound (k:=(9163403006,false)) (pushSound (k:=(842430206,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(809008382,false)) (pushSound (k:=(35536510,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3616) FiniteStrategy.ThirteenCert.step34) step3660) step4184) step3806) step4185) step1122) step3909) step4186) step4187) step4188) step4001) step4189) step4190) step4191) step4192) step4198) step4199) step4200) (by decide +kernel)

theorem step4202 : meaning (78152367870,false) :=
  row_sound (r:=⟨78152367870,false,[(36,0)]⟩)
    (pushSound (k:=(9432891134,true)) (emptySound) step4201) (by decide +kernel)

theorem step4203 : meaning (43658411774,false) :=
  row_sound (r:=⟨43658411774,false,[(17,0)]⟩)
    (pushSound (k:=(35034791678,true)) (emptySound) step4178) (by decide +kernel)

theorem step4204 : meaning (36073198,false) :=
  row_sound (r:=⟨36073198,false,[(25,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step4205 : meaning (137001726,false) :=
  row_sound (r:=⟨137001726,false,[(12,0)]⟩)
    (pushSound (k:=(2779902,true)) (emptySound) step3849) (by decide +kernel)

theorem step4206 : meaning (8626532094,false) :=
  row_sound (r:=⟨8626532094,false,[(10,0)]⟩)
    (pushSound (k:=(2779902,true)) (emptySound) step3849) (by decide +kernel)

theorem step4207 : meaning (34531344126,false) :=
  row_sound (r:=⟨34531344126,false,[(11,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step4208 : meaning (8627060478,false) :=
  row_sound (r:=⟨8627060478,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4209 : meaning (8760753918,false) :=
  row_sound (r:=⟨8760753918,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4210 : meaning (34498051838,false) :=
  row_sound (r:=⟨34498051838,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4211 : meaning (8627584766,false) :=
  row_sound (r:=⟨8627584766,false,[(21,0)]⟩)
    (pushSound (k:=(8625487614,true)) (emptySound) step4197) (by decide +kernel)

theorem step4212 : meaning (37633790,false) :=
  row_sound (r:=⟨37633790,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4213 : meaning (37125886,false) :=
  row_sound (r:=⟨37125886,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4214 : meaning (36601598,false) :=
  row_sound (r:=⟨36601598,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4215 : meaning (4095742,false) :=
  row_sound (r:=⟨4095742,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4216 : meaning (37650174,true) :=
  row_sound (r:=⟨37650174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17)]⟩)
    (pushSound (k:=(4095742,false)) (pushSound (k:=(35553022,false)) (pushSound (k:=(36601598,false)) (pushSound (k:=(37125886,false)) (pushSound (k:=(37388030,false)) (pushSound (k:=(3964670,false)) (pushSound (k:=(37633790,false)) (pushSound (k:=(35544830,false)) (pushSound (k:=(36597502,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(2783998,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(35536510,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4184) step4168) step3991) step1168) step3907) step4146) step4212) step4174) step3999) step4213) step4214) step4196) step4215) (by decide +kernel)

theorem step4217 : meaning (34531606270,false) :=
  row_sound (r:=⟨34531606270,false,[(27,0)]⟩)
    (pushSound (k:=(37650174,true)) (emptySound) step4216) (by decide +kernel)

theorem step4218 : meaning (8761802494,false) :=
  row_sound (r:=⟨8761802494,false,[(17,0)]⟩)
    (pushSound (k:=(138182398,true)) (emptySound) step4175) (by decide +kernel)

theorem step4219 : meaning (43121540862,true) :=
  row_sound (r:=⟨43121540862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(27,18),(33,19),(35,20)]⟩)
    (pushSound (k:=(8761802494,false)) (pushSound (k:=(34531606270,false)) (pushSound (k:=(8627584766,false)) (pushSound (k:=(34498051838,false)) (pushSound (k:=(43119443710,false)) (pushSound (k:=(8760753918,false)) (pushSound (k:=(8627060478,false)) (pushSound (k:=(34531344126,false)) (pushSound (k:=(34497920766,false)) (pushSound (k:=(43121524478,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(8626532094,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step4168) step4205) step1168) step4206) step3914) step4159) step4176) step4207) step4208) step4209) step4130) step4210) step4211) step4217) step4218) (by decide +kernel)

theorem step4220 : meaning (112109453054,false) :=
  row_sound (r:=⟨112109453054,false,[(28,0)]⟩)
    (pushSound (k:=(43121540862,true)) (emptySound) step4219) (by decide +kernel)

theorem step4221 : meaning (104056389374,false) :=
  row_sound (r:=⟨104056389374,false,[(12,0)]⟩)
    (pushSound (k:=(573468414,true)) (emptySound) step3908) (by decide +kernel)

theorem step4222 : meaning (78286585598,false) :=
  row_sound (r:=⟨78286585598,false,[(18,0)]⟩)
    (pushSound (k:=(976912126,true)) (emptySound) step4004) (by decide +kernel)

theorem step4223 : meaning (43926847230,false) :=
  row_sound (r:=⟨43926847230,false,[(27,0)]⟩)
    (pushSound (k:=(9432891134,true)) (emptySound) step4201) (by decide +kernel)

theorem step4224 : meaning (112646323966,true) :=
  row_sound (r:=⟨112646323966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(27,18),(28,19),(29,20),(33,21),(35,22),(36,23)]⟩)
    (pushSound (k:=(43926847230,false)) (pushSound (k:=(78286585598,false)) (pushSound (k:=(104056389374,false)) (pushSound (k:=(112109453054,false)) (pushSound (k:=(43658411774,false)) (pushSound (k:=(78152367870,false)) (pushSound (k:=(104022834942,false)) (pushSound (k:=(43387879166,false)) (pushSound (k:=(9297624830,false)) (pushSound (k:=(78151843582,false)) (pushSound (k:=(35336650494,false)) (pushSound (k:=(104022703870,false)) (pushSound (k:=(43121524478,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(9163403006,false)) (pushSound (k:=(69561906942,false)) (pushSound (k:=(673872638,false)) (pushSound (k:=(809008382,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3616) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step3806) step3839) step807) step3909) step3914) step4159) step4179) step4180) step4181) step4182) step4104) step4183) step4202) step4203) step4220) step4221) step4222) step4223) (by decide +kernel)

theorem step4225 : meaning (2260708553031422,false) :=
  row_sound (r:=⟨2260708553031422,false,[(43,0)]⟩)
    (pushSound (k:=(112646323966,true)) (emptySound) step4224) (by decide +kernel)

theorem step4226 : meaning (2294422601470,false) :=
  row_sound (r:=⟨2294422601470,false,[(17,0)]⟩)
    (pushSound (k:=(69595856638,true)) (emptySound) step3979) (by decide +kernel)

theorem step4227 : meaning (2242211888894,false) :=
  row_sound (r:=⟨2242211888894,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4228 : meaning (35101900542,false) :=
  row_sound (r:=⟨35101900542,false,[(26,0)]⟩)
    (pushSound (k:=(35034791678,true)) (emptySound) step4178) (by decide +kernel)

theorem step4229 : meaning (35068215038,false) :=
  row_sound (r:=⟨35068215038,false,[(11,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step4230 : meaning (9231040254,false) :=
  row_sound (r:=⟨9231040254,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4231 : meaning (2208387989246,false) :=
  row_sound (r:=⟨2208387989246,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4232 : meaning (35102031614,false) :=
  row_sound (r:=⟨35102031614,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4233 : meaning (104742654,false) :=
  row_sound (r:=⟨104742654,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4234 : meaning (574258942,false) :=
  row_sound (r:=⟨574258942,false,[(11,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step4235 : meaning (641105662,false) :=
  row_sound (r:=⟨641105662,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4236 : meaning (640581374,false) :=
  row_sound (r:=⟨640581374,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4237 : meaning (608075518,false) :=
  row_sound (r:=⟨608075518,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4238 : meaning (574521086,false) :=
  row_sound (r:=⟨574521086,false,[(12,0)]⟩)
    (pushSound (k:=(573468414,true)) (emptySound) step3908) (by decide +kernel)

theorem step4239 : meaning (104759038,false) :=
  row_sound (r:=⟨104759038,false,[(26,0)]⟩)
    (pushSound (k:=(37650174,true)) (emptySound) step4216) (by decide +kernel)

theorem step4240 : meaning (641629950,true) :=
  row_sound (r:=⟨641629950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(29,19)]⟩)
    (pushSound (k:=(104759038,false)) (pushSound (k:=(574521086,false)) (pushSound (k:=(608075518,false)) (pushSound (k:=(102661886,false)) (pushSound (k:=(640581374,false)) (pushSound (k:=(641105662,false)) (pushSound (k:=(574258942,false)) (pushSound (k:=(607944446,false)) (pushSound (k:=(104742654,false)) (pushSound (k:=(35544830,false)) (pushSound (k:=(640577278,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(102645374,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(572944110,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3901) FiniteStrategy.ThirteenCert.step34) step3660) step4145) step4161) step4185) step1218) step3911) step4146) step4233) step3968) step4234) step4235) step4236) step4139) step4237) step4238) step4239) (by decide +kernel)

theorem step4241 : meaning (2208254820094,false) :=
  row_sound (r:=⟨2208254820094,false,[(33,0)]⟩)
    (pushSound (k:=(641629950,true)) (emptySound) step4240) (by decide +kernel)

theorem step4242 : meaning (2242211905278,false) :=
  row_sound (r:=⟨2242211905278,false,[(26,0)]⟩)
    (pushSound (k:=(43121540862,true)) (emptySound) step4219) (by decide +kernel)

theorem step4243 : meaning (35135586046,false) :=
  row_sound (r:=⟨35135586046,false,[(27,0)]⟩)
    (pushSound (k:=(641629950,true)) (emptySound) step4240) (by decide +kernel)

theorem step4244 : meaning (8761786110,false) :=
  row_sound (r:=⟨8761786110,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4245 : meaning (9163931390,false) :=
  row_sound (r:=⟨9163931390,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4246 : meaning (8759705342,false) :=
  row_sound (r:=⟨8759705342,false,[(20,0)]⟩)
    (pushSound (k:=(8758656766,true)) (emptySound) step4101) (by decide +kernel)

theorem step4247 : meaning (675184382,false) :=
  row_sound (r:=⟨675184382,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4248 : meaning (708738814,false) :=
  row_sound (r:=⟨708738814,false,[(12,0)]⟩)
    (pushSound (k:=(573468414,true)) (emptySound) step3908) (by decide +kernel)

theorem step4249 : meaning (9298673406,true) :=
  row_sound (r:=⟨9298673406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(27,18),(29,19),(33,20)]⟩)
    (pushSound (k:=(708738814,false)) (pushSound (k:=(8761802494,false)) (pushSound (k:=(9164455678,false)) (pushSound (k:=(675184382,false)) (pushSound (k:=(8759705342,false)) (pushSound (k:=(9297624830,false)) (pushSound (k:=(9163931390,false)) (pushSound (k:=(708476670,false)) (pushSound (k:=(675053310,false)) (pushSound (k:=(8761786110,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(9163403006,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(673872638,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3616) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step4161) step3839) step1218) step3909) step3914) step4244) step4177) step4002) step4245) step4182) step4246) step4247) step4198) step4218) step4248) (by decide +kernel)

theorem step4250 : meaning (2208389037822,false) :=
  row_sound (r:=⟨2208389037822,false,[(26,0)]⟩)
    (pushSound (k:=(9298673406,true)) (emptySound) step4249) (by decide +kernel)

theorem step4251 : meaning (43725520638,false) :=
  row_sound (r:=⟨43725520638,false,[(12,0)]⟩)
    (pushSound (k:=(9230511870,true)) (emptySound) step3912) (by decide +kernel)

theorem step4252 : meaning (2242748776190,true) :=
  row_sound (r:=⟨2242748776190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(27,19),(29,20),(33,21),(35,22),(41,23)]⟩)
    (pushSound (k:=(43725520638,false)) (pushSound (k:=(2208389037822,false)) (pushSound (k:=(35135586046,false)) (pushSound (k:=(2242211905278,false)) (pushSound (k:=(2208254820094,false)) (pushSound (k:=(43658411774,false)) (pushSound (k:=(35102031614,false)) (pushSound (k:=(2242209808126,false)) (pushSound (k:=(2208387989246,false)) (pushSound (k:=(9231040254,false)) (pushSound (k:=(35068215038,false)) (pushSound (k:=(35101900542,false)) (pushSound (k:=(2242211888894,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(2208253767422,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(673872638,false)) (pushSound (k:=(540572926,false)) (pushSound (k:=(8826797694,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3616) FiniteStrategy.ThirteenCert.step34) step3660) step4008) step4161) step3839) step1218) step3913) step3914) step4227) step4228) step4229) step4230) step4231) step4144) step4232) step4203) step4241) step4242) step4243) step4250) step4251) (by decide +kernel)

theorem step4253 : meaning (569607928577790,false) :=
  row_sound (r:=⟨569607928577790,false,[(34,0)]⟩)
    (pushSound (k:=(2242748776190,true)) (emptySound) step4252) (by decide +kernel)

theorem step4254 : meaning (137903870,false) :=
  row_sound (r:=⟨137903870,false,[(11,0)]⟩)
    (pushSound (k:=(3159806,true)) (emptySound) step224) (by decide +kernel)

theorem step4255 : meaning (70532862,false) :=
  row_sound (r:=⟨70532862,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4256 : meaning (204226302,false) :=
  row_sound (r:=⟨204226302,false,[(11,0)]⟩)
    (pushSound (k:=(2373374,true)) (emptySound) step801) (by decide +kernel)

theorem step4257 : meaning (205274878,true) :=
  row_sound (r:=⟨205274878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(18,11),(19,12),(20,13),(21,14),(26,15),(27,16)]⟩)
    (pushSound (k:=(71057150,false)) (pushSound (k:=(138166014,false)) (pushSound (k:=(203177726,false)) (pushSound (k:=(204226302,false)) (pushSound (k:=(70532862,false)) (pushSound (k:=(137903870,false)) (pushSound (k:=(1842942,false)) (pushSound (k:=(2895614,false)) (pushSound (k:=(3421950,false)) (pushSound (k:=(2636542,false)) (pushSound (k:=(3685630,false)) (pushSound (k:=(203177598,false)) (pushSound (k:=(536254,false)) (pushSound (k:=(6878,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3869) FiniteStrategy.ThirteenCert.step280) step3657) step4012) step3921) step3922) step797) step3928) step3929) step4254) step4255) step4256) step4014) step4169) step3935) (by decide +kernel)

theorem step4258 : meaning (34565013246,false) :=
  row_sound (r:=⟨34565013246,false,[(35,0)]⟩)
    (pushSound (k:=(205274878,true)) (emptySound) step4257) (by decide +kernel)

theorem step4259 : meaning (70549246,false) :=
  row_sound (r:=⟨70549246,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4260 : meaning (204242686,false) :=
  row_sound (r:=⟨204242686,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4261 : meaning (205291262,false) :=
  row_sound (r:=⟨205291262,false,[(14,0)]⟩)
    (pushSound (k:=(205274878,true)) (emptySound) step4257) (by decide +kernel)

theorem step4262 : meaning (34565029630,true) :=
  row_sound (r:=⟨34565029630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(26,16),(27,17),(35,18)]⟩)
    (pushSound (k:=(205291262,false)) (pushSound (k:=(71073534,false)) (pushSound (k:=(34497920766,false)) (pushSound (k:=(34562932478,false)) (pushSound (k:=(204242686,false)) (pushSound (k:=(70549246,false)) (pushSound (k:=(137920254,false)) (pushSound (k:=(34565013246,false)) (pushSound (k:=(136077054,false)) (pushSound (k:=(70020862,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(2652926,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(203177598,false)) (pushSound (k:=(536254,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3607) FiniteStrategy.ThirteenCert.step47) step3657) step4012) step4168) step3970) step257) step3885) step4013) step4258) step4170) step4259) step4260) step4121) step4176) step3975) step4261) (by decide +kernel)

theorem step4263 : meaning (8899645964030,false) :=
  row_sound (r:=⟨8899645964030,false,[(28,0)]⟩)
    (pushSound (k:=(34565029630,true)) (emptySound) step4262) (by decide +kernel)

theorem step4264 : meaning (8830892801790,false) :=
  row_sound (r:=⟨8830892801790,false,[(27,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4265 : meaning (77682081534,false) :=
  row_sound (r:=⟨77682081534,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4266 : meaning (2225030987518,false) :=
  row_sound (r:=⟨2225030987518,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4267 : meaning (8916825964286,false) :=
  row_sound (r:=⟨8916825964286,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4268 : meaning (8908202475262,false) :=
  row_sound (r:=⟨8908202475262,false,[(28,0)]⟩)
    (pushSound (k:=(43121540862,true)) (emptySound) step4219) (by decide +kernel)

theorem step4269 : meaning (2293885730558,false) :=
  row_sound (r:=⟨2293885730558,false,[(18,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4270 : meaning (565209345195774,false) :=
  row_sound (r:=⟨565209345195774,false,[(17,0)]⟩)
    (pushSound (k:=(34565029630,true)) (emptySound) step4262) (by decide +kernel)

theorem step4271 : meaning (103706366,false) :=
  row_sound (r:=⟨103706366,false,[(10,0)]⟩)
    (pushSound (k:=(2779902,true)) (emptySound) step3849) (by decide +kernel)

theorem step4272 : meaning (34598698750,false) :=
  row_sound (r:=⟨34598698750,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4273 : meaning (69092146942,false) :=
  row_sound (r:=⟨69092146942,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4274 : meaning (237928190,false) :=
  row_sound (r:=⟨237928190,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4275 : meaning (8899646095102,false) :=
  row_sound (r:=⟨8899646095102,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4276 : meaning (34531589886,false) :=
  row_sound (r:=⟨34531589886,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4277 : meaning (406355710,false) :=
  row_sound (r:=⟨406355710,false,[(12,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step4278 : meaning (271875838,false) :=
  row_sound (r:=⟨271875838,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4279 : meaning (34764259070,false) :=
  row_sound (r:=⟨34764259070,false,[(12,0)]⟩)
    (pushSound (k:=(814846,true)) (emptySound) step3953) (by decide +kernel)

theorem step4280 : meaning (406617854,false) :=
  row_sound (r:=⟨406617854,false,[(28,0)]⟩)
    (pushSound (k:=(138182398,true)) (emptySound) step4175) (by decide +kernel)

theorem step4281 : meaning (34766356222,true) :=
  row_sound (r:=⟨34766356222,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(27,16),(28,17),(35,18)]⟩)
    (pushSound (k:=(406617854,false)) (pushSound (k:=(34497920766,false)) (pushSound (k:=(272400126,false)) (pushSound (k:=(34764259070,false)) (pushSound (k:=(137133822,false)) (pushSound (k:=(271875838,false)) (pushSound (k:=(406355710,false)) (pushSound (k:=(34497904382,false)) (pushSound (k:=(136077054,false)) (pushSound (k:=(2911998,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(2652926,false)) (pushSound (k:=(272137470,false)) (pushSound (k:=(136068734,false)) (pushSound (k:=(536254,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3607) FiniteStrategy.ThirteenCert.step47) step3657) step4160) step3969) step3970) step257) step3903) step4013) step4162) step4277) step4278) step4172) step4279) step3974) step4176) step4280) (by decide +kernel)

theorem step4282 : meaning (103485832958,false) :=
  row_sound (r:=⟨103485832958,false,[(36,0)]⟩)
    (pushSound (k:=(34766356222,true)) (emptySound) step4281) (by decide +kernel)

theorem step4283 : meaning (34799779582,false) :=
  row_sound (r:=⟨34799779582,false,[(27,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4284 : meaning (69025038078,false) :=
  row_sound (r:=⟨69025038078,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4285 : meaning (170819326,false) :=
  row_sound (r:=⟨170819326,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4286 : meaning (169754366,false) :=
  row_sound (r:=⟨169754366,false,[(12,0)]⟩)
    (pushSound (k:=(34483966,true)) (emptySound) step3898) (by decide +kernel)

theorem step4287 : meaning (404651774,false) :=
  row_sound (r:=⟨404651774,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4288 : meaning (438206206,true) :=
  row_sound (r:=⟨438206206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(25,16),(27,17),(28,18)]⟩)
    (pushSound (k:=(169770750,false)) (pushSound (k:=(303988478,false)) (pushSound (k:=(404651774,false)) (pushSound (k:=(168722174,false)) (pushSound (k:=(303464190,false)) (pushSound (k:=(437944062,false)) (pushSound (k:=(404520702,false)) (pushSound (k:=(169754366,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(34500350,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(270040318,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step3614) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step4009) step4010) step1158) step3905) step4132) step4286) step4036) step3988) step4067) step4100) step4287) step4150) step4138) (by decide +kernel)

theorem step4289 : meaning (34797944574,false) :=
  row_sound (r:=⟨34797944574,false,[(35,0)]⟩)
    (pushSound (k:=(438206206,true)) (emptySound) step4288) (by decide +kernel)

theorem step4290 : meaning (103485964030,false) :=
  row_sound (r:=⟨103485964030,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4291 : meaning (69025562366,false) :=
  row_sound (r:=⟨69025562366,false,[(18,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4292 : meaning (69159780094,false) :=
  row_sound (r:=⟨69159780094,false,[(21,0)]⟩)
    (pushSound (k:=(438206206,true)) (emptySound) step4288) (by decide +kernel)

theorem step4293 : meaning (34800041726,false) :=
  row_sound (r:=⟨34800041726,false,[(17,0)]⟩)
    (pushSound (k:=(34766356222,true)) (emptySound) step4281) (by decide +kernel)

theorem step4294 : meaning (103519518462,true) :=
  row_sound (r:=⟨103519518462,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(27,18),(28,19),(35,20),(36,21)]⟩)
    (pushSound (k:=(34800041726,false)) (pushSound (k:=(69159780094,false)) (pushSound (k:=(34531606270,false)) (pushSound (k:=(69025562366,false)) (pushSound (k:=(103485964030,false)) (pushSound (k:=(34797944574,false)) (pushSound (k:=(170819326,false)) (pushSound (k:=(69025038078,false)) (pushSound (k:=(34799779582,false)) (pushSound (k:=(103485832958,false)) (pushSound (k:=(34531589886,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(36597502,false)) (pushSound (k:=(69025036030,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(272137470,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step3969) step4205) step1260) step3907) step4132) step4276) step4282) step4283) step4284) step4285) step4289) step4290) step4291) step4217) step4292) step4293) (by decide +kernel)

theorem step4295 : meaning (8899612540670,false) :=
  row_sound (r:=⟨8899612540670,false,[(43,0)]⟩)
    (pushSound (k:=(103519518462,true)) (emptySound) step4294) (by decide +kernel)

theorem step4296 : meaning (69092671230,false) :=
  row_sound (r:=⟨69092671230,false,[(18,0)]⟩)
    (pushSound (k:=(305823486,true)) (emptySound) step4000) (by decide +kernel)

theorem step4297 : meaning (34598715134,false) :=
  row_sound (r:=⟨34598715134,false,[(17,0)]⟩)
    (pushSound (k:=(34565029630,true)) (emptySound) step4262) (by decide +kernel)

theorem step4298 : meaning (238960382,false) :=
  row_sound (r:=⟨238960382,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4299 : meaning (473726718,false) :=
  row_sound (r:=⟨473726718,false,[(14,0)]⟩)
    (pushSound (k:=(205274878,true)) (emptySound) step4257) (by decide +kernel)

theorem step4300 : meaning (372670206,false) :=
  row_sound (r:=⟨372670206,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4301 : meaning (505315070,false) :=
  row_sound (r:=⟨505315070,false,[(17,0)]⟩)
    (pushSound (k:=(471629566,true)) (emptySound) step4038) (by decide +kernel)

theorem step4302 : meaning (473857790,false) :=
  row_sound (r:=⟨473857790,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4303 : meaning (440303358,false) :=
  row_sound (r:=⟨440303358,false,[(21,0)]⟩)
    (pushSound (k:=(438206206,true)) (emptySound) step4288) (by decide +kernel)

theorem step4304 : meaning (373194494,false) :=
  row_sound (r:=⟨373194494,false,[(17,0)]⟩)
    (pushSound (k:=(339508990,true)) (emptySound) step3976) (by decide +kernel)

theorem step4305 : meaning (238976766,false) :=
  row_sound (r:=⟨238976766,false,[(21,0)]⟩)
    (pushSound (k:=(236879614,true)) (emptySound) step4140) (by decide +kernel)

theorem step4306 : meaning (507412222,true) :=
  row_sound (r:=⟨507412222,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(27,19),(28,20)]⟩)
    (pushSound (k:=(238976766,false)) (pushSound (k:=(373194494,false)) (pushSound (k:=(440303358,false)) (pushSound (k:=(473857790,false)) (pushSound (k:=(505315070,false)) (pushSound (k:=(237928190,false)) (pushSound (k:=(372670206,false)) (pushSound (k:=(440041214,false)) (pushSound (k:=(473726718,false)) (pushSound (k:=(238960382,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(103706366,false)) (pushSound (k:=(305559294,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(272137470,false)) (pushSound (k:=(236863102,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step3777) step3969) step4205) step1314) step4271) step4132) step4298) step4299) step4003) step4300) step4274) step4301) step4302) step4303) step4304) step4305) (by decide +kernel)

theorem step4307 : meaning (69226888958,false) :=
  row_sound (r:=⟨69226888958,false,[(36,0)]⟩)
    (pushSound (k:=(507412222,true)) (emptySound) step4306) (by decide +kernel)

theorem step4308 : meaning (8830960172798,false) :=
  row_sound (r:=⟨8830960172798,false,[(35,0)]⟩)
    (pushSound (k:=(507412222,true)) (emptySound) step4306) (by decide +kernel)

theorem step4309 : meaning (103586627326,false) :=
  row_sound (r:=⟨103586627326,false,[(26,0)]⟩)
    (pushSound (k:=(103519518462,true)) (emptySound) step4294) (by decide +kernel)

theorem step4310 : meaning (8899679649534,true) :=
  row_sound (r:=⟨8899679649534,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(27,19),(28,20),(35,21),(36,22),(43,23)]⟩)
    (pushSound (k:=(103586627326,false)) (pushSound (k:=(8830960172798,false)) (pushSound (k:=(69226888958,false)) (pushSound (k:=(34598715134,false)) (pushSound (k:=(69092671230,false)) (pushSound (k:=(8899612540670,false)) (pushSound (k:=(8899646095102,false)) (pushSound (k:=(34865053438,false)) (pushSound (k:=(237928190,false)) (pushSound (k:=(69092146942,false)) (pushSound (k:=(8830892801790,false)) (pushSound (k:=(8899645964030,false)) (pushSound (k:=(34598698750,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(103706366,false)) (pushSound (k:=(69025036030,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(272137470,false)) (pushSound (k:=(236863102,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step3777) step3969) step4205) step1260) step4271) step4132) step4272) step4263) step4264) step4273) step4274) step4152) step4275) step4295) step4296) step4297) step4307) step4308) step4309) (by decide +kernel)

theorem step4311 : meaning (8916859518718,false) :=
  row_sound (r:=⟨8916859518718,false,[(34,0)]⟩)
    (pushSound (k:=(8899679649534,true)) (emptySound) step4310) (by decide +kernel)

theorem step4312 : meaning (11107292839678,false) :=
  row_sound (r:=⟨11107292839678,false,[(21,0)]⟩)
    (pushSound (k:=(2242478243582,true)) (emptySound) step4155) (by decide +kernel)

theorem step4313 : meaning (2225032019710,false) :=
  row_sound (r:=⟨2225032019710,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4314 : meaning (69193203454,false) :=
  row_sound (r:=⟨69193203454,false,[(14,0)]⟩)
    (pushSound (k:=(205274878,true)) (emptySound) step4257) (by decide +kernel)

theorem step4315 : meaning (2225298374398,false) :=
  row_sound (r:=⟨2225298374398,false,[(17,0)]⟩)
    (pushSound (k:=(471629566,true)) (emptySound) step4038) (by decide +kernel)

theorem step4316 : meaning (86373203710,false) :=
  row_sound (r:=⟨86373203710,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4317 : meaning (8895495934,false) :=
  row_sound (r:=⟨8895495934,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4318 : meaning (9028140798,false) :=
  row_sound (r:=⟨9028140798,false,[(19,0)]⟩)
    (pushSound (k:=(8893398782,true)) (emptySound) step4068) (by decide +kernel)

theorem step4319 : meaning (406748926,false) :=
  row_sound (r:=⟨406748926,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4320 : meaning (9030237950,true) :=
  row_sound (r:=⟨9030237950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(27,18),(28,19),(33,20)]⟩)
    (pushSound (k:=(440303358,false)) (pushSound (k:=(8761802494,false)) (pushSound (k:=(8896020222,false)) (pushSound (k:=(406748926,false)) (pushSound (k:=(9028140798,false)) (pushSound (k:=(8760753918,false)) (pushSound (k:=(8895495934,false)) (pushSound (k:=(440041214,false)) (pushSound (k:=(406617854,false)) (pushSound (k:=(8761786110,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(8626532094,false)) (pushSound (k:=(305559294,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(272137470,false)) (pushSound (k:=(169754238,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4158) step3969) step4205) step1314) step4206) step3914) step4244) step4280) step4003) step4317) step4209) step4318) step4319) step4199) step4218) step4303) (by decide +kernel)

theorem step4321 : meaning (77749714686,false) :=
  row_sound (r:=⟨77749714686,false,[(36,0)]⟩)
    (pushSound (k:=(9030237950,true)) (emptySound) step4320) (by decide +kernel)

theorem step4322 : meaning (17416732286,false) :=
  row_sound (r:=⟨17416732286,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4323 : meaning (17418829566,false) :=
  row_sound (r:=⟨17418829566,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4324 : meaning (171605758,false) :=
  row_sound (r:=⟨171605758,false,[(11,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step4325 : meaning (104234750,false) :=
  row_sound (r:=⟨104234750,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4326 : meaning (17417797374,false) :=
  row_sound (r:=⟨17417797374,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4327 : meaning (17416748798,false) :=
  row_sound (r:=⟨17416748798,false,[(34,0)]⟩)
    (pushSound (k:=(236879614,true)) (emptySound) step4140) (by decide +kernel)

theorem step4328 : meaning (17385291518,false) :=
  row_sound (r:=⟨17385291518,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4329 : meaning (171867902,false) :=
  row_sound (r:=⟨171867902,false,[(17,0)]⟩)
    (pushSound (k:=(138182398,true)) (emptySound) step4175) (by decide +kernel)

theorem step4330 : meaning (17284628222,false) :=
  row_sound (r:=⟨17284628222,false,[(26,0)]⟩)
    (pushSound (k:=(37650174,true)) (emptySound) step4216) (by decide +kernel)

theorem step4331 : meaning (17418845950,true) :=
  row_sound (r:=⟨17418845950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(27,19),(34,20)]⟩)
    (pushSound (k:=(238976766,false)) (pushSound (k:=(17284628222,false)) (pushSound (k:=(171867902,false)) (pushSound (k:=(17385291518,false)) (pushSound (k:=(17416748798,false)) (pushSound (k:=(17417797374,false)) (pushSound (k:=(104234750,false)) (pushSound (k:=(171605758,false)) (pushSound (k:=(205291262,false)) (pushSound (k:=(17418829566,false)) (pushSound (k:=(169762558,false)) (pushSound (k:=(103706366,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(17416732286,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4322) step4168) step4205) step1168) step4271) step4132) step4323) step4261) step4324) step4325) step4326) step4327) step4328) step4329) step4330) step4305) (by decide +kernel)

theorem step4332 : meaning (2225032036094,false) :=
  row_sound (r:=⟨2225032036094,false,[(33,0)]⟩)
    (pushSound (k:=(17418845950,true)) (emptySound) step4331) (by decide +kernel)

theorem step4333 : meaning (86406758142,false) :=
  row_sound (r:=⟨86406758142,false,[(28,0)]⟩)
    (pushSound (k:=(17418845950,true)) (emptySound) step4331) (by decide +kernel)

theorem step4334 : meaning (2207852150526,false) :=
  row_sound (r:=⟨2207852150526,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4335 : meaning (8694169342,false) :=
  row_sound (r:=⟨8694169342,false,[(10,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4336 : meaning (2207851118334,false) :=
  row_sound (r:=⟨2207851118334,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4337 : meaning (2207850069758,false) :=
  row_sound (r:=⟨2207850069758,false,[(33,0)]⟩)
    (pushSound (k:=(236879614,true)) (emptySound) step4140) (by decide +kernel)

theorem step4338 : meaning (205422334,false) :=
  row_sound (r:=⟨205422334,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4339 : meaning (8692579966,false) :=
  row_sound (r:=⟨8692579966,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step4340 : meaning (8694677246,false) :=
  row_sound (r:=⟨8694677246,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4341 : meaning (8693645054,false) :=
  row_sound (r:=⟨8693645054,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4342 : meaning (71204606,false) :=
  row_sound (r:=⟨71204606,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4343 : meaning (8694693630,true) :=
  row_sound (r:=⟨8694693630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(33,19)]⟩)
    (pushSound (k:=(104759038,false)) (pushSound (k:=(8627584766,false)) (pushSound (k:=(71204606,false)) (pushSound (k:=(8692596478,false)) (pushSound (k:=(8693645054,false)) (pushSound (k:=(8694169342,false)) (pushSound (k:=(37388030,false)) (pushSound (k:=(71073534,false)) (pushSound (k:=(8694677246,false)) (pushSound (k:=(8625479422,false)) (pushSound (k:=(8693640958,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(2783998,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(8692579966,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4339) step4168) step3991) step1168) step3910) step4186) step4340) step3975) step3999) step4335) step4341) step4131) step4342) step4211) step4239) (by decide +kernel)

theorem step4344 : meaning (2207717949182,false) :=
  row_sound (r:=⟨2207717949182,false,[(41,0)]⟩)
    (pushSound (k:=(8694693630,true)) (emptySound) step4343) (by decide +kernel)

theorem step4345 : meaning (8828911358,false) :=
  row_sound (r:=⟨8828911358,false,[(27,0)]⟩)
    (pushSound (k:=(8694693630,true)) (emptySound) step4343) (by decide +kernel)

theorem step4346 : meaning (2207852166910,true) :=
  row_sound (r:=⟨2207852166910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(27,19),(33,20),(41,21)]⟩)
    (pushSound (k:=(8828911358,false)) (pushSound (k:=(238976766,false)) (pushSound (k:=(2207717949182,false)) (pushSound (k:=(8761802494,false)) (pushSound (k:=(205422334,false)) (pushSound (k:=(2207850069758,false)) (pushSound (k:=(2207851118334,false)) (pushSound (k:=(8694169342,false)) (pushSound (k:=(171605758,false)) (pushSound (k:=(205291262,false)) (pushSound (k:=(2207852150526,false)) (pushSound (k:=(8759697150,false)) (pushSound (k:=(8693640958,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(137001726,false)) (pushSound (k:=(3702014,false)) (pushSound (k:=(8826797694,false)) (pushSound (k:=(34221758,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step385) step4204) FiniteStrategy.ThirteenCert.step34) step3660) step4008) step4168) step4205) step1168) step3910) step3914) step4334) step4261) step4324) step4335) step4336) step4337) step4338) step4218) step4344) step4305) step4345) (by decide +kernel)

theorem step4347 : meaning (2276840079102,false) :=
  row_sound (r:=⟨2276840079102,false,[(28,0)]⟩)
    (pushSound (k:=(2207852166910,true)) (emptySound) step4346) (by decide +kernel)

theorem step4348 : meaning (2225300471550,false) :=
  row_sound (r:=⟨2225300471550,false,[(26,0)]⟩)
    (pushSound (k:=(9030237950,true)) (emptySound) step4320) (by decide +kernel)

theorem step4349 : meaning (8828894974,false) :=
  row_sound (r:=⟨8828894974,false,[(11,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step4350 : meaning (8827862782,false) :=
  row_sound (r:=⟨8827862782,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step4351 : meaning (9095249662,false) :=
  row_sound (r:=⟨9095249662,false,[(17,0)]⟩)
    (pushSound (k:=(471629566,true)) (emptySound) step4038) (by decide +kernel)

end Sylver.RootExtensions
