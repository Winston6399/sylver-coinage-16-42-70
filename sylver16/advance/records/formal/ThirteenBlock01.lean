import ThirteenBlock00

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step128 : meaning (50430,false) :=
  row_sound (r:=⟨50430,false,[(10,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step108) (by decide +kernel)

theorem step129 : meaning (38142,false) :=
  row_sound (r:=⟨38142,false,[(10,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step130 : meaning (21758,false) :=
  row_sound (r:=⟨21758,false,[(10,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step116) (by decide +kernel)

theorem step131 : meaning (54526,true) :=
  row_sound (r:=⟨54526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(12,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(21758,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(5246,false)) (pushSound (k:=(1214,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step125) step111) step126) step127) step109) step128) step129) step130) (by decide +kernel)

theorem step132 : meaning (8443134,false) :=
  row_sound (r:=⟨8443134,false,[(23,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step133 : meaning (750,false) :=
  row_sound (r:=⟨750,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step134 : meaning (21214,false) :=
  row_sound (r:=⟨21214,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step135 : meaning (702,true) :=
  row_sound (r:=⟨702,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(9,5)]⟩)
    (pushSound (k:=(190,false)) (pushSound (k:=(574,false)) (pushSound (k:=(670,false)) (pushSound (k:=(686,false)) (pushSound (k:=(182,false)) (pushSound (k:=(682,false)) (emptySound) step121) step96) step86) step23) step66) step103) (by decide +kernel)

theorem step136 : meaning (33470,false) :=
  row_sound (r:=⟨33470,false,[(15,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) step135) (by decide +kernel)

theorem step137 : meaning (638,true) :=
  row_sound (r:=⟨638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(9,5)]⟩)
    (pushSound (k:=(126,false)) (pushSound (k:=(574,false)) (pushSound (k:=(606,false)) (pushSound (k:=(622,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step3) step59) step13) step31) step66) step104) (by decide +kernel)

theorem step138 : meaning (4734,false) :=
  row_sound (r:=⟨4734,false,[(12,0)]⟩)
    (pushSound (k:=(638,true)) (emptySound) step137) (by decide +kernel)

theorem step139 : meaning (49918,false) :=
  row_sound (r:=⟨49918,false,[(7,0)]⟩)
    (pushSound (k:=(638,true)) (emptySound) step137) (by decide +kernel)

theorem step140 : meaning (37630,false) :=
  row_sound (r:=⟨37630,false,[(9,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step141 : meaning (21246,false) :=
  row_sound (r:=⟨21246,false,[(6,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) step135) (by decide +kernel)

theorem step142 : meaning (54014,true) :=
  row_sound (r:=⟨54014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(12,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(21246,false)) (pushSound (k:=(37630,false)) (pushSound (k:=(49918,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(4734,false)) (pushSound (k:=(33470,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(750,false)) (pushSound (k:=(182,false)) (pushSound (k:=(682,false)) (emptySound) step121) step96) step133) step134) step136) step138) step109) step139) step140) step141) (by decide +kernel)

theorem step143 : meaning (33739518,false) :=
  row_sound (r:=⟨33739518,false,[(17,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) step142) (by decide +kernel)

theorem step144 : meaning (17118,false) :=
  row_sound (r:=⟨17118,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step145 : meaning (1662,false) :=
  row_sound (r:=⟨1662,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step146 : meaning (1262,false) :=
  row_sound (r:=⟨1262,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step147 : meaning (1150,false) :=
  row_sound (r:=⟨1150,false,[(5,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step29) (by decide +kernel)

theorem step148 : meaning (1278,false) :=
  row_sound (r:=⟨1278,false,[(10,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step149 : meaning (34046,true) :=
  row_sound (r:=⟨34046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(15,7)]⟩)
    (pushSound (k:=(1278,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(1150,false)) (pushSound (k:=(1214,false)) (pushSound (k:=(222,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step146) step102) step126) step147) step106) step148) (by decide +kernel)

theorem step150 : meaning (34558,false) :=
  row_sound (r:=⟨34558,false,[(9,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step151 : meaning (17662,true) :=
  row_sound (r:=⟨17662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(14,7)]⟩)
    (pushSound (k:=(1278,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(1150,false)) (pushSound (k:=(1214,false)) (pushSound (k:=(222,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step125) step102) step126) step147) step107) step148) (by decide +kernel)

theorem step152 : meaning (18174,false) :=
  row_sound (r:=⟨18174,false,[(9,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step153 : meaning (50942,true) :=
  row_sound (r:=⟨50942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(18174,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(49918,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(1662,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(17118,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step122) step144) step91) step145) step128) step139) step150) step152) (by decide +kernel)

theorem step154 : meaning (182014,false) :=
  row_sound (r:=⟨182014,false,[(17,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step155 : meaning (1774,false) :=
  row_sound (r:=⟨1774,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step156 : meaning (4830,false) :=
  row_sound (r:=⟨4830,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step157 : meaning (5758,false) :=
  row_sound (r:=⟨5758,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step158 : meaning (5374,true) :=
  row_sound (r:=⟨5374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(12,7)]⟩)
    (pushSound (k:=(1278,false)) (pushSound (k:=(4350,false)) (pushSound (k:=(5246,false)) (pushSound (k:=(1214,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step146) step111) step126) step127) step113) step148) (by decide +kernel)

theorem step159 : meaning (1054462,false) :=
  row_sound (r:=⟨1054462,false,[(9,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step160 : meaning (5886,false) :=
  row_sound (r:=⟨5886,false,[(9,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step161 : meaning (38654,true) :=
  row_sound (r:=⟨38654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(5886,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(37630,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(5758,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step155) step156) step91) step157) step129) step140) step150) step160) (by decide +kernel)

theorem step162 : meaning (8427262,false) :=
  row_sound (r:=⟨8427262,false,[(23,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) step161) (by decide +kernel)

theorem step163 : meaning (1087230,false) :=
  row_sound (r:=⟨1087230,false,[(20,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) step161) (by decide +kernel)

theorem step164 : meaning (9475838,true) :=
  row_sound (r:=⟨9475838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(15,9),(20,10),(23,11)]⟩)
    (pushSound (k:=(1087230,false)) (pushSound (k:=(8427262,false)) (pushSound (k:=(1054462,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(37630,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(5758,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step155) step156) step91) step157) step129) step140) step150) step159) step162) step163) (by decide +kernel)

theorem step165 : meaning (9606910,false) :=
  row_sound (r:=⟨9606910,false,[(17,0)]⟩)
    (pushSound (k:=(9475838,true)) (emptySound) step164) (by decide +kernel)

theorem step166 : meaning (1726,false) :=
  row_sound (r:=⟨1726,false,[(7,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step69) (by decide +kernel)

theorem step167 : meaning (152318,false) :=
  row_sound (r:=⟨152318,false,[(6,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) step135) (by decide +kernel)

theorem step168 : meaning (149246,false) :=
  row_sound (r:=⟨149246,false,[(9,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step169 : meaning (1185534,false) :=
  row_sound (r:=⟨1185534,false,[(9,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step170 : meaning (22270,true) :=
  row_sound (r:=⟨22270,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(5886,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(21246,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(5758,false)) (pushSound (k:=(1726,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step122) step134) step166) step157) step130) step141) step152) step160) (by decide +kernel)

theorem step171 : meaning (1070846,false) :=
  row_sound (r:=⟨1070846,false,[(20,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step172 : meaning (153342,false) :=
  row_sound (r:=⟨153342,false,[(17,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step173 : meaning (1201918,true) :=
  row_sound (r:=⟨1201918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(14,9),(17,10),(20,11)]⟩)
    (pushSound (k:=(153342,false)) (pushSound (k:=(1070846,false)) (pushSound (k:=(1185534,false)) (pushSound (k:=(149246,false)) (pushSound (k:=(152318,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(136830,false)) (pushSound (k:=(1726,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step122) step123) step166) step124) step130) step167) step168) step169) step171) step172) (by decide +kernel)

theorem step174 : meaning (34756350,false) :=
  row_sound (r:=⟨34756350,false,[(25,0)]⟩)
    (pushSound (k:=(1201918,true)) (emptySound) step173) (by decide +kernel)

theorem step175 : meaning (9492222,false) :=
  row_sound (r:=⟨9492222,false,[(10,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) step142) (by decide +kernel)

theorem step176 : meaning (135902,false) :=
  row_sound (r:=⟨135902,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step177 : meaning (168702,false) :=
  row_sound (r:=⟨168702,false,[(9,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step178 : meaning (165630,false) :=
  row_sound (r:=⟨165630,false,[(9,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step179 : meaning (136958,false) :=
  row_sound (r:=⟨136958,false,[(9,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step180 : meaning (169726,false) :=
  row_sound (r:=⟨169726,false,[(17,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) step161) (by decide +kernel)

theorem step181 : meaning (8558334,true) :=
  row_sound (r:=⟨8558334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(15,9),(17,10),(23,11)]⟩)
    (pushSound (k:=(169726,false)) (pushSound (k:=(8427262,false)) (pushSound (k:=(136958,false)) (pushSound (k:=(165630,false)) (pushSound (k:=(168702,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(136830,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(135902,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step155) step176) step91) step124) step129) step177) step178) step179) step162) step180) (by decide +kernel)

theorem step182 : meaning (42129150,false) :=
  row_sound (r:=⟨42129150,false,[(14,0)]⟩)
    (pushSound (k:=(8558334,true)) (emptySound) step181) (by decide +kernel)

theorem step183 : meaning (34789118,false) :=
  row_sound (r:=⟨34789118,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step184 : meaning (9623294,false) :=
  row_sound (r:=⟨9623294,false,[(15,0)]⟩)
    (pushSound (k:=(1201918,true)) (emptySound) step173) (by decide +kernel)

theorem step185 : meaning (43177726,true) :=
  row_sound (r:=⟨43177726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(14,9),(15,10),(17,11),(20,12),(23,13),(25,14)]⟩)
    (pushSound (k:=(9623294,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(42129150,false)) (pushSound (k:=(9492222,false)) (pushSound (k:=(34756350,false)) (pushSound (k:=(9606910,false)) (pushSound (k:=(182014,false)) (pushSound (k:=(33739518,false)) (pushSound (k:=(8443134,false)) (pushSound (k:=(136830,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step122) step123) step91) step124) step132) step143) step154) step165) step174) step175) step182) step183) step184) (by decide +kernel)

theorem step186 : meaning (311613182,false) :=
  row_sound (r:=⟨311613182,false,[(28,0)]⟩)
    (pushSound (k:=(43177726,true)) (emptySound) step185) (by decide +kernel)

theorem step187 : meaning (52974,false) :=
  row_sound (r:=⟨52974,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step188 : meaning (134782,false) :=
  row_sound (r:=⟨134782,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step189 : meaning (2286,false) :=
  row_sound (r:=⟨2286,false,[(7,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step190 : meaning (3310,true) :=
  row_sound (r:=⟨3310,true,[(2,0),(3,1),(5,2),(6,3),(7,4),(10,5),(11,6)]⟩)
    (pushSound (k:=(1262,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(38,false)) (pushSound (k:=(170,false)) (emptySound) step83) step4) step19) step85) step12) step189) step146) (by decide +kernel)

theorem step191 : meaning (36078,false) :=
  row_sound (r:=⟨36078,false,[(15,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step192 : meaning (19694,false) :=
  row_sound (r:=⟨19694,false,[(14,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step193 : meaning (52462,true) :=
  row_sound (r:=⟨52462,true,[(2,0),(3,1),(5,2),(6,3),(7,4),(10,5),(11,6),(14,7),(15,8)]⟩)
    (pushSound (k:=(19694,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(38,false)) (pushSound (k:=(170,false)) (emptySound) step83) step4) step19) step85) step12) step97) step125) step191) step192) (by decide +kernel)

theorem step194 : meaning (8441086,false) :=
  row_sound (r:=⟨8441086,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step195 : meaning (2798,false) :=
  row_sound (r:=⟨2798,false,[(6,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step196 : meaning (35566,true) :=
  row_sound (r:=⟨35566,true,[(2,0),(3,1),(5,2),(6,3),(7,4),(9,5),(11,6),(15,7)]⟩)
    (pushSound (k:=(2798,false)) (pushSound (k:=(750,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(622,false)) (pushSound (k:=(35502,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(38,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step4) step19) step88) step13) step97) step133) step195) (by decide +kernel)

theorem step197 : meaning (183038,false) :=
  row_sound (r:=⟨183038,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step198 : meaning (3822,false) :=
  row_sound (r:=⟨3822,false,[(6,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step199 : meaning (2782,false) :=
  row_sound (r:=⟨2782,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step200 : meaning (134846,false) :=
  row_sound (r:=⟨134846,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step201 : meaning (3326,false) :=
  row_sound (r:=⟨3326,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step202 : meaning (2750,false) :=
  row_sound (r:=⟨2750,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step203 : meaning (2686,false) :=
  row_sound (r:=⟨2686,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step204 : meaning (2302,false) :=
  row_sound (r:=⟨2302,false,[(11,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step205 : meaning (766,false) :=
  row_sound (r:=⟨766,false,[(6,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) step135) (by decide +kernel)

theorem step206 : meaning (2814,true) :=
  row_sound (r:=⟨2814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(11,7)]⟩)
    (pushSound (k:=(766,false)) (pushSound (k:=(2302,false)) (pushSound (k:=(2686,false)) (pushSound (k:=(2750,false)) (pushSound (k:=(2782,false)) (pushSound (k:=(2798,false)) (pushSound (k:=(182,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step96) step195) step199) step202) step203) step204) step205) (by decide +kernel)

theorem step207 : meaning (133886,false) :=
  row_sound (r:=⟨133886,false,[(17,0)]⟩)
    (pushSound (k:=(2814,true)) (emptySound) step206) (by decide +kernel)

theorem step208 : meaning (734,false) :=
  row_sound (r:=⟨734,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step209 : meaning (1790,true) :=
  row_sound (r:=⟨1790,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7)]⟩)
    (pushSound (k:=(766,false)) (pushSound (k:=(1278,false)) (pushSound (k:=(1662,false)) (pushSound (k:=(1726,false)) (pushSound (k:=(734,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) step121) step81) step155) step208) step166) step145) step148) step205) (by decide +kernel)

theorem step210 : meaning (132862,false) :=
  row_sound (r:=⟨132862,false,[(17,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step211 : meaning (3838,false) :=
  row_sound (r:=⟨3838,false,[(10,0)]⟩)
    (pushSound (k:=(2814,true)) (emptySound) step206) (by decide +kernel)

theorem step212 : meaning (134910,true) :=
  row_sound (r:=⟨134910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(17,9)]⟩)
    (pushSound (k:=(3838,false)) (pushSound (k:=(132862,false)) (pushSound (k:=(133886,false)) (pushSound (k:=(3326,false)) (pushSound (k:=(134782,false)) (pushSound (k:=(134846,false)) (pushSound (k:=(2782,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step198) step199) step200) step188) step201) step207) step210) step211) (by decide +kernel)

theorem step213 : meaning (8556286,false) :=
  row_sound (r:=⟨8556286,false,[(15,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step214 : meaning (4345598,false) :=
  row_sound (r:=⟨4345598,false,[(14,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step215 : meaning (12635902,false) :=
  row_sound (r:=⟨12635902,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step216 : meaning (167614,false) :=
  row_sound (r:=⟨167614,false,[(17,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step217 : meaning (52478,false) :=
  row_sound (r:=⟨52478,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step218 : meaning (167678,false) :=
  row_sound (r:=⟨167678,false,[(15,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step219 : meaning (151294,false) :=
  row_sound (r:=⟨151294,false,[(14,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step220 : meaning (52990,false) :=
  row_sound (r:=⟨52990,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step221 : meaning (184062,true) :=
  row_sound (r:=⟨184062,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(14,9),(15,10),(17,11)]⟩)
    (pushSound (k:=(52990,false)) (pushSound (k:=(151294,false)) (pushSound (k:=(167678,false)) (pushSound (k:=(182014,false)) (pushSound (k:=(183038,false)) (pushSound (k:=(52478,false)) (pushSound (k:=(134782,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(19166,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step187) step40) step216) step188) step217) step197) step154) step218) step219) step220) (by decide +kernel)

theorem step222 : meaning (8572670,false) :=
  row_sound (r:=⟨8572670,false,[(23,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step223 : meaning (4378366,false) :=
  row_sound (r:=⟨4378366,false,[(22,0)]⟩)
    (pushSound (k:=(184062,true)) (emptySound) step221) (by decide +kernel)

theorem step224 : meaning (12766974,true) :=
  row_sound (r:=⟨12766974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(14,9),(15,10),(17,11),(22,12),(23,13)]⟩)
    (pushSound (k:=(4378366,false)) (pushSound (k:=(8572670,false)) (pushSound (k:=(12635902,false)) (pushSound (k:=(4345598,false)) (pushSound (k:=(8556286,false)) (pushSound (k:=(182014,false)) (pushSound (k:=(183038,false)) (pushSound (k:=(8441086,false)) (pushSound (k:=(134782,false)) (pushSound (k:=(8556222,false)) (pushSound (k:=(19166,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step187) step40) step94) step188) step194) step197) step154) step213) step214) step215) step222) step223) (by decide +kernel)

theorem step225 : meaning (147508990,false) :=
  row_sound (r:=⟨147508990,false,[(19,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step226 : meaning (560366,false) :=
  row_sound (r:=⟨560366,false,[(15,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step227 : meaning (531582,false) :=
  row_sound (r:=⟨531582,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step228 : meaning (560382,false) :=
  row_sound (r:=⟨560382,false,[(11,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step229 : meaning (1580286,false) :=
  row_sound (r:=⟨1580286,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step230 : meaning (7294,false) :=
  row_sound (r:=⟨7294,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step231 : meaning (36094,false) :=
  row_sound (r:=⟨36094,false,[(11,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step232 : meaning (7422,false) :=
  row_sound (r:=⟨7422,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step233 : meaning (40190,true) :=
  row_sound (r:=⟨40190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(7422,false)) (pushSound (k:=(36094,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(7294,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step191) step98) step89) step230) step115) step129) step231) step232) (by decide +kernel)

theorem step234 : meaning (1088766,false) :=
  row_sound (r:=⟨1088766,false,[(20,0)]⟩)
    (pushSound (k:=(40190,true)) (emptySound) step233) (by decide +kernel)

theorem step235 : meaning (564478,false) :=
  row_sound (r:=⟨564478,false,[(19,0)]⟩)
    (pushSound (k:=(40190,true)) (emptySound) step233) (by decide +kernel)

theorem step236 : meaning (1613054,true) :=
  row_sound (r:=⟨1613054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(15,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(564478,false)) (pushSound (k:=(1088766,false)) (pushSound (k:=(1580286,false)) (pushSound (k:=(560382,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(531582,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step226) step98) step89) step227) step115) step129) step228) step229) step234) step235) (by decide +kernel)

theorem step237 : meaning (8633622270,false) :=
  row_sound (r:=⟨8633622270,false,[(9,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step236) (by decide +kernel)

theorem step238 : meaning (543998,false) :=
  row_sound (r:=⟨543998,false,[(11,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step239 : meaning (19710,false) :=
  row_sound (r:=⟨19710,false,[(11,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step240 : meaning (23806,true) :=
  row_sound (r:=⟨23806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(7422,false)) (pushSound (k:=(19710,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(7294,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step192) step98) step89) step230) step117) step130) step239) step232) (by decide +kernel)

theorem step241 : meaning (1072382,false) :=
  row_sound (r:=⟨1072382,false,[(20,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) step240) (by decide +kernel)

theorem step242 : meaning (548094,false) :=
  row_sound (r:=⟨548094,false,[(19,0)]⟩)
    (pushSound (k:=(23806,true)) (emptySound) step240) (by decide +kernel)

theorem step243 : meaning (1596670,true) :=
  row_sound (r:=⟨1596670,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(14,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(548094,false)) (pushSound (k:=(1072382,false)) (pushSound (k:=(1580286,false)) (pushSound (k:=(543998,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(531582,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step83) step81) step192) step98) step89) step227) step117) step130) step238) step229) step241) step242) (by decide +kernel)

theorem step244 : meaning (173694718,false) :=
  row_sound (r:=⟨173694718,false,[(9,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) step243) (by decide +kernel)

theorem step245 : meaning (416866046,false) :=
  row_sound (r:=⟨416866046,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step246 : meaning (2209002741502,false) :=
  row_sound (r:=⟨2209002741502,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step247 : meaning (8969470,false) :=
  row_sound (r:=⟨8969470,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step248 : meaning (42639102,false) :=
  row_sound (r:=⟨42639102,false,[(11,0)]⟩)
    (pushSound (k:=(8558334,true)) (emptySound) step181) (by decide +kernel)

theorem step249 : meaning (20206,false) :=
  row_sound (r:=⟨20206,false,[(6,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step250 : meaning (4872926,false) :=
  row_sound (r:=⟨4872926,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step251 : meaning (531070,false) :=
  row_sound (r:=⟨531070,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step252 : meaning (2270,false) :=
  row_sound (r:=⟨2270,false,[(6,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step253 : meaning (2174,false) :=
  row_sound (r:=⟨2174,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step254 : meaning (18686,true) :=
  row_sound (r:=⟨18686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(14,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(2174,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step189) step252) step99) step253) step107) step204) (by decide +kernel)

theorem step255 : meaning (543486,false) :=
  row_sound (r:=⟨543486,false,[(9,0)]⟩)
    (pushSound (k:=(18686,true)) (emptySound) step254) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
