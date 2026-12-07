import ThirteenBlock01

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step256 : meaning (6398,true) :=
  row_sound (r:=⟨6398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(4350,false)) (pushSound (k:=(6270,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step189) step98) step99) step100) step113) step204) (by decide +kernel)

theorem step257 : meaning (531198,false) :=
  row_sound (r:=⟨531198,false,[(9,0)]⟩)
    (pushSound (k:=(6398,true)) (emptySound) step256) (by decide +kernel)

theorem step258 : meaning (23262,false) :=
  row_sound (r:=⟨23262,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step259 : meaning (6782,false) :=
  row_sound (r:=⟨6782,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step260 : meaning (19198,false) :=
  row_sound (r:=⟨19198,false,[(9,0)]⟩)
    (pushSound (k:=(18686,true)) (emptySound) step254) (by decide +kernel)

theorem step261 : meaning (6910,false) :=
  row_sound (r:=⟨6910,false,[(9,0)]⟩)
    (pushSound (k:=(6398,true)) (emptySound) step256) (by decide +kernel)

theorem step262 : meaning (23294,true) :=
  row_sound (r:=⟨23294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(11,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(6910,false)) (pushSound (k:=(19198,false)) (pushSound (k:=(21246,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(6782,false)) (pushSound (k:=(2750,false)) (pushSound (k:=(23262,false)) (pushSound (k:=(2798,false)) (pushSound (k:=(182,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step96) step195) step258) step202) step259) step117) step141) step260) step261) (by decide +kernel)

theorem step263 : meaning (4217598,false) :=
  row_sound (r:=⟨4217598,false,[(22,0)]⟩)
    (pushSound (k:=(23294,true)) (emptySound) step262) (by decide +kernel)

theorem step264 : meaning (547582,false) :=
  row_sound (r:=⟨547582,false,[(19,0)]⟩)
    (pushSound (k:=(23294,true)) (emptySound) step262) (by decide +kernel)

theorem step265 : meaning (4741886,true) :=
  row_sound (r:=⟨4741886,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(11,7),(12,8),(14,9),(19,10),(22,11)]⟩)
    (pushSound (k:=(547582,false)) (pushSound (k:=(4217598,false)) (pushSound (k:=(531198,false)) (pushSound (k:=(543486,false)) (pushSound (k:=(21246,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(531070,false)) (pushSound (k:=(2750,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(2798,false)) (pushSound (k:=(182,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step96) step195) step47) step202) step251) step117) step141) step255) step257) step263) step264) (by decide +kernel)

theorem step266 : meaning (4872958,false) :=
  row_sound (r:=⟨4872958,false,[(17,0)]⟩)
    (pushSound (k:=(4741886,true)) (emptySound) step265) (by decide +kernel)

theorem step267 : meaning (33707774,false) :=
  row_sound (r:=⟨33707774,false,[(17,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step268 : meaning (543454,false) :=
  row_sound (r:=⟨543454,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step269 : meaning (3710,false) :=
  row_sound (r:=⟨3710,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step270 : meaning (528126,false) :=
  row_sound (r:=⟨528126,false,[(11,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step271 : meaning (20222,true) :=
  row_sound (r:=⟨20222,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(14,9)]⟩)
    (pushSound (k:=(3838,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(19198,false)) (pushSound (k:=(19710,false)) (pushSound (k:=(3710,false)) (pushSound (k:=(3774,false)) (pushSound (k:=(19166,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step249) step40) step92) step269) step239) step260) step152) step211) (by decide +kernel)

theorem step272 : meaning (4214526,false) :=
  row_sound (r:=⟨4214526,false,[(22,0)]⟩)
    (pushSound (k:=(20222,true)) (emptySound) step271) (by decide +kernel)

theorem step273 : meaning (544510,false) :=
  row_sound (r:=⟨544510,false,[(19,0)]⟩)
    (pushSound (k:=(20222,true)) (emptySound) step271) (by decide +kernel)

theorem step274 : meaning (4738814,true) :=
  row_sound (r:=⟨4738814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(14,9),(19,10),(22,11)]⟩)
    (pushSound (k:=(544510,false)) (pushSound (k:=(4214526,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(543486,false)) (pushSound (k:=(543998,false)) (pushSound (k:=(3710,false)) (pushSound (k:=(3774,false)) (pushSound (k:=(543454,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step249) step268) step92) step269) step238) step255) step152) step270) step272) step273) (by decide +kernel)

theorem step275 : meaning (4869886,false) :=
  row_sound (r:=⟨4869886,false,[(17,0)]⟩)
    (pushSound (k:=(4738814,true)) (emptySound) step274) (by decide +kernel)

theorem step276 : meaning (137950,false) :=
  row_sound (r:=⟨137950,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step277 : meaning (531710,false) :=
  row_sound (r:=⟨531710,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step278 : meaning (662270,false) :=
  row_sound (r:=⟨662270,false,[(9,0)]⟩)
    (pushSound (k:=(6398,true)) (emptySound) step256) (by decide +kernel)

theorem step279 : meaning (659198,false) :=
  row_sound (r:=⟨659198,false,[(19,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step280 : meaning (6878,false) :=
  row_sound (r:=⟨6878,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step281 : meaning (7806,false) :=
  row_sound (r:=⟨7806,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step282 : meaning (7934,true) :=
  row_sound (r:=⟨7934,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9)]⟩)
    (pushSound (k:=(3838,false)) (pushSound (k:=(5886,false)) (pushSound (k:=(6910,false)) (pushSound (k:=(7422,false)) (pushSound (k:=(7806,false)) (pushSound (k:=(3774,false)) (pushSound (k:=(6878,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step198) step280) step92) step281) step232) step261) step160) step211) (by decide +kernel)

theorem step283 : meaning (532222,false) :=
  row_sound (r:=⟨532222,false,[(19,0)]⟩)
    (pushSound (k:=(7934,true)) (emptySound) step282) (by decide +kernel)

theorem step284 : meaning (139006,false) :=
  row_sound (r:=⟨139006,false,[(12,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step285 : meaning (663294,true) :=
  row_sound (r:=⟨663294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(139006,false)) (pushSound (k:=(532222,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(136958,false)) (pushSound (k:=(662270,false)) (pushSound (k:=(531710,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(134846,false)) (pushSound (k:=(137950,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step198) step276) step200) step95) step277) step278) step179) step279) step283) step284) (by decide +kernel)

theorem step286 : meaning (34217726,false) :=
  row_sound (r:=⟨34217726,false,[(25,0)]⟩)
    (pushSound (k:=(663294,true)) (emptySound) step285) (by decide +kernel)

theorem step287 : meaning (4742910,false) :=
  row_sound (r:=⟨4742910,false,[(11,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step288 : meaning (37904126,false) :=
  row_sound (r:=⟨37904126,false,[(9,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) step240) (by decide +kernel)

theorem step289 : meaning (133822,false) :=
  row_sound (r:=⟨133822,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step290 : meaning (674558,false) :=
  row_sound (r:=⟨674558,false,[(9,0)]⟩)
    (pushSound (k:=(18686,true)) (emptySound) step254) (by decide +kernel)

theorem step291 : meaning (154366,false) :=
  row_sound (r:=⟨154366,false,[(17,0)]⟩)
    (pushSound (k:=(23294,true)) (emptySound) step262) (by decide +kernel)

theorem step292 : meaning (678654,true) :=
  row_sound (r:=⟨678654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(11,7),(12,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(154366,false)) (pushSound (k:=(547582,false)) (pushSound (k:=(662270,false)) (pushSound (k:=(674558,false)) (pushSound (k:=(152318,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(531070,false)) (pushSound (k:=(133822,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(2798,false)) (pushSound (k:=(182,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step96) step195) step34) step289) step251) step117) step167) step290) step278) step264) step291) (by decide +kernel)

theorem step293 : meaning (34234110,false) :=
  row_sound (r:=⟨34234110,false,[(10,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) step292) (by decide +kernel)

theorem step294 : meaning (4873982,false) :=
  row_sound (r:=⟨4873982,false,[(14,0)]⟩)
    (pushSound (k:=(663294,true)) (emptySound) step285) (by decide +kernel)

theorem step295 : meaning (38428414,true) :=
  row_sound (r:=⟨38428414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(17,11),(19,12),(22,13),(25,14)]⟩)
    (pushSound (k:=(4873982,false)) (pushSound (k:=(34234110,false)) (pushSound (k:=(37904126,false)) (pushSound (k:=(4742910,false)) (pushSound (k:=(34217726,false)) (pushSound (k:=(4869886,false)) (pushSound (k:=(33707774,false)) (pushSound (k:=(4872958,false)) (pushSound (k:=(548094,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(134846,false)) (pushSound (k:=(4872926,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step249) step250) step200) step95) step242) step266) step267) step275) step286) step287) step288) step293) step294) (by decide +kernel)

theorem step296 : meaning (172646142,false) :=
  row_sound (r:=⟨172646142,false,[(27,0)]⟩)
    (pushSound (k:=(38428414,true)) (emptySound) step295) (by decide +kernel)

theorem step297 : meaning (147382014,false) :=
  row_sound (r:=⟨147382014,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step298 : meaning (46325502,false) :=
  row_sound (r:=⟨46325502,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step299 : meaning (577262,false) :=
  row_sound (r:=⟨577262,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step300 : meaning (580862,false) :=
  row_sound (r:=⟨580862,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step301 : meaning (168483582,false) :=
  row_sound (r:=⟨168483582,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step302 : meaning (33740542,false) :=
  row_sound (r:=⟨33740542,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step303 : meaning (134926078,false) :=
  row_sound (r:=⟨134926078,false,[(19,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step304 : meaning (560878,false) :=
  row_sound (r:=⟨560878,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step305 : meaning (35070,true) :=
  row_sound (r:=⟨35070,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(15,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(2174,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step97) step252) step99) step253) step106) step204) (by decide +kernel)

theorem step306 : meaning (690942,false) :=
  row_sound (r:=⟨690942,false,[(9,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step305) (by decide +kernel)

theorem step307 : meaning (560894,false) :=
  row_sound (r:=⟨560894,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step308 : meaning (691966,true) :=
  row_sound (r:=⟨691966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(15,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(167678,false)) (pushSound (k:=(560894,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(165630,false)) (pushSound (k:=(690942,false)) (pushSound (k:=(560382,false)) (pushSound (k:=(134782,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(2782,false)) (pushSound (k:=(560878,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step304) step199) step216) step188) step228) step306) step178) step279) step307) step218) (by decide +kernel)

theorem step309 : meaning (34250494,false) :=
  row_sound (r:=⟨34250494,false,[(12,0)]⟩)
    (pushSound (k:=(691966,true)) (emptySound) step308) (by decide +kernel)

theorem step310 : meaning (675582,true) :=
  row_sound (r:=⟨675582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(151294,false)) (pushSound (k:=(544510,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(149246,false)) (pushSound (k:=(674558,false)) (pushSound (k:=(543998,false)) (pushSound (k:=(134782,false)) (pushSound (k:=(134846,false)) (pushSound (k:=(543454,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step249) step268) step200) step188) step238) step290) step168) step279) step273) step219) (by decide +kernel)

theorem step311 : meaning (168451838,false) :=
  row_sound (r:=⟨168451838,false,[(12,0)]⟩)
    (pushSound (k:=(675582,true)) (emptySound) step310) (by decide +kernel)

theorem step312 : meaning (134799102,false) :=
  row_sound (r:=⟨134799102,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step313 : meaning (33742590,false) :=
  row_sound (r:=⟨33742590,false,[(12,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step314 : meaning (711422,false) :=
  row_sound (r:=⟨711422,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step315 : meaning (186110,false) :=
  row_sound (r:=⟨186110,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step316 : meaning (708350,false) :=
  row_sound (r:=⟨708350,false,[(14,0)]⟩)
    (pushSound (k:=(691966,true)) (emptySound) step308) (by decide +kernel)

theorem step317 : meaning (696062,false) :=
  row_sound (r:=⟨696062,false,[(12,0)]⟩)
    (pushSound (k:=(691966,true)) (emptySound) step308) (by decide +kernel)

theorem step318 : meaning (679678,false) :=
  row_sound (r:=⟨679678,false,[(10,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) step292) (by decide +kernel)

theorem step319 : meaning (581374,false) :=
  row_sound (r:=⟨581374,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step320 : meaning (188158,false) :=
  row_sound (r:=⟨188158,false,[(12,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step321 : meaning (712446,true) :=
  row_sound (r:=⟨712446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13)]⟩)
    (pushSound (k:=(188158,false)) (pushSound (k:=(581374,false)) (pushSound (k:=(679678,false)) (pushSound (k:=(696062,false)) (pushSound (k:=(708350,false)) (pushSound (k:=(186110,false)) (pushSound (k:=(711422,false)) (pushSound (k:=(580862,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step34) step216) step95) step300) step314) step315) step316) step317) step318) step319) step320) (by decide +kernel)

theorem step322 : meaning (134930174,false) :=
  row_sound (r:=⟨134930174,false,[(27,0)]⟩)
    (pushSound (k:=(712446,true)) (emptySound) step321) (by decide +kernel)

theorem step323 : meaning (34266878,false) :=
  row_sound (r:=⟨34266878,false,[(25,0)]⟩)
    (pushSound (k:=(712446,true)) (emptySound) step321) (by decide +kernel)

theorem step324 : meaning (168484606,true) :=
  row_sound (r:=⟨168484606,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(25,14),(27,15)]⟩)
    (pushSound (k:=(34266878,false)) (pushSound (k:=(134930174,false)) (pushSound (k:=(33742590,false)) (pushSound (k:=(134799102,false)) (pushSound (k:=(168451838,false)) (pushSound (k:=(34250494,false)) (pushSound (k:=(134926078,false)) (pushSound (k:=(33740542,false)) (pushSound (k:=(168483582,false)) (pushSound (k:=(580862,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step34) step216) step95) step300) step301) step302) step303) step309) step311) step312) step313) step322) step323) (by decide +kernel)

theorem step325 : meaning (176873214,false) :=
  row_sound (r:=⟨176873214,false,[(23,0)]⟩)
    (pushSound (k:=(168484606,true)) (emptySound) step324) (by decide +kernel)

theorem step326 : meaning (172678910,false) :=
  row_sound (r:=⟨172678910,false,[(22,0)]⟩)
    (pushSound (k:=(168484606,true)) (emptySound) step324) (by decide +kernel)

theorem step327 : meaning (8965870,false) :=
  row_sound (r:=⟨8965870,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step328 : meaning (4905726,false) :=
  row_sound (r:=⟨4905726,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step329 : meaning (8574718,false) :=
  row_sound (r:=⟨8574718,false,[(14,0)]⟩)
    (pushSound (k:=(8558334,true)) (emptySound) step181) (by decide +kernel)

theorem step330 : meaning (13291262,false) :=
  row_sound (r:=⟨13291262,false,[(19,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step331 : meaning (9084670,false) :=
  row_sound (r:=⟨9084670,false,[(11,0)]⟩)
    (pushSound (k:=(8558334,true)) (emptySound) step181) (by decide +kernel)

theorem step332 : meaning (13164286,false) :=
  row_sound (r:=⟨13164286,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step333 : meaning (12771070,false) :=
  row_sound (r:=⟨12771070,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step334 : meaning (9101054,false) :=
  row_sound (r:=⟨9101054,false,[(23,0)]⟩)
    (pushSound (k:=(712446,true)) (emptySound) step321) (by decide +kernel)

theorem step335 : meaning (4906750,false) :=
  row_sound (r:=⟨4906750,false,[(22,0)]⟩)
    (pushSound (k:=(712446,true)) (emptySound) step321) (by decide +kernel)

theorem step336 : meaning (13295358,true) :=
  row_sound (r:=⟨13295358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(22,14),(23,15)]⟩)
    (pushSound (k:=(4906750,false)) (pushSound (k:=(9101054,false)) (pushSound (k:=(12771070,false)) (pushSound (k:=(13164286,false)) (pushSound (k:=(4873982,false)) (pushSound (k:=(9084670,false)) (pushSound (k:=(13291262,false)) (pushSound (k:=(8574718,false)) (pushSound (k:=(4905726,false)) (pushSound (k:=(8969470,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(4872926,false)) (pushSound (k:=(8965870,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step327) step250) step94) step95) step247) step328) step329) step330) step331) step294) step332) step333) step334) step335) (by decide +kernel)

theorem step337 : meaning (147513086,false) :=
  row_sound (r:=⟨147513086,false,[(27,0)]⟩)
    (pushSound (k:=(13295358,true)) (emptySound) step336) (by decide +kernel)

theorem step338 : meaning (46849790,false) :=
  row_sound (r:=⟨46849790,false,[(15,0)]⟩)
    (pushSound (k:=(38428414,true)) (emptySound) step295) (by decide +kernel)

theorem step339 : meaning (181067518,true) :=
  row_sound (r:=⟨181067518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(22,14),(23,15),(25,16),(27,17)]⟩)
    (pushSound (k:=(46849790,false)) (pushSound (k:=(147513086,false)) (pushSound (k:=(172678910,false)) (pushSound (k:=(176873214,false)) (pushSound (k:=(46325502,false)) (pushSound (k:=(147382014,false)) (pushSound (k:=(172646142,false)) (pushSound (k:=(42639102,false)) (pushSound (k:=(147508990,false)) (pushSound (k:=(42129150,false)) (pushSound (k:=(172677886,false)) (pushSound (k:=(8969470,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(139090654,false)) (pushSound (k:=(143183598,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step15) step82) step94) step95) step247) step120) step182) step225) step248) step296) step297) step298) step325) step326) step337) step338) (by decide +kernel)

theorem step340 : meaning (1254809342,false) :=
  row_sound (r:=⟨1254809342,false,[(30,0)]⟩)
    (pushSound (k:=(181067518,true)) (emptySound) step339) (by decide +kernel)

theorem step341 : meaning (134929150,false) :=
  row_sound (r:=⟨134929150,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step342 : meaning (278058750,false) :=
  row_sound (r:=⟨278058750,false,[(15,0)]⟩)
    (pushSound (k:=(1201918,true)) (emptySound) step173) (by decide +kernel)

theorem step343 : meaning (143314686,false) :=
  row_sound (r:=⟨143314686,false,[(15,0)]⟩)
    (pushSound (k:=(675582,true)) (emptySound) step310) (by decide +kernel)

theorem step344 : meaning (10133246,false) :=
  row_sound (r:=⟨10133246,false,[(9,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step236) (by decide +kernel)

theorem step345 : meaning (135945982,false) :=
  row_sound (r:=⟨135945982,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) step243) (by decide +kernel)

theorem step346 : meaning (412671742,false) :=
  row_sound (r:=⟨412671742,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step347 : meaning (36590,false) :=
  row_sound (r:=⟨36590,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step348 : meaning (138878,false) :=
  row_sound (r:=⟨138878,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step349 : meaning (170750,false) :=
  row_sound (r:=⟨170750,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step350 : meaning (1187582,false) :=
  row_sound (r:=⟨1187582,false,[(12,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step351 : meaning (9477886,false) :=
  row_sound (r:=⟨9477886,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step352 : meaning (8560382,false) :=
  row_sound (r:=⟨8560382,false,[(9,0)]⟩)
    (pushSound (k:=(40190,true)) (emptySound) step233) (by decide +kernel)

theorem step353 : meaning (1218302,true) :=
  row_sound (r:=⟨1218302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(15,9),(17,10),(20,11)]⟩)
    (pushSound (k:=(169726,false)) (pushSound (k:=(1087230,false)) (pushSound (k:=(1185534,false)) (pushSound (k:=(165630,false)) (pushSound (k:=(168702,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(136830,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(135902,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step155) step176) step91) step124) step129) step177) step178) step169) step163) step180) (by decide +kernel)

theorem step354 : meaning (1220350,false) :=
  row_sound (r:=⟨1220350,false,[(11,0)]⟩)
    (pushSound (k:=(1218302,true)) (emptySound) step353) (by decide +kernel)

theorem step355 : meaning (9608958,true) :=
  row_sound (r:=⟨9608958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(15,10),(17,11),(20,12),(23,13)]⟩)
    (pushSound (k:=(1220350,false)) (pushSound (k:=(8560382,false)) (pushSound (k:=(9477886,false)) (pushSound (k:=(1187582,false)) (pushSound (k:=(8556286,false)) (pushSound (k:=(9606910,false)) (pushSound (k:=(170750,false)) (pushSound (k:=(1088766,false)) (pushSound (k:=(138878,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(137950,false)) (pushSound (k:=(36590,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step347) step276) step94) step348) step234) step349) step165) step213) step350) step351) step352) step354) (by decide +kernel)

theorem step356 : meaning (278060798,false) :=
  row_sound (r:=⟨278060798,false,[(14,0)]⟩)
    (pushSound (k:=(9608958,true)) (emptySound) step355) (by decide +kernel)

theorem step357 : meaning (154334,false) :=
  row_sound (r:=⟨154334,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step358 : meaning (8445182,false) :=
  row_sound (r:=⟨8445182,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step359 : meaning (187134,false) :=
  row_sound (r:=⟨187134,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step360 : meaning (155390,false) :=
  row_sound (r:=⟨155390,false,[(9,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) step240) (by decide +kernel)

theorem step361 : meaning (8445694,false) :=
  row_sound (r:=⟨8445694,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step362 : meaning (8576766,true) :=
  row_sound (r:=⟨8576766,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(23,13)]⟩)
    (pushSound (k:=(188158,false)) (pushSound (k:=(8445694,false)) (pushSound (k:=(155390,false)) (pushSound (k:=(8560382,false)) (pushSound (k:=(8572670,false)) (pushSound (k:=(8574718,false)) (pushSound (k:=(187134,false)) (pushSound (k:=(8445182,false)) (pushSound (k:=(138878,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(154334,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step187) step357) step94) step348) step358) step359) step329) step222) step352) step360) step361) step320) (by decide +kernel)

theorem step363 : meaning (143318782,false) :=
  row_sound (r:=⟨143318782,false,[(19,0)]⟩)
    (pushSound (k:=(8576766,true)) (emptySound) step362) (by decide +kernel)

theorem step364 : meaning (1629438,false) :=
  row_sound (r:=⟨1629438,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step365 : meaning (1234686,false) :=
  row_sound (r:=⟨1234686,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step366 : meaning (1744638,false) :=
  row_sound (r:=⟨1744638,false,[(9,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step236) (by decide +kernel)

theorem step367 : meaning (135847678,false) :=
  row_sound (r:=⟨135847678,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step368 : meaning (1236734,false) :=
  row_sound (r:=⟨1236734,false,[(12,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step369 : meaning (1761022,false) :=
  row_sound (r:=⟨1761022,false,[(20,0)]⟩)
    (pushSound (k:=(712446,true)) (emptySound) step321) (by decide +kernel)

theorem step370 : meaning (135978750,true) :=
  row_sound (r:=⟨135978750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(27,15)]⟩)
    (pushSound (k:=(1761022,false)) (pushSound (k:=(134930174,false)) (pushSound (k:=(1236734,false)) (pushSound (k:=(135847678,false)) (pushSound (k:=(135945982,false)) (pushSound (k:=(1744638,false)) (pushSound (k:=(134926078,false)) (pushSound (k:=(1234686,false)) (pushSound (k:=(134929150,false)) (pushSound (k:=(1629438,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step34) step216) step95) step364) step341) step365) step303) step366) step345) step367) step368) step322) step369) (by decide +kernel)

theorem step371 : meaning (404414206,false) :=
  row_sound (r:=⟨404414206,false,[(28,0)]⟩)
    (pushSound (k:=(135978750,true)) (emptySound) step370) (by decide +kernel)

theorem step372 : meaning (10018046,false) :=
  row_sound (r:=⟨10018046,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step373 : meaning (9096958,false) :=
  row_sound (r:=⟨9096958,false,[(15,0)]⟩)
    (pushSound (k:=(675582,true)) (emptySound) step310) (by decide +kernel)

theorem step374 : meaning (1728254,false) :=
  row_sound (r:=⟨1728254,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) step243) (by decide +kernel)

theorem step375 : meaning (10018558,false) :=
  row_sound (r:=⟨10018558,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step376 : meaning (9625342,false) :=
  row_sound (r:=⟨9625342,false,[(14,0)]⟩)
    (pushSound (k:=(9608958,true)) (emptySound) step355) (by decide +kernel)

theorem step377 : meaning (10149630,true) :=
  row_sound (r:=⟨10149630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(23,15)]⟩)
    (pushSound (k:=(1761022,false)) (pushSound (k:=(9101054,false)) (pushSound (k:=(9625342,false)) (pushSound (k:=(10018558,false)) (pushSound (k:=(1728254,false)) (pushSound (k:=(10133246,false)) (pushSound (k:=(9096958,false)) (pushSound (k:=(9623294,false)) (pushSound (k:=(711422,false)) (pushSound (k:=(10018046,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(8965870,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step327) step34) step94) step95) step372) step314) step184) step373) step344) step374) step375) step376) step334) step369) (by decide +kernel)

theorem step378 : meaning (278585086,false) :=
  row_sound (r:=⟨278585086,false,[(28,0)]⟩)
    (pushSound (k:=(10149630,true)) (emptySound) step377) (by decide +kernel)

theorem step379 : meaning (144367358,false) :=
  row_sound (r:=⟨144367358,false,[(23,0)]⟩)
    (pushSound (k:=(135978750,true)) (emptySound) step370) (by decide +kernel)

theorem step380 : meaning (412802814,true) :=
  row_sound (r:=⟨412802814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(23,15),(27,16),(28,17)]⟩)
    (pushSound (k:=(144367358,false)) (pushSound (k:=(278585086,false)) (pushSound (k:=(404414206,false)) (pushSound (k:=(143318782,false)) (pushSound (k:=(278060798,false)) (pushSound (k:=(412671742,false)) (pushSound (k:=(135945982,false)) (pushSound (k:=(10133246,false)) (pushSound (k:=(143314686,false)) (pushSound (k:=(278058750,false)) (pushSound (k:=(134929150,false)) (pushSound (k:=(278453502,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(143183598,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step15) step34) step94) step95) step119) step341) step342) step343) step344) step345) step346) step356) step363) step371) step378) step379) (by decide +kernel)

theorem step381 : meaning (2208059547390,false) :=
  row_sound (r:=⟨2208059547390,false,[(25,0)]⟩)
    (pushSound (k:=(412802814,true)) (emptySound) step380) (by decide +kernel)

theorem step382 : meaning (270064894,false) :=
  row_sound (r:=⟨270064894,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step383 : meaning (303224574,false) :=
  row_sound (r:=⟨303224574,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
