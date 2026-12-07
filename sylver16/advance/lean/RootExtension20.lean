import RootExtension19
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step5120 : meaning (44855294,false) :=
  row_sound (r:=⟨44855294,false,[(14,0)]⟩)
    (pushSound (k:=(44838910,true)) (emptySound) step5119) (by decide +kernel)

theorem step5182 : meaning (195846142,false) :=
  row_sound (r:=⟨195846142,false,[(18,0)]⟩)
    (pushSound (k:=(195583998,true)) (emptySound) FiniteStrategy.ThirteenCert.step1541) (by decide +kernel)

theorem step5183 : meaning (195837950,false) :=
  row_sound (r:=⟨195837950,false,[(12,0)]⟩)
    (pushSound (k:=(44838910,true)) (emptySound) step5119) (by decide +kernel)

theorem step5184 : meaning (1000898558,false) :=
  row_sound (r:=⟨1000898558,false,[(13,0)]⟩)
    (pushSound (k:=(195583998,true)) (emptySound) FiniteStrategy.ThirteenCert.step1541) (by decide +kernel)

theorem step5185 : meaning (10768382,false) :=
  row_sound (r:=⟨10768382,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) FiniteStrategy.ThirteenCert.step44) (by decide +kernel)

theorem step5186 : meaning (8399870,false) :=
  row_sound (r:=⟨8399870,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5187 : meaning (10238,false) :=
  row_sound (r:=⟨10238,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step5188 : meaning (8400894,true) :=
  row_sound (r:=⟨8400894,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(23,11)]⟩)
    (pushSound (k:=(12286,false)) (pushSound (k:=(8392702,false)) (pushSound (k:=(10238,false)) (pushSound (k:=(8399870,false)) (pushSound (k:=(11774,false)) (pushSound (k:=(12030,false)) (pushSound (k:=(12158,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) RootLocalSteps.step87) step4792) step3724) step3873) step5095) step5186) step5187) FiniteStrategy.ThirteenCert.step775) step4823) (by decide +kernel)

theorem step5189 : meaning (41955326,false) :=
  row_sound (r:=⟨41955326,false,[(25,0)]⟩)
    (pushSound (k:=(8400894,true)) (emptySound) step5188) (by decide +kernel)

theorem step5190 : meaning (41971710,true) :=
  row_sound (r:=⟨41971710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(23,12),(25,13)]⟩)
    (pushSound (k:=(8417278,false)) (pushSound (k:=(33583102,false)) (pushSound (k:=(41955326,false)) (pushSound (k:=(8409086,false)) (pushSound (k:=(33581054,false)) (pushSound (k:=(8416254,false)) (pushSound (k:=(8416766,false)) (pushSound (k:=(28414,false)) (pushSound (k:=(12158,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(27614,false)) (pushSound (k:=(28398,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3611) step4858) step5019) step3724) step5024) step5020) step5043) step852) FiniteStrategy.ThirteenCert.step1454) step5189) step5031) step5035) (by decide +kernel)

theorem step5191 : meaning (42233854,false) :=
  row_sound (r:=⟨42233854,false,[(18,0)]⟩)
    (pushSound (k:=(41971710,true)) (emptySound) step5190) (by decide +kernel)

theorem step5192 : meaning (2108414,false) :=
  row_sound (r:=⟨2108414,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5193 : meaning (2107390,false) :=
  row_sound (r:=⟨2107390,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step5194 : meaning (2109438,true) :=
  row_sound (r:=⟨2109438,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(21,11)]⟩)
    (pushSound (k:=(12286,false)) (pushSound (k:=(2101246,false)) (pushSound (k:=(2107390,false)) (pushSound (k:=(2108414,false)) (pushSound (k:=(11774,false)) (pushSound (k:=(2109182,false)) (pushSound (k:=(12158,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) RootLocalSteps.step87) step4792) step3724) step4794) step5095) step5192) step5193) FiniteStrategy.ThirteenCert.step782) step4823) (by decide +kernel)

theorem step5195 : meaning (35663870,false) :=
  row_sound (r:=⟨35663870,false,[(25,0)]⟩)
    (pushSound (k:=(2109438,true)) (emptySound) step5194) (by decide +kernel)

theorem step5196 : meaning (35680254,true) :=
  row_sound (r:=⟨35680254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(21,12),(25,13)]⟩)
    (pushSound (k:=(2125822,false)) (pushSound (k:=(33583102,false)) (pushSound (k:=(35663870,false)) (pushSound (k:=(2117630,false)) (pushSound (k:=(35678206,false)) (pushSound (k:=(2124798,false)) (pushSound (k:=(28158,false)) (pushSound (k:=(2125566,false)) (pushSound (k:=(12158,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(27614,false)) (pushSound (k:=(28398,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3611) step4858) step5019) step3724) step3936) step5025) step4862) step468) FiniteStrategy.ThirteenCert.step1524) step5195) step5031) step5036) (by decide +kernel)

theorem step5197 : meaning (35942398,false) :=
  row_sound (r:=⟨35942398,false,[(18,0)]⟩)
    (pushSound (k:=(35680254,true)) (emptySound) step5196) (by decide +kernel)

theorem step5198 : meaning (44331006,true) :=
  row_sound (r:=⟨44331006,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(18,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(10776574,false)) (pushSound (k:=(35942398,false)) (pushSound (k:=(42233854,false)) (pushSound (k:=(44068862,false)) (pushSound (k:=(44314622,false)) (pushSound (k:=(10768382,false)) (pushSound (k:=(35940350,false)) (pushSound (k:=(10775550,false)) (pushSound (k:=(8416766,false)) (pushSound (k:=(2387710,false)) (pushSound (k:=(33828734,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(8678366,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step5007) step5019) step5080) step5065) step5020) step5012) step1017) step5185) step5106) step5039) step5191) step5197) step5069) (by decide +kernel)

theorem step5199 : meaning (1000636414,false) :=
  row_sound (r:=⟨1000636414,false,[(12,0)]⟩)
    (pushSound (k:=(44331006,true)) (emptySound) step5198) (by decide +kernel)

theorem step5202 : meaning (8941054,false) :=
  row_sound (r:=⟨8941054,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step5204 : meaning (540158,false) :=
  row_sound (r:=⟨540158,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step5205 : meaning (8420862,false) :=
  row_sound (r:=⟨8420862,false,[(6,0)]⟩)
    (pushSound (k:=(28094,true)) (emptySound) step4939) (by decide +kernel)

theorem step5207 : meaning (552446,false) :=
  row_sound (r:=⟨552446,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step5211 : meaning (32254,false) :=
  row_sound (r:=⟨32254,false,[(6,0)]⟩)
    (pushSound (k:=(28094,true)) (emptySound) step4939) (by decide +kernel)

theorem step5212 : meaning (556542,true) :=
  row_sound (r:=⟨556542,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(19,12)]⟩)
    (pushSound (k:=(32254,false)) (pushSound (k:=(540158,false)) (pushSound (k:=(548350,false)) (pushSound (k:=(552446,false)) (pushSound (k:=(554494,false)) (pushSound (k:=(31230,false)) (pushSound (k:=(556286,false)) (pushSound (k:=(540030,false)) (pushSound (k:=(552382,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4922) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step85) step4941) RootLocalSteps.step406) step3944) RootLocalSteps.step226) step1053) step5207) FiniteStrategy.ThirteenCert.step2208) step5204) step5211) (by decide +kernel)

theorem step5213 : meaning (268991998,false) :=
  row_sound (r:=⟨268991998,false,[(28,0)]⟩)
    (pushSound (k:=(556542,true)) (emptySound) step5212) (by decide +kernel)

theorem step5214 : meaning (8945150,false) :=
  row_sound (r:=⟨8945150,false,[(23,0)]⟩)
    (pushSound (k:=(556542,true)) (emptySound) step5212) (by decide +kernel)

theorem step5215 : meaning (277380606,true) :=
  row_sound (r:=⟨277380606,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(19,12),(23,13),(28,14)]⟩)
    (pushSound (k:=(8945150,false)) (pushSound (k:=(268991998,false)) (pushSound (k:=(8420862,false)) (pushSound (k:=(540158,false)) (pushSound (k:=(8936958,false)) (pushSound (k:=(8941054,false)) (pushSound (k:=(8943102,false)) (pushSound (k:=(8419838,false)) (pushSound (k:=(556286,false)) (pushSound (k:=(540030,false)) (pushSound (k:=(552382,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step4922) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step85) step4941) RootLocalSteps.step406) step3944) RootLocalSteps.step221) step876) step5202) FiniteStrategy.ThirteenCert.step1505) step5204) step5205) step5213) step5214) (by decide +kernel)

theorem step5216 : meaning (999063550,false) :=
  row_sound (r:=⟨999063550,false,[(9,0)]⟩)
    (pushSound (k:=(277380606,true)) (emptySound) step5215) (by decide +kernel)

theorem step5217 : meaning (552894,false) :=
  row_sound (r:=⟨552894,false,[(7,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step5218 : meaning (802686,false) :=
  row_sound (r:=⟨802686,false,[(6,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step5219 : meaning (271089150,false) :=
  row_sound (r:=⟨271089150,false,[(8,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step5220 : meaning (824998910,false) :=
  row_sound (r:=⟨824998910,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5221 : meaning (2910206,false) :=
  row_sound (r:=⟨2910206,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step5222 : meaning (2906110,false) :=
  row_sound (r:=⟨2906110,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step5223 : meaning (17594366,false) :=
  row_sound (r:=⟨17594366,false,[(19,0)]⟩)
    (pushSound (k:=(17070078,true)) (emptySound) step970) (by decide +kernel)

theorem step5224 : meaning (2914302,false) :=
  row_sound (r:=⟨2914302,false,[(18,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step5225 : meaning (19691518,true) :=
  row_sound (r:=⟨19691518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(21,14),(24,15)]⟩)
    (pushSound (k:=(2914302,false)) (pushSound (k:=(17594366,false)) (pushSound (k:=(19167230,false)) (pushSound (k:=(19429374,false)) (pushSound (k:=(19675134,false)) (pushSound (k:=(2906110,false)) (pushSound (k:=(2910206,false)) (pushSound (k:=(17593342,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(2389758,false)) (pushSound (k:=(538494,false)) (pushSound (k:=(550846,false)) (pushSound (k:=(17593310,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2014) step79) step875) step929) step884) step1389) step5221) step5222) step3059) step897) step1021) step5223) step5224) (by decide +kernel)

theorem step5226 : meaning (556562430,false) :=
  row_sound (r:=⟨556562430,false,[(29,0)]⟩)
    (pushSound (k:=(19691518,true)) (emptySound) step5225) (by decide +kernel)

theorem step5227 : meaning (2887678,false) :=
  row_sound (r:=⟨2887678,false,[(8,0)]⟩)
    (pushSound (k:=(790270,true)) (emptySound) step3927) (by decide +kernel)

theorem step5229 : meaning (2379774,false) :=
  row_sound (r:=⟨2379774,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) FiniteStrategy.ThirteenCert.step44) (by decide +kernel)

theorem step5230 : meaning (806910,false) :=
  row_sound (r:=⟨806910,false,[(10,0)]⟩)
    (pushSound (k:=(805886,true)) (emptySound) step4954) (by decide +kernel)

theorem step5231 : meaning (2904062,true) :=
  row_sound (r:=⟨2904062,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(18,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(806910,false)) (pushSound (k:=(2379774,false)) (pushSound (k:=(2641918,false)) (pushSound (k:=(2887678,false)) (pushSound (k:=(2902014,false)) (pushSound (k:=(2903038,false)) (pushSound (k:=(544254,false)) (pushSound (k:=(806654,false)) (pushSound (k:=(266110,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step756) step3605) FiniteStrategy.ThirteenCert.step45) FiniteStrategy.ThirteenCert.step875) step4945) step3951) FiniteStrategy.ThirteenCert.step763) step4955) step716) step5227) FiniteStrategy.ThirteenCert.step2311) step5229) step5230) (by decide +kernel)

theorem step5232 : meaning (2912254,false) :=
  row_sound (r:=⟨2912254,false,[(13,0)]⟩)
    (pushSound (k:=(2904062,true)) (emptySound) step5231) (by decide +kernel)

theorem step5233 : meaning (153903102,false) :=
  row_sound (r:=⟨153903102,false,[(12,0)]⟩)
    (pushSound (k:=(2904062,true)) (emptySound) step5231) (by decide +kernel)

theorem step5234 : meaning (2894846,false) :=
  row_sound (r:=⟨2894846,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5235 : meaning (2895870,true) :=
  row_sound (r:=⟨2895870,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(18,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(798718,false)) (pushSound (k:=(2371582,false)) (pushSound (k:=(2633726,false)) (pushSound (k:=(2887678,false)) (pushSound (k:=(2893822,false)) (pushSound (k:=(2894846,false)) (pushSound (k:=(536062,false)) (pushSound (k:=(2895614,false)) (pushSound (k:=(274302,false)) (pushSound (k:=(536510,false)) (pushSound (k:=(273374,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) step4683) step5085) step5093) step3928) step5081) step5234) step5083) step5227) step5090) step5104) step5114) (by decide +kernel)

theorem step5236 : meaning (153894910,false) :=
  row_sound (r:=⟨153894910,false,[(12,0)]⟩)
    (pushSound (k:=(2895870,true)) (emptySound) step5235) (by decide +kernel)

theorem step5238 : meaning (19406846,false) :=
  row_sound (r:=⟨19406846,false,[(10,0)]⟩)
    (pushSound (k:=(2628606,true)) (emptySound) FiniteStrategy.ThirteenCert.step942) (by decide +kernel)

theorem step5243 : meaning (18898942,true) :=
  row_sound (r:=⟨18898942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(21,12),(24,13)]⟩)
    (pushSound (k:=(2121726,false)) (pushSound (k:=(16801790,false)) (pushSound (k:=(18882558,false)) (pushSound (k:=(2117630,false)) (pushSound (k:=(2119678,false)) (pushSound (k:=(18897918,false)) (pushSound (k:=(2121214,false)) (pushSound (k:=(24318,false)) (pushSound (k:=(8062,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(23518,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step756) FiniteStrategy.ThirteenCert.step249) FiniteStrategy.ThirteenCert.step51) FiniteStrategy.ThirteenCert.step875) FiniteStrategy.ThirteenCert.step1118) FiniteStrategy.ThirteenCert.step1451) FiniteStrategy.ThirteenCert.step1522) FiniteStrategy.ThirteenCert.step1523) FiniteStrategy.ThirteenCert.step1548) FiniteStrategy.ThirteenCert.step1524) FiniteStrategy.ThirteenCert.step1184) FiniteStrategy.ThirteenCert.step1467) FiniteStrategy.ThirteenCert.step2971) (by decide +kernel)

theorem step5244 : meaning (19423230,false) :=
  row_sound (r:=⟨19423230,false,[(19,0)]⟩)
    (pushSound (k:=(18898942,true)) (emptySound) step5243) (by decide +kernel)

theorem step5245 : meaning (153640958,true) :=
  row_sound (r:=⟨153640958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(19,12),(21,13),(24,14),(27,15)]⟩)
    (pushSound (k:=(19423230,false)) (pushSound (k:=(136863742,false)) (pushSound (k:=(151543806,false)) (pushSound (k:=(153116670,false)) (pushSound (k:=(19406846,false)) (pushSound (k:=(2641918,false)) (pushSound (k:=(2643966,false)) (pushSound (k:=(19422206,false)) (pushSound (k:=(2645502,false)) (pushSound (k:=(134766334,false)) (pushSound (k:=(532350,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step756) FiniteStrategy.ThirteenCert.step249) FiniteStrategy.ThirteenCert.step53) FiniteStrategy.ThirteenCert.step875) FiniteStrategy.ThirteenCert.step1260) FiniteStrategy.ThirteenCert.step1517) FiniteStrategy.ThirteenCert.step1543) FiniteStrategy.ThirteenCert.step1519) FiniteStrategy.ThirteenCert.step2520) FiniteStrategy.ThirteenCert.step2311) step5238) FiniteStrategy.ThirteenCert.step1527) FiniteStrategy.ThirteenCert.step2386) FiniteStrategy.ThirteenCert.step2969) step5244) (by decide +kernel)

theorem step5246 : meaning (958955518,false) :=
  row_sound (r:=⟨958955518,false,[(13,0)]⟩)
    (pushSound (k:=(153640958,true)) (emptySound) step5245) (by decide +kernel)

theorem step5247 : meaning (289758,false) :=
  row_sound (r:=⟨289758,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step5248 : meaning (2386942,false) :=
  row_sound (r:=⟨2386942,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5249 : meaning (290814,false) :=
  row_sound (r:=⟨290814,false,[(14,0)]⟩)
    (pushSound (k:=(274430,true)) (emptySound) step5112) (by decide +kernel)

theorem step5250 : meaning (2387966,true) :=
  row_sound (r:=⟨2387966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(14,11),(18,12),(21,13)]⟩)
    (pushSound (k:=(290814,false)) (pushSound (k:=(2125822,false)) (pushSound (k:=(2371582,false)) (pushSound (k:=(2379774,false)) (pushSound (k:=(2385918,false)) (pushSound (k:=(2386942,false)) (pushSound (k:=(28158,false)) (pushSound (k:=(2387710,false)) (pushSound (k:=(274302,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(289758,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step5247) step5019) step5093) step5065) step5025) step5248) step1330) step5229) step5104) step5036) step5249) (by decide +kernel)

theorem step5251 : meaning (958693374,false) :=
  row_sound (r:=⟨958693374,false,[(12,0)]⟩)
    (pushSound (k:=(2387966,true)) (emptySound) step5250) (by decide +kernel)

theorem step5252 : meaning (794238,false) :=
  row_sound (r:=⟨794238,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step5253 : meaning (286462,false) :=
  row_sound (r:=⟨286462,false,[(9,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) FiniteStrategy.ThirteenCert.step240) (by decide +kernel)

theorem step5254 : meaning (810750,true) :=
  row_sound (r:=⟨810750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(18,11),(19,12)]⟩)
    (pushSound (k:=(286462,false)) (pushSound (k:=(548606,false)) (pushSound (k:=(794366,false)) (pushSound (k:=(806654,false)) (pushSound (k:=(284414,false)) (pushSound (k:=(547582,false)) (pushSound (k:=(548094,false)) (pushSound (k:=(794238,false)) (pushSound (k:=(3774,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step81) step3605) FiniteStrategy.ThirteenCert.step47) FiniteStrategy.ThirteenCert.step92) step5252) FiniteStrategy.ThirteenCert.step242) FiniteStrategy.ThirteenCert.step264) step680) step3951) step4026) step3957) step5253) (by decide +kernel)

theorem step5255 : meaning (135028478,false) :=
  row_sound (r:=⟨135028478,false,[(27,0)]⟩)
    (pushSound (k:=(810750,true)) (emptySound) step5254) (by decide +kernel)

theorem step5256 : meaning (17587198,false) :=
  row_sound (r:=⟨17587198,false,[(9,0)]⟩)
    (pushSound (k:=(23038,true)) (emptySound) FiniteStrategy.ThirteenCert.step1810) (by decide +kernel)

theorem step5257 : meaning (17571838,false) :=
  row_sound (r:=⟨17571838,false,[(10,0)]⟩)
    (pushSound (k:=(793598,true)) (emptySound) step4990) (by decide +kernel)

theorem step5258 : meaning (151281662,false) :=
  row_sound (r:=⟨151281662,false,[(18,0)]⟩)
    (pushSound (k:=(151019518,true)) (emptySound) FiniteStrategy.ThirteenCert.step1468) (by decide +kernel)

theorem step5259 : meaning (135028734,false) :=
  row_sound (r:=⟨135028734,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5260 : meaning (17588222,false) :=
  row_sound (r:=⟨17588222,false,[(8,0)]⟩)
    (pushSound (k:=(810750,true)) (emptySound) step5254) (by decide +kernel)

theorem step5261 : meaning (151805950,true) :=
  row_sound (r:=⟨151805950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(18,12),(19,13),(24,14),(27,15)]⟩)
    (pushSound (k:=(17588222,false)) (pushSound (k:=(135028734,false)) (pushSound (k:=(151281662,false)) (pushSound (k:=(151543806,false)) (pushSound (k:=(17571838,false)) (pushSound (k:=(806910,false)) (pushSound (k:=(808958,false)) (pushSound (k:=(17587198,false)) (pushSound (k:=(548350,false)) (pushSound (k:=(135028478,false)) (pushSound (k:=(794494,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step756) step3605) FiniteStrategy.ThirteenCert.step53) FiniteStrategy.ThirteenCert.step875) step4995) step5255) FiniteStrategy.ThirteenCert.step2208) step5256) step1899) step5230) step5257) FiniteStrategy.ThirteenCert.step2386) step5258) step5259) step5260) (by decide +kernel)

theorem step5262 : meaning (957120510,false) :=
  row_sound (r:=⟨957120510,false,[(13,0)]⟩)
    (pushSound (k:=(151805950,true)) (emptySound) step5261) (by decide +kernel)

theorem step5263 : meaning (539787006,false) :=
  row_sound (r:=⟨539787006,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step5264 : meaning (808221694,false) :=
  row_sound (r:=⟨808221694,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5265 : meaning (539785214,false) :=
  row_sound (r:=⟨539785214,false,[(18,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step5266 : meaning (2908158,false) :=
  row_sound (r:=⟨2908158,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5267 : meaning (2899966,false) :=
  row_sound (r:=⟨2899966,false,[(12,0)]⟩)
    (pushSound (k:=(2895870,true)) (emptySound) step5235) (by decide +kernel)

theorem step5268 : meaning (807960574,false) :=
  row_sound (r:=⟨807960574,false,[(11,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step5269 : meaning (807698430,false) :=
  row_sound (r:=⟨807698430,false,[(12,0)]⟩)
    (pushSound (k:=(2387966,true)) (emptySound) step5250) (by decide +kernel)

theorem step5270 : meaning (278398,false) :=
  row_sound (r:=⟨278398,false,[(6,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step5271 : meaning (268729342,false) :=
  row_sound (r:=⟨268729342,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5272 : meaning (537163774,false) :=
  row_sound (r:=⟨537163774,false,[(18,0)]⟩)
    (pushSound (k:=(30718,true)) (emptySound) step857) (by decide +kernel)

theorem step5273 : meaning (286718,false) :=
  row_sound (r:=⟨286718,false,[(18,0)]⟩)
    (pushSound (k:=(24574,true)) (emptySound) FiniteStrategy.ThirteenCert.step1460) (by decide +kernel)

theorem step5274 : meaning (278526,false) :=
  row_sound (r:=⟨278526,false,[(12,0)]⟩)
    (pushSound (k:=(274430,true)) (emptySound) step5112) (by decide +kernel)

theorem step5275 : meaning (805339134,false) :=
  row_sound (r:=⟨805339134,false,[(11,0)]⟩)
    (pushSound (k:=(30718,true)) (emptySound) step857) (by decide +kernel)

theorem step5276 : meaning (32766,false) :=
  row_sound (r:=⟨32766,false,[(11,0)]⟩)
    (pushSound (k:=(30718,true)) (emptySound) step857) (by decide +kernel)

theorem step5277 : meaning (294910,true) :=
  row_sound (r:=⟨294910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13)]⟩)
    (pushSound (k:=(32766,false)) (pushSound (k:=(278526,false)) (pushSound (k:=(286718,false)) (pushSound (k:=(290814,false)) (pushSound (k:=(292862,false)) (pushSound (k:=(293886,false)) (pushSound (k:=(32254,false)) (pushSound (k:=(294654,false)) (pushSound (k:=(278398,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(293854,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4929) step5019) step5270) step4055) step5211) step4708) step969) step5249) step5273) step5274) step5276) (by decide +kernel)

theorem step5278 : meaning (537165822,false) :=
  row_sound (r:=⟨537165822,false,[(29,0)]⟩)
    (pushSound (k:=(294910,true)) (emptySound) step5277) (by decide +kernel)

theorem step5279 : meaning (268730366,false) :=
  row_sound (r:=⟨268730366,false,[(28,0)]⟩)
    (pushSound (k:=(294910,true)) (emptySound) step5277) (by decide +kernel)

theorem step5280 : meaning (805601278,true) :=
  row_sound (r:=⟨805601278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(28,14),(29,15)]⟩)
    (pushSound (k:=(268730366,false)) (pushSound (k:=(537165822,false)) (pushSound (k:=(805339134,false)) (pushSound (k:=(278526,false)) (pushSound (k:=(286718,false)) (pushSound (k:=(290814,false)) (pushSound (k:=(537163774,false)) (pushSound (k:=(268729342,false)) (pushSound (k:=(32254,false)) (pushSound (k:=(294654,false)) (pushSound (k:=(278398,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(293854,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4929) step5019) step5270) step4055) step5211) step5271) step5272) step5249) step5273) step5274) step5275) step5278) step5279) (by decide +kernel)

theorem step5281 : meaning (806125566,false) :=
  row_sound (r:=⟨806125566,false,[(19,0)]⟩)
    (pushSound (k:=(805601278,true)) (emptySound) step5280) (by decide +kernel)

theorem step5282 : meaning (2916094,false) :=
  row_sound (r:=⟨2916094,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step5283 : meaning (2653694,false) :=
  row_sound (r:=⟨2653694,false,[(8,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step5284 : meaning (2915326,false) :=
  row_sound (r:=⟨2915326,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5285 : meaning (2654206,false) :=
  row_sound (r:=⟨2654206,false,[(11,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step5286 : meaning (2392062,false) :=
  row_sound (r:=⟨2392062,false,[(12,0)]⟩)
    (pushSound (k:=(2387966,true)) (emptySound) step5250) (by decide +kernel)

theorem step5287 : meaning (819198,false) :=
  row_sound (r:=⟨819198,false,[(9,0)]⟩)
    (pushSound (k:=(556542,true)) (emptySound) step5212) (by decide +kernel)

theorem step5288 : meaning (2916350,true) :=
  row_sound (r:=⟨2916350,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15)]⟩)
    (pushSound (k:=(819198,false)) (pushSound (k:=(2392062,false)) (pushSound (k:=(2654206,false)) (pushSound (k:=(2899966,false)) (pushSound (k:=(2908158,false)) (pushSound (k:=(2912254,false)) (pushSound (k:=(2914302,false)) (pushSound (k:=(2915326,false)) (pushSound (k:=(2653694,false)) (pushSound (k:=(2916094,false)) (pushSound (k:=(802686,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5217) step5218) step5282) step5283) step5284) step5224) step5232) step5266) step5267) step5285) step5286) step5287) (by decide +kernel)

theorem step5289 : meaning (539787262,false) :=
  row_sound (r:=⟨539787262,false,[(29,0)]⟩)
    (pushSound (k:=(2916350,true)) (emptySound) step5288) (by decide +kernel)

theorem step5290 : meaning (271351806,false) :=
  row_sound (r:=⟨271351806,false,[(28,0)]⟩)
    (pushSound (k:=(2916350,true)) (emptySound) step5288) (by decide +kernel)

theorem step5291 : meaning (808222718,true) :=
  row_sound (r:=⟨808222718,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(28,16),(29,17)]⟩)
    (pushSound (k:=(271351806,false)) (pushSound (k:=(539787262,false)) (pushSound (k:=(806125566,false)) (pushSound (k:=(807698430,false)) (pushSound (k:=(807960574,false)) (pushSound (k:=(2899966,false)) (pushSound (k:=(2908158,false)) (pushSound (k:=(2912254,false)) (pushSound (k:=(539785214,false)) (pushSound (k:=(808221694,false)) (pushSound (k:=(271089150,false)) (pushSound (k:=(539787006,false)) (pushSound (k:=(802686,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5217) step5218) step5263) step5219) step5264) step5265) step5232) step5266) step5267) step5268) step5269) step5281) step5289) step5290) (by decide +kernel)

theorem step5292 : meaning (942440446,false) :=
  row_sound (r:=⟨942440446,false,[(27,0)]⟩)
    (pushSound (k:=(808222718,true)) (emptySound) step5291) (by decide +kernel)

theorem step5293 : meaning (824999934,false) :=
  row_sound (r:=⟨824999934,false,[(24,0)]⟩)
    (pushSound (k:=(808222718,true)) (emptySound) step5291) (by decide +kernel)

theorem step5294 : meaning (137125886,false) :=
  row_sound (r:=⟨137125886,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5295 : meaning (137117694,false) :=
  row_sound (r:=⟨137117694,false,[(12,0)]⟩)
    (pushSound (k:=(2895870,true)) (emptySound) step5235) (by decide +kernel)

theorem step5296 : meaning (673742846,false) :=
  row_sound (r:=⟨673742846,false,[(11,0)]⟩)
    (pushSound (k:=(2652158,true)) (emptySound) step1483) (by decide +kernel)

theorem step5297 : meaning (673480702,false) :=
  row_sound (r:=⟨673480702,false,[(12,0)]⟩)
    (pushSound (k:=(2387966,true)) (emptySound) step5250) (by decide +kernel)

theorem step5298 : meaning (671907838,false) :=
  row_sound (r:=⟨671907838,false,[(9,0)]⟩)
    (pushSound (k:=(556542,true)) (emptySound) step5212) (by decide +kernel)

theorem step5299 : meaning (137134078,false) :=
  row_sound (r:=⟨137134078,false,[(27,0)]⟩)
    (pushSound (k:=(2916350,true)) (emptySound) step5288) (by decide +kernel)

theorem step5300 : meaning (674004990,true) :=
  row_sound (r:=⟨674004990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(27,16),(29,17)]⟩)
    (pushSound (k:=(137134078,false)) (pushSound (k:=(539787262,false)) (pushSound (k:=(671907838,false)) (pushSound (k:=(673480702,false)) (pushSound (k:=(673742846,false)) (pushSound (k:=(137117694,false)) (pushSound (k:=(137125886,false)) (pushSound (k:=(2912254,false)) (pushSound (k:=(539785214,false)) (pushSound (k:=(539786238,false)) (pushSound (k:=(2653694,false)) (pushSound (k:=(674004734,false)) (pushSound (k:=(802686,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5217) step5218) step4165) step5283) step4741) step5265) step5232) step5294) step5295) step5296) step5297) step5298) step5289) step5299) (by decide +kernel)

theorem step5301 : meaning (690782206,false) :=
  row_sound (r:=⟨690782206,false,[(24,0)]⟩)
    (pushSound (k:=(674004990,true)) (emptySound) step5300) (by decide +kernel)

theorem step5302 : meaning (422346750,false) :=
  row_sound (r:=⟨422346750,false,[(5,0)]⟩)
    (pushSound (k:=(17595358,true)) (emptySound) step4931) (by decide +kernel)

theorem step5303 : meaning (959217662,true) :=
  row_sound (r:=⟨959217662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(24,16),(27,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(422346750,false)) (pushSound (k:=(690782206,false)) (pushSound (k:=(824999934,false)) (pushSound (k:=(942440446,false)) (pushSound (k:=(957120510,false)) (pushSound (k:=(958693374,false)) (pushSound (k:=(958955518,false)) (pushSound (k:=(153894910,false)) (pushSound (k:=(153903102,false)) (pushSound (k:=(2912254,false)) (pushSound (k:=(556562430,false)) (pushSound (k:=(824998910,false)) (pushSound (k:=(271089150,false)) (pushSound (k:=(674004734,false)) (pushSound (k:=(802686,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(554466270,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4932) step5217) step5218) step4165) step5219) step5220) step5226) step5232) step5233) step5236) step5246) step5251) step5262) step5292) step5293) step5301) step5302) (by decide +kernel)

theorem step5304 : meaning (992772094,false) :=
  row_sound (r:=⟨992772094,false,[(25,0)]⟩)
    (pushSound (k:=(959217662,true)) (emptySound) step5303) (by decide +kernel)

theorem step5305 : meaning (277642206,false) :=
  row_sound (r:=⟨277642206,false,[(13,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5306 : meaning (816610302,false) :=
  row_sound (r:=⟨816610302,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5307 : meaning (44851198,false) :=
  row_sound (r:=⟨44851198,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5308 : meaning (44843006,false) :=
  row_sound (r:=⟨44843006,false,[(12,0)]⟩)
    (pushSound (k:=(44838910,true)) (emptySound) step5119) (by decide +kernel)

theorem step5309 : meaning (849903614,false) :=
  row_sound (r:=⟨849903614,false,[(11,0)]⟩)
    (pushSound (k:=(44595198,true)) (emptySound) step907) (by decide +kernel)

theorem step5310 : meaning (849641470,false) :=
  row_sound (r:=⟨849641470,false,[(12,0)]⟩)
    (pushSound (k:=(44331006,true)) (emptySound) step5198) (by decide +kernel)

theorem step5311 : meaning (848068606,false) :=
  row_sound (r:=⟨848068606,false,[(9,0)]⟩)
    (pushSound (k:=(277380606,true)) (emptySound) step5215) (by decide +kernel)

theorem step5312 : meaning (841777150,false) :=
  row_sound (r:=⟨841777150,false,[(25,0)]⟩)
    (pushSound (k:=(808222718,true)) (emptySound) step5291) (by decide +kernel)

theorem step5313 : meaning (816611326,false) :=
  row_sound (r:=⟨816611326,false,[(23,0)]⟩)
    (pushSound (k:=(808222718,true)) (emptySound) step5291) (by decide +kernel)

theorem step5314 : meaning (546077694,false) :=
  row_sound (r:=⟨546077694,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5315 : meaning (42758142,false) :=
  row_sound (r:=⟨42758142,false,[(8,0)]⟩)
    (pushSound (k:=(814846,true)) (emptySound) step3953) (by decide +kernel)

theorem step5316 : meaning (42754046,false) :=
  row_sound (r:=⟨42754046,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5317 : meaning (42745854,false) :=
  row_sound (r:=⟨42745854,false,[(8,0)]⟩)
    (pushSound (k:=(802558,true)) (emptySound) step4031) (by decide +kernel)

theorem step5318 : meaning (579371006,false) :=
  row_sound (r:=⟨579371006,false,[(8,0)]⟩)
    (pushSound (k:=(556798,true)) (emptySound) step3960) (by decide +kernel)

theorem step5319 : meaning (33832830,false) :=
  row_sound (r:=⟨33832830,false,[(6,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step5320 : meaning (8682494,false) :=
  row_sound (r:=⟨8682494,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5321 : meaning (42229758,false) :=
  row_sound (r:=⟨42229758,false,[(18,0)]⟩)
    (pushSound (k:=(41967614,true)) (emptySound) FiniteStrategy.ThirteenCert.step1491) (by decide +kernel)

theorem step5322 : meaning (15870,false) :=
  row_sound (r:=⟨15870,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step5323 : meaning (277502,false) :=
  row_sound (r:=⟨277502,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5324 : meaning (276478,false) :=
  row_sound (r:=⟨276478,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step5325 : meaning (270206,false) :=
  row_sound (r:=⟨270206,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step5326 : meaning (7678,false) :=
  row_sound (r:=⟨7678,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step5327 : meaning (268286,false) :=
  row_sound (r:=⟨268286,false,[(18,0)]⟩)
    (pushSound (k:=(6142,true)) (emptySound) FiniteStrategy.ThirteenCert.step1055) (by decide +kernel)

theorem step5328 : meaning (270334,true) :=
  row_sound (r:=⟨270334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(18,11)]⟩)
    (pushSound (k:=(8190,false)) (pushSound (k:=(266238,false)) (pushSound (k:=(268286,false)) (pushSound (k:=(269310,false)) (pushSound (k:=(7678,false)) (pushSound (k:=(270078,false)) (pushSound (k:=(270206,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(7134,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step50) FiniteStrategy.ThirteenCert.step768) step5325) step4082) step5326) step4989) step5327) step5100) FiniteStrategy.ThirteenCert.step1013) (by decide +kernel)

theorem step5329 : meaning (33824766,false) :=
  row_sound (r:=⟨33824766,false,[(25,0)]⟩)
    (pushSound (k:=(270334,true)) (emptySound) step5328) (by decide +kernel)

theorem step5330 : meaning (33570814,false) :=
  row_sound (r:=⟨33570814,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step5331 : meaning (33832958,true) :=
  row_sound (r:=⟨33832958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(18,12),(25,13)]⟩)
    (pushSound (k:=(278526,false)) (pushSound (k:=(33570814,false)) (pushSound (k:=(33824766,false)) (pushSound (k:=(33828862,false)) (pushSound (k:=(276478,false)) (pushSound (k:=(277502,false)) (pushSound (k:=(15870,false)) (pushSound (k:=(278270,false)) (pushSound (k:=(33832830,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(277470,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) step4684) step4792) step5319) step4030) step5322) step5323) step5324) step5113) step5329) step5330) step5274) (by decide +kernel)

theorem step5332 : meaning (42221566,false) :=
  row_sound (r:=⟨42221566,false,[(23,0)]⟩)
    (pushSound (k:=(33832958,true)) (emptySound) step5331) (by decide +kernel)

theorem step5333 : meaning (41975806,false) :=
  row_sound (r:=⟨41975806,false,[(11,0)]⟩)
    (pushSound (k:=(41973758,true)) (emptySound) step866) (by decide +kernel)

theorem step5334 : meaning (33849342,false) :=
  row_sound (r:=⟨33849342,false,[(14,0)]⟩)
    (pushSound (k:=(33832958,true)) (emptySound) step5331) (by decide +kernel)

theorem step5335 : meaning (8683518,false) :=
  row_sound (r:=⟨8683518,false,[(23,0)]⟩)
    (pushSound (k:=(294910,true)) (emptySound) step5277) (by decide +kernel)

theorem step5336 : meaning (42237950,true) :=
  row_sound (r:=⟨42237950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(8683518,false)) (pushSound (k:=(33849342,false)) (pushSound (k:=(41975806,false)) (pushSound (k:=(42221566,false)) (pushSound (k:=(42229758,false)) (pushSound (k:=(42233854,false)) (pushSound (k:=(42235902,false)) (pushSound (k:=(8682494,false)) (pushSound (k:=(8420862,false)) (pushSound (k:=(294654,false)) (pushSound (k:=(33832830,false)) (pushSound (k:=(28606,false)) (pushSound (k:=(8682462,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4926) step5019) step5319) step4055) step5205) step5320) step1295) step5191) step5321) step5332) step5333) step5334) step5335) (by decide +kernel)

theorem step5337 : meaning (579108862,false) :=
  row_sound (r:=⟨579108862,false,[(29,0)]⟩)
    (pushSound (k:=(42237950,true)) (emptySound) step5336) (by decide +kernel)

theorem step5338 : meaning (571244542,false) :=
  row_sound (r:=⟨571244542,false,[(9,0)]⟩)
    (pushSound (k:=(556542,true)) (emptySound) step5212) (by decide +kernel)

theorem step5339 : meaning (9203710,false) :=
  row_sound (r:=⟨9203710,false,[(8,0)]⟩)
    (pushSound (k:=(814846,true)) (emptySound) step3953) (by decide +kernel)

theorem step5340 : meaning (9199614,false) :=
  row_sound (r:=⟨9199614,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step5341 : meaning (9191422,false) :=
  row_sound (r:=⟨9191422,false,[(8,0)]⟩)
    (pushSound (k:=(802558,true)) (emptySound) step4031) (by decide +kernel)

theorem step5342 : meaning (8945662,false) :=
  row_sound (r:=⟨8945662,false,[(8,0)]⟩)
    (pushSound (k:=(556798,true)) (emptySound) step3960) (by decide +kernel)

theorem step5343 : meaning (9207806,true) :=
  row_sound (r:=⟨9207806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(23,15)]⟩)
    (pushSound (k:=(819198,false)) (pushSound (k:=(8683518,false)) (pushSound (k:=(8945662,false)) (pushSound (k:=(9191422,false)) (pushSound (k:=(9199614,false)) (pushSound (k:=(9203710,false)) (pushSound (k:=(9205758,false)) (pushSound (k:=(9206782,false)) (pushSound (k:=(8945150,false)) (pushSound (k:=(818942,false)) (pushSound (k:=(802686,false)) (pushSound (k:=(552894,false)) (pushSound (k:=(9206750,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4933) step5217) step5218) step4095) step5214) step4719) step2363) step5339) step5340) step5341) step5342) step5335) step5287) (by decide +kernel)

theorem step5344 : meaning (546078718,false) :=
  row_sound (r:=⟨546078718,false,[(29,0)]⟩)
    (pushSound (k:=(9207806,true)) (emptySound) step5343) (by decide +kernel)

theorem step5345 : meaning (42762238,false) :=
  row_sound (r:=⟨42762238,false,[(19,0)]⟩)
    (pushSound (k:=(42237950,true)) (emptySound) step5336) (by decide +kernel)

theorem step5346 : meaning (579633150,true) :=
  row_sound (r:=⟨579633150,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(23,15),(25,16),(29,17)]⟩)
    (pushSound (k:=(42762238,false)) (pushSound (k:=(546078718,false)) (pushSound (k:=(571244542,false)) (pushSound (k:=(579108862,false)) (pushSound (k:=(579371006,false)) (pushSound (k:=(42745854,false)) (pushSound (k:=(42754046,false)) (pushSound (k:=(42758142,false)) (pushSound (k:=(579631102,false)) (pushSound (k:=(546077694,false)) (pushSound (k:=(8945150,false)) (pushSound (k:=(818942,false)) (pushSound (k:=(34357118,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(9206750,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4933) step4885) step5077) step4095) step5214) step5314) step2349) step5315) step5316) step5317) step5318) step5337) step5338) step5344) step5345) (by decide +kernel)

theorem step5347 : meaning (581730302,false) :=
  row_sound (r:=⟨581730302,false,[(21,0)]⟩)
    (pushSound (k:=(579633150,true)) (emptySound) step5346) (by decide +kernel)

theorem step5348 : meaning (11042302,false) :=
  row_sound (r:=⟨11042302,false,[(8,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step5349 : meaning (11303934,false) :=
  row_sound (r:=⟨11303934,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5350 : meaning (44597246,false) :=
  row_sound (r:=⟨44597246,false,[(11,0)]⟩)
    (pushSound (k:=(44595198,true)) (emptySound) step907) (by decide +kernel)

theorem step5351 : meaning (44335102,false) :=
  row_sound (r:=⟨44335102,false,[(12,0)]⟩)
    (pushSound (k:=(44331006,true)) (emptySound) step5198) (by decide +kernel)

theorem step5352 : meaning (36470782,false) :=
  row_sound (r:=⟨36470782,false,[(25,0)]⟩)
    (pushSound (k:=(2916350,true)) (emptySound) step5288) (by decide +kernel)

theorem step5353 : meaning (11304958,false) :=
  row_sound (r:=⟨11304958,false,[(21,0)]⟩)
    (pushSound (k:=(9207806,true)) (emptySound) step5343) (by decide +kernel)

theorem step5354 : meaning (44859390,true) :=
  row_sound (r:=⟨44859390,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(23,16),(25,17)]⟩)
    (pushSound (k:=(11304958,false)) (pushSound (k:=(36470782,false)) (pushSound (k:=(42762238,false)) (pushSound (k:=(44335102,false)) (pushSound (k:=(44597246,false)) (pushSound (k:=(44843006,false)) (pushSound (k:=(44851198,false)) (pushSound (k:=(44855294,false)) (pushSound (k:=(44857342,false)) (pushSound (k:=(11303934,false)) (pushSound (k:=(11042302,false)) (pushSound (k:=(2916094,false)) (pushSound (k:=(34357118,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(9206750,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4933) step4885) step5077) step5282) step5348) step5349) step1209) step5120) step5307) step5308) step5350) step5351) step5345) step5352) step5353) (by decide +kernel)

theorem step5355 : meaning (313294846,false) :=
  row_sound (r:=⟨313294846,false,[(28,0)]⟩)
    (pushSound (k:=(44859390,true)) (emptySound) step5354) (by decide +kernel)

theorem step5356 : meaning (850165758,true) :=
  row_sound (r:=⟨850165758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(23,16),(25,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(313294846,false)) (pushSound (k:=(581730302,false)) (pushSound (k:=(816611326,false)) (pushSound (k:=(841777150,false)) (pushSound (k:=(848068606,false)) (pushSound (k:=(849641470,false)) (pushSound (k:=(849903614,false)) (pushSound (k:=(44843006,false)) (pushSound (k:=(44851198,false)) (pushSound (k:=(44855294,false)) (pushSound (k:=(581728254,false)) (pushSound (k:=(816610302,false)) (pushSound (k:=(279477758,false)) (pushSound (k:=(539787006,false)) (pushSound (k:=(34357118,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(277642206,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step5305) step4885) step5077) step5263) step5078) step5306) step1200) step5120) step5307) step5308) step5309) step5310) step5311) step5312) step5313) step5347) step5355) (by decide +kernel)

theorem step5357 : meaning (984383486,false) :=
  row_sound (r:=⟨984383486,false,[(27,0)]⟩)
    (pushSound (k:=(850165758,true)) (emptySound) step5356) (by decide +kernel)

theorem step5358 : meaning (967606270,false) :=
  row_sound (r:=⟨967606270,false,[(23,0)]⟩)
    (pushSound (k:=(959217662,true)) (emptySound) step5303) (by decide +kernel)

theorem step5359 : meaning (866942974,false) :=
  row_sound (r:=⟨866942974,false,[(24,0)]⟩)
    (pushSound (k:=(850165758,true)) (emptySound) step5356) (by decide +kernel)

theorem step5360 : meaning (732725246,false) :=
  row_sound (r:=⟨732725246,false,[(5,0)]⟩)
    (pushSound (k:=(562854878,true)) (emptySound) step4935) (by decide +kernel)

theorem step5361 : meaning (464289790,false) :=
  row_sound (r:=⟨464289790,false,[(11,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step5362 : meaning (1001160702,true) :=
  row_sound (r:=⟨1001160702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(21,15),(23,16),(24,17),(25,18),(27,19),(28,20),(29,21)]⟩)
    (pushSound (k:=(464289790,false)) (pushSound (k:=(732725246,false)) (pushSound (k:=(866942974,false)) (pushSound (k:=(967606270,false)) (pushSound (k:=(984383486,false)) (pushSound (k:=(992772094,false)) (pushSound (k:=(999063550,false)) (pushSound (k:=(1000636414,false)) (pushSound (k:=(1000898558,false)) (pushSound (k:=(195837950,false)) (pushSound (k:=(195846142,false)) (pushSound (k:=(44855294,false)) (pushSound (k:=(598505470,false)) (pushSound (k:=(833387518,false)) (pushSound (k:=(279477758,false)) (pushSound (k:=(674004734,false)) (pushSound (k:=(34357118,false)) (pushSound (k:=(34107326,false)) (pushSound (k:=(831290334,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4936) step4885) step5077) step4165) step5078) step4630) step3430) step5120) step5182) step5183) step5184) step5199) step5216) step5304) step5357) step5358) step5359) step5360) step5361) (by decide +kernel)

theorem step5363 : meaning (10996184547326,false) :=
  row_sound (r:=⟨10996184547326,false,[(26,0)]⟩)
    (pushSound (k:=(1001160702,true)) (emptySound) step5362) (by decide +kernel)

theorem step5364 : meaning (2234450214910,false) :=
  row_sound (r:=⟨2234450214910,false,[(11,0)]⟩)
    (pushSound (k:=(34957195262,true)) (emptySound) step1088) (by decide +kernel)

theorem step5365 : meaning (1601022,false) :=
  row_sound (r:=⟨1601022,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step5366 : meaning (2911230,false) :=
  row_sound (r:=⟨2911230,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step5367 : meaning (534526,false) :=
  row_sound (r:=⟨534526,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step5368 : meaning (1583102,true) :=
  row_sound (r:=⟨1583102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(534526,false)) (pushSound (k:=(1058814,false)) (pushSound (k:=(1574910,false)) (pushSound (k:=(533502,false)) (pushSound (k:=(534014,false)) (pushSound (k:=(9982,false)) (pushSound (k:=(1058686,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(9182,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1604) step68) step128) step191) step823) step831) FiniteStrategy.ThirteenCert.step1143) step4822) step5367) (by decide +kernel)

theorem step5369 : meaning (3680254,false) :=
  row_sound (r:=⟨3680254,false,[(21,0)]⟩)
    (pushSound (k:=(1583102,true)) (emptySound) step5368) (by decide +kernel)

theorem step5370 : meaning (3418110,false) :=
  row_sound (r:=⟨3418110,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step5371 : meaning (1845246,false) :=
  row_sound (r:=⟨1845246,false,[(18,0)]⟩)
    (pushSound (k:=(1583102,true)) (emptySound) step5368) (by decide +kernel)

theorem step5372 : meaning (3942398,true) :=
  row_sound (r:=⟨3942398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(18,10),(19,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1845246,false)) (pushSound (k:=(2893822,false)) (pushSound (k:=(3418110,false)) (pushSound (k:=(3680254,false)) (pushSound (k:=(3934206,false)) (pushSound (k:=(795646,false)) (pushSound (k:=(534014,false)) (pushSound (k:=(2369278,false)) (pushSound (k:=(1058686,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(271326,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step379) step68) step128) step189) step823) step387) step568) step5369) step5370) step5083) step5371) (by decide +kernel)

theorem step5373 : meaning (37498878,false) :=
  row_sound (r:=⟨37498878,false,[(11,0)]⟩)
    (pushSound (k:=(3942398,true)) (emptySound) step5372) (by decide +kernel)

theorem step5374 : meaning (103575550,false) :=
  row_sound (r:=⟨103575550,false,[(13,0)]⟩)
    (pushSound (k:=(2904062,true)) (emptySound) step5231) (by decide +kernel)

theorem step5375 : meaning (551934,false) :=
  row_sound (r:=⟨551934,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

end Sylver.RootExtensions
