import RootExtension03
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step1024 : meaning (2254574,false) :=
  row_sound (r:=⟨2254574,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1026 : meaning (2254590,true) :=
  row_sound (r:=⟨2254590,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(14,9),(17,10),(21,11)]⟩)
    (pushSound (k:=(157438,false)) (pushSound (k:=(2123518,false)) (pushSound (k:=(2238206,false)) (pushSound (k:=(149246,false)) (pushSound (k:=(156414,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(140926,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(17118,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step1024) FiniteStrategy.ThirteenCert.step144) step63) step451) step162) step940) FiniteStrategy.ThirteenCert.step168) step657) step204) step973) (by decide +kernel)

theorem step1027 : meaning (35809022,false) :=
  row_sound (r:=⟨35809022,false,[(25,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1028 : meaning (2246654,false) :=
  row_sound (r:=⟨2246654,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1029 : meaning (2238462,false) :=
  row_sound (r:=⟨2238462,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1030 : meaning (33712126,false) :=
  row_sound (r:=⟨33712126,false,[(25,0)]⟩)
    (pushSound (k:=(157694,true)) (emptySound) step976) (by decide +kernel)

theorem step1031 : meaning (2254846,false) :=
  row_sound (r:=⟨2254846,false,[(8,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1032 : meaning (35809278,true) :=
  row_sound (r:=⟨35809278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(17,11),(21,12),(25,13)]⟩)
    (pushSound (k:=(2254846,false)) (pushSound (k:=(33712126,false)) (pushSound (k:=(35678206,false)) (pushSound (k:=(2238462,false)) (pushSound (k:=(2246654,false)) (pushSound (k:=(156670,false)) (pushSound (k:=(157182,false)) (pushSound (k:=(35809022,false)) (pushSound (k:=(141182,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) step464) step846) step454) step1027) step508) step944) step1028) step1029) step468) step1030) step1031) (by decide +kernel)

theorem step1033 : meaning (52590590,false) :=
  row_sound (r:=⟨52590590,false,[(12,0)]⟩)
    (pushSound (k:=(35809278,true)) (emptySound) step1032) (by decide +kernel)

theorem step1034 : meaning (572946430,false) :=
  row_sound (r:=⟨572946430,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1035 : meaning (556169214,false) :=
  row_sound (r:=⟨556169214,false,[(21,0)]⟩)
    (pushSound (k:=(554072062,true)) (emptySound) step980) (by decide +kernel)

theorem step1036 : meaning (52852734,false) :=
  row_sound (r:=⟨52852734,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step1037 : meaning (589723646,true) :=
  row_sound (r:=⟨589723646,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(21,14),(24,15),(25,16),(29,17)]⟩)
    (pushSound (k:=(52852734,false)) (pushSound (k:=(556169214,false)) (pushSound (k:=(572946430,false)) (pushSound (k:=(587626494,false)) (pushSound (k:=(52590590,false)) (pushSound (k:=(589592574,false)) (pushSound (k:=(19281918,false)) (pushSound (k:=(36067326,false)) (pushSound (k:=(572942334,false)) (pushSound (k:=(17200126,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(572946174,false)) (pushSound (k:=(16922494,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step951) step846) step918) step937) step1014) step961) step946) step1015) step1016) step1023) step1033) step982) step1034) step1035) step1036) (by decide +kernel)

theorem step1038 : meaning (598112254,false) :=
  row_sound (r:=⟨598112254,false,[(23,0)]⟩)
    (pushSound (k:=(589723646,true)) (emptySound) step1037) (by decide +kernel)

theorem step1039 : meaning (329676798,false) :=
  row_sound (r:=⟨329676798,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step1040 : meaning (866547710,true) :=
  row_sound (r:=⟨866547710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(21,14),(23,15),(24,16),(25,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(329676798,false)) (pushSound (k:=(598112254,false)) (pushSound (k:=(832993278,false)) (pushSound (k:=(849770494,false)) (pushSound (k:=(858159102,false)) (pushSound (k:=(864450558,false)) (pushSound (k:=(329414654,false)) (pushSound (k:=(597981182,false)) (pushSound (k:=(27670526,false)) (pushSound (k:=(44455934,false)) (pushSound (k:=(572942334,false)) (pushSound (k:=(294024190,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(572946174,false)) (pushSound (k:=(16922494,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step913) step846) step918) step937) step304) step938) step946) step947) step948) step949) step950) step990) step991) step992) step1009) step1038) step1039) (by decide +kernel)

theorem step1041 : meaning (619342886910,false) :=
  row_sound (r:=⟨619342886910,false,[(20,0)]⟩)
    (pushSound (k:=(866547710,true)) (emptySound) step1040) (by decide +kernel)

theorem step1042 : meaning (550622885886,false) :=
  row_sound (r:=⟨550622885886,false,[(19,0)]⟩)
    (pushSound (k:=(866547710,true)) (emptySound) step1040) (by decide +kernel)

theorem step1043 : meaning (562852830,false) :=
  row_sound (r:=⟨562852830,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1044 : meaning (1341182,false) :=
  row_sound (r:=⟨1341182,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1045 : meaning (549886,false) :=
  row_sound (r:=⟨549886,false,[(19,0)]⟩)
    (pushSound (k:=(25598,true)) (emptySound) step942) (by decide +kernel)

theorem step1046 : meaning (812030,true) :=
  row_sound (r:=⟨812030,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(13,8),(14,9),(18,10),(19,11)]⟩)
    (pushSound (k:=(287742,false)) (pushSound (k:=(549886,false)) (pushSound (k:=(795646,false)) (pushSound (k:=(803838,false)) (pushSound (k:=(25086,false)) (pushSound (k:=(25342,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step381) step422) step72) step118) step198) RootLocalSteps.step159) step531) step387) step1045) step943) (by decide +kernel)

theorem step1047 : meaning (562852862,false) :=
  row_sound (r:=⟨562852862,false,[(12,0)]⟩)
    (pushSound (k:=(812030,true)) (emptySound) step1046) (by decide +kernel)

theorem step1048 : meaning (43800574,false) :=
  row_sound (r:=⟨43800574,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step1049 : meaning (27015166,false) :=
  row_sound (r:=⟨27015166,false,[(8,0)]⟩)
    (pushSound (k:=(1324798,true)) (emptySound) step804) (by decide +kernel)

theorem step1050 : meaning (596932606,false) :=
  row_sound (r:=⟨596932606,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1051 : meaning (596408318,false) :=
  row_sound (r:=⟨596408318,false,[(18,0)]⟩)
    (pushSound (k:=(59275262,true)) (emptySound) step882) (by decide +kernel)

theorem step1052 : meaning (1079038,false) :=
  row_sound (r:=⟨1079038,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1053 : meaning (554494,false) :=
  row_sound (r:=⟨554494,false,[(8,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1054 : meaning (35153918,false) :=
  row_sound (r:=⟨35153918,false,[(8,0)]⟩)
    (pushSound (k:=(26366,true)) (emptySound) step203) (by decide +kernel)

theorem step1061 : meaning (18364414,false) :=
  row_sound (r:=⟨18364414,false,[(13,0)]⟩)
    (pushSound (k:=(1579006,true)) (emptySound) FiniteStrategy.ThirteenCert.step1144) (by decide +kernel)

theorem step1062 : meaning (51410942,false) :=
  row_sound (r:=⟨51410942,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1063 : meaning (553982,false) :=
  row_sound (r:=⟨553982,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step1065 : meaning (538622,false) :=
  row_sound (r:=⟨538622,false,[(8,0)]⟩)
    (pushSound (k:=(14078,true)) (emptySound) step221) (by decide +kernel)

theorem step1066 : meaning (555006,false) :=
  row_sound (r:=⟨555006,false,[(19,0)]⟩)
    (pushSound (k:=(30718,true)) (emptySound) step857) (by decide +kernel)

theorem step1067 : meaning (34109438,true) :=
  row_sound (r:=⟨34109438,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(25,13)]⟩)
    (pushSound (k:=(555006,false)) (pushSound (k:=(33585150,false)) (pushSound (k:=(538622,false)) (pushSound (k:=(34101246,false)) (pushSound (k:=(34105342,false)) (pushSound (k:=(553982,false)) (pushSound (k:=(554494,false)) (pushSound (k:=(30462,false)) (pushSound (k:=(538494,false)) (pushSound (k:=(34105278,false)) (pushSound (k:=(553950,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step900) step874) step875) step231) step1053) step1063) step518) FiniteStrategy.ThirteenCert.step2391) step1065) step858) step1066) (by decide +kernel)

theorem step1068 : meaning (35158014,false) :=
  row_sound (r:=⟨35158014,false,[(20,0)]⟩)
    (pushSound (k:=(34109438,true)) (emptySound) step1067) (by decide +kernel)

theorem step1069 : meaning (18380798,false) :=
  row_sound (r:=⟨18380798,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1070 : meaning (51935230,true) :=
  row_sound (r:=⟨51935230,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(20,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(18380798,false)) (pushSound (k:=(35158014,false)) (pushSound (k:=(50886654,false)) (pushSound (k:=(51410942,false)) (pushSound (k:=(18364414,false)) (pushSound (k:=(35149822,false)) (pushSound (k:=(35153918,false)) (pushSound (k:=(17331198,false)) (pushSound (k:=(554494,false)) (pushSound (k:=(1079038,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(17331166,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step821) step81) step132) step1052) step1053) step885) step1054) FiniteStrategy.ThirteenCert.step2372) step1061) step1062) step879) step1068) step1069) (by decide +kernel)

theorem step1071 : meaning (34948806654,false) :=
  row_sound (r:=⟨34948806654,false,[(18,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step1072 : meaning (9975806,false) :=
  row_sound (r:=⟨9975806,false,[(10,0)]⟩)
    (pushSound (k:=(8926206,true)) (emptySound) step839) (by decide +kernel)

theorem step1073 : meaning (43022334,false) :=
  row_sound (r:=⟨43022334,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1074 : meaning (9992190,false) :=
  row_sound (r:=⟨9992190,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1075 : meaning (43546622,true) :=
  row_sound (r:=⟨43546622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(20,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(9992190,false)) (pushSound (k:=(35158014,false)) (pushSound (k:=(42498046,false)) (pushSound (k:=(43022334,false)) (pushSound (k:=(9975806,false)) (pushSound (k:=(43538430,false)) (pushSound (k:=(35153918,false)) (pushSound (k:=(8942590,false)) (pushSound (k:=(8943102,false)) (pushSound (k:=(1079038,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(553950,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step900) step81) step132) step1052) step876) step901) step1054) FiniteStrategy.ThirteenCert.step680) step1072) step1073) step880) step1068) step1074) (by decide +kernel)

theorem step1076 : meaning (580679678,false) :=
  row_sound (r:=⟨580679678,false,[(18,0)]⟩)
    (pushSound (k:=(43546622,true)) (emptySound) step1075) (by decide +kernel)

theorem step1077 : meaning (34923640830,false) :=
  row_sound (r:=⟨34923640830,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1078 : meaning (25981918,false) :=
  row_sound (r:=⟨25981918,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1079 : meaning (25981950,false) :=
  row_sound (r:=⟨25981950,false,[(12,0)]⟩)
    (pushSound (k:=(812030,true)) (emptySound) step1046) (by decide +kernel)

theorem step1080 : meaning (60061694,false) :=
  row_sound (r:=⟨60061694,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1081 : meaning (59537406,false) :=
  row_sound (r:=⟨59537406,false,[(18,0)]⟩)
    (pushSound (k:=(59275262,true)) (emptySound) step882) (by decide +kernel)

theorem step1082 : meaning (52197374,false) :=
  row_sound (r:=⟨52197374,false,[(18,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step1083 : meaning (43808766,false) :=
  row_sound (r:=⟨43808766,false,[(18,0)]⟩)
    (pushSound (k:=(43546622,true)) (emptySound) step1075) (by decide +kernel)

theorem step1084 : meaning (27031550,false) :=
  row_sound (r:=⟨27031550,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1085 : meaning (60585982,true) :=
  row_sound (r:=⟨60585982,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(23,15),(24,16),(25,17)]⟩)
    (pushSound (k:=(27031550,false)) (pushSound (k:=(43808766,false)) (pushSound (k:=(52197374,false)) (pushSound (k:=(59537406,false)) (pushSound (k:=(60061694,false)) (pushSound (k:=(60323838,false)) (pushSound (k:=(27015166,false)) (pushSound (k:=(43800574,false)) (pushSound (k:=(35416062,false)) (pushSound (k:=(25981950,false)) (pushSound (k:=(8943102,false)) (pushSound (k:=(1341182,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(25981918,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1078) step81) step132) step1044) step876) step1079) step544) step1048) step1049) step883) step1080) step1081) step1082) step1083) step1084) (by decide +kernel)

theorem step1086 : meaning (34420324350,false) :=
  row_sound (r:=⟨34420324350,false,[(35,0)]⟩)
    (pushSound (k:=(60585982,true)) (emptySound) step1085) (by decide +kernel)

theorem step1087 : meaning (597456894,false) :=
  row_sound (r:=⟨597456894,false,[(29,0)]⟩)
    (pushSound (k:=(60585982,true)) (emptySound) step1085) (by decide +kernel)

theorem step1088 : meaning (34957195262,true) :=
  row_sound (r:=⟨34957195262,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(23,15),(24,16),(25,17),(29,18),(35,19)]⟩)
    (pushSound (k:=(597456894,false)) (pushSound (k:=(34420324350,false)) (pushSound (k:=(34923640830,false)) (pushSound (k:=(580679678,false)) (pushSound (k:=(34948806654,false)) (pushSound (k:=(596408318,false)) (pushSound (k:=(596932606,false)) (pushSound (k:=(60323838,false)) (pushSound (k:=(27015166,false)) (pushSound (k:=(43800574,false)) (pushSound (k:=(35416062,false)) (pushSound (k:=(562852862,false)) (pushSound (k:=(8943102,false)) (pushSound (k:=(1341182,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(562852830,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1043) step81) step132) step1044) step876) step1047) step544) step1048) step1049) step883) step1050) step1051) step1071) step1076) step1077) step1086) step1087) (by decide +kernel)

theorem step1089 : meaning (584981575678,false) :=
  row_sound (r:=⟨584981575678,false,[(17,0)]⟩)
    (pushSound (k:=(34957195262,true)) (emptySound) step1088) (by decide +kernel)

theorem step1090 : meaning (17971070,false) :=
  row_sound (r:=⟨17971070,false,[(12,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1091 : meaning (573990910,false) :=
  row_sound (r:=⟨573990910,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1092 : meaning (37115902,false) :=
  row_sound (r:=⟨37115902,false,[(9,0)]⟩)
    (pushSound (k:=(2250238,true)) (emptySound) FiniteStrategy.ThirteenCert.step1610) (by decide +kernel)

theorem step1093 : meaning (20330494,false) :=
  row_sound (r:=⟨20330494,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1094 : meaning (590641150,false) :=
  row_sound (r:=⟨590641150,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1095 : meaning (160734,false) :=
  row_sound (r:=⟨160734,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1096 : meaning (271742718,false) :=
  row_sound (r:=⟨271742718,false,[(12,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1098 : meaning (144382,false) :=
  row_sound (r:=⟨144382,false,[(17,0)]⟩)
    (pushSound (k:=(13310,true)) (emptySound) step836) (by decide +kernel)

theorem step1099 : meaning (160766,true) :=
  row_sound (r:=⟨160766,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(17,11)]⟩)
    (pushSound (k:=(29694,false)) (pushSound (k:=(144382,false)) (pushSound (k:=(152574,false)) (pushSound (k:=(156670,false)) (pushSound (k:=(160254,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(13182,false)) (pushSound (k:=(25534,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1095) step939) step123) step921) RootLocalSteps.step164) step944) FiniteStrategy.ThirteenCert.step604) step1098) step855) (by decide +kernel)

theorem step1100 : meaning (16937982,false) :=
  row_sound (r:=⟨16937982,false,[(24,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1101 : meaning (3303422,false) :=
  row_sound (r:=⟨3303422,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1103 : meaning (20068350,false) :=
  row_sound (r:=⟨20068350,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1104 : meaning (19953662,false) :=
  row_sound (r:=⟨19953662,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1105 : meaning (287471614,false) :=
  row_sound (r:=⟨287471614,false,[(17,0)]⟩)
    (pushSound (k:=(18905086,true)) (emptySound) step896) (by decide +kernel)

theorem step1106 : meaning (1210110,false) :=
  row_sound (r:=⟨1210110,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1107 : meaning (1206270,false) :=
  row_sound (r:=⟨1206270,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1111 : meaning (17971198,false) :=
  row_sound (r:=⟨17971198,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1112 : meaning (17856510,false) :=
  row_sound (r:=⟨17856510,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1113 : meaning (1210366,false) :=
  row_sound (r:=⟨1210366,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1114 : meaning (17987582,true) :=
  row_sound (r:=⟨17987582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(24,14)]⟩)
    (pushSound (k:=(1210366,false)) (pushSound (k:=(16939006,false)) (pushSound (k:=(17856510,false)) (pushSound (k:=(17971198,false)) (pushSound (k:=(1202174,false)) (pushSound (k:=(1206270,false)) (pushSound (k:=(16937982,false)) (pushSound (k:=(161278,false)) (pushSound (k:=(1210110,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step1095) step78) step1090) step1106) step952) step1100) step1107) FiniteStrategy.ThirteenCert.step1858) step1111) step1112) step977) step1113) (by decide +kernel)

theorem step1115 : meaning (286423038,false) :=
  row_sound (r:=⟨286423038,false,[(28,0)]⟩)
    (pushSound (k:=(17987582,true)) (emptySound) step1114) (by decide +kernel)

theorem step1116 : meaning (271742974,false) :=
  row_sound (r:=⟨271742974,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1117 : meaning (20084734,false) :=
  row_sound (r:=⟨20084734,false,[(21,0)]⟩)
    (pushSound (k:=(17987582,true)) (emptySound) step1114) (by decide +kernel)

theorem step1118 : meaning (288520190,true) :=
  row_sound (r:=⟨288520190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(21,14),(24,15),(28,16)]⟩)
    (pushSound (k:=(20084734,false)) (pushSound (k:=(271742974,false)) (pushSound (k:=(286423038,false)) (pushSound (k:=(287471614,false)) (pushSound (k:=(19953662,false)) (pushSound (k:=(20068350,false)) (pushSound (k:=(3299326,false)) (pushSound (k:=(3303422,false)) (pushSound (k:=(16937982,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(271742718,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step1095) step78) step1090) step1096) step1014) step1100) step1101) FiniteStrategy.ThirteenCert.step2793) step1103) step1104) step1105) step1115) step1116) step1117) (by decide +kernel)

theorem step1119 : meaning (322074622,false) :=
  row_sound (r:=⟨322074622,false,[(25,0)]⟩)
    (pushSound (k:=(288520190,true)) (emptySound) step1118) (by decide +kernel)

theorem step1120 : meaning (857110526,false) :=
  row_sound (r:=⟨857110526,false,[(20,0)]⟩)
    (pushSound (k:=(856061950,true)) (emptySound) step989) (by decide +kernel)

theorem step1121 : meaning (1193854,false) :=
  row_sound (r:=⟨1193854,false,[(12,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1122 : meaning (842430206,false) :=
  row_sound (r:=⟨842430206,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1123 : meaning (268858366,false) :=
  row_sound (r:=⟨268858366,false,[(12,0)]⟩)
    (pushSound (k:=(418814,true)) (emptySound) step945) (by decide +kernel)

theorem step1124 : meaning (3553278,false) :=
  row_sound (r:=⟨3553278,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1125 : meaning (573863934,false) :=
  row_sound (r:=⟨573863934,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1126 : meaning (305297406,false) :=
  row_sound (r:=⟨305297406,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1127 : meaning (841381886,false) :=
  row_sound (r:=⟨841381886,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1128 : meaning (269907710,false) :=
  row_sound (r:=⟨269907710,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1129 : meaning (538339326,false) :=
  row_sound (r:=⟨538339326,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1131 : meaning (283646,false) :=
  row_sound (r:=⟨283646,false,[(18,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) FiniteStrategy.ThirteenCert.step602) (by decide +kernel)

theorem step1132 : meaning (414718,true) :=
  row_sound (r:=⟨414718,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(14,9),(17,10),(18,11)]⟩)
    (pushSound (k:=(152574,false)) (pushSound (k:=(283646,false)) (pushSound (k:=(398334,false)) (pushSound (k:=(410622,false)) (pushSound (k:=(152062,false)) (pushSound (k:=(152318,false)) (pushSound (k:=(4990,false)) (pushSound (k:=(17342,false)) (pushSound (k:=(152542,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step1593) FiniteStrategy.ThirteenCert.step552) FiniteStrategy.ThirteenCert.step599) FiniteStrategy.ThirteenCert.step167) FiniteStrategy.ThirteenCert.step596) step941) step406) step1131) FiniteStrategy.ThirteenCert.step604) (by decide +kernel)

theorem step1133 : meaning (1464318,false) :=
  row_sound (r:=⟨1464318,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1134 : meaning (1456126,false) :=
  row_sound (r:=⟨1456126,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1135 : meaning (538212350,false) :=
  row_sound (r:=⟨538212350,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1136 : meaning (269645822,false) :=
  row_sound (r:=⟨269645822,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1137 : meaning (805730302,false) :=
  row_sound (r:=⟨805730302,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1138 : meaning (1472254,false) :=
  row_sound (r:=⟨1472254,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1139 : meaning (422910,false) :=
  row_sound (r:=⟨422910,false,[(12,0)]⟩)
    (pushSound (k:=(418814,true)) (emptySound) step945) (by decide +kernel)

theorem step1140 : meaning (1468414,false) :=
  row_sound (r:=⟨1468414,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1141 : meaning (1341438,false) :=
  row_sound (r:=⟨1341438,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1142 : meaning (423934,false) :=
  row_sound (r:=⟨423934,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1143 : meaning (1472510,true) :=
  row_sound (r:=⟨1472510,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14)]⟩)
    (pushSound (k:=(423934,false)) (pushSound (k:=(1210366,false)) (pushSound (k:=(1341438,false)) (pushSound (k:=(1456126,false)) (pushSound (k:=(1464318,false)) (pushSound (k:=(1468414,false)) (pushSound (k:=(422910,false)) (pushSound (k:=(161278,false)) (pushSound (k:=(1472254,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step951) step78) step1121) step1138) step952) step1139) step1140) step1133) step1134) step1141) step1113) step1142) (by decide +kernel)

theorem step1144 : meaning (538343422,false) :=
  row_sound (r:=⟨538343422,false,[(29,0)]⟩)
    (pushSound (k:=(1472510,true)) (emptySound) step1143) (by decide +kernel)

theorem step1145 : meaning (269907966,false) :=
  row_sound (r:=⟨269907966,false,[(28,0)]⟩)
    (pushSound (k:=(1472510,true)) (emptySound) step1143) (by decide +kernel)

theorem step1146 : meaning (806778878,true) :=
  row_sound (r:=⟨806778878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(28,15),(29,16)]⟩)
    (pushSound (k:=(269907966,false)) (pushSound (k:=(538343422,false)) (pushSound (k:=(805730302,false)) (pushSound (k:=(269645822,false)) (pushSound (k:=(538212350,false)) (pushSound (k:=(1456126,false)) (pushSound (k:=(1464318,false)) (pushSound (k:=(538339326,false)) (pushSound (k:=(268858366,false)) (pushSound (k:=(161278,false)) (pushSound (k:=(269907710,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step951) step78) step1121) step1128) step952) step1123) step1129) step1133) step1134) step1135) step1136) step1137) step1144) step1145) (by decide +kernel)

theorem step1147 : meaning (840333310,false) :=
  row_sound (r:=⟨840333310,false,[(25,0)]⟩)
    (pushSound (k:=(806778878,true)) (emptySound) step1146) (by decide +kernel)

theorem step1148 : meaning (808876030,false) :=
  row_sound (r:=⟨808876030,false,[(21,0)]⟩)
    (pushSound (k:=(806778878,true)) (emptySound) step1146) (by decide +kernel)

theorem step1149 : meaning (35026686,false) :=
  row_sound (r:=⟨35026686,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1150 : meaning (571893758,false) :=
  row_sound (r:=⟨571893758,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1151 : meaning (35018750,false) :=
  row_sound (r:=⟨35018750,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1152 : meaning (571766782,false) :=
  row_sound (r:=⟨571766782,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1153 : meaning (34764798,false) :=
  row_sound (r:=⟨34764798,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1154 : meaning (570849278,false) :=
  row_sound (r:=⟨570849278,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1155 : meaning (35026942,false) :=
  row_sound (r:=⟨35026942,false,[(25,0)]⟩)
    (pushSound (k:=(1472510,true)) (emptySound) step1143) (by decide +kernel)

theorem step1156 : meaning (571897854,true) :=
  row_sound (r:=⟨571897854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(25,15),(29,16)]⟩)
    (pushSound (k:=(35026942,false)) (pushSound (k:=(538343422,false)) (pushSound (k:=(570849278,false)) (pushSound (k:=(34764798,false)) (pushSound (k:=(571766782,false)) (pushSound (k:=(1456126,false)) (pushSound (k:=(35018750,false)) (pushSound (k:=(571893758,false)) (pushSound (k:=(422910,false)) (pushSound (k:=(161278,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step951) step78) step1121) step1149) step952) step1139) step1150) step1151) step1134) step1152) step1153) step1154) step1144) step1155) (by decide +kernel)

theorem step1157 : meaning (573995006,false) :=
  row_sound (r:=⟨573995006,false,[(21,0)]⟩)
    (pushSound (k:=(571897854,true)) (emptySound) step1156) (by decide +kernel)

theorem step1158 : meaning (303462142,false) :=
  row_sound (r:=⟨303462142,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1159 : meaning (34895870,false) :=
  row_sound (r:=⟨34895870,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1160 : meaning (303200254,false) :=
  row_sound (r:=⟨303200254,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1161 : meaning (302413822,false) :=
  row_sound (r:=⟨302413822,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1162 : meaning (303462398,true) :=
  row_sound (r:=⟨303462398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(25,15),(28,16)]⟩)
    (pushSound (k:=(35026942,false)) (pushSound (k:=(269907966,false)) (pushSound (k:=(302413822,false)) (pushSound (k:=(303200254,false)) (pushSound (k:=(34895870,false)) (pushSound (k:=(1456126,false)) (pushSound (k:=(35018750,false)) (pushSound (k:=(35022846,false)) (pushSound (k:=(268858366,false)) (pushSound (k:=(161278,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step951) step78) step1121) step1158) step952) step1123) step619) step1151) step1134) step1159) step1160) step1161) step1145) step1155) (by decide +kernel)

theorem step1163 : meaning (305559550,false) :=
  row_sound (r:=⟨305559550,false,[(21,0)]⟩)
    (pushSound (k:=(303462398,true)) (emptySound) step1162) (by decide +kernel)

theorem step1164 : meaning (842430462,true) :=
  row_sound (r:=⟨842430462,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(25,16),(28,17),(29,18)]⟩)
    (pushSound (k:=(305559550,false)) (pushSound (k:=(573995006,false)) (pushSound (k:=(808876030,false)) (pushSound (k:=(840333310,false)) (pushSound (k:=(841381886,false)) (pushSound (k:=(305297406,false)) (pushSound (k:=(573863934,false)) (pushSound (k:=(3553278,false)) (pushSound (k:=(37115902,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(268858366,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(842430206,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step951) step78) step1121) step1122) step1014) step1123) step1091) step1092) step1124) step1125) step1126) step1127) step1147) step1148) step1157) step1163) (by decide +kernel)

theorem step1165 : meaning (69561907198,false) :=
  row_sound (r:=⟨69561907198,false,[(36,0)]⟩)
    (pushSound (k:=(842430462,true)) (emptySound) step1164) (by decide +kernel)

theorem step1166 : meaning (825653246,false) :=
  row_sound (r:=⟨825653246,false,[(18,0)]⟩)
    (pushSound (k:=(288520190,true)) (emptySound) step1118) (by decide +kernel)

theorem step1167 : meaning (69310248958,false) :=
  row_sound (r:=⟨69310248958,false,[(20,0)]⟩)
    (pushSound (k:=(589723646,true)) (emptySound) step1037) (by decide +kernel)

theorem step1168 : meaning (37123838,false) :=
  row_sound (r:=⟨37123838,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1169 : meaning (37119998,false) :=
  row_sound (r:=⟨37119998,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1170 : meaning (53770238,false) :=
  row_sound (r:=⟨53770238,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1172 : meaning (34764542,false) :=
  row_sound (r:=⟨34764542,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1173 : meaning (3307262,false) :=
  row_sound (r:=⟨3307262,false,[(12,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1174 : meaning (36861694,true) :=
  row_sound (r:=⟨36861694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(17,11),(20,12),(21,13),(25,14)]⟩)
    (pushSound (k:=(3307262,false)) (pushSound (k:=(34764542,false)) (pushSound (k:=(35813118,false)) (pushSound (k:=(3176190,false)) (pushSound (k:=(3290878,false)) (pushSound (k:=(34756350,false)) (pushSound (k:=(35809022,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(2127102,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step494) FiniteStrategy.ThirteenCert.step123) step63) step793) step920) step921) step1027) FiniteStrategy.ThirteenCert.step174) step798) step226) step933) step1172) step1173) (by decide +kernel)

theorem step1175 : meaning (53639166,false) :=
  row_sound (r:=⟨53639166,false,[(8,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step1176 : meaning (51804158,false) :=
  row_sound (r:=⟨51804158,false,[(20,0)]⟩)
    (pushSound (k:=(50755582,true)) (emptySound) step987) (by decide +kernel)

theorem step1177 : meaning (36993022,false) :=
  row_sound (r:=⟨36993022,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1178 : meaning (36861950,false) :=
  row_sound (r:=⟨36861950,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1179 : meaning (36075518,false) :=
  row_sound (r:=⟨36075518,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1180 : meaning (3569662,false) :=
  row_sound (r:=⟨3569662,false,[(21,0)]⟩)
    (pushSound (k:=(1472510,true)) (emptySound) step1143) (by decide +kernel)

theorem step1181 : meaning (37124094,true) :=
  row_sound (r:=⟨37124094,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(25,16)]⟩)
    (pushSound (k:=(3569662,false)) (pushSound (k:=(35026942,false)) (pushSound (k:=(36075518,false)) (pushSound (k:=(36861950,false)) (pushSound (k:=(36993022,false)) (pushSound (k:=(3553278,false)) (pushSound (k:=(37115902,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(422910,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step951) step78) step1121) step1168) step1014) step1139) step1169) step1092) step1124) step1177) step1178) step1179) step1155) step1180) (by decide +kernel)

theorem step1182 : meaning (68756600830,false) :=
  row_sound (r:=⟨68756600830,false,[(36,0)]⟩)
    (pushSound (k:=(37124094,true)) (emptySound) step1181) (by decide +kernel)

theorem step1183 : meaning (2516990,false) :=
  row_sound (r:=⟨2516990,false,[(10,0)]⟩)
    (pushSound (k:=(418814,true)) (emptySound) step945) (by decide +kernel)

theorem step1184 : meaning (2512894,false) :=
  row_sound (r:=⟨2512894,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1185 : meaning (19036158,false) :=
  row_sound (r:=⟨19036158,false,[(17,0)]⟩)
    (pushSound (k:=(18905086,true)) (emptySound) step896) (by decide +kernel)

theorem step1186 : meaning (2521086,false) :=
  row_sound (r:=⟨2521086,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1187 : meaning (19298302,true) :=
  row_sound (r:=⟨19298302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(21,14),(24,15)]⟩)
    (pushSound (k:=(2521086,false)) (pushSound (k:=(17201150,false)) (pushSound (k:=(19036158,false)) (pushSound (k:=(19167230,false)) (pushSound (k:=(19281918,false)) (pushSound (k:=(2512894,false)) (pushSound (k:=(2516990,false)) (pushSound (k:=(17200126,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(2520830,false)) (pushSound (k:=(16922494,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step951) step846) step918) step935) step1014) step961) step1183) step1184) step1016) step1021) step1185) step979) step1186) (by decide +kernel)

theorem step1188 : meaning (20346878,false) :=
  row_sound (r:=⟨20346878,false,[(20,0)]⟩)
    (pushSound (k:=(19298302,true)) (emptySound) step1187) (by decide +kernel)

theorem step1189 : meaning (53901310,false) :=
  row_sound (r:=⟨53901310,false,[(24,0)]⟩)
    (pushSound (k:=(37124094,true)) (emptySound) step1181) (by decide +kernel)

theorem step1190 : meaning (68773378046,true) :=
  row_sound (r:=⟨68773378046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(24,16),(25,17),(36,18)]⟩)
    (pushSound (k:=(53901310,false)) (pushSound (k:=(20346878,false)) (pushSound (k:=(68756600830,false)) (pushSound (k:=(51804158,false)) (pushSound (k:=(52852734,false)) (pushSound (k:=(53639166,false)) (pushSound (k:=(53770238,false)) (pushSound (k:=(20330494,false)) (pushSound (k:=(37115902,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(17200126,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step951) step78) step1090) step1168) step1014) step961) step1169) step1092) step1093) step1170) step1175) step1036) step1176) step1182) step1188) step1189) (by decide +kernel)

theorem step1191 : meaning (69041813502,false) :=
  row_sound (r:=⟨69041813502,false,[(28,0)]⟩)
    (pushSound (k:=(68773378046,true)) (emptySound) step1190) (by decide +kernel)

theorem step1192 : meaning (859207678,false) :=
  row_sound (r:=⟨859207678,false,[(24,0)]⟩)
    (pushSound (k:=(842430462,true)) (emptySound) step1164) (by decide +kernel)

theorem step1193 : meaning (69578684414,true) :=
  row_sound (r:=⟨69578684414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(24,16),(25,17),(28,18),(29,19),(36,20)]⟩)
    (pushSound (k:=(859207678,false)) (pushSound (k:=(69041813502,false)) (pushSound (k:=(69310248958,false)) (pushSound (k:=(825653246,false)) (pushSound (k:=(69561907198,false)) (pushSound (k:=(857110526,false)) (pushSound (k:=(858159102,false)) (pushSound (k:=(322074622,false)) (pushSound (k:=(590641150,false)) (pushSound (k:=(20330494,false)) (pushSound (k:=(37115902,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(285635582,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(69561906942,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step951) step78) step1090) step807) step1014) step953) step1091) step1092) step1093) step1094) step1119) step991) step1120) step1165) step1166) step1167) step1191) step1192) (by decide +kernel)

theorem step1194 : meaning (103938947070,false) :=
  row_sound (r:=⟨103938947070,false,[(19,0)]⟩)
    (pushSound (k:=(69578684414,true)) (emptySound) step1193) (by decide +kernel)

theorem step1195 : meaning (9204702,false) :=
  row_sound (r:=⟨9204702,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1196 : meaning (546075646,false) :=
  row_sound (r:=⟨546075646,false,[(12,0)]⟩)
    (pushSound (k:=(812030,true)) (emptySound) step1046) (by decide +kernel)

theorem step1197 : meaning (37513214,false) :=
  row_sound (r:=⟨37513214,false,[(8,0)]⟩)
    (pushSound (k:=(2385662,true)) (emptySound) step206) (by decide +kernel)

theorem step1198 : meaning (12335102,false) :=
  row_sound (r:=⟨12335102,false,[(9,0)]⟩)
    (pushSound (k:=(2635262,true)) (emptySound) step827) (by decide +kernel)

theorem step1199 : meaning (582252542,false) :=
  row_sound (r:=⟨582252542,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1200 : meaning (581728254,false) :=
  row_sound (r:=⟨581728254,false,[(18,0)]⟩)
    (pushSound (k:=(44595198,true)) (emptySound) step907) (by decide +kernel)

theorem step1201 : meaning (3684350,false) :=
  row_sound (r:=⟨3684350,false,[(8,0)]⟩)
    (pushSound (k:=(3159806,true)) (emptySound) step224) (by decide +kernel)

theorem step1202 : meaning (36730878,false) :=
  row_sound (r:=⟨36730878,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1203 : meaning (3700734,false) :=
  row_sound (r:=⟨3700734,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1204 : meaning (37255166,true) :=
  row_sound (r:=⟨37255166,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(20,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(3700734,false)) (pushSound (k:=(35158014,false)) (pushSound (k:=(36206590,false)) (pushSound (k:=(36730878,false)) (pushSound (k:=(3684350,false)) (pushSound (k:=(37246974,false)) (pushSound (k:=(37251070,false)) (pushSound (k:=(553982,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(3176190,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(553950,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step900) step81) step132) step226) step884) step1063) step841) FiniteStrategy.ThirteenCert.step699) step1201) step1202) step892) step1068) step1203) (by decide +kernel)

theorem step1205 : meaning (69293864958,false) :=
  row_sound (r:=⟨69293864958,false,[(18,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step1206 : meaning (549222398,false) :=
  row_sound (r:=⟨549222398,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1207 : meaning (9204734,false) :=
  row_sound (r:=⟨9204734,false,[(12,0)]⟩)
    (pushSound (k:=(812030,true)) (emptySound) step1046) (by decide +kernel)

theorem step1208 : meaning (45381630,false) :=
  row_sound (r:=⟨45381630,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1209 : meaning (44857342,false) :=
  row_sound (r:=⟨44857342,false,[(18,0)]⟩)
    (pushSound (k:=(44595198,true)) (emptySound) step907) (by decide +kernel)

theorem step1210 : meaning (37517310,false) :=
  row_sound (r:=⟨37517310,false,[(18,0)]⟩)
    (pushSound (k:=(37255166,true)) (emptySound) step1204) (by decide +kernel)

theorem step1211 : meaning (12351486,false) :=
  row_sound (r:=⟨12351486,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1212 : meaning (45905918,true) :=
  row_sound (r:=⟨45905918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(23,16),(25,17)]⟩)
    (pushSound (k:=(12351486,false)) (pushSound (k:=(37517310,false)) (pushSound (k:=(43808766,false)) (pushSound (k:=(44857342,false)) (pushSound (k:=(45381630,false)) (pushSound (k:=(45643774,false)) (pushSound (k:=(12335102,false)) (pushSound (k:=(45897726,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(9204734,false)) (pushSound (k:=(11040254,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(9204702,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1195) step81) step132) step257) step828) step1207) step1197) step779) step1198) step908) step1208) step1209) step1083) step1210) step1211) (by decide +kernel)

theorem step1213 : meaning (68765382654,false) :=
  row_sound (r:=⟨68765382654,false,[(36,0)]⟩)
    (pushSound (k:=(45905918,true)) (emptySound) step1212) (by decide +kernel)

theorem step1214 : meaning (582776830,false) :=
  row_sound (r:=⟨582776830,false,[(29,0)]⟩)
    (pushSound (k:=(45905918,true)) (emptySound) step1212) (by decide +kernel)

theorem step1215 : meaning (69302253566,true) :=
  row_sound (r:=⟨69302253566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(23,16),(25,17),(29,18),(36,19)]⟩)
    (pushSound (k:=(582776830,false)) (pushSound (k:=(68765382654,false)) (pushSound (k:=(549222398,false)) (pushSound (k:=(69293864958,false)) (pushSound (k:=(580679678,false)) (pushSound (k:=(581728254,false)) (pushSound (k:=(582252542,false)) (pushSound (k:=(45643774,false)) (pushSound (k:=(12335102,false)) (pushSound (k:=(68765374462,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(546075646,false)) (pushSound (k:=(11040254,false)) (pushSound (k:=(540309246,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(9204702,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1195) step81) step132) step207) step828) step1196) step1197) step682) step1198) step908) step1199) step1200) step1076) step1205) step1206) step1213) step1214) (by decide +kernel)

theorem step1216 : meaning (69570820094,false) :=
  row_sound (r:=⟨69570820094,false,[(17,0)]⟩)
    (pushSound (k:=(69302253566,true)) (emptySound) step1215) (by decide +kernel)

theorem step1217 : meaning (584950118398,false) :=
  row_sound (r:=⟨584950118398,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1218 : meaning (573994750,false) :=
  row_sound (r:=⟨573994750,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1219 : meaning (68764981246,false) :=
  row_sound (r:=⟨68764981246,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1220 : meaning (28719102,false) :=
  row_sound (r:=⟨28719102,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1221 : meaning (599029758,false) :=
  row_sound (r:=⟨599029758,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1222 : meaning (62027774,false) :=
  row_sound (r:=⟨62027774,false,[(8,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step1223 : meaning (9852926,false) :=
  row_sound (r:=⟨9852926,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1224 : meaning (26621950,false) :=
  row_sound (r:=⟨26621950,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1225 : meaning (563378174,false) :=
  row_sound (r:=⟨563378174,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1226 : meaning (26376190,false) :=
  row_sound (r:=⟨26376190,false,[(23,0)]⟩)
    (pushSound (k:=(17987582,true)) (emptySound) step1114) (by decide +kernel)

theorem step1227 : meaning (555120638,false) :=
  row_sound (r:=⟨555120638,false,[(18,0)]⟩)
    (pushSound (k:=(17987582,true)) (emptySound) step1114) (by decide +kernel)

theorem step1228 : meaning (8549374,false) :=
  row_sound (r:=⟨8549374,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1230 : meaning (9582590,false) :=
  row_sound (r:=⟨9582590,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1231 : meaning (9467902,false) :=
  row_sound (r:=⟨9467902,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1232 : meaning (8550398,false) :=
  row_sound (r:=⟨8550398,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1233 : meaning (9598974,true) :=
  row_sound (r:=⟨9598974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(23,14)]⟩)
    (pushSound (k:=(1210366,false)) (pushSound (k:=(8550398,false)) (pushSound (k:=(9467902,false)) (pushSound (k:=(9582590,false)) (pushSound (k:=(9590782,false)) (pushSound (k:=(1206270,false)) (pushSound (k:=(8549374,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(1210110,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step1095) step78) step1121) step1106) step993) step1228) step1107) FiniteStrategy.ThirteenCert.step1942) step1230) step1231) step1232) step1113) (by decide +kernel)

theorem step1234 : meaning (546732030,false) :=
  row_sound (r:=⟨546732030,false,[(18,0)]⟩)
    (pushSound (k:=(9598974,true)) (emptySound) step1233) (by decide +kernel)

theorem step1235 : meaning (26638334,false) :=
  row_sound (r:=⟨26638334,false,[(20,0)]⟩)
    (pushSound (k:=(25589758,true)) (emptySound) step1006) (by decide +kernel)

theorem step1236 : meaning (563509246,true) :=
  row_sound (r:=⟨563509246,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(23,15),(24,16),(29,17)]⟩)
    (pushSound (k:=(26638334,false)) (pushSound (k:=(546732030,false)) (pushSound (k:=(555120638,false)) (pushSound (k:=(562460670,false)) (pushSound (k:=(26376190,false)) (pushSound (k:=(563378174,false)) (pushSound (k:=(26621950,false)) (pushSound (k:=(9852926,false)) (pushSound (k:=(538339326,false)) (pushSound (k:=(25588734,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(1472254,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1000) step78) step1090) step1138) step993) step1001) step1129) step1223) step1224) step1225) step1226) step999) step1227) step1234) step1235) (by decide +kernel)

theorem step1237 : meaning (597063678,false) :=
  row_sound (r:=⟨597063678,false,[(25,0)]⟩)
    (pushSound (k:=(563509246,true)) (emptySound) step1236) (by decide +kernel)

theorem step1238 : meaning (8811518,false) :=
  row_sound (r:=⟨8811518,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1239 : meaning (45504510,false) :=
  row_sound (r:=⟨45504510,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1240 : meaning (11941886,false) :=
  row_sound (r:=⟨11941886,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1241 : meaning (45250558,false) :=
  row_sound (r:=⟨45250558,false,[(8,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step1242 : meaning (581335038,false) :=
  row_sound (r:=⟨581335038,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1243 : meaning (580286462,false) :=
  row_sound (r:=⟨580286462,false,[(23,0)]⟩)
    (pushSound (k:=(571897854,true)) (emptySound) step1156) (by decide +kernel)

theorem step1244 : meaning (540440318,false) :=
  row_sound (r:=⟨540440318,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1245 : meaning (540436478,false) :=
  row_sound (r:=⟨540436478,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1246 : meaning (3561470,false) :=
  row_sound (r:=⟨3561470,false,[(9,0)]⟩)
    (pushSound (k:=(2250238,true)) (emptySound) FiniteStrategy.ThirteenCert.step1610) (by decide +kernel)

theorem step1247 : meaning (540309502,false) :=
  row_sound (r:=⟨540309502,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1248 : meaning (3307518,false) :=
  row_sound (r:=⟨3307518,false,[(10,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1249 : meaning (539391998,false) :=
  row_sound (r:=⟨539391998,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1250 : meaning (540440574,true) :=
  row_sound (r:=⟨540440574,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(29,16)]⟩)
    (pushSound (k:=(3569662,false)) (pushSound (k:=(538343422,false)) (pushSound (k:=(539391998,false)) (pushSound (k:=(3307518,false)) (pushSound (k:=(540309502,false)) (pushSound (k:=(3553278,false)) (pushSound (k:=(3561470,false)) (pushSound (k:=(540436478,false)) (pushSound (k:=(422910,false)) (pushSound (k:=(2258430,false)) (pushSound (k:=(540440318,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step951) step78) step1121) step1244) step1014) step1139) step1245) step1246) step1124) step1247) step1248) step1249) step1144) step1180) (by decide +kernel)

theorem step1251 : meaning (548829182,false) :=
  row_sound (r:=⟨548829182,false,[(23,0)]⟩)
    (pushSound (k:=(540440574,true)) (emptySound) step1250) (by decide +kernel)

theorem step1252 : meaning (45512702,false) :=
  row_sound (r:=⟨45512702,false,[(23,0)]⟩)
    (pushSound (k:=(37124094,true)) (emptySound) step1181) (by decide +kernel)

theorem step1253 : meaning (582383614,true) :=
  row_sound (r:=⟨582383614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(25,17),(29,18)]⟩)
    (pushSound (k:=(45512702,false)) (pushSound (k:=(548829182,false)) (pushSound (k:=(573995006,false)) (pushSound (k:=(580286462,false)) (pushSound (k:=(581335038,false)) (pushSound (k:=(45250558,false)) (pushSound (k:=(582252542,false)) (pushSound (k:=(11941886,false)) (pushSound (k:=(45504510,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(8811518,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1000) step78) step1121) step1218) step304) step1238) step1091) step1239) step1240) step1199) step1241) step1242) step1243) step1157) step1251) step1252) (by decide +kernel)

theorem step1254 : meaning (69301860350,false) :=
  row_sound (r:=⟨69301860350,false,[(36,0)]⟩)
    (pushSound (k:=(582383614,true)) (emptySound) step1253) (by decide +kernel)

theorem step1255 : meaning (565606398,false) :=
  row_sound (r:=⟨565606398,false,[(21,0)]⟩)
    (pushSound (k:=(563509246,true)) (emptySound) step1236) (by decide +kernel)

theorem step1256 : meaning (68781766654,false) :=
  row_sound (r:=⟨68781766654,false,[(23,0)]⟩)
    (pushSound (k:=(68773378046,true)) (emptySound) step1190) (by decide +kernel)

theorem step1257 : meaning (599160830,false) :=
  row_sound (r:=⟨599160830,false,[(24,0)]⟩)
    (pushSound (k:=(582383614,true)) (emptySound) step1253) (by decide +kernel)

theorem step1258 : meaning (69318637566,true) :=
  row_sound (r:=⟨69318637566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(25,18),(29,19),(36,20)]⟩)
    (pushSound (k:=(599160830,false)) (pushSound (k:=(68781766654,false)) (pushSound (k:=(565606398,false)) (pushSound (k:=(69301860350,false)) (pushSound (k:=(69310248958,false)) (pushSound (k:=(597063678,false)) (pushSound (k:=(598112254,false)) (pushSound (k:=(62027774,false)) (pushSound (k:=(599029758,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(68764981246,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(25588734,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1000) step78) step1090) step1218) step304) step1001) step1091) step1219) step1220) step1221) step1222) step1038) step1237) step1167) step1254) step1255) step1256) step1257) (by decide +kernel)

theorem step1259 : meaning (103678900222,false) :=
  row_sound (r:=⟨103678900222,false,[(19,0)]⟩)
    (pushSound (k:=(69318637566,true)) (emptySound) step1258) (by decide +kernel)

theorem step1260 : meaning (69025036030,false) :=
  row_sound (r:=⟨69025036030,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1261 : meaning (62158846,false) :=
  row_sound (r:=⟨62158846,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1277 : meaning (550086277118,false) :=
  row_sound (r:=⟨550086277118,false,[(13,0)]⟩)
    (pushSound (k:=(45242366,true)) (emptySound) FiniteStrategy.ThirteenCert.step1613) (by decide +kernel)

theorem step1278 : meaning (43407358,false) :=
  row_sound (r:=⟨43407358,false,[(9,0)]⟩)
    (pushSound (k:=(8541694,true)) (emptySound) FiniteStrategy.ThirteenCert.step1607) (by decide +kernel)

theorem step1279 : meaning (303199998,false) :=
  row_sound (r:=⟨303199998,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

end Sylver.RootExtensions
