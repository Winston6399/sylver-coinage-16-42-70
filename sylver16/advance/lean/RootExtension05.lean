import RootExtension04
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step1280 : meaning (34760702,false) :=
  row_sound (r:=⟨34760702,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1281 : meaning (310540286,false) :=
  row_sound (r:=⟨310540286,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1282 : meaning (278034430,false) :=
  row_sound (r:=⟨278034430,false,[(28,0)]⟩)
    (pushSound (k:=(9598974,true)) (emptySound) step1233) (by decide +kernel)

theorem step1283 : meaning (43153406,false) :=
  row_sound (r:=⟨43153406,false,[(25,0)]⟩)
    (pushSound (k:=(9598974,true)) (emptySound) step1233) (by decide +kernel)

theorem step1284 : meaning (311588862,true) :=
  row_sound (r:=⟨311588862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(23,14),(25,15),(28,16)]⟩)
    (pushSound (k:=(43153406,false)) (pushSound (k:=(278034430,false)) (pushSound (k:=(303200254,false)) (pushSound (k:=(310540286,false)) (pushSound (k:=(43022334,false)) (pushSound (k:=(9582590,false)) (pushSound (k:=(43145214,false)) (pushSound (k:=(34760702,false)) (pushSound (k:=(8549374,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(303199998,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step1095) step78) step1121) step1279) step993) step1228) step1280) FiniteStrategy.ThirteenCert.step1608) step1230) step1073) step1281) step1160) step1282) step1283) (by decide +kernel)

theorem step1285 : meaning (328366078,false) :=
  row_sound (r:=⟨328366078,false,[(24,0)]⟩)
    (pushSound (k:=(311588862,true)) (emptySound) step1284) (by decide +kernel)

theorem step1286 : meaning (8680414,false) :=
  row_sound (r:=⟨8680414,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1287 : meaning (8664030,false) :=
  row_sound (r:=⟨8664030,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1288 : meaning (271358,false) :=
  row_sound (r:=⟨271358,false,[(8,0)]⟩)
    (pushSound (k:=(8958,true)) (emptySound) step382) (by decide +kernel)

theorem step1289 : meaning (267262,false) :=
  row_sound (r:=⟨267262,false,[(9,0)]⟩)
    (pushSound (k:=(4606,true)) (emptySound) FiniteStrategy.ThirteenCert.step937) (by decide +kernel)

theorem step1290 : meaning (275454,false) :=
  row_sound (r:=⟨275454,false,[(18,0)]⟩)
    (pushSound (k:=(13310,true)) (emptySound) step836) (by decide +kernel)

theorem step1291 : meaning (8664062,true) :=
  row_sound (r:=⟨8664062,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(18,10),(23,11)]⟩)
    (pushSound (k:=(275454,false)) (pushSound (k:=(8401918,false)) (pushSound (k:=(267262,false)) (pushSound (k:=(271358,false)) (pushSound (k:=(12798,false)) (pushSound (k:=(13054,false)) (pushSound (k:=(13182,false)) (pushSound (k:=(9150,false)) (pushSound (k:=(8664030,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step381) step1287) step65) step123) step214) RootLocalSteps.step161) step1288) step1289) step837) step1290) (by decide +kernel)

theorem step1292 : meaning (25457662,false) :=
  row_sound (r:=⟨25457662,false,[(14,0)]⟩)
    (pushSound (k:=(8664062,true)) (emptySound) step1291) (by decide +kernel)

theorem step1293 : meaning (42227710,false) :=
  row_sound (r:=⟨42227710,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1294 : meaning (25442302,false) :=
  row_sound (r:=⟨25442302,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1295 : meaning (42235902,false) :=
  row_sound (r:=⟨42235902,false,[(18,0)]⟩)
    (pushSound (k:=(41973758,true)) (emptySound) step866) (by decide +kernel)

theorem step1296 : meaning (59013118,true) :=
  row_sound (r:=⟨59013118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(23,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(25458686,false)) (pushSound (k:=(42235902,false)) (pushSound (k:=(50624510,false)) (pushSound (k:=(58750974,false)) (pushSound (k:=(25442302,false)) (pushSound (k:=(42227710,false)) (pushSound (k:=(33843198,false)) (pushSound (k:=(25457662,false)) (pushSound (k:=(8418814,false)) (pushSound (k:=(292606,false)) (pushSound (k:=(14206,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(8680414,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1286) step846) step130) step248) step313) step1292) step623) step1293) step1294) step861) step984) step1295) step1003) (by decide +kernel)

theorem step1297 : meaning (327579646,false) :=
  row_sound (r:=⟨327579646,false,[(17,0)]⟩)
    (pushSound (k:=(59013118,true)) (emptySound) step1296) (by decide +kernel)

theorem step1298 : meaning (320239614,false) :=
  row_sound (r:=⟨320239614,false,[(24,0)]⟩)
    (pushSound (k:=(303462398,true)) (emptySound) step1162) (by decide +kernel)

theorem step1299 : meaning (311851006,false) :=
  row_sound (r:=⟨311851006,false,[(18,0)]⟩)
    (pushSound (k:=(311588862,true)) (emptySound) step1284) (by decide +kernel)

theorem step1300 : meaning (269645566,false) :=
  row_sound (r:=⟨269645566,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1301 : meaning (25326590,false) :=
  row_sound (r:=⟨25326590,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1302 : meaning (26359806,false) :=
  row_sound (r:=⟨26359806,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1303 : meaning (26245118,false) :=
  row_sound (r:=⟨26245118,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1304 : meaning (294811646,true) :=
  row_sound (r:=⟨294811646,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(23,14),(24,15),(28,16)]⟩)
    (pushSound (k:=(26376190,false)) (pushSound (k:=(278034430,false)) (pushSound (k:=(286423038,false)) (pushSound (k:=(293763070,false)) (pushSound (k:=(26245118,false)) (pushSound (k:=(26359806,false)) (pushSound (k:=(9590782,false)) (pushSound (k:=(1206270,false)) (pushSound (k:=(25326590,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(269645566,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step1095) step78) step1090) step1300) step993) step1301) step1107) FiniteStrategy.ThirteenCert.step1942) step1302) step1303) step997) step1115) step1282) step1226) (by decide +kernel)

theorem step1305 : meaning (295073790,false) :=
  row_sound (r:=⟨295073790,false,[(18,0)]⟩)
    (pushSound (k:=(294811646,true)) (emptySound) step1304) (by decide +kernel)

theorem step1306 : meaning (9844734,false) :=
  row_sound (r:=⟨9844734,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1307 : meaning (43284478,false) :=
  row_sound (r:=⟨43284478,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1308 : meaning (42366974,false) :=
  row_sound (r:=⟨42366974,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1309 : meaning (9861118,false) :=
  row_sound (r:=⟨9861118,false,[(18,0)]⟩)
    (pushSound (k:=(9598974,true)) (emptySound) step1233) (by decide +kernel)

theorem step1310 : meaning (43415550,true) :=
  row_sound (r:=⟨43415550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(23,15),(25,16)]⟩)
    (pushSound (k:=(9861118,false)) (pushSound (k:=(35026942,false)) (pushSound (k:=(42366974,false)) (pushSound (k:=(43153406,false)) (pushSound (k:=(43284478,false)) (pushSound (k:=(9844734,false)) (pushSound (k:=(43407358,false)) (pushSound (k:=(35022846,false)) (pushSound (k:=(8811518,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1000) step78) step1121) step1149) step993) step1238) step619) step1278) step1306) step1307) step1283) step1308) step1155) step1309) (by decide +kernel)

theorem step1311 : meaning (60192766,false) :=
  row_sound (r:=⟨60192766,false,[(24,0)]⟩)
    (pushSound (k:=(43415550,true)) (emptySound) step1310) (by decide +kernel)

theorem step1312 : meaning (328628222,true) :=
  row_sound (r:=⟨328628222,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(23,15),(24,16),(25,17),(28,18)]⟩)
    (pushSound (k:=(60192766,false)) (pushSound (k:=(295073790,false)) (pushSound (k:=(311851006,false)) (pushSound (k:=(320239614,false)) (pushSound (k:=(327579646,false)) (pushSound (k:=(328366078,false)) (pushSound (k:=(60061694,false)) (pushSound (k:=(26621950,false)) (pushSound (k:=(43407358,false)) (pushSound (k:=(35022846,false)) (pushSound (k:=(294024190,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step913) step78) step1090) step1158) step993) step938) step619) step1278) step1224) step1080) step1285) step1297) step1298) step1299) step1305) step1311) (by decide +kernel)

theorem step1313 : meaning (550084442110,false) :=
  row_sound (r:=⟨550084442110,false,[(39,0)]⟩)
    (pushSound (k:=(328628222,true)) (emptySound) step1312) (by decide +kernel)

theorem step1314 : meaning (305559294,false) :=
  row_sound (r:=⟨305559294,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1315 : meaning (277246974,false) :=
  row_sound (r:=⟨277246974,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1316 : meaning (313686014,false) :=
  row_sound (r:=⟨313686014,false,[(13,0)]⟩)
    (pushSound (k:=(45242366,true)) (emptySound) FiniteStrategy.ThirteenCert.step1613) (by decide +kernel)

theorem step1317 : meaning (312899582,false) :=
  row_sound (r:=⟨312899582,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1318 : meaning (11679742,false) :=
  row_sound (r:=⟨11679742,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1319 : meaning (11565054,false) :=
  row_sound (r:=⟨11565054,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1320 : meaning (279083006,false) :=
  row_sound (r:=⟨279083006,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1321 : meaning (11696126,false) :=
  row_sound (r:=⟨11696126,false,[(21,0)]⟩)
    (pushSound (k:=(9598974,true)) (emptySound) step1233) (by decide +kernel)

theorem step1322 : meaning (280131582,true) :=
  row_sound (r:=⟨280131582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(20,13),(21,14),(23,15),(28,16)]⟩)
    (pushSound (k:=(11696126,false)) (pushSound (k:=(271742974,false)) (pushSound (k:=(278034430,false)) (pushSound (k:=(279083006,false)) (pushSound (k:=(11565054,false)) (pushSound (k:=(11679742,false)) (pushSound (k:=(11687934,false)) (pushSound (k:=(3303422,false)) (pushSound (k:=(8549374,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(271742718,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step1095) step78) step1121) step1096) step304) step1228) step1101) FiniteStrategy.ThirteenCert.step1612) step1318) step1319) step1320) step1282) step1116) step1321) (by decide +kernel)

theorem step1323 : meaning (280393726,false) :=
  row_sound (r:=⟨280393726,false,[(18,0)]⟩)
    (pushSound (k:=(280131582,true)) (emptySound) step1322) (by decide +kernel)

theorem step1324 : meaning (313948158,true) :=
  row_sound (r:=⟨313948158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(25,17),(28,18)]⟩)
    (pushSound (k:=(45512702,false)) (pushSound (k:=(280393726,false)) (pushSound (k:=(305559550,false)) (pushSound (k:=(311851006,false)) (pushSound (k:=(312899582,false)) (pushSound (k:=(313686014,false)) (pushSound (k:=(45381630,false)) (pushSound (k:=(11941886,false)) (pushSound (k:=(45504510,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(277246974,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(305559294,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step913) step78) step1121) step1314) step304) step1315) step1169) step1239) step1240) step1208) step1316) step1317) step1299) step1163) step1323) step1252) (by decide +kernel)

theorem step1325 : meaning (69033424894,false) :=
  row_sound (r:=⟨69033424894,false,[(36,0)]⟩)
    (pushSound (k:=(313948158,true)) (emptySound) step1324) (by decide +kernel)

theorem step1326 : meaning (272004862,false) :=
  row_sound (r:=⟨272004862,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1327 : meaning (11950078,false) :=
  row_sound (r:=⟨11950078,false,[(10,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1328 : meaning (28604414,false) :=
  row_sound (r:=⟨28604414,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1329 : meaning (296908798,false) :=
  row_sound (r:=⟨296908798,false,[(21,0)]⟩)
    (pushSound (k:=(294811646,true)) (emptySound) step1304) (by decide +kernel)

theorem step1330 : meaning (2385918,false) :=
  row_sound (r:=⟨2385918,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step1331 : meaning (10770430,false) :=
  row_sound (r:=⟨10770430,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1332 : meaning (27539454,false) :=
  row_sound (r:=⟨27539454,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1333 : meaning (10778622,false) :=
  row_sound (r:=⟨10778622,false,[(18,0)]⟩)
    (pushSound (k:=(10516478,true)) (emptySound) step905) (by decide +kernel)

theorem step1334 : meaning (27555838,true) :=
  row_sound (r:=⟨27555838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(21,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(10778622,false)) (pushSound (k:=(19167230,false)) (pushSound (k:=(25458686,false)) (pushSound (k:=(27293694,false)) (pushSound (k:=(27539454,false)) (pushSound (k:=(10770430,false)) (pushSound (k:=(2385918,false)) (pushSound (k:=(25457662,false)) (pushSound (k:=(10515966,false)) (pushSound (k:=(2389758,false)) (pushSound (k:=(14206,false)) (pushSound (k:=(26558,false)) (pushSound (k:=(8680414,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1286) step846) step130) step929) step343) step1292) step1330) step1331) step1332) step871) step1003) step1021) step1333) (by decide +kernel)

theorem step1335 : meaning (296122366,false) :=
  row_sound (r:=⟨296122366,false,[(17,0)]⟩)
    (pushSound (k:=(27555838,true)) (emptySound) step1334) (by decide +kernel)

theorem step1336 : meaning (288782334,false) :=
  row_sound (r:=⟨288782334,false,[(18,0)]⟩)
    (pushSound (k:=(288520190,true)) (emptySound) step1118) (by decide +kernel)

theorem step1337 : meaning (3569406,false) :=
  row_sound (r:=⟨3569406,false,[(14,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1338 : meaning (11827198,false) :=
  row_sound (r:=⟨11827198,false,[(7,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step1339 : meaning (10909694,false) :=
  row_sound (r:=⟨10909694,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1340 : meaning (11958270,true) :=
  row_sound (r:=⟨11958270,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16)]⟩)
    (pushSound (k:=(3569662,false)) (pushSound (k:=(9861118,false)) (pushSound (k:=(10909694,false)) (pushSound (k:=(11696126,false)) (pushSound (k:=(11827198,false)) (pushSound (k:=(11941886,false)) (pushSound (k:=(11950078,false)) (pushSound (k:=(3565566,false)) (pushSound (k:=(8811518,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(3569406,false)) (pushSound (k:=(1193854,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step1000) step78) step1121) step1337) step304) step1238) step648) step1327) step1240) step1338) step1321) step1339) step1309) step1180) (by decide +kernel)

theorem step1341 : meaning (28735486,false) :=
  row_sound (r:=⟨28735486,false,[(24,0)]⟩)
    (pushSound (k:=(11958270,true)) (emptySound) step1340) (by decide +kernel)

theorem step1342 : meaning (297170942,true) :=
  row_sound (r:=⟨297170942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(28,18)]⟩)
    (pushSound (k:=(28735486,false)) (pushSound (k:=(280393726,false)) (pushSound (k:=(288782334,false)) (pushSound (k:=(295073790,false)) (pushSound (k:=(296122366,false)) (pushSound (k:=(296908798,false)) (pushSound (k:=(28604414,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(11950078,false)) (pushSound (k:=(3565566,false)) (pushSound (k:=(294024190,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(272004862,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step913) step78) step1090) step1326) step304) step938) step648) step1327) step1220) step1328) step1329) step1335) step1305) step1336) step1323) step1341) (by decide +kernel)

theorem step1343 : meaning (550052984830,false) :=
  row_sound (r:=⟨550052984830,false,[(39,0)]⟩)
    (pushSound (k:=(297170942,true)) (emptySound) step1342) (by decide +kernel)

theorem step1344 : meaning (550086539262,false) :=
  row_sound (r:=⟨550086539262,false,[(24,0)]⟩)
    (pushSound (k:=(313948158,true)) (emptySound) step1324) (by decide +kernel)

theorem step1345 : meaning (69050202110,false) :=
  row_sound (r:=⟨69050202110,false,[(21,0)]⟩)
    (pushSound (k:=(328628222,true)) (emptySound) step1312) (by decide +kernel)

theorem step1346 : meaning (618806015998,true) :=
  row_sound (r:=⟨618806015998,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(25,18),(28,19),(36,20),(39,21)]⟩)
    (pushSound (k:=(69050202110,false)) (pushSound (k:=(550086539262,false)) (pushSound (k:=(68781766654,false)) (pushSound (k:=(550052984830,false)) (pushSound (k:=(69033424894,false)) (pushSound (k:=(69041813502,false)) (pushSound (k:=(550084442110,false)) (pushSound (k:=(329676798,false)) (pushSound (k:=(550086277118,false)) (pushSound (k:=(62158846,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(68764981246,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(294024190,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(69025036030,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step913) step78) step1090) step1260) step304) step938) step1169) step1219) step1220) step1261) step1277) step1039) step1313) step1191) step1325) step1343) step1256) step1344) step1345) (by decide +kernel)

theorem step1347 : meaning (653166278654,false) :=
  row_sound (r:=⟨653166278654,false,[(19,0)]⟩)
    (pushSound (k:=(618806015998,true)) (emptySound) step1346) (by decide +kernel)

theorem step1348 : meaning (831419390,false) :=
  row_sound (r:=⟨831419390,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1349 : meaning (29243390,false) :=
  row_sound (r:=⟨29243390,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1350 : meaning (69319030782,false) :=
  row_sound (r:=⟨69319030782,false,[(18,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step1351 : meaning (330987518,false) :=
  row_sound (r:=⟨330987518,false,[(17,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step1352 : meaning (69587073022,false) :=
  row_sound (r:=⟨69587073022,false,[(20,0)]⟩)
    (pushSound (k:=(866547710,true)) (emptySound) step1040) (by decide +kernel)

theorem step1353 : meaning (867071998,false) :=
  row_sound (r:=⟨867071998,false,[(19,0)]⟩)
    (pushSound (k:=(866547710,true)) (emptySound) step1040) (by decide +kernel)

theorem step1354 : meaning (554595294,false) :=
  row_sound (r:=⟨554595294,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1355 : meaning (269121022,false) :=
  row_sound (r:=⟨269121022,false,[(8,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1356 : meaning (947166,false) :=
  row_sound (r:=⟨947166,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1357 : meaning (537814014,false) :=
  row_sound (r:=⟨537814014,false,[(14,0)]⟩)
    (pushSound (k:=(926718,true)) (emptySound) step390) (by decide +kernel)

theorem step1358 : meaning (939006,false) :=
  row_sound (r:=⟨939006,false,[(19,0)]⟩)
    (pushSound (k:=(414718,true)) (emptySound) step1132) (by decide +kernel)

theorem step1359 : meaning (537687038,false) :=
  row_sound (r:=⟨537687038,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step1360 : meaning (685054,false) :=
  row_sound (r:=⟨685054,false,[(19,0)]⟩)
    (pushSound (k:=(160766,true)) (emptySound) step1099) (by decide +kernel)

theorem step1361 : meaning (943102,false) :=
  row_sound (r:=⟨943102,false,[(14,0)]⟩)
    (pushSound (k:=(926718,true)) (emptySound) step390) (by decide +kernel)

theorem step1362 : meaning (816126,false) :=
  row_sound (r:=⟨816126,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step1363 : meaning (947198,true) :=
  row_sound (r:=⟨947198,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(17,11),(18,12),(19,13)]⟩)
    (pushSound (k:=(422910,false)) (pushSound (k:=(685054,false)) (pushSound (k:=(816126,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(939006,false)) (pushSound (k:=(943102,false)) (pushSound (k:=(160254,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(537470,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1356) step72) step830) step921) RootLocalSteps.step164) step1361) step1358) step413) step1362) step1360) step1139) (by decide +kernel)

theorem step1364 : meaning (537818110,false) :=
  row_sound (r:=⟨537818110,false,[(29,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step1365 : meaning (269382654,false) :=
  row_sound (r:=⟨269382654,false,[(28,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step1366 : meaning (806253566,true) :=
  row_sound (r:=⟨806253566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(17,11),(18,12),(19,13),(28,14),(29,15)]⟩)
    (pushSound (k:=(269382654,false)) (pushSound (k:=(537818110,false)) (pushSound (k:=(268858366,false)) (pushSound (k:=(685054,false)) (pushSound (k:=(537687038,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(939006,false)) (pushSound (k:=(537814014,false)) (pushSound (k:=(160254,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(537470,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1356) step72) step830) step921) RootLocalSteps.step164) step1357) step1358) step413) step1359) step1360) step1123) step1364) step1365) (by decide +kernel)

theorem step1367 : meaning (823030782,false) :=
  row_sound (r:=⟨823030782,false,[(24,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step1368 : meaning (572418046,false) :=
  row_sound (r:=⟨572418046,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1370 : meaning (677374,true) :=
  row_sound (r:=⟨677374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(153086,false)) (pushSound (k:=(546302,false)) (pushSound (k:=(660990,false)) (pushSound (k:=(673278,false)) (pushSound (k:=(152062,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(660862,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(135646,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step125) FiniteStrategy.ThirteenCert.step1602) FiniteStrategy.ThirteenCert.step516) step810) FiniteStrategy.ThirteenCert.step130) FiniteStrategy.ThirteenCert.step596) FiniteStrategy.ThirteenCert.step561) FiniteStrategy.ThirteenCert.step1366) FiniteStrategy.ThirteenCert.step678) FiniteStrategy.ThirteenCert.step1606) (by decide +kernel)

theorem step1371 : meaning (35543038,false) :=
  row_sound (r:=⟨35543038,false,[(9,0)]⟩)
    (pushSound (k:=(677374,true)) (emptySound) step1370) (by decide +kernel)

theorem step1372 : meaning (669054,false) :=
  row_sound (r:=⟨669054,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) FiniteStrategy.ThirteenCert.step557) (by decide +kernel)

theorem step1373 : meaning (144894,false) :=
  row_sound (r:=⟨144894,false,[(17,0)]⟩)
    (pushSound (k:=(13822,true)) (emptySound) step824) (by decide +kernel)

theorem step1374 : meaning (669182,true) :=
  row_sound (r:=⟨669182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(144894,false)) (pushSound (k:=(538110,false)) (pushSound (k:=(660990,false)) (pushSound (k:=(665086,false)) (pushSound (k:=(143870,false)) (pushSound (k:=(13566,false)) (pushSound (k:=(669054,false)) (pushSound (k:=(533950,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step146) RootLocalSteps.step144) RootLocalSteps.step376) step1372) RootLocalSteps.step417) RootLocalSteps.step157) RootLocalSteps.step389) FiniteStrategy.ThirteenCert.step1366) step826) step1373) (by decide +kernel)

theorem step1375 : meaning (18757630,false) :=
  row_sound (r:=⟨18757630,false,[(9,0)]⟩)
    (pushSound (k:=(669182,true)) (emptySound) step1374) (by decide +kernel)

theorem step1376 : meaning (589068286,false) :=
  row_sound (r:=⟨589068286,false,[(18,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step1377 : meaning (320501758,false) :=
  row_sound (r:=⟨320501758,false,[(17,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step1378 : meaning (856586238,false) :=
  row_sound (r:=⟨856586238,false,[(19,0)]⟩)
    (pushSound (k:=(856061950,true)) (emptySound) step989) (by decide +kernel)

theorem step1379 : meaning (840857598,false) :=
  row_sound (r:=⟨840857598,false,[(10,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step1380 : meaning (824080382,false) :=
  row_sound (r:=⟨824080382,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1381 : meaning (554464254,false) :=
  row_sound (r:=⟨554464254,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step1383 : meaning (680958,true) :=
  row_sound (r:=⟨680958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(13,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(156670,false)) (pushSound (k:=(549886,false)) (pushSound (k:=(664574,false)) (pushSound (k:=(672766,false)) (pushSound (k:=(156158,false)) (pushSound (k:=(156414,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step495) step72) step118) step940) RootLocalSteps.step153) FiniteStrategy.ThirteenCert.step597) step388) step1045) step944) (by decide +kernel)

theorem step1384 : meaning (17462270,false) :=
  row_sound (r:=⟨17462270,false,[(12,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step1385 : meaning (17724414,false) :=
  row_sound (r:=⟨17724414,false,[(24,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step1386 : meaning (554595326,true) :=
  row_sound (r:=⟨554595326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(17,11),(18,12),(19,13),(24,14),(29,15)]⟩)
    (pushSound (k:=(17724414,false)) (pushSound (k:=(537818110,false)) (pushSound (k:=(17200126,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(554464254,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(939006,false)) (pushSound (k:=(537814014,false)) (pushSound (k:=(160254,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(537470,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(554595294,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1354) step72) step830) step921) RootLocalSteps.step164) step1357) step1358) step413) step1381) step1384) step961) step1364) step1385) (by decide +kernel)

theorem step1387 : meaning (589199358,false) :=
  row_sound (r:=⟨589199358,false,[(10,0)]⟩)
    (pushSound (k:=(554595326,true)) (emptySound) step1386) (by decide +kernel)

theorem step1388 : meaning (17724382,false) :=
  row_sound (r:=⟨17724382,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1389 : meaning (17593342,false) :=
  row_sound (r:=⟨17593342,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step1390 : meaning (286159870,true) :=
  row_sound (r:=⟨286159870,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(17,11),(18,12),(19,13),(24,14),(28,15)]⟩)
    (pushSound (k:=(17724414,false)) (pushSound (k:=(269382654,false)) (pushSound (k:=(285635582,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(17593342,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(939006,false)) (pushSound (k:=(943102,false)) (pushSound (k:=(160254,false)) (pushSound (k:=(160510,false)) (pushSound (k:=(537470,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(17724382,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1388) step72) step830) step921) RootLocalSteps.step164) step1361) step1358) step413) step1389) step1384) step953) step1365) step1385) (by decide +kernel)

theorem step1391 : meaning (320763902,false) :=
  row_sound (r:=⟨320763902,false,[(10,0)]⟩)
    (pushSound (k:=(286159870,true)) (emptySound) step1390) (by decide +kernel)

theorem step1392 : meaning (857634814,true) :=
  row_sound (r:=⟨857634814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(24,16),(25,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(320763902,false)) (pushSound (k:=(589199358,false)) (pushSound (k:=(824080382,false)) (pushSound (k:=(840857598,false)) (pushSound (k:=(856586238,false)) (pushSound (k:=(857110526,false)) (pushSound (k:=(320501758,false)) (pushSound (k:=(589068286,false)) (pushSound (k:=(18757630,false)) (pushSound (k:=(35543038,false)) (pushSound (k:=(572418046,false)) (pushSound (k:=(823030782,false)) (pushSound (k:=(269121022,false)) (pushSound (k:=(303462142,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(554595294,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1354) step81) step791) step1158) step1355) step1367) step1368) step1371) step1375) step1376) step1377) step1120) step1378) step1379) step1380) step1387) step1391) (by decide +kernel)

theorem step1393 : meaning (866023422,false) :=
  row_sound (r:=⟨866023422,false,[(23,0)]⟩)
    (pushSound (k:=(857634814,true)) (emptySound) step1392) (by decide +kernel)

theorem step1394 : meaning (69579208702,false) :=
  row_sound (r:=⟨69579208702,false,[(21,0)]⟩)
    (pushSound (k:=(857634814,true)) (emptySound) step1392) (by decide +kernel)

theorem step1395 : meaning (834566142,false) :=
  row_sound (r:=⟨834566142,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1396 : meaning (69319161854,false) :=
  row_sound (r:=⟨69319161854,false,[(19,0)]⟩)
    (pushSound (k:=(69318637566,true)) (emptySound) step1258) (by decide +kernel)

theorem step1397 : meaning (294548446,false) :=
  row_sound (r:=⟨294548446,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1398 : meaning (294548478,false) :=
  row_sound (r:=⟨294548478,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1399 : meaning (46028798,false) :=
  row_sound (r:=⟨46028798,false,[(9,0)]⟩)
    (pushSound (k:=(11163134,true)) (emptySound) step818) (by decide +kernel)

theorem step1400 : meaning (62683134,false) :=
  row_sound (r:=⟨62683134,false,[(18,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step1401 : meaning (330725374,false) :=
  row_sound (r:=⟨330725374,false,[(21,0)]⟩)
    (pushSound (k:=(328628222,true)) (emptySound) step1312) (by decide +kernel)

theorem step1402 : meaning (330201086,false) :=
  row_sound (r:=⟨330201086,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step1403 : meaning (329152510,false) :=
  row_sound (r:=⟨329152510,false,[(17,0)]⟩)
    (pushSound (k:=(60585982,true)) (emptySound) step1085) (by decide +kernel)

theorem step1404 : meaning (322861054,false) :=
  row_sound (r:=⟨322861054,false,[(10,0)]⟩)
    (pushSound (k:=(286159870,true)) (emptySound) step1390) (by decide +kernel)

theorem step1405 : meaning (314472446,false) :=
  row_sound (r:=⟨314472446,false,[(17,0)]⟩)
    (pushSound (k:=(45905918,true)) (emptySound) step1212) (by decide +kernel)

theorem step1406 : meaning (297695230,false) :=
  row_sound (r:=⟨297695230,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1407 : meaning (61241342,false) :=
  row_sound (r:=⟨61241342,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step1408 : meaning (62289918,true) :=
  row_sound (r:=⟨62289918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(25,18)]⟩)
    (pushSound (k:=(28735486,false)) (pushSound (k:=(45512702,false)) (pushSound (k:=(53901310,false)) (pushSound (k:=(60192766,false)) (pushSound (k:=(61241342,false)) (pushSound (k:=(62027774,false)) (pushSound (k:=(62158846,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(45504510,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(25588734,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(17971070,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1000) step78) step1090) step1168) step304) step1001) step1169) step1239) step1220) step1261) step1222) step1407) step1311) step1189) step1252) step1341) (by decide +kernel)

theorem step1409 : meaning (62814206,false) :=
  row_sound (r:=⟨62814206,false,[(19,0)]⟩)
    (pushSound (k:=(62289918,true)) (emptySound) step1408) (by decide +kernel)

theorem step1410 : meaning (331249662,true) :=
  row_sound (r:=⟨331249662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20)]⟩)
    (pushSound (k:=(62814206,false)) (pushSound (k:=(297695230,false)) (pushSound (k:=(314472446,false)) (pushSound (k:=(322861054,false)) (pushSound (k:=(329152510,false)) (pushSound (k:=(330201086,false)) (pushSound (k:=(330725374,false)) (pushSound (k:=(330987518,false)) (pushSound (k:=(62683134,false)) (pushSound (k:=(29243390,false)) (pushSound (k:=(46028798,false)) (pushSound (k:=(37644286,false)) (pushSound (k:=(294548478,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(305559294,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1397) step81) step791) step1314) step808) step1398) step605) step1399) step1349) step1400) step1351) step1401) step1402) step1403) step1404) step1405) step1406) step1409) (by decide +kernel)

theorem step1411 : meaning (69050726398,false) :=
  row_sound (r:=⟨69050726398,false,[(36,0)]⟩)
    (pushSound (k:=(331249662,true)) (emptySound) step1410) (by decide +kernel)

theorem step1412 : meaning (868120574,false) :=
  row_sound (r:=⟨868120574,false,[(29,0)]⟩)
    (pushSound (k:=(331249662,true)) (emptySound) step1410) (by decide +kernel)

theorem step1413 : meaning (69587597310,true) :=
  row_sound (r:=⟨69587597310,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(36,22)]⟩)
    (pushSound (k:=(868120574,false)) (pushSound (k:=(69050726398,false)) (pushSound (k:=(69319161854,false)) (pushSound (k:=(834566142,false)) (pushSound (k:=(69570820094,false)) (pushSound (k:=(69579208702,false)) (pushSound (k:=(866023422,false)) (pushSound (k:=(867071998,false)) (pushSound (k:=(69587073022,false)) (pushSound (k:=(330987518,false)) (pushSound (k:=(69319030782,false)) (pushSound (k:=(29243390,false)) (pushSound (k:=(68765505534,false)) (pushSound (k:=(574515198,false)) (pushSound (k:=(831419390,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(69561906942,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(831419358,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step790) step81) step791) step807) step808) step1348) step456) step819) step1349) step1350) step1351) step1352) step1353) step1393) step1394) step1216) step1395) step1396) step1411) step1412) (by decide +kernel)

theorem step1414 : meaning (619343411198,false) :=
  row_sound (r:=⟨619343411198,false,[(39,0)]⟩)
    (pushSound (k:=(69587597310,true)) (emptySound) step1413) (by decide +kernel)

theorem step1415 : meaning (277771230,false) :=
  row_sound (r:=⟨277771230,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1416 : meaning (1718142,false) :=
  row_sound (r:=⟨1718142,false,[(12,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1417 : meaning (814642174,false) :=
  row_sound (r:=⟨814642174,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1418 : meaning (12466174,false) :=
  row_sound (r:=⟨12466174,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step1419 : meaning (144350,false) :=
  row_sound (r:=⟨144350,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1420 : meaning (2766334,false) :=
  row_sound (r:=⟨2766334,false,[(17,0)]⟩)
    (pushSound (k:=(2635262,true)) (emptySound) step827) (by decide +kernel)

theorem step1421 : meaning (9057278,false) :=
  row_sound (r:=⟨9057278,false,[(17,0)]⟩)
    (pushSound (k:=(8926206,true)) (emptySound) step839) (by decide +kernel)

theorem step1422 : meaning (3811326,false) :=
  row_sound (r:=⟨3811326,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step1433 : meaning (12072958,false) :=
  row_sound (r:=⟨12072958,false,[(8,0)]⟩)
    (pushSound (k:=(3159806,true)) (emptySound) step224) (by decide +kernel)

theorem step1434 : meaning (11155454,false) :=
  row_sound (r:=⟨11155454,false,[(8,0)]⟩)
    (pushSound (k:=(2242302,true)) (emptySound) step932) (by decide +kernel)

theorem step1435 : meaning (10106878,false) :=
  row_sound (r:=⟨10106878,false,[(9,0)]⟩)
    (pushSound (k:=(669182,true)) (emptySound) step1374) (by decide +kernel)

theorem step1436 : meaning (668670,true) :=
  row_sound (r:=⟨668670,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(144382,false)) (pushSound (k:=(537598,false)) (pushSound (k:=(660478,false)) (pushSound (k:=(664574,false)) (pushSound (k:=(143870,false)) (pushSound (k:=(144126,false)) (pushSound (k:=(537470,false)) (pushSound (k:=(533438,false)) (pushSound (k:=(144350,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1419) step380) step830) step794) RootLocalSteps.step157) step388) FiniteStrategy.ThirteenCert.step585) step838) step1098) (by decide +kernel)

theorem step1437 : meaning (3815422,false) :=
  row_sound (r:=⟨3815422,false,[(10,0)]⟩)
    (pushSound (k:=(668670,true)) (emptySound) step1436) (by decide +kernel)

theorem step1438 : meaning (12204030,true) :=
  row_sound (r:=⟨12204030,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(17,11),(19,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3815422,false)) (pushSound (k:=(10106878,false)) (pushSound (k:=(11155454,false)) (pushSound (k:=(11679742,false)) (pushSound (k:=(12072958,false)) (pushSound (k:=(12195838,false)) (pushSound (k:=(3811326,false)) (pushSound (k:=(9057278,false)) (pushSound (k:=(2766334,false)) (pushSound (k:=(3290878,false)) (pushSound (k:=(1718142,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(144350,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step1419) step68) step1416) step798) step1420) step1421) step1422) FiniteStrategy.ThirteenCert.step1115) step1433) step1318) step1434) step1435) step1437) (by decide +kernel)

theorem step1439 : meaning (314210302,false) :=
  row_sound (r:=⟨314210302,false,[(14,0)]⟩)
    (pushSound (k:=(12204030,true)) (emptySound) step1438) (by decide +kernel)

theorem step1440 : meaning (850819070,false) :=
  row_sound (r:=⟨850819070,false,[(23,0)]⟩)
    (pushSound (k:=(842430462,true)) (emptySound) step1164) (by decide +kernel)

theorem step1441 : meaning (9335774,false) :=
  row_sound (r:=⟨9335774,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step1442 : meaning (669566,false) :=
  row_sound (r:=⟨669566,false,[(19,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1443 : meaning (11171326,false) :=
  row_sound (r:=⟨11171326,false,[(10,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1444 : meaning (546206718,false) :=
  row_sound (r:=⟨546206718,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1445 : meaning (573466622,false) :=
  row_sound (r:=⟨573466622,false,[(9,0)]⟩)
    (pushSound (k:=(681470,true)) (emptySound) step509) (by decide +kernel)

theorem step1446 : meaning (44980222,false) :=
  row_sound (r:=⟨44980222,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1447 : meaning (3024894,false) :=
  row_sound (r:=⟨3024894,false,[(10,0)]⟩)
    (pushSound (k:=(926718,true)) (emptySound) step390) (by decide +kernel)

theorem step1449 : meaning (791550,false) :=
  row_sound (r:=⟨791550,false,[(9,0)]⟩)
    (pushSound (k:=(4606,true)) (emptySound) FiniteStrategy.ThirteenCert.step937) (by decide +kernel)

theorem step1450 : meaning (922622,true) :=
  row_sound (r:=⟨922622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(17,9),(18,10),(19,11)]⟩)
    (pushSound (k:=(398334,false)) (pushSound (k:=(660478,false)) (pushSound (k:=(791550,false)) (pushSound (k:=(918526,false)) (pushSound (k:=(135678,false)) (pushSound (k:=(135934,false)) (pushSound (k:=(529278,false)) (pushSound (k:=(958,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step573) FiniteStrategy.ThirteenCert.step576) FiniteStrategy.ThirteenCert.step595) FiniteStrategy.ThirteenCert.step1151) FiniteStrategy.ThirteenCert.step1152) step368) step1449) FiniteStrategy.ThirteenCert.step585) step406) (by decide +kernel)

theorem step1451 : meaning (3020798,false) :=
  row_sound (r:=⟨3020798,false,[(10,0)]⟩)
    (pushSound (k:=(922622,true)) (emptySound) step1450) (by decide +kernel)

theorem step1452 : meaning (2897918,false) :=
  row_sound (r:=⟨2897918,false,[(8,0)]⟩)
    (pushSound (k:=(2373374,true)) (emptySound) step801) (by decide +kernel)

theorem step1453 : meaning (2766846,false) :=
  row_sound (r:=⟨2766846,false,[(8,0)]⟩)
    (pushSound (k:=(2242302,true)) (emptySound) step932) (by decide +kernel)

theorem step1454 : meaning (2504702,false) :=
  row_sound (r:=⟨2504702,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step1455 : meaning (931838,false) :=
  row_sound (r:=⟨931838,false,[(9,0)]⟩)
    (pushSound (k:=(669182,true)) (emptySound) step1374) (by decide +kernel)

theorem step1456 : meaning (3028990,true) :=
  row_sound (r:=⟨3028990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(17,11),(18,12),(19,13),(21,14)]⟩)
    (pushSound (k:=(931838,false)) (pushSound (k:=(2504702,false)) (pushSound (k:=(2766846,false)) (pushSound (k:=(2897918,false)) (pushSound (k:=(3020798,false)) (pushSound (k:=(3024894,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(2766334,false)) (pushSound (k:=(2504446,false)) (pushSound (k:=(669566,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(406494,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step410) step68) step1442) step802) step1420) step413) step1447) step1451) step1452) step1453) step1454) step1455) (by decide +kernel)

theorem step1457 : meaning (11417598,false) :=
  row_sound (r:=⟨11417598,false,[(23,0)]⟩)
    (pushSound (k:=(3028990,true)) (emptySound) step1456) (by decide +kernel)

theorem step1458 : meaning (44726270,false) :=
  row_sound (r:=⟨44726270,false,[(17,0)]⟩)
    (pushSound (k:=(44595198,true)) (emptySound) step907) (by decide +kernel)

theorem step1460 : meaning (33715966,false) :=
  row_sound (r:=⟨33715966,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1461 : meaning (9074174,false) :=
  row_sound (r:=⟨9074174,false,[(8,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step1462 : meaning (9073662,false) :=
  row_sound (r:=⟨9073662,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step1463 : meaning (34236414,false) :=
  row_sound (r:=⟨34236414,false,[(9,0)]⟩)
    (pushSound (k:=(681470,true)) (emptySound) step509) (by decide +kernel)

theorem step1465 : meaning (9058302,false) :=
  row_sound (r:=⟨9058302,false,[(9,0)]⟩)
    (pushSound (k:=(669182,true)) (emptySound) step1374) (by decide +kernel)

theorem step1466 : meaning (42104830,false) :=
  row_sound (r:=⟨42104830,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1467 : meaning (34240510,false) :=
  row_sound (r:=⟨34240510,false,[(17,0)]⟩)
    (pushSound (k:=(34109438,true)) (emptySound) step1067) (by decide +kernel)

theorem step1468 : meaning (550910,false) :=
  row_sound (r:=⟨550910,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step1470 : meaning (8927230,false) :=
  row_sound (r:=⟨8927230,false,[(8,0)]⟩)
    (pushSound (k:=(14078,true)) (emptySound) step221) (by decide +kernel)

theorem step1471 : meaning (8943614,true) :=
  row_sound (r:=⟨8943614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(23,13)]⟩)
    (pushSound (k:=(555006,false)) (pushSound (k:=(8419326,false)) (pushSound (k:=(8927230,false)) (pushSound (k:=(8935422,false)) (pushSound (k:=(550910,false)) (pushSound (k:=(8942590,false)) (pushSound (k:=(8943102,false)) (pushSound (k:=(30462,false)) (pushSound (k:=(538494,false)) (pushSound (k:=(550846,false)) (pushSound (k:=(553950,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step900) step79) step875) step231) step876) step901) step1468) FiniteStrategy.ThirteenCert.step2455) step1470) step865) step1066) (by decide +kernel)

theorem step1472 : meaning (9074686,false) :=
  row_sound (r:=⟨9074686,false,[(17,0)]⟩)
    (pushSound (k:=(8943614,true)) (emptySound) step1471) (by decide +kernel)

theorem step1473 : meaning (42629118,true) :=
  row_sound (r:=⟨42629118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(19,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(9074686,false)) (pushSound (k:=(34240510,false)) (pushSound (k:=(42104830,false)) (pushSound (k:=(42498046,false)) (pushSound (k:=(9058302,false)) (pushSound (k:=(42620926,false)) (pushSound (k:=(34236414,false)) (pushSound (k:=(9073662,false)) (pushSound (k:=(9074174,false)) (pushSound (k:=(33715966,false)) (pushSound (k:=(669566,false)) (pushSound (k:=(34105278,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) RootLocalSteps.step94) step874) step1442) step1460) step1461) step1462) step1463) FiniteStrategy.ThirteenCert.step2888) step1465) step880) step1466) step1467) step1472) (by decide +kernel)

theorem step1474 : meaning (579762174,false) :=
  row_sound (r:=⟨579762174,false,[(18,0)]⟩)
    (pushSound (k:=(42629118,true)) (emptySound) step1473) (by decide +kernel)

theorem step1475 : meaning (573470718,false) :=
  row_sound (r:=⟨573470718,false,[(14,0)]⟩)
    (pushSound (k:=(3028990,true)) (emptySound) step1456) (by decide +kernel)

theorem step1476 : meaning (2258686,false) :=
  row_sound (r:=⟨2258686,false,[(12,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1477 : meaning (2779134,false) :=
  row_sound (r:=⟨2779134,false,[(8,0)]⟩)
    (pushSound (k:=(2254590,true)) (emptySound) step1026) (by decide +kernel)

theorem step1478 : meaning (11163646,false) :=
  row_sound (r:=⟨11163646,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1479 : meaning (10647550,false) :=
  row_sound (r:=⟨10647550,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step1480 : meaning (2648062,false) :=
  row_sound (r:=⟨2648062,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step1482 : meaning (2635774,false) :=
  row_sound (r:=⟨2635774,false,[(9,0)]⟩)
    (pushSound (k:=(2635262,true)) (emptySound) step827) (by decide +kernel)

theorem step1483 : meaning (2652158,true) :=
  row_sound (r:=⟨2652158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(555006,false)) (pushSound (k:=(2127870,false)) (pushSound (k:=(2635774,false)) (pushSound (k:=(2643966,false)) (pushSound (k:=(2648062,false)) (pushSound (k:=(553982,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(2127614,false)) (pushSound (k:=(538494,false)) (pushSound (k:=(550846,false)) (pushSound (k:=(553950,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step900) step79) step875) step847) step884) step1063) step1480) FiniteStrategy.ThirteenCert.step2520) step1482) step890) step1066) (by decide +kernel)

theorem step1484 : meaning (2783230,false) :=
  row_sound (r:=⟨2783230,false,[(17,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step1485 : meaning (11171838,true) :=
  row_sound (r:=⟨11171838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(19,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(2783230,false)) (pushSound (k:=(9074686,false)) (pushSound (k:=(10647550,false)) (pushSound (k:=(11040766,false)) (pushSound (k:=(11155454,false)) (pushSound (k:=(11163646,false)) (pushSound (k:=(2779134,false)) (pushSound (k:=(9073662,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(2258686,false)) (pushSound (k:=(669566,false)) (pushSound (k:=(550846,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) RootLocalSteps.step94) step79) step1442) step1476) step1443) step1462) step1477) step1478) step1434) step906) step1479) step1472) step1484) (by decide +kernel)

theorem step1486 : meaning (548304894,false) :=
  row_sound (r:=⟨548304894,false,[(18,0)]⟩)
    (pushSound (k:=(11171838,true)) (emptySound) step1485) (by decide +kernel)

theorem step1487 : meaning (44988414,false) :=
  row_sound (r:=⟨44988414,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step1488 : meaning (581859326,true) :=
  row_sound (r:=⟨581859326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(25,17),(29,18)]⟩)
    (pushSound (k:=(44988414,false)) (pushSound (k:=(548304894,false)) (pushSound (k:=(573470718,false)) (pushSound (k:=(579762174,false)) (pushSound (k:=(581335038,false)) (pushSound (k:=(44726270,false)) (pushSound (k:=(581728254,false)) (pushSound (k:=(11417598,false)) (pushSound (k:=(44980222,false)) (pushSound (k:=(573466622,false)) (pushSound (k:=(546206718,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(572946174,false)) (pushSound (k:=(669566,false)) (pushSound (k:=(34105278,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1441) step874) step1442) step937) step1443) step1444) step1445) step1446) step1457) step1200) step1458) step1242) step1474) step1475) step1486) step1487) (by decide +kernel)

theorem step1489 : meaning (850294782,false) :=
  row_sound (r:=⟨850294782,false,[(28,0)]⟩)
    (pushSound (k:=(581859326,true)) (emptySound) step1488) (by decide +kernel)

theorem step1492 : meaning (1464062,false) :=
  row_sound (r:=⟨1464062,false,[(17,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step1493 : meaning (1984510,false) :=
  row_sound (r:=⟨1984510,false,[(17,0)]⟩)
    (pushSound (k:=(1853438,true)) (emptySound) step541) (by decide +kernel)

theorem step1494 : meaning (10360830,false) :=
  row_sound (r:=⟨10360830,false,[(10,0)]⟩)
    (pushSound (k:=(922622,true)) (emptySound) step1450) (by decide +kernel)

theorem step1495 : meaning (10246142,false) :=
  row_sound (r:=⟨10246142,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step1497 : meaning (9328638,false) :=
  row_sound (r:=⟨9328638,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step1498 : meaning (1988606,false) :=
  row_sound (r:=⟨1988606,false,[(9,0)]⟩)
    (pushSound (k:=(677374,true)) (emptySound) step1370) (by decide +kernel)

theorem step1499 : meaning (10377214,true) :=
  row_sound (r:=⟨10377214,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(17,11),(18,12),(19,13),(20,14),(23,15)]⟩)
    (pushSound (k:=(1988606,false)) (pushSound (k:=(9328638,false)) (pushSound (k:=(9852926,false)) (pushSound (k:=(10115070,false)) (pushSound (k:=(10246142,false)) (pushSound (k:=(10360830,false)) (pushSound (k:=(1984510,false)) (pushSound (k:=(939006,false)) (pushSound (k:=(9065982,false)) (pushSound (k:=(1464062,false)) (pushSound (k:=(661374,false)) (pushSound (k:=(1066942,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step711) FiniteStrategy.ThirteenCert.step1129) step1492) FiniteStrategy.ThirteenCert.step2406) step1358) step1493) step1494) step1495) FiniteStrategy.ThirteenCert.step2837) step1223) step1497) step1498) (by decide +kernel)

theorem step1500 : meaning (43931646,false) :=
  row_sound (r:=⟨43931646,false,[(25,0)]⟩)
    (pushSound (k:=(10377214,true)) (emptySound) step1499) (by decide +kernel)

theorem step1501 : meaning (10369022,false) :=
  row_sound (r:=⟨10369022,false,[(9,0)]⟩)
    (pushSound (k:=(669182,true)) (emptySound) step1374) (by decide +kernel)

theorem step1502 : meaning (43677694,false) :=
  row_sound (r:=⟨43677694,false,[(17,0)]⟩)
    (pushSound (k:=(43546622,true)) (emptySound) step1075) (by decide +kernel)

theorem step1503 : meaning (572422142,false) :=
  row_sound (r:=⟨572422142,false,[(19,0)]⟩)
    (pushSound (k:=(571897854,true)) (emptySound) step1156) (by decide +kernel)

theorem step1504 : meaning (547256318,false) :=
  row_sound (r:=⟨547256318,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1505 : meaning (43939838,false) :=
  row_sound (r:=⟨43939838,false,[(19,0)]⟩)
    (pushSound (k:=(43415550,true)) (emptySound) step1310) (by decide +kernel)

theorem step1506 : meaning (580810750,true) :=
  row_sound (r:=⟨580810750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(23,16),(25,17),(29,18)]⟩)
    (pushSound (k:=(43939838,false)) (pushSound (k:=(547256318,false)) (pushSound (k:=(572422142,false)) (pushSound (k:=(579762174,false)) (pushSound (k:=(580286462,false)) (pushSound (k:=(43677694,false)) (pushSound (k:=(580679678,false)) (pushSound (k:=(10369022,false)) (pushSound (k:=(43931646,false)) (pushSound (k:=(572418046,false)) (pushSound (k:=(546206718,false)) (pushSound (k:=(9074174,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(1718142,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1441) step81) step1416) step1149) step1461) step1444) step1368) step1500) step1501) step1076) step1502) step1243) step1474) step1503) step1504) step1505) (by decide +kernel)

theorem step1507 : meaning (849246206,false) :=
  row_sound (r:=⟨849246206,false,[(28,0)]⟩)
    (pushSound (k:=(580810750,true)) (emptySound) step1506) (by decide +kernel)

theorem step1508 : meaning (842954750,false) :=
  row_sound (r:=⟨842954750,false,[(10,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step1509 : meaning (817788926,false) :=
  row_sound (r:=⟨817788926,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step1510 : meaning (582907902,false) :=
  row_sound (r:=⟨582907902,false,[(19,0)]⟩)
    (pushSound (k:=(582383614,true)) (emptySound) step1253) (by decide +kernel)

theorem step1511 : meaning (851343358,true) :=
  row_sound (r:=⟨851343358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(25,18),(28,19),(29,20)]⟩)
    (pushSound (k:=(314472446,false)) (pushSound (k:=(582907902,false)) (pushSound (k:=(817788926,false)) (pushSound (k:=(842954750,false)) (pushSound (k:=(849246206,false)) (pushSound (k:=(850294782,false)) (pushSound (k:=(850819070,false)) (pushSound (k:=(314210302,false)) (pushSound (k:=(582776830,false)) (pushSound (k:=(12466174,false)) (pushSound (k:=(46028798,false)) (pushSound (k:=(574515198,false)) (pushSound (k:=(814642174,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(842430206,false)) (pushSound (k:=(1718142,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1415) step81) step1416) step1122) step808) step1417) step456) step1399) step1418) step1214) step1439) step1440) step1489) step1507) step1508) step1509) step1510) step1405) (by decide +kernel)

theorem step1512 : meaning (584983672830,false) :=
  row_sound (r:=⟨584983672830,false,[(24,0)]⟩)
    (pushSound (k:=(851343358,true)) (emptySound) step1511) (by decide +kernel)

theorem step1513 : meaning (103947335678,false) :=
  row_sound (r:=⟨103947335678,false,[(35,0)]⟩)
    (pushSound (k:=(69587597310,true)) (emptySound) step1413) (by decide +kernel)

theorem step1514 : meaning (653703149566,true) :=
  row_sound (r:=⟨653703149566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(35,22),(36,23),(39,24)]⟩)
    (pushSound (k:=(103947335678,false)) (pushSound (k:=(584983672830,false)) (pushSound (k:=(619343411198,false)) (pushSound (k:=(653166278654,false)) (pushSound (k:=(103678900222,false)) (pushSound (k:=(584950118398,false)) (pushSound (k:=(69570820094,false)) (pushSound (k:=(103938947070,false)) (pushSound (k:=(584981575678,false)) (pushSound (k:=(550622885886,false)) (pushSound (k:=(619342886910,false)) (pushSound (k:=(584446539774,false)) (pushSound (k:=(103678769150,false)) (pushSound (k:=(34388981758,false)) (pushSound (k:=(68765505534,false)) (pushSound (k:=(574515198,false)) (pushSound (k:=(550587233278,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(69561906942,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(831419358,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step790) step81) step791) step807) step808) step809) step456) step819) step820) step911) step912) step1041) step1042) step1089) step1194) step1216) step1217) step1259) step1347) step1414) step1512) step1513) (by decide +kernel)

theorem step1515 : meaning (1126570789861374,false) :=
  row_sound (r:=⟨1126570789861374,false,[(34,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step1516 : meaning (213412155815934,false) :=
  row_sound (r:=⟨213412155815934,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step1518 : meaning (42136318,false) :=
  row_sound (r:=⟨42136318,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step1524 : meaning (10663678,false) :=
  row_sound (r:=⟨10663678,false,[(12,0)]⟩)
    (pushSound (k:=(2270974,true)) (emptySound) step658) (by decide +kernel)

theorem step1526 : meaning (8434430,false) :=
  row_sound (r:=⟨8434430,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step1527 : meaning (8435454,false) :=
  row_sound (r:=⟨8435454,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step1528 : meaning (2143998,false) :=
  row_sound (r:=⟨2143998,false,[(13,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) FiniteStrategy.ThirteenCert.step161) (by decide +kernel)

theorem step1529 : meaning (10532606,true) :=
  row_sound (r:=⟨10532606,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(15,10),(21,11),(23,12)]⟩)
    (pushSound (k:=(2143998,false)) (pushSound (k:=(8435454,false)) (pushSound (k:=(2111230,false)) (pushSound (k:=(8427262,false)) (pushSound (k:=(2139902,false)) (pushSound (k:=(8434430,false)) (pushSound (k:=(2143486,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step178) FiniteStrategy.ThirteenCert.step156) step37) step134) RootLocalSteps.step453) step1526) step193) FiniteStrategy.ThirteenCert.step162) step222) step1527) step1528) (by decide +kernel)

theorem step1530 : meaning (10548990,false) :=
  row_sound (r:=⟨10548990,false,[(14,0)]⟩)
    (pushSound (k:=(10532606,true)) (emptySound) step1529) (by decide +kernel)

theorem step1531 : meaning (8581886,false) :=
  row_sound (r:=⟨8581886,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step1532 : meaning (190206,false) :=
  row_sound (r:=⟨190206,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step1534 : meaning (8566526,false) :=
  row_sound (r:=⟨8566526,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step1535 : meaning (161534,false) :=
  row_sound (r:=⟨161534,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

end Sylver.RootExtensions
