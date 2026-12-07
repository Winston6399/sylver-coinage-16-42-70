import RootExtension12
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step3328 : meaning (2200417794046,false) :=
  row_sound (r:=⟨2200417794046,false,[(41,0)]⟩)
    (pushSound (k:=(1394538494,true)) (emptySound) step3327) (by decide +kernel)

theorem step3329 : meaning (35754276862,false) :=
  row_sound (r:=⟨35754276862,false,[(35,0)]⟩)
    (pushSound (k:=(1394538494,true)) (emptySound) step3327) (by decide +kernel)

theorem step3330 : meaning (2234777532414,true) :=
  row_sound (r:=⟨2234777532414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(24,17),(25,18),(28,19),(30,20),(35,21),(41,22)]⟩)
    (pushSound (k:=(35754276862,false)) (pushSound (k:=(2200417794046,false)) (pushSound (k:=(34680535038,false)) (pushSound (k:=(2234509096958,false)) (pushSound (k:=(35720722430,false)) (pushSound (k:=(2200401016830,false)) (pushSound (k:=(35753228286,false)) (pushSound (k:=(320272382,false)) (pushSound (k:=(35754014718,false)) (pushSound (k:=(2234508965886,false)) (pushSound (k:=(34680502270,false)) (pushSound (k:=(18790398,false)) (pushSound (k:=(2200401008638,false)) (pushSound (k:=(1109321726,false)) (pushSound (k:=(34679485438,false)) (pushSound (k:=(285931006,false)) (pushSound (k:=(303494910,false)) (pushSound (k:=(18528126,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(17724382,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1388) step89) step2930) step2202) step1668) step1930) step2183) step2228) step3306) step3307) step3308) step3309) step3310) step1909) step3311) step3312) step3320) step3321) step3328) step3329) (by decide +kernel)

theorem step3331 : meaning (2303497009150,false) :=
  row_sound (r:=⟨2303497009150,false,[(36,0)]⟩)
    (pushSound (k:=(2234777532414,true)) (emptySound) step3330) (by decide +kernel)

theorem step3332 : meaning (9237502,false) :=
  row_sound (r:=⟨9237502,false,[(18,0)]⟩)
    (pushSound (k:=(8975358,true)) (emptySound) step1691) (by decide +kernel)

theorem step3333 : meaning (979966,false) :=
  row_sound (r:=⟨979966,false,[(14,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step3334 : meaning (9368574,true) :=
  row_sound (r:=⟨9368574,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(23,15)]⟩)
    (pushSound (k:=(979966,false)) (pushSound (k:=(8844286,false)) (pushSound (k:=(9106430,false)) (pushSound (k:=(9237502,false)) (pushSound (k:=(9335806,false)) (pushSound (k:=(9352190,false)) (pushSound (k:=(971774,false)) (pushSound (k:=(975870,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(8581886,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(582590,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1441) step83) step115) step1531) RootLocalSteps.step271) step2051) step1920) step419) step2361) step3332) step1692) step3178) step3333) (by decide +kernel)

theorem step3335 : meaning (277804030,false) :=
  row_sound (r:=⟨277804030,false,[(28,0)]⟩)
    (pushSound (k:=(9368574,true)) (emptySound) step3334) (by decide +kernel)

theorem step3336 : meaning (1352587262,false) :=
  row_sound (r:=⟨1352587262,false,[(15,0)]⟩)
    (pushSound (k:=(10377214,true)) (emptySound) step1499) (by decide +kernel)

theorem step3337 : meaning (17190270974,false) :=
  row_sound (r:=⟨17190270974,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step3338 : meaning (17458690046,false) :=
  row_sound (r:=⟨17458690046,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step3339 : meaning (1084028926,false) :=
  row_sound (r:=⟨1084028926,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step3340 : meaning (1352333310,false) :=
  row_sound (r:=⟨1352333310,false,[(28,0)]⟩)
    (pushSound (k:=(1083897854,true)) (emptySound) step2606) (by decide +kernel)

theorem step3341 : meaning (567214012414,false) :=
  row_sound (r:=⟨567214012414,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step3342 : meaning (568287229950,false) :=
  row_sound (r:=⟨568287229950,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3343 : meaning (18264029182,false) :=
  row_sound (r:=⟨18264029182,false,[(8,0)]⟩)
    (pushSound (k:=(9893630,true)) (emptySound) step2275) (by decide +kernel)

theorem step3344 : meaning (567214536702,false) :=
  row_sound (r:=⟨567214536702,false,[(12,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step3345 : meaning (1351546878,false) :=
  row_sound (r:=⟨1351546878,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3346 : meaning (1084159998,false) :=
  row_sound (r:=⟨1084159998,false,[(8,0)]⟩)
    (pushSound (k:=(9893630,true)) (emptySound) step2275) (by decide +kernel)

theorem step3347 : meaning (278853630,false) :=
  row_sound (r:=⟨278853630,false,[(12,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step3348 : meaning (1352595454,true) :=
  row_sound (r:=⟨1352595454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(23,17),(28,18),(30,19)]⟩)
    (pushSound (k:=(278853630,false)) (pushSound (k:=(1084159998,false)) (pushSound (k:=(1344206846,false)) (pushSound (k:=(1351546878,false)) (pushSound (k:=(278329342,false)) (pushSound (k:=(1352333310,false)) (pushSound (k:=(1084028926,false)) (pushSound (k:=(278820862,false)) (pushSound (k:=(10401790,false)) (pushSound (k:=(1352587262,false)) (pushSound (k:=(1075767294,false)) (pushSound (k:=(277804030,false)) (pushSound (k:=(277542398,false)) (pushSound (k:=(278329086,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1415) step2042) step2043) step2455) step2280) step3335) step2072) step3336) step2623) step2397) step3339) step3340) step3194) step3345) step2200) step3346) step3347) (by decide +kernel)

theorem step3349 : meaning (551108409342,false) :=
  row_sound (r:=⟨551108409342,false,[(39,0)]⟩)
    (pushSound (k:=(1352595454,true)) (emptySound) step3348) (by decide +kernel)

theorem step3350 : meaning (18532464638,false) :=
  row_sound (r:=⟨18532464638,false,[(34,0)]⟩)
    (pushSound (k:=(1352595454,true)) (emptySound) step3348) (by decide +kernel)

theorem step3351 : meaning (568288278526,true) :=
  row_sound (r:=⟨568288278526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(23,17),(28,18),(30,19),(34,20),(39,21)]⟩)
    (pushSound (k:=(18532464638,false)) (pushSound (k:=(551108409342,false)) (pushSound (k:=(567214536702,false)) (pushSound (k:=(18264029182,false)) (pushSound (k:=(1344206846,false)) (pushSound (k:=(568287229950,false)) (pushSound (k:=(567214012414,false)) (pushSound (k:=(1352333310,false)) (pushSound (k:=(1084028926,false)) (pushSound (k:=(17458690046,false)) (pushSound (k:=(17190270974,false)) (pushSound (k:=(1352587262,false)) (pushSound (k:=(1075767294,false)) (pushSound (k:=(277804030,false)) (pushSound (k:=(277542398,false)) (pushSound (k:=(278329086,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1415) step2042) step2043) step2455) step2280) step3335) step2072) step3336) step3337) step3338) step3339) step3340) step3341) step3342) step2200) step3343) step3344) step3349) step3350) (by decide +kernel)

theorem step3352 : meaning (2836064565246,false) :=
  row_sound (r:=⟨2836064565246,false,[(25,0)]⟩)
    (pushSound (k:=(568288278526,true)) (emptySound) step3351) (by decide +kernel)

theorem step3353 : meaning (602664794110,false) :=
  row_sound (r:=⟨602664794110,false,[(24,0)]⟩)
    (pushSound (k:=(568288278526,true)) (emptySound) step3351) (by decide +kernel)

theorem step3354 : meaning (72689161009150,false) :=
  row_sound (r:=⟨72689161009150,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3355 : meaning (670344083454,false) :=
  row_sound (r:=⟨670344083454,false,[(13,0)]⟩)
    (pushSound (k:=(69031876606,true)) (emptySound) step2419) (by decide +kernel)

theorem step3356 : meaning (73222005389310,false) :=
  row_sound (r:=⟨73222005389310,false,[(10,0)]⟩)
    (pushSound (k:=(34687874046,true)) (emptySound) step1934) (by decide +kernel)

theorem step3357 : meaning (2836081342462,false) :=
  row_sound (r:=⟨2836081342462,false,[(10,0)]⟩)
    (pushSound (k:=(17508004862,true)) (emptySound) step1940) (by decide +kernel)

theorem step3358 : meaning (73170465781758,false) :=
  row_sound (r:=⟨73170465781758,false,[(8,0)]⟩)
    (pushSound (k:=(311883518,true)) (emptySound) step2456) (by decide +kernel)

theorem step3359 : meaning (72689429444606,false) :=
  row_sound (r:=⟨72689429444606,false,[(20,0)]⟩)
    (pushSound (k:=(52941486078,true)) (emptySound) step1942) (by decide +kernel)

theorem step3360 : meaning (104213575678,false) :=
  row_sound (r:=⟨104213575678,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step3361 : meaning (35762403326,false) :=
  row_sound (r:=⟨35762403326,false,[(12,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step3362 : meaning (104473753598,false) :=
  row_sound (r:=⟨104473753598,false,[(24,0)]⟩)
    (pushSound (k:=(70097238014,true)) (emptySound) step2213) (by decide +kernel)

theorem step3363 : meaning (637041309694,false) :=
  row_sound (r:=⟨637041309694,false,[(23,0)]⟩)
    (pushSound (k:=(70097238014,true)) (emptySound) step2213) (by decide +kernel)

theorem step3364 : meaning (121393575934,false) :=
  row_sound (r:=⟨121393575934,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3365 : meaning (654237956094,false) :=
  row_sound (r:=⟨654237956094,false,[(10,0)]⟩)
    (pushSound (k:=(34687874046,true)) (emptySound) step1934) (by decide +kernel)

theorem step3366 : meaning (637058086910,false) :=
  row_sound (r:=⟨637058086910,false,[(10,0)]⟩)
    (pushSound (k:=(17508004862,true)) (emptySound) step1940) (by decide +kernel)

theorem step3367 : meaning (602698348542,false) :=
  row_sound (r:=⟨602698348542,false,[(8,0)]⟩)
    (pushSound (k:=(311883518,true)) (emptySound) step2456) (by decide +kernel)

theorem step3368 : meaning (121662011390,false) :=
  row_sound (r:=⟨121662011390,false,[(20,0)]⟩)
    (pushSound (k:=(52941486078,true)) (emptySound) step1942) (by decide +kernel)

theorem step3369 : meaning (671417825278,true) :=
  row_sound (r:=⟨671417825278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(23,17),(24,18),(25,19),(28,20),(30,21),(34,22),(35,23),(36,24),(39,25)]⟩)
    (pushSound (k:=(121662011390,false)) (pushSound (k:=(602698348542,false)) (pushSound (k:=(637058086910,false)) (pushSound (k:=(654237956094,false)) (pushSound (k:=(670344083454,false)) (pushSound (k:=(121393575934,false)) (pushSound (k:=(602664794110,false)) (pushSound (k:=(637041309694,false)) (pushSound (k:=(104473753598,false)) (pushSound (k:=(602697299966,false)) (pushSound (k:=(635983820798,false)) (pushSound (k:=(35762403326,false)) (pushSound (k:=(104213575678,false)) (pushSound (k:=(601624573950,false)) (pushSound (k:=(17207048190,false)) (pushSound (k:=(70105618430,false)) (pushSound (k:=(1109321726,false)) (pushSound (k:=(51867743230,false)) (pushSound (k:=(294319614,false)) (pushSound (k:=(69031360254,false)) (pushSound (k:=(18528126,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1397) step89) step2930) step3299) step1827) step1798) step2183) step2333) step3301) step3302) step3360) step3361) step3305) step1943) step3362) step3363) step3353) step3364) step3355) step3365) step3366) step3367) step3368) (by decide +kernel)

theorem step3370 : meaning (71040162002942,false) :=
  row_sound (r:=⟨71040162002942,false,[(46,0)]⟩)
    (pushSound (k:=(671417825278,true)) (emptySound) step3369) (by decide +kernel)

theorem step3371 : meaning (2870441080830,false) :=
  row_sound (r:=⟨2870441080830,false,[(41,0)]⟩)
    (pushSound (k:=(671417825278,true)) (emptySound) step3369) (by decide +kernel)

theorem step3372 : meaning (73239185258494,true) :=
  row_sound (r:=⟨73239185258494,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(23,17),(24,18),(25,19),(28,20),(30,21),(34,22),(35,23),(36,24),(39,25),(41,26),(46,27)]⟩)
    (pushSound (k:=(2870441080830,false)) (pushSound (k:=(71040162002942,false)) (pushSound (k:=(72689429444606,false)) (pushSound (k:=(73170465781758,false)) (pushSound (k:=(2836081342462,false)) (pushSound (k:=(73222005389310,false)) (pushSound (k:=(670344083454,false)) (pushSound (k:=(72689161009150,false)) (pushSound (k:=(602664794110,false)) (pushSound (k:=(2836064565246,false)) (pushSound (k:=(2303497009150,false)) (pushSound (k:=(602697299966,false)) (pushSound (k:=(635983820798,false)) (pushSound (k:=(72603529836542,false)) (pushSound (k:=(2303236831230,false)) (pushSound (k:=(601624573950,false)) (pushSound (k:=(17207048190,false)) (pushSound (k:=(2269128873982,false)) (pushSound (k:=(1109321726,false)) (pushSound (k:=(51867743230,false)) (pushSound (k:=(294319614,false)) (pushSound (k:=(69031360254,false)) (pushSound (k:=(18528126,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1397) step89) step2930) step3299) step1827) step1798) step2183) step3300) step3301) step3302) step3303) step3304) step3305) step1943) step3331) step3352) step3353) step3354) step3355) step3356) step3357) step3358) step3359) step3370) step3371) (by decide +kernel)

theorem step3373 : meaning (144188429408598014,false) :=
  row_sound (r:=⟨144188429408598014,false,[(31,0)]⟩)
    (pushSound (k:=(73239185258494,true)) (emptySound) step3372) (by decide +kernel)

theorem step3374 : meaning (2305646589950,false) :=
  row_sound (r:=⟨2305646589950,false,[(9,0)]⟩)
    (pushSound (k:=(1361769982,true)) (emptySound) step1683) (by decide +kernel)

theorem step3375 : meaning (2838214146046,false) :=
  row_sound (r:=⟨2838214146046,false,[(14,0)]⟩)
    (pushSound (k:=(19339851774,true)) (emptySound) step2628) (by decide +kernel)

theorem step3376 : meaning (70973558552574,false) :=
  row_sound (r:=⟨70973558552574,false,[(8,0)]⟩)
    (pushSound (k:=(552183723774,true)) (emptySound) step3293) (by decide +kernel)

theorem step3377 : meaning (72691310589950,false) :=
  row_sound (r:=⟨72691310589950,false,[(10,0)]⟩)
    (pushSound (k:=(51599307774,true)) (emptySound) step1797) (by decide +kernel)

theorem step3378 : meaning (672493664254,false) :=
  row_sound (r:=⟨672493664254,false,[(12,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step3379 : meaning (73239187355646,false) :=
  row_sound (r:=⟨73239187355646,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3380 : meaning (144188412230825982,false) :=
  row_sound (r:=⟨144188412230825982,false,[(10,0)]⟩)
    (pushSound (k:=(34687874046,true)) (emptySound) step1934) (by decide +kernel)

theorem step3381 : meaning (2838230923262,false) :=
  row_sound (r:=⟨2838230923262,false,[(10,0)]⟩)
    (pushSound (k:=(17508004862,true)) (emptySound) step1940) (by decide +kernel)

theorem step3382 : meaning (552217278206,false) :=
  row_sound (r:=⟨552217278206,false,[(25,0)]⟩)
    (pushSound (k:=(552183723774,true)) (emptySound) step3293) (by decide +kernel)

theorem step3383 : meaning (601626671102,false) :=
  row_sound (r:=⟨601626671102,false,[(35,0)]⟩)
    (pushSound (k:=(567266932734,true)) (emptySound) step2815) (by decide +kernel)

theorem step3384 : meaning (2236666935294,false) :=
  row_sound (r:=⟨2236666935294,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step3385 : meaning (73155435231230,false) :=
  row_sound (r:=⟨73155435231230,false,[(39,0)]⟩)
    (pushSound (k:=(72605679417342,true)) (emptySound) step1770) (by decide +kernel)

theorem step3386 : meaning (569413924862,false) :=
  row_sound (r:=⟨569413924862,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step3387 : meaning (3265067006,false) :=
  row_sound (r:=⟨3265067006,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step3388 : meaning (569395050494,false) :=
  row_sound (r:=⟨569395050494,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step3389 : meaning (568320784382,false) :=
  row_sound (r:=⟨568320784382,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3390 : meaning (570435762174,false) :=
  row_sound (r:=⟨570435762174,false,[(12,0)]⟩)
    (pushSound (k:=(3223250942,true)) (emptySound) step2073) (by decide +kernel)

theorem step3391 : meaning (2219468322814,false) :=
  row_sound (r:=⟨2219468322814,false,[(8,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step3392 : meaning (2767345088510,false) :=
  row_sound (r:=⟨2767345088510,false,[(8,0)]⟩)
    (pushSound (k:=(311883518,true)) (emptySound) step2456) (by decide +kernel)

theorem step3393 : meaning (2752312702974,false) :=
  row_sound (r:=⟨2752312702974,false,[(15,0)]⟩)
    (pushSound (k:=(312375294,true)) (emptySound) step2398) (by decide +kernel)

theorem step3394 : meaning (2219736758270,false) :=
  row_sound (r:=⟨2219736758270,false,[(30,0)]⟩)
    (pushSound (k:=(19639760894,true)) (emptySound) step2431) (by decide +kernel)

theorem step3395 : meaning (570469316606,false) :=
  row_sound (r:=⟨570469316606,false,[(23,0)]⟩)
    (pushSound (k:=(3525244926,true)) (emptySound) step2220) (by decide +kernel)

theorem step3396 : meaning (2769492572158,true) :=
  row_sound (r:=⟨2769492572158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(23,17),(25,18),(28,19),(30,20),(31,21),(34,22),(39,23),(41,24)]⟩)
    (pushSound (k:=(570469316606,false)) (pushSound (k:=(2219736758270,false)) (pushSound (k:=(2752312702974,false)) (pushSound (k:=(2767345088510,false)) (pushSound (k:=(569395574782,false)) (pushSound (k:=(2219468322814,false)) (pushSound (k:=(570435762174,false)) (pushSound (k:=(2202548500478,false)) (pushSound (k:=(568320784382,false)) (pushSound (k:=(569395050494,false)) (pushSound (k:=(2202556626942,false)) (pushSound (k:=(3265067006,false)) (pushSound (k:=(17492244478,false)) (pushSound (k:=(19337754622,false)) (pushSound (k:=(2202556880894,false)) (pushSound (k:=(3256805374,false)) (pushSound (k:=(311358462,false)) (pushSound (k:=(277542398,false)) (pushSound (k:=(552215181054,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1415) step527) step2043) step2463) step2280) step1931) step2159) step3142) step2393) step2399) step3387) step2387) step3388) step3389) step2221) step3390) step3391) step2432) step3392) step3393) step3394) step3395) (by decide +kernel)

theorem step3397 : meaning (73172613265406,false) :=
  row_sound (r:=⟨73172613265406,false,[(24,0)]⟩)
    (pushSound (k:=(2769492572158,true)) (emptySound) step3396) (by decide +kernel)

theorem step3398 : meaning (2236927113214,false) :=
  row_sound (r:=⟨2236927113214,false,[(9,0)]⟩)
    (pushSound (k:=(1361769982,true)) (emptySound) step1683) (by decide +kernel)

theorem step3399 : meaning (72622591113214,false) :=
  row_sound (r:=⟨72622591113214,false,[(10,0)]⟩)
    (pushSound (k:=(51599307774,true)) (emptySound) step1797) (by decide +kernel)

theorem step3400 : meaning (603774187518,false) :=
  row_sound (r:=⟨603774187518,false,[(12,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step3401 : meaning (73170467878910,false) :=
  row_sound (r:=⟨73170467878910,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3402 : meaning (73155435493374,false) :=
  row_sound (r:=⟨73155435493374,false,[(10,0)]⟩)
    (pushSound (k:=(34687874046,true)) (emptySound) step1934) (by decide +kernel)

theorem step3403 : meaning (2769511446526,false) :=
  row_sound (r:=⟨2769511446526,false,[(10,0)]⟩)
    (pushSound (k:=(17508004862,true)) (emptySound) step1940) (by decide +kernel)

theorem step3404 : meaning (72622859548670,false) :=
  row_sound (r:=⟨72622859548670,false,[(18,0)]⟩)
    (pushSound (k:=(72605679417342,true)) (emptySound) step1770) (by decide +kernel)

theorem step3405 : meaning (70973592107006,false) :=
  row_sound (r:=⟨70973592107006,false,[(20,0)]⟩)
    (pushSound (k:=(602699397118,true)) (emptySound) step2001) (by decide +kernel)

theorem step3406 : meaning (552217016062,false) :=
  row_sound (r:=⟨552217016062,false,[(20,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step3407 : meaning (552233793534,false) :=
  row_sound (r:=⟨552233793534,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step3408 : meaning (2236933142526,false) :=
  row_sound (r:=⟨2236933142526,false,[(15,0)]⟩)
    (pushSound (k:=(34688628734,true)) (emptySound) step1656) (by decide +kernel)

theorem step3409 : meaning (587634243582,false) :=
  row_sound (r:=⟨587634243582,false,[(10,0)]⟩)
    (pushSound (k:=(25883646,true)) (emptySound) step1700) (by decide +kernel)

theorem step3410 : meaning (586594056190,false) :=
  row_sound (r:=⟨586594056190,false,[(13,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) FiniteStrategy.ThirteenCert.step728) (by decide +kernel)

theorem step3411 : meaning (2784543569918,false) :=
  row_sound (r:=⟨2784543569918,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3412 : meaning (587667798014,false) :=
  row_sound (r:=⟨587667798014,false,[(39,0)]⟩)
    (pushSound (k:=(37911984126,true)) (emptySound) step1767) (by decide +kernel)

theorem step3413 : meaning (2786691053566,true) :=
  row_sound (r:=⟨2786691053566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20),(30,21),(31,22),(35,23),(39,24),(41,25)]⟩)
    (pushSound (k:=(587667798014,false)) (pushSound (k:=(2236935239678,false)) (pushSound (k:=(2752331315198,false)) (pushSound (k:=(2784543569918,false)) (pushSound (k:=(586594056190,false)) (pushSound (k:=(2236666804222,false)) (pushSound (k:=(587634243582,false)) (pushSound (k:=(2752314537982,false)) (pushSound (k:=(37903595518,false)) (pushSound (k:=(2236933142526,false)) (pushSound (k:=(2784542521342,false)) (pushSound (k:=(552233793534,false)) (pushSound (k:=(2202306934782,false)) (pushSound (k:=(584446539774,false)) (pushSound (k:=(36536236030,false)) (pushSound (k:=(2200411232254,false)) (pushSound (k:=(2184898558,false)) (pushSound (k:=(34419176446,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(552217016062,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step61) step92) step142) step3406) step347) step1565) step524) FiniteStrategy.ThirteenCert.step729) step1630) step912) step1632) step3407) step1824) step3408) step1684) step2826) step3409) step1754) step3410) step3411) step3048) step1769) step3412) (by decide +kernel)

theorem step3414 : meaning (2803871184894,false) :=
  row_sound (r:=⟨2803871184894,false,[(18,0)]⟩)
    (pushSound (k:=(2786691053566,true)) (emptySound) step3413) (by decide +kernel)

theorem step3415 : meaning (73172615362558,true) :=
  row_sound (r:=⟨73172615362558,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(28,21),(30,22),(31,23),(34,24),(35,25),(39,26),(41,27),(46,28)]⟩)
    (pushSound (k:=(2803871184894,false)) (pushSound (k:=(70973592107006,false)) (pushSound (k:=(72622859548670,false)) (pushSound (k:=(2769511446526,false)) (pushSound (k:=(73155435493374,false)) (pushSound (k:=(73170467878910,false)) (pushSound (k:=(603774187518,false)) (pushSound (k:=(72622591113214,false)) (pushSound (k:=(70973558552574,false)) (pushSound (k:=(2769494669310,false)) (pushSound (k:=(2236927113214,false)) (pushSound (k:=(73172613265406,false)) (pushSound (k:=(2801722652670,false)) (pushSound (k:=(569413924862,false)) (pushSound (k:=(73155435231230,false)) (pushSound (k:=(2236666935294,false)) (pushSound (k:=(601626671102,false)) (pushSound (k:=(53716367358,false)) (pushSound (k:=(2219738847230,false)) (pushSound (k:=(3258902526,false)) (pushSound (k:=(51867743230,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(552217278206,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1397) step92) step142) step3382) step347) step1798) step667) step2824) step3295) step3383) step3384) step3385) step3386) step2003) step3397) step3398) step2831) step3376) step3399) step3400) step3401) step3402) step3403) step3404) step3405) step3414) (by decide +kernel)

theorem step3416 : meaning (144188360691218430,false) :=
  row_sound (r:=⟨144188360691218430,false,[(57,0)]⟩)
    (pushSound (k:=(73172615362558,true)) (emptySound) step3415) (by decide +kernel)

theorem step3417 : meaning (144187879654881278,false) :=
  row_sound (r:=⟨144187879654881278,false,[(18,0)]⟩)
    (pushSound (k:=(72605679417342,true)) (emptySound) step1770) (by decide +kernel)

theorem step3418 : meaning (71042311583742,false) :=
  row_sound (r:=⟨71042311583742,false,[(20,0)]⟩)
    (pushSound (k:=(602699397118,true)) (emptySound) step2001) (by decide +kernel)

theorem step3419 : meaning (2872590661630,false) :=
  row_sound (r:=⟨2872590661630,false,[(18,0)]⟩)
    (pushSound (k:=(2786691053566,true)) (emptySound) step3413) (by decide +kernel)

theorem step3420 : meaning (73241334839294,false) :=
  row_sound (r:=⟨73241334839294,false,[(36,0)]⟩)
    (pushSound (k:=(73172615362558,true)) (emptySound) step3415) (by decide +kernel)

theorem step3421 : meaning (144188429410695166,true) :=
  row_sound (r:=⟨144188429410695166,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(28,21),(30,22),(31,23),(34,24),(35,25),(36,26),(39,27),(41,28),(46,29),(57,30)]⟩)
    (pushSound (k:=(73241334839294,false)) (pushSound (k:=(2872590661630,false)) (pushSound (k:=(71042311583742,false)) (pushSound (k:=(144187879654881278,false)) (pushSound (k:=(144188360691218430,false)) (pushSound (k:=(2838230923262,false)) (pushSound (k:=(144188412230825982,false)) (pushSound (k:=(73239187355646,false)) (pushSound (k:=(672493664254,false)) (pushSound (k:=(72691310589950,false)) (pushSound (k:=(70973558552574,false)) (pushSound (k:=(2838214146046,false)) (pushSound (k:=(2305646589950,false)) (pushSound (k:=(144188429408598014,false)) (pushSound (k:=(2801722652670,false)) (pushSound (k:=(638133401598,false)) (pushSound (k:=(144188343511087102,false)) (pushSound (k:=(2305386412030,false)) (pushSound (k:=(670346147838,false)) (pushSound (k:=(53716367358,false)) (pushSound (k:=(2288458323966,false)) (pushSound (k:=(3258902526,false)) (pushSound (k:=(51867743230,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(620936754942,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1397) step92) step142) step3294) step347) step1798) step667) step2842) step3295) step3296) step3297) step1771) step3298) step2003) step3373) step3374) step3375) step3376) step3377) step3378) step3379) step3380) step3381) step3416) step3417) step3418) step3419) step3420) (by decide +kernel)

theorem step3422 : meaning (144188429947566078,false) :=
  row_sound (r:=⟨144188429947566078,false,[(29,0)]⟩)
    (pushSound (k:=(144188429410695166,true)) (emptySound) step3421) (by decide +kernel)

theorem step3423 : meaning (670883018750,false) :=
  row_sound (r:=⟨670883018750,false,[(34,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step3424 : meaning (638670272510,false) :=
  row_sound (r:=⟨638670272510,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step3425 : meaning (52404614142,false) :=
  row_sound (r:=⟨52404614142,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step3426 : meaning (1101592062,false) :=
  row_sound (r:=⟨1101592062,false,[(30,0)]⟩)
    (pushSound (k:=(27850238,true)) (emptySound) step2864) (by decide +kernel)

theorem step3427 : meaning (34956178430,false) :=
  row_sound (r:=⟨34956178430,false,[(18,0)]⟩)
    (pushSound (k:=(59307006,true)) (emptySound) step1564) (by decide +kernel)

theorem step3428 : meaning (1110239230,false) :=
  row_sound (r:=⟨1110239230,false,[(13,0)]⟩)
    (pushSound (k:=(2934782,true)) (emptySound) step722) (by decide +kernel)

theorem step3429 : meaning (34924705790,false) :=
  row_sound (r:=⟨34924705790,false,[(35,0)]⟩)
    (pushSound (k:=(564967422,true)) (emptySound) step3074) (by decide +kernel)

theorem step3430 : meaning (598505470,false) :=
  row_sound (r:=⟨598505470,false,[(29,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step3431 : meaning (1135147006,false) :=
  row_sound (r:=⟨1135147006,false,[(10,0)]⟩)
    (pushSound (k:=(59307006,true)) (emptySound) step1564) (by decide +kernel)

theorem step3432 : meaning (598013950,false) :=
  row_sound (r:=⟨598013950,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step3433 : meaning (36029921278,false) :=
  row_sound (r:=⟨36029921278,false,[(8,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step3434 : meaning (36023629822,false) :=
  row_sound (r:=⟨36023629822,false,[(10,0)]⟩)
    (pushSound (k:=(34947789822,true)) (emptySound) step2020) (by decide +kernel)

theorem step3435 : meaning (42791934,true) :=
  row_sound (r:=⟨42791934,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(18,12),(19,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(9237502,false)) (pushSound (k:=(34403326,false)) (pushSound (k:=(42267646,false)) (pushSound (k:=(42529790,false)) (pushSound (k:=(9204734,false)) (pushSound (k:=(9221118,false)) (pushSound (k:=(34395134,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(8450558,false)) (pushSound (k:=(8450814,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(34137022,false)) (pushSound (k:=(9204702,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step381) step1195) step47) step115) step165) RootLocalSteps.step241) step528) step674) step3066) step1207) step1561) step1781) step2015) step3332) (by decide +kernel)

theorem step3436 : meaning (579662846,false) :=
  row_sound (r:=⟨579662846,false,[(29,0)]⟩)
    (pushSound (k:=(42791934,true)) (emptySound) step3435) (by decide +kernel)

theorem step3437 : meaning (36497406,false) :=
  row_sound (r:=⟨36497406,false,[(13,0)]⟩)
    (pushSound (k:=(2934782,true)) (emptySound) step722) (by decide +kernel)

theorem step3438 : meaning (44627966,false) :=
  row_sound (r:=⟨44627966,false,[(13,0)]⟩)
    (pushSound (k:=(44619774,true)) (emptySound) FiniteStrategy.ThirteenCert.step666) (by decide +kernel)

theorem step3439 : meaning (581236734,false) :=
  row_sound (r:=⟨581236734,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step3440 : meaning (579663870,false) :=
  row_sound (r:=⟨579663870,false,[(8,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step3441 : meaning (2684414,true) :=
  row_sound (r:=⟨2684414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(587262,false)) (pushSound (k:=(2160126,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(2668030,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(570750,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step158) step38) RootLocalSteps.step403) step208) RootLocalSteps.step223) step514) FiniteStrategy.ThirteenCert.step694) RootLocalSteps.step518) step884) step332) step1666) (by decide +kernel)

theorem step3442 : meaning (573372414,false) :=
  row_sound (r:=⟨573372414,false,[(9,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step3443 : meaning (548206590,false) :=
  row_sound (r:=⟨548206590,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3444 : meaning (44890110,false) :=
  row_sound (r:=⟨44890110,false,[(10,0)]⟩)
    (pushSound (k:=(42791934,true)) (emptySound) step3435) (by decide +kernel)

theorem step3445 : meaning (581761022,true) :=
  row_sound (r:=⟨581761022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(21,15),(23,16),(25,17),(29,18)]⟩)
    (pushSound (k:=(44890110,false)) (pushSound (k:=(548206590,false)) (pushSound (k:=(573372414,false)) (pushSound (k:=(579663870,false)) (pushSound (k:=(581236734,false)) (pushSound (k:=(44627966,false)) (pushSound (k:=(581728254,false)) (pushSound (k:=(548190206,false)) (pushSound (k:=(44881918,false)) (pushSound (k:=(36497406,false)) (pushSound (k:=(579662846,false)) (pushSound (k:=(11073022,false)) (pushSound (k:=(547682046,false)) (pushSound (k:=(571262,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(9204702,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1195) step88) step140) step252) step2564) step3436) step3437) step723) step3072) step1200) step3438) step3439) step3440) step3442) step3443) step3444) (by decide +kernel)

theorem step3446 : meaning (1655502846,false) :=
  row_sound (r:=⟨1655502846,false,[(30,0)]⟩)
    (pushSound (k:=(581761022,true)) (emptySound) step3445) (by decide +kernel)

theorem step3447 : meaning (35998463998,false) :=
  row_sound (r:=⟨35998463998,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3448 : meaning (36032018430,true) :=
  row_sound (r:=⟨36032018430,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(21,15),(23,16),(24,17),(25,18),(29,19),(30,20),(35,21)]⟩)
    (pushSound (k:=(1672280062,false)) (pushSound (k:=(34958276606,false)) (pushSound (k:=(35495147518,false)) (pushSound (k:=(35998463998,false)) (pushSound (k:=(1655502846,false)) (pushSound (k:=(36023629822,false)) (pushSound (k:=(36029921278,false)) (pushSound (k:=(598013950,false)) (pushSound (k:=(1135147006,false)) (pushSound (k:=(598505470,false)) (pushSound (k:=(34924705790,false)) (pushSound (k:=(44881918,false)) (pushSound (k:=(1110239230,false)) (pushSound (k:=(34956178430,false)) (pushSound (k:=(1101592062,false)) (pushSound (k:=(547682046,false)) (pushSound (k:=(571262,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(562852830,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step1043) step88) step140) step252) step3426) step3427) step3428) step723) step3429) step3430) step3431) step3432) step3433) step3434) step3446) step3447) step1993) step2865) step3129) (by decide +kernel)

theorem step3449 : meaning (2235055273982,false) :=
  row_sound (r:=⟨2235055273982,false,[(41,0)]⟩)
    (pushSound (k:=(36032018430,true)) (emptySound) step3448) (by decide +kernel)

theorem step3450 : meaning (18046449662,false) :=
  row_sound (r:=⟨18046449662,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step3451 : meaning (53478356990,false) :=
  row_sound (r:=⟨53478356990,false,[(12,0)]⟩)
    (pushSound (k:=(1645144062,true)) (emptySound) step3081) (by decide +kernel)

theorem step3452 : meaning (2235315451902,false) :=
  row_sound (r:=⟨2235315451902,false,[(8,0)]⟩)
    (pushSound (k:=(572978942,true)) (emptySound) step2969) (by decide +kernel)

theorem step3453 : meaning (2218127194110,false) :=
  row_sound (r:=⟨2218127194110,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3454 : meaning (53446899710,false) :=
  row_sound (r:=⟨53446899710,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3455 : meaning (52406712318,false) :=
  row_sound (r:=⟨52406712318,false,[(28,0)]⟩)
    (pushSound (k:=(52138276862,true)) (emptySound) step2892) (by decide +kernel)

theorem step3456 : meaning (35224744958,false) :=
  row_sound (r:=⟨35224744958,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step3457 : meaning (562477054,false) :=
  row_sound (r:=⟨562477054,false,[(23,0)]⟩)
    (pushSound (k:=(554088446,true)) (emptySound) step2916) (by decide +kernel)

theorem step3458 : meaning (595916798,false) :=
  row_sound (r:=⟨595916798,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step3459 : meaning (856094718,false) :=
  row_sound (r:=⟨856094718,false,[(9,0)]⟩)
    (pushSound (k:=(16971262,true)) (emptySound) step2039) (by decide +kernel)

theorem step3460 : meaning (8582654,true) :=
  row_sound (r:=⟨8582654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(23,13)]⟩)
    (pushSound (k:=(194046,false)) (pushSound (k:=(8451582,false)) (pushSound (k:=(8549886,false)) (pushSound (k:=(177662,false)) (pushSound (k:=(8574462,false)) (pushSound (k:=(189950,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(177534,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step268) RootLocalSteps.step344) step237) RootLocalSteps.step271) step286) step2286) step1875) step993) step320) step1672) (by decide +kernel)

theorem step3461 : meaning (847706110,false) :=
  row_sound (r:=⟨847706110,false,[(9,0)]⟩)
    (pushSound (k:=(8582654,true)) (emptySound) step3460) (by decide +kernel)

theorem step3462 : meaning (830928894,false) :=
  row_sound (r:=⟨830928894,false,[(15,0)]⟩)
    (pushSound (k:=(830896126,true)) (emptySound) step1008) (by decide +kernel)

theorem step3463 : meaning (596047870,false) :=
  row_sound (r:=⟨596047870,false,[(13,0)]⟩)
    (pushSound (k:=(42391550,true)) (emptySound) step2302) (by decide +kernel)

theorem step3464 : meaning (864483326,true) :=
  row_sound (r:=⟨864483326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(23,15),(24,16),(25,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(327612414,false)) (pushSound (k:=(596047870,false)) (pushSound (k:=(830928894,false)) (pushSound (k:=(847706110,false)) (pushSound (k:=(856094718,false)) (pushSound (k:=(327350270,false)) (pushSound (k:=(595916798,false)) (pushSound (k:=(864450558,false)) (pushSound (k:=(562477054,false)) (pushSound (k:=(310827006,false)) (pushSound (k:=(570877950,false)) (pushSound (k:=(327611390,false)) (pushSound (k:=(25359870,false)) (pushSound (k:=(42399486,false)) (pushSound (k:=(16955262,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(277246942,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step913) step469) step1868) step1826) step323) step1929) step3079) step2303) step3457) step990) step3458) step3156) step3459) step3461) step3462) step3463) step3105) (by decide +kernel)

theorem step3465 : meaning (35224745982,false) :=
  row_sound (r:=⟨35224745982,false,[(19,0)]⟩)
    (pushSound (k:=(864483326,true)) (emptySound) step3464) (by decide +kernel)

theorem step3466 : meaning (35218454526,false) :=
  row_sound (r:=⟨35218454526,false,[(8,0)]⟩)
    (pushSound (k:=(572978942,true)) (emptySound) step2969) (by decide +kernel)

theorem step3467 : meaning (850327550,false) :=
  row_sound (r:=⟨850327550,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3468 : meaning (35193288702,false) :=
  row_sound (r:=⟨35193288702,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3469 : meaning (35226843134,true) :=
  row_sound (r:=⟨35226843134,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(35,22)]⟩)
    (pushSound (k:=(867104766,false)) (pushSound (k:=(34689972222,false)) (pushSound (k:=(34958407678,false)) (pushSound (k:=(35193288702,false)) (pushSound (k:=(850327550,false)) (pushSound (k:=(35218454526,false)) (pushSound (k:=(35224745982,false)) (pushSound (k:=(866580478,false)) (pushSound (k:=(34689710078,false)) (pushSound (k:=(34958276606,false)) (pushSound (k:=(867071998,false)) (pushSound (k:=(34924836862,false)) (pushSound (k:=(313448446,false)) (pushSound (k:=(573499390,false)) (pushSound (k:=(35224744958,false)) (pushSound (k:=(296416766,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(831419358,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step790) step88) step1590) step2858) step1948) step3456) step2859) step3117) step2861) step1353) step2865) step1952) step3077) step3465) step3466) step3467) step3468) step2880) step1985) step3136) (by decide +kernel)

theorem step3470 : meaning (2235323840510,false) :=
  row_sound (r:=⟨2235323840510,false,[(30,0)]⟩)
    (pushSound (k:=(35226843134,true)) (emptySound) step3469) (by decide +kernel)

theorem step3471 : meaning (18030196734,false) :=
  row_sound (r:=⟨18030196734,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step3472 : meaning (18013419518,false) :=
  row_sound (r:=⟨18013419518,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3473 : meaning (18046973950,true) :=
  row_sound (r:=⟨18046973950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(34,22)]⟩)
    (pushSound (k:=(867104766,false)) (pushSound (k:=(17510103038,false)) (pushSound (k:=(17778538494,false)) (pushSound (k:=(18013419518,false)) (pushSound (k:=(18030196734,false)) (pushSound (k:=(858716158,false)) (pushSound (k:=(18044876798,false)) (pushSound (k:=(18046449662,false)) (pushSound (k:=(329971710,false)) (pushSound (k:=(598538238,false)) (pushSound (k:=(18046941182,false)) (pushSound (k:=(565098494,false)) (pushSound (k:=(17493317630,false)) (pushSound (k:=(573499390,false)) (pushSound (k:=(18044875774,false)) (pushSound (k:=(296416766,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(18011288542,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step3216) step88) step1590) step2858) step1948) step3217) step2859) step1949) step3053) step3269) step3089) step3118) step3450) step3221) step3252) step3471) step3472) step2891) step1986) step3136) (by decide +kernel)

theorem step3474 : meaning (2218143971326,false) :=
  row_sound (r:=⟨2218143971326,false,[(30,0)]⟩)
    (pushSound (k:=(18046973950,true)) (emptySound) step3473) (by decide +kernel)

theorem step3475 : meaning (53480454142,false) :=
  row_sound (r:=⟨53480454142,false,[(17,0)]⟩)
    (pushSound (k:=(36032018430,true)) (emptySound) step3448) (by decide +kernel)

theorem step3476 : meaning (2252503709694,true) :=
  row_sound (r:=⟨2252503709694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(30,22),(34,23),(35,24),(41,25)]⟩)
    (pushSound (k:=(53480454142,false)) (pushSound (k:=(2218143971326,false)) (pushSound (k:=(2235323840510,false)) (pushSound (k:=(52406712318,false)) (pushSound (k:=(2251966838782,false)) (pushSound (k:=(2252235274238,false)) (pushSound (k:=(53446899710,false)) (pushSound (k:=(2218127194110,false)) (pushSound (k:=(2235315451902,false)) (pushSound (k:=(53478356990,false)) (pushSound (k:=(18046449662,false)) (pushSound (k:=(2234786707454,false)) (pushSound (k:=(2235055273982,false)) (pushSound (k:=(18046941182,false)) (pushSound (k:=(34924836862,false)) (pushSound (k:=(2217590315006,false)) (pushSound (k:=(2200670496766,false)) (pushSound (k:=(52404614142,false)) (pushSound (k:=(1370158590,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(18011288542,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step3216) step88) step1590) step2858) step1548) step3425) step3051) step1813) step2861) step3269) step3449) step1634) step3450) step3451) step3452) step3453) step3454) step2893) step1991) step3455) step3470) step3474) step3475) (by decide +kernel)

theorem step3477 : meaning (2802259523582,false) :=
  row_sound (r:=⟨2802259523582,false,[(39,0)]⟩)
    (pushSound (k:=(2252503709694,true)) (emptySound) step3476) (by decide +kernel)

theorem step3478 : meaning (73241869613054,false) :=
  row_sound (r:=⟨73241869613054,false,[(23,0)]⟩)
    (pushSound (k:=(2306181363710,true)) (emptySound) step2263) (by decide +kernel)

theorem step3479 : meaning (72691847460862,false) :=
  row_sound (r:=⟨72691847460862,false,[(46,0)]⟩)
    (pushSound (k:=(2323103283198,true)) (emptySound) step3038) (by decide +kernel)

theorem step3480 : meaning (673030535166,false) :=
  row_sound (r:=⟨673030535166,false,[(24,0)]⟩)
    (pushSound (k:=(638654019582,true)) (emptySound) step2792) (by decide +kernel)

theorem step3481 : meaning (73239724226558,false) :=
  row_sound (r:=⟨73239724226558,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3482 : meaning (73224691841022,false) :=
  row_sound (r:=⟨73224691841022,false,[(15,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step3483 : meaning (2838767794174,false) :=
  row_sound (r:=⟨2838767794174,false,[(15,0)]⟩)
    (pushSound (k:=(636523280382,true)) (emptySound) step2818) (by decide +kernel)

theorem step3484 : meaning (73173152233470,false) :=
  row_sound (r:=⟨73173152233470,false,[(29,0)]⟩)
    (pushSound (k:=(73172615362558,true)) (emptySound) step3415) (by decide +kernel)

theorem step3485 : meaning (72692115896318,false) :=
  row_sound (r:=⟨72692115896318,false,[(18,0)]⟩)
    (pushSound (k:=(72605679417342,true)) (emptySound) step1770) (by decide +kernel)

theorem step3486 : meaning (71042848454654,false) :=
  row_sound (r:=⟨71042848454654,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step3487 : meaning (2873127532542,false) :=
  row_sound (r:=⟨2873127532542,false,[(18,0)]⟩)
    (pushSound (k:=(2786691053566,true)) (emptySound) step3413) (by decide +kernel)

theorem step3488 : meaning (73241871710206,true) :=
  row_sound (r:=⟨73241871710206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(28,21),(29,22),(30,23),(31,24),(34,25),(35,26),(36,27),(39,28),(41,29),(46,30)]⟩)
    (pushSound (k:=(2873127532542,false)) (pushSound (k:=(71042848454654,false)) (pushSound (k:=(72692115896318,false)) (pushSound (k:=(73173152233470,false)) (pushSound (k:=(2838767794174,false)) (pushSound (k:=(73224691841022,false)) (pushSound (k:=(73239724226558,false)) (pushSound (k:=(673030535166,false)) (pushSound (k:=(73241334839294,false)) (pushSound (k:=(72691847460862,false)) (pushSound (k:=(70974095423486,false)) (pushSound (k:=(2838751016958,false)) (pushSound (k:=(2306183460862,false)) (pushSound (k:=(73241869613054,false)) (pushSound (k:=(2802259523582,false)) (pushSound (k:=(638670272510,false)) (pushSound (k:=(73155435231230,false)) (pushSound (k:=(72674667460606,false)) (pushSound (k:=(670883018750,false)) (pushSound (k:=(54253238270,false)) (pushSound (k:=(2288458323966,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(602160428030,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(621473625854,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(567767102430,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step10) step92) step142) step2781) step347) step2841) step671) step2842) step2843) step3423) step2844) step3385) step3424) step3477) step3478) step2848) step2849) step2850) step3479) step3420) step3480) step3481) step3482) step3483) step3484) step3485) step3486) step3487) (by decide +kernel)

theorem step3489 : meaning (1199141778552830,false) :=
  row_sound (r:=⟨1199141778552830,false,[(50,0)]⟩)
    (pushSound (k:=(73241871710206,true)) (emptySound) step3488) (by decide +kernel)

theorem step3490 : meaning (145314329854408702,true) :=
  row_sound (r:=⟨145314329854408702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(28,21),(29,22),(30,23),(31,24),(34,25),(35,26),(36,27),(39,28),(41,29),(46,30),(50,31),(57,32)]⟩)
    (pushSound (k:=(1199141778552830,false)) (pushSound (k:=(144188429947566078,false)) (pushSound (k:=(1128773034375166,false)) (pushSound (k:=(1196942755297278,false)) (pushSound (k:=(144187880191752190,false)) (pushSound (k:=(145314261134931966,false)) (pushSound (k:=(1128738674636798,false)) (pushSound (k:=(144188412767696894,false)) (pushSound (k:=(1199139631069182,false)) (pushSound (k:=(1126572937377790,false)) (pushSound (k:=(145314329317537790,false)) (pushSound (k:=(144187879923316734,false)) (pushSound (k:=(70974095423486,false)) (pushSound (k:=(2838751016958,false)) (pushSound (k:=(2306183460862,false)) (pushSound (k:=(145314329852311550,false)) (pushSound (k:=(1128702166366206,false)) (pushSound (k:=(1126538577115134,false)) (pushSound (k:=(144188343511087102,false)) (pushSound (k:=(72674667460606,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(54253238270,false)) (pushSound (k:=(2288458323966,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(602160428030,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(621473625854,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(567767102430,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step10) step92) step142) step2781) step347) step2841) step671) step2842) step2843) step1515) step2844) step1771) step2845) step2846) step2847) step2848) step2849) step2850) step3039) step3040) step3041) step3042) step3043) step3044) step3283) step3284) step3285) step3286) step3422) step3489) (by decide +kernel)

theorem step3491 : meaning (145455067342764030,false) :=
  row_sound (r:=⟨145455067342764030,false,[(47,0)]⟩)
    (pushSound (k:=(145314329854408702,true)) (emptySound) step3490) (by decide +kernel)

theorem step3492 : meaning (2307147704108513278,false) :=
  row_sound (r:=⟨2307147704108513278,false,[(18,0)]⟩)
    (pushSound (k:=(2786691053566,true)) (emptySound) step3413) (by decide +kernel)

theorem step3493 : meaning (2451192523440191486,false) :=
  row_sound (r:=⟨2451192523440191486,false,[(45,0)]⟩)
    (pushSound (k:=(145314329854408702,true)) (emptySound) step3490) (by decide +kernel)

theorem step3494 : meaning (35787606259710,false) :=
  row_sound (r:=⟨35787606259710,false,[(12,0)]⟩)
    (pushSound (k:=(1645144062,true)) (emptySound) step3081) (by decide +kernel)

theorem step3495 : meaning (603202713598,false) :=
  row_sound (r:=⟨603202713598,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3496 : meaning (34956309502,false) :=
  row_sound (r:=⟨34956309502,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step3497 : meaning (1118754814,false) :=
  row_sound (r:=⟨1118754814,false,[(14,0)]⟩)
    (pushSound (k:=(11442174,true)) (emptySound) step1812) (by decide +kernel)

theorem step3498 : meaning (2234518271998,false) :=
  row_sound (r:=⟨2234518271998,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step3499 : meaning (36030052350,false) :=
  row_sound (r:=⟨36030052350,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3500 : meaning (2235047016446,false) :=
  row_sound (r:=⟨2235047016446,false,[(8,0)]⟩)
    (pushSound (k:=(572978942,true)) (emptySound) step2969) (by decide +kernel)

theorem step3501 : meaning (35998595070,false) :=
  row_sound (r:=⟨35998595070,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3502 : meaning (2234518534142,false) :=
  row_sound (r:=⟨2234518534142,false,[(30,0)]⟩)
    (pushSound (k:=(34421536766,true)) (emptySound) step2879) (by decide +kernel)

theorem step3503 : meaning (36032149502,false) :=
  row_sound (r:=⟨36032149502,false,[(17,0)]⟩)
    (pushSound (k:=(36032018430,true)) (emptySound) step3448) (by decide +kernel)

theorem step3504 : meaning (2235055405054,true) :=
  row_sound (r:=⟨2235055405054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(29,20),(30,21),(35,22),(41,23)]⟩)
    (pushSound (k:=(36032149502,false)) (pushSound (k:=(2200695666686,false)) (pushSound (k:=(34958407678,false)) (pushSound (k:=(2234518534142,false)) (pushSound (k:=(35998595070,false)) (pushSound (k:=(2200678889470,false)) (pushSound (k:=(2235047016446,false)) (pushSound (k:=(36030052350,false)) (pushSound (k:=(598145022,false)) (pushSound (k:=(2234518271998,false)) (pushSound (k:=(2235055273982,false)) (pushSound (k:=(598636542,false)) (pushSound (k:=(34924836862,false)) (pushSound (k:=(1118754814,false)) (pushSound (k:=(2200670496766,false)) (pushSound (k:=(34956309502,false)) (pushSound (k:=(1101723134,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(562983902,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step3086) step88) step1590) step2858) step2852) step3496) step3051) step3497) step2861) step3088) step3449) step3498) step3090) step3499) step3500) step2637) step3501) step3502) step2880) step3096) step3503) (by decide +kernel)

theorem step3505 : meaning (37436607363070,false) :=
  row_sound (r:=⟨37436607363070,false,[(34,0)]⟩)
    (pushSound (k:=(2235055405054,true)) (emptySound) step3504) (by decide +kernel)

theorem step3506 : meaning (550085785598,false) :=
  row_sound (r:=⟨550085785598,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step3507 : meaning (35752172779518,false) :=
  row_sound (r:=⟨35752172779518,false,[(18,0)]⟩)
    (pushSound (k:=(327874558,true)) (emptySound) step3161) (by decide +kernel)

theorem step3508 : meaning (567769233406,false) :=
  row_sound (r:=⟨567769233406,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step3509 : meaning (35202150627326,false) :=
  row_sound (r:=⟨35202150627326,false,[(29,0)]⟩)
    (pushSound (k:=(17241667582,true)) (emptySound) step2890) (by decide +kernel)

theorem step3510 : meaning (567265916926,false) :=
  row_sound (r:=⟨567265916926,false,[(10,0)]⟩)
    (pushSound (k:=(17508004862,true)) (emptySound) step1940) (by decide +kernel)

theorem step3511 : meaning (35202419062782,false) :=
  row_sound (r:=⟨35202419062782,false,[(45,0)]⟩)
    (pushSound (k:=(18046973950,true)) (emptySound) step3473) (by decide +kernel)

theorem step3512 : meaning (567802787838,false) :=
  row_sound (r:=⟨567802787838,false,[(39,0)]⟩)
    (pushSound (k:=(18046973950,true)) (emptySound) step3473) (by decide +kernel)

theorem step3513 : meaning (35752174876670,true) :=
  row_sound (r:=⟨35752174876670,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(34,22),(39,23),(45,24)]⟩)
    (pushSound (k:=(567802787838,false)) (pushSound (k:=(35202419062782,false)) (pushSound (k:=(550622918654,false)) (pushSound (k:=(567265916926,false)) (pushSound (k:=(35202150627326,false)) (pushSound (k:=(567769233406,false)) (pushSound (k:=(35752158099454,false)) (pushSound (k:=(858716158,false)) (pushSound (k:=(35752172779518,false)) (pushSound (k:=(18046449662,false)) (pushSound (k:=(550085785598,false)) (pushSound (k:=(598538238,false)) (pushSound (k:=(567802755070,false)) (pushSound (k:=(565098494,false)) (pushSound (k:=(17493317630,false)) (pushSound (k:=(573499390,false)) (pushSound (k:=(567800689662,false)) (pushSound (k:=(296416766,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(567767102430,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step10) step88) step1590) step2858) step1948) step3045) step2859) step1949) step3053) step2803) step3089) step3506) step3450) step3507) step3252) step2744) step3508) step3509) step3510) step3127) step3511) step3512) (by decide +kernel)

theorem step3514 : meaning (35786534615038,false) :=
  row_sound (r:=⟨35786534615038,false,[(35,0)]⟩)
    (pushSound (k:=(35752174876670,true)) (emptySound) step3513) (by decide +kernel)

theorem step3515 : meaning (2785079654398,false) :=
  row_sound (r:=⟨2785079654398,false,[(28,0)]⟩)
    (pushSound (k:=(2235055405054,true)) (emptySound) step3504) (by decide +kernel)

theorem step3516 : meaning (37952271874046,false) :=
  row_sound (r:=⟨37952271874046,false,[(30,0)]⟩)
    (pushSound (k:=(35752174876670,true)) (emptySound) step3513) (by decide +kernel)

theorem step3517 : meaning (37436875798526,false) :=
  row_sound (r:=⟨37436875798526,false,[(45,0)]⟩)
    (pushSound (k:=(2252503709694,true)) (emptySound) step3476) (by decide +kernel)

theorem step3518 : meaning (35787608356862,false) :=
  row_sound (r:=⟨35787608356862,false,[(17,0)]⟩)
    (pushSound (k:=(36032018430,true)) (emptySound) step3448) (by decide +kernel)

theorem step3519 : meaning (37986631612414,true) :=
  row_sound (r:=⟨37986631612414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(29,21),(30,22),(34,23),(35,24),(39,25),(41,26),(45,27)]⟩)
    (pushSound (k:=(2802259523582,false)) (pushSound (k:=(35787608356862,false)) (pushSound (k:=(37436875798526,false)) (pushSound (k:=(37952271874046,false)) (pushSound (k:=(2785079654398,false)) (pushSound (k:=(35786534615038,false)) (pushSound (k:=(2801722652670,false)) (pushSound (k:=(37436607363070,false)) (pushSound (k:=(603202713598,false)) (pushSound (k:=(37952255096830,false)) (pushSound (k:=(2235315451902,false)) (pushSound (k:=(35787606259710,false)) (pushSound (k:=(18046449662,false)) (pushSound (k:=(2784542521342,false)) (pushSound (k:=(2235055273982,false)) (pushSound (k:=(567802755070,false)) (pushSound (k:=(34924836862,false)) (pushSound (k:=(2217590315006,false)) (pushSound (k:=(2200670496766,false)) (pushSound (k:=(35786532516862,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(581367550,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(567767102430,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step10) step88) step1590) step2858) step347) step421) step3051) step1813) step2861) step2803) step3449) step1824) step3450) step3494) step3452) step2828) step3495) step3505) step2003) step3514) step3515) step3516) step3517) step3518) step3477) (by decide +kernel)

theorem step3520 : meaning (144364351808010238,false) :=
  row_sound (r:=⟨144364351808010238,false,[(20,0)]⟩)
    (pushSound (k:=(37986631612414,true)) (emptySound) step3519) (by decide +kernel)

theorem step3521 : meaning (1163886538455038,false) :=
  row_sound (r:=⟨1163886538455038,false,[(29,0)]⟩)
    (pushSound (k:=(1128701629495294,true)) (emptySound) step2004) (by decide +kernel)

theorem step3522 : meaning (1234326148544510,false) :=
  row_sound (r:=⟨1234326148544510,false,[(23,0)]⟩)
    (pushSound (k:=(2306181363710,true)) (emptySound) step2263) (by decide +kernel)

theorem step3523 : meaning (248613707905022,false) :=
  row_sound (r:=⟨248613707905022,false,[(24,0)]⟩)
    (pushSound (k:=(178210587211774,true)) (emptySound) step2735) (by decide +kernel)

theorem step3524 : meaning (1339878730037246,false) :=
  row_sound (r:=⟨1339878730037246,false,[(20,0)]⟩)
    (pushSound (k:=(1128701629495294,true)) (emptySound) step2004) (by decide +kernel)

theorem step3525 : meaning (1302494797821950,false) :=
  row_sound (r:=⟨1302494797821950,false,[(24,0)]⟩)
    (pushSound (k:=(176560514463742,true)) (emptySound) step2795) (by decide +kernel)

theorem step3526 : meaning (1234324003158014,false) :=
  row_sound (r:=⟨1234324003158014,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3527 : meaning (213962180196350,false) :=
  row_sound (r:=⟨213962180196350,false,[(15,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step3528 : meaning (1234257431164926,false) :=
  row_sound (r:=⟨1234257431164926,false,[(24,0)]⟩)
    (pushSound (k:=(37954403629054,true)) (emptySound) step2837) (by decide +kernel)

theorem step3529 : meaning (248613976340478,false) :=
  row_sound (r:=⟨248613976340478,false,[(18,0)]⟩)
    (pushSound (k:=(72605679417342,true)) (emptySound) step1770) (by decide +kernel)

theorem step3530 : meaning (1372864615741438,false) :=
  row_sound (r:=⟨1372864615741438,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step3531 : meaning (72691845363710,false) :=
  row_sound (r:=⟨72691845363710,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3532 : meaning (143043403380734,false) :=
  row_sound (r:=⟨143043403380734,false,[(25,0)]⟩)
    (pushSound (k:=(38138738686,true)) (emptySound) step2954) (by decide +kernel)

theorem step3533 : meaning (70424071174142,false) :=
  row_sound (r:=⟨70424071174142,false,[(23,0)]⟩)
    (pushSound (k:=(38138738686,true)) (emptySound) step2954) (by decide +kernel)

theorem step3534 : meaning (213428798945278,false) :=
  row_sound (r:=⟨213428798945278,false,[(10,0)]⟩)
    (pushSound (k:=(51599307774,true)) (emptySound) step1797) (by decide +kernel)

theorem step3535 : meaning (140860494641150,false) :=
  row_sound (r:=⟨140860494641150,false,[(18,0)]⟩)
    (pushSound (k:=(36569806846,true)) (emptySound) step1753) (by decide +kernel)

theorem step3536 : meaning (72689699977214,false) :=
  row_sound (r:=⟨72689699977214,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3537 : meaning (213412155947006,false) :=
  row_sound (r:=⟨213412155947006,false,[(20,0)]⟩)
    (pushSound (k:=(2235055405054,true)) (emptySound) step3504) (by decide +kernel)

theorem step3538 : meaning (2713630718,false) :=
  row_sound (r:=⟨2713630718,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step3539 : meaning (143009051899902,false) :=
  row_sound (r:=⟨143009051899902,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step3540 : meaning (2202307065854,false) :=
  row_sound (r:=⟨2202307065854,false,[(14,0)]⟩)
    (pushSound (k:=(2176497662,true)) (emptySound) step1751) (by decide +kernel)

theorem step3541 : meaning (71466153982,false) :=
  row_sound (r:=⟨71466153982,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step3542 : meaning (2271561578494,false) :=
  row_sound (r:=⟨2271561578494,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3543 : meaning (143009043642366,false) :=
  row_sound (r:=⟨143009043642366,false,[(47,0)]⟩)
    (pushSound (k:=(2271555287038,true)) (emptySound) step3034) (by decide +kernel)

theorem step3544 : meaning (1084937726,false) :=
  row_sound (r:=⟨1084937726,false,[(12,0)]⟩)
    (pushSound (k:=(706046,true)) (emptySound) FiniteStrategy.ThirteenCert.step569) (by decide +kernel)

theorem step3545 : meaning (2159974398,false) :=
  row_sound (r:=⟨2159974398,false,[(20,0)]⟩)
    (pushSound (k:=(11442174,true)) (emptySound) step1812) (by decide +kernel)

theorem step3546 : meaning (1085200382,false) :=
  row_sound (r:=⟨1085200382,false,[(14,0)]⟩)
    (pushSound (k:=(11442174,true)) (emptySound) step1812) (by decide +kernel)

theorem step3547 : meaning (2159990782,false) :=
  row_sound (r:=⟨2159990782,false,[(31,0)]⟩)
    (pushSound (k:=(12507134,true)) (emptySound) step2548) (by decide +kernel)

theorem step3548 : meaning (1086248958,false) :=
  row_sound (r:=⟨1086248958,false,[(30,0)]⟩)
    (pushSound (k:=(12507134,true)) (emptySound) step2548) (by decide +kernel)

theorem step3549 : meaning (3233732606,true) :=
  row_sound (r:=⟨3233732606,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(30,18),(31,19)]⟩)
    (pushSound (k:=(1086248958,false)) (pushSound (k:=(2159990782,false)) (pushSound (k:=(3225343998,false)) (pushSound (k:=(3231635454,false)) (pushSound (k:=(1085200382,false)) (pushSound (k:=(2159466494,false)) (pushSound (k:=(1085986814,false)) (pushSound (k:=(2159859710,false)) (pushSound (k:=(12474366,false)) (pushSound (k:=(2159974398,false)) (pushSound (k:=(3225339902,false)) (pushSound (k:=(971774,false)) (pushSound (k:=(1084937726,false)) (pushSound (k:=(2157369086,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step554) FiniteStrategy.ThirteenCert.step555) step2506) step3544) step1920) step439) step3545) step2543) step778) FiniteStrategy.ThirteenCert.step3279) step2532) step3546) step2657) step2897) step3547) step3548) (by decide +kernel)

theorem step3550 : meaning (3787388926,false) :=
  row_sound (r:=⟨3787388926,false,[(13,0)]⟩)
    (pushSound (k:=(3233732606,true)) (emptySound) step3549) (by decide +kernel)

theorem step3551 : meaning (143008515160062,false) :=
  row_sound (r:=⟨143008515160062,false,[(10,0)]⟩)
    (pushSound (k:=(59700222,true)) (emptySound) step1794) (by decide +kernel)

theorem step3552 : meaning (140808955033598,false) :=
  row_sound (r:=⟨140808955033598,false,[(20,0)]⟩)
    (pushSound (k:=(598669310,true)) (emptySound) step3095) (by decide +kernel)

theorem step3553 : meaning (2269416191998,false) :=
  row_sound (r:=⟨2269416191998,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3554 : meaning (2202844198910,false) :=
  row_sound (r:=⟨2202844198910,false,[(15,0)]⟩)
    (pushSound (k:=(599685118,true)) (emptySound) step3276) (by decide +kernel)

theorem step3555 : meaning (140810028775422,false) :=
  row_sound (r:=⟨140810028775422,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step3556 : meaning (2271563675646,false) :=
  row_sound (r:=⟨2271563675646,false,[(23,0)]⟩)
    (pushSound (k:=(2271555287038,true)) (emptySound) step3034) (by decide +kernel)

theorem step3557 : meaning (143009052030974,true) :=
  row_sound (r:=⟨143009052030974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(29,21),(30,22),(31,23),(36,24),(41,25),(47,26)]⟩)
    (pushSound (k:=(2271563675646,false)) (pushSound (k:=(140810028775422,false)) (pushSound (k:=(2202844198910,false)) (pushSound (k:=(2269416191998,false)) (pushSound (k:=(140808955033598,false)) (pushSound (k:=(143008515160062,false)) (pushSound (k:=(3787388926,false)) (pushSound (k:=(143009035253758,false)) (pushSound (k:=(143009043642366,false)) (pushSound (k:=(2271561578494,false)) (pushSound (k:=(2200695666686,false)) (pushSound (k:=(71466153982,false)) (pushSound (k:=(2202307065854,false)) (pushSound (k:=(143009051899902,false)) (pushSound (k:=(69319161854,false)) (pushSound (k:=(2713630718,false)) (pushSound (k:=(71986763774,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(596571134,false)) (pushSound (k:=(1101723134,false)) (pushSound (k:=(2729899774,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(562983902,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step3086) step92) step142) step2562) step2852) step3087) step671) step2632) step3538) step1396) step3539) step3540) step3541) step3096) step3542) step3543) step2716) step3550) step3551) step3552) step3553) step3554) step3555) step3556) (by decide +kernel)

theorem step3558 : meaning (143026231900158,false) :=
  row_sound (r:=⟨143026231900158,false,[(34,0)]⟩)
    (pushSound (k:=(143009052030974,true)) (emptySound) step3557) (by decide +kernel)

theorem step3559 : meaning (72623127984126,false) :=
  row_sound (r:=⟨72623127984126,false,[(24,0)]⟩)
    (pushSound (k:=(2220007290878,true)) (emptySound) step2730) (by decide +kernel)

theorem step3560 : meaning (211230312560638,false) :=
  row_sound (r:=⟨211230312560638,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step3561 : meaning (143060591638526,false) :=
  row_sound (r:=⟨143060591638526,false,[(47,0)]⟩)
    (pushSound (k:=(2323103283198,true)) (emptySound) step3038) (by decide +kernel)

theorem step3562 : meaning (213429335816190,true) :=
  row_sound (r:=⟨213429335816190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(29,21),(30,22),(31,23),(34,24),(35,25),(36,26),(41,27),(46,28),(47,29)]⟩)
    (pushSound (k:=(72691847460862,false)) (pushSound (k:=(143060591638526,false)) (pushSound (k:=(211230312560638,false)) (pushSound (k:=(72623127984126,false)) (pushSound (k:=(143026231900158,false)) (pushSound (k:=(213412155947006,false)) (pushSound (k:=(72689699977214,false)) (pushSound (k:=(140860494641150,false)) (pushSound (k:=(213428798945278,false)) (pushSound (k:=(70424071174142,false)) (pushSound (k:=(143026215122942,false)) (pushSound (k:=(143043403380734,false)) (pushSound (k:=(72691845363710,false)) (pushSound (k:=(2252235274238,false)) (pushSound (k:=(88646023166,false)) (pushSound (k:=(2236666804222,false)) (pushSound (k:=(213412155815934,false)) (pushSound (k:=(120858769406,false)) (pushSound (k:=(54253238270,false)) (pushSound (k:=(140826654988286,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(52136178686,false)) (pushSound (k:=(1101723134,false)) (pushSound (k:=(2729899774,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(17742853086,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step2851) step92) step142) step2562) step2852) step2853) step671) step2568) step2843) step2855) step1516) step1754) step2857) step2893) step3531) step3532) step2733) step3533) step3534) step3535) step3536) step3537) step3558) step3559) step3560) step3561) step3479) (by decide +kernel)

theorem step3563 : meaning (1339879266908158,false) :=
  row_sound (r:=⟨1339879266908158,false,[(28,0)]⟩)
    (pushSound (k:=(213429335816190,true)) (emptySound) step3562) (by decide +kernel)

theorem step3564 : meaning (1304694894819326,false) :=
  row_sound (r:=⟨1304694894819326,false,[(18,0)]⟩)
    (pushSound (k:=(2786691053566,true)) (emptySound) step3413) (by decide +kernel)

theorem step3565 : meaning (35236508267518,false) :=
  row_sound (r:=⟨35236508267518,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step3566 : meaning (107876217452542,false) :=
  row_sound (r:=⟨107876217452542,false,[(9,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step3567 : meaning (105608443262974,false) :=
  row_sound (r:=⟨105608443262974,false,[(23,0)]⟩)
    (pushSound (k:=(38138738686,true)) (emptySound) step2954) (by decide +kernel)

theorem step3568 : meaning (35307378374654,false) :=
  row_sound (r:=⟨35307378374654,false,[(18,0)]⟩)
    (pushSound (k:=(36569806846,true)) (emptySound) step1753) (by decide +kernel)

theorem step3569 : meaning (107874072066046,false) :=
  row_sound (r:=⟨107874072066046,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step3570 : meaning (72674667591678,false) :=
  row_sound (r:=⟨72674667591678,false,[(20,0)]⟩)
    (pushSound (k:=(2235055405054,true)) (emptySound) step3504) (by decide +kernel)

theorem step3571 : meaning (37473115633662,false) :=
  row_sound (r:=⟨37473115633662,false,[(23,0)]⟩)
    (pushSound (k:=(2271555287038,true)) (emptySound) step3034) (by decide +kernel)

theorem step3572 : meaning (17742853118,false) :=
  row_sound (r:=⟨17742853118,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step3573 : meaning (51568850942,false) :=
  row_sound (r:=⟨51568850942,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step3574 : meaning (34959292414,false) :=
  row_sound (r:=⟨34959292414,false,[(18,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step3575 : meaning (52137195518,false) :=
  row_sound (r:=⟨52137195518,false,[(17,0)]⟩)
    (pushSound (k:=(34957195262,true)) (emptySound) step1088) (by decide +kernel)

theorem step3576 : meaning (34951034878,false) :=
  row_sound (r:=⟨34951034878,false,[(10,0)]⟩)
    (pushSound (k:=(554595326,true)) (emptySound) step1386) (by decide +kernel)

theorem step3577 : meaning (52105738238,false) :=
  row_sound (r:=⟨52105738238,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step3578 : meaning (51602421758,false) :=
  row_sound (r:=⟨51602421758,false,[(19,0)]⟩)
    (pushSound (k:=(62289918,true)) (emptySound) step1408) (by decide +kernel)

theorem step3579 : meaning (34959423486,false) :=
  row_sound (r:=⟨34959423486,false,[(35,0)]⟩)
    (pushSound (k:=(599685118,true)) (emptySound) step3276) (by decide +kernel)

theorem step3580 : meaning (52139292670,true) :=
  row_sound (r:=⟨52139292670,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(29,20),(34,21),(35,22)]⟩)
    (pushSound (k:=(17779554302,false)) (pushSound (k:=(34959423486,false)) (pushSound (k:=(51602421758,false)) (pushSound (k:=(52105738238,false)) (pushSound (k:=(17762777086,false)) (pushSound (k:=(34951034878,false)) (pushSound (k:=(52137195518,false)) (pushSound (k:=(17778505726,false)) (pushSound (k:=(599160830,false)) (pushSound (k:=(34422290430,false)) (pushSound (k:=(34959292414,false)) (pushSound (k:=(51568850942,false)) (pushSound (k:=(17225897982,false)) (pushSound (k:=(574515198,false)) (pushSound (k:=(17742853118,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(573994750,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(17742853086,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step2851) step81) step791) step1218) step1443) step3572) step456) step2808) step3573) step3574) step1704) step1257) step2862) step3575) step3576) step2719) step3577) step3578) step3579) step3277) (by decide +kernel)

theorem step3581 : meaning (107807500072958,false) :=
  row_sound (r:=⟨107807500072958,false,[(15,0)]⟩)
    (pushSound (k:=(52139292670,true)) (emptySound) step3580) (by decide +kernel)

theorem step3582 : meaning (105677196294142,false) :=
  row_sound (r:=⟨105677196294142,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step3583 : meaning (37507475372030,false) :=
  row_sound (r:=⟨37507475372030,false,[(45,0)]⟩)
    (pushSound (k:=(2323103283198,true)) (emptySound) step3038) (by decide +kernel)

end Sylver.RootExtensions
