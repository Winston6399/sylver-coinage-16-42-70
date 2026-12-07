import RootExtension31
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step8192 : meaning (35074637822,false) :=
  row_sound (r:=⟨35074637822,false,[(29,0)]⟩)
    (pushSound (k:=(34537766910,true)) (emptySound) step6088) (by decide +kernel)

theorem step8193 : meaning (35343073278,true) :=
  row_sound (r:=⟨35343073278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(23,16),(25,17),(27,18),(28,19),(29,20),(35,21)]⟩)
    (pushSound (k:=(983334910,false)) (pushSound (k:=(34806202366,false)) (pushSound (k:=(35074637822,false)) (pushSound (k:=(35208855550,false)) (pushSound (k:=(35309518846,false)) (pushSound (k:=(35334684670,false)) (pushSound (k:=(982286334,false)) (pushSound (k:=(982810622,false)) (pushSound (k:=(983072766,false)) (pushSound (k:=(178012158,false)) (pushSound (k:=(178020350,false)) (pushSound (k:=(34403545086,false)) (pushSound (k:=(580679678,false)) (pushSound (k:=(814513150,false)) (pushSound (k:=(815300094,false)) (pushSound (k:=(34764259070,false)) (pushSound (k:=(169623422,false)) (pushSound (k:=(35155902,false)) (pushSound (k:=(277642206,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step5305) step5742) step6058) step4279) step5745) step4695) step1076) step6048) step6036) step6059) step8186) step8187) step8188) step8189) step8190) step8191) step8192) step6056) step7866) (by decide +kernel)

theorem step8194 : meaning (52523073534,false) :=
  row_sound (r:=⟨52523073534,false,[(17,0)]⟩)
    (pushSound (k:=(35343073278,true)) (emptySound) step8193) (by decide +kernel)

theorem step8195 : meaning (34906730430,false) :=
  row_sound (r:=⟨34906730430,false,[(8,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step8196 : meaning (17316069246,false) :=
  row_sound (r:=⟨17316069246,false,[(20,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step8197 : meaning (34764390142,false) :=
  row_sound (r:=⟨34764390142,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step8198 : meaning (34906992638,false) :=
  row_sound (r:=⟨34906992638,false,[(13,0)]⟩)
    (pushSound (k:=(10375166,true)) (emptySound) step7392) (by decide +kernel)

theorem step8199 : meaning (1715710,false) :=
  row_sound (r:=⟨1715710,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step8200 : meaning (1976318,false) :=
  row_sound (r:=⟨1976318,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step8201 : meaning (8924158,false) :=
  row_sound (r:=⟨8924158,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step8202 : meaning (8530942,false) :=
  row_sound (r:=⟨8530942,false,[(11,0)]⟩)
    (pushSound (k:=(140286,true)) (emptySound) step4788) (by decide +kernel)

theorem step8203 : meaning (666622,false) :=
  row_sound (r:=⟨666622,false,[(6,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step8204 : meaning (9055230,true) :=
  row_sound (r:=⟨9055230,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(13,9),(17,10),(19,11),(23,12)]⟩)
    (pushSound (k:=(666622,false)) (pushSound (k:=(8530942,false)) (pushSound (k:=(8924158,false)) (pushSound (k:=(658430,false)) (pushSound (k:=(664574,false)) (pushSound (k:=(141822,false)) (pushSound (k:=(666366,false)) (pushSound (k:=(11134,false)) (pushSound (k:=(9055166,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step733) step3608) RootLocalSteps.step87) step3680) step3705) step3888) step4620) step388) FiniteStrategy.ThirteenCert.step793) step8201) step8202) step8203) (by decide +kernel)

theorem step8205 : meaning (10104830,false) :=
  row_sound (r:=⟨10104830,false,[(10,0)]⟩)
    (pushSound (k:=(9055230,true)) (emptySound) step8204) (by decide +kernel)

theorem step8206 : meaning (10366974,true) :=
  row_sound (r:=⟨10366974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(17,11),(18,12),(19,13),(20,14),(23,15)]⟩)
    (pushSound (k:=(1978366,false)) (pushSound (k:=(9318398,false)) (pushSound (k:=(9842686,false)) (pushSound (k:=(10104830,false)) (pushSound (k:=(10235902,false)) (pushSound (k:=(10358782,false)) (pushSound (k:=(1976318,false)) (pushSound (k:=(9317374,false)) (pushSound (k:=(1715710,false)) (pushSound (k:=(929534,false)) (pushSound (k:=(1453950,false)) (pushSound (k:=(9056190,false)) (pushSound (k:=(8661982,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3610) step5079) step3685) step3748) step3897) step8199) step4688) step8200) step7302) step5445) step8205) step7909) step6469) step7403) (by decide +kernel)

theorem step8207 : meaning (17324457982,false) :=
  row_sound (r:=⟨17324457982,false,[(12,0)]⟩)
    (pushSound (k:=(10366974,true)) (emptySound) step8206) (by decide +kernel)

theorem step8208 : meaning (35309387774,false) :=
  row_sound (r:=⟨35309387774,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8209 : meaning (949387262,false) :=
  row_sound (r:=⟨949387262,false,[(9,0)]⟩)
    (pushSound (k:=(546471422,true)) (emptySound) step4598) (by decide +kernel)

theorem step8210 : meaning (18128732158,false) :=
  row_sound (r:=⟨18128732158,false,[(7,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step8211 : meaning (941129726,false) :=
  row_sound (r:=⟨941129726,false,[(12,0)]⟩)
    (pushSound (k:=(1601534,true)) (emptySound) step5383) (by decide +kernel)

theorem step8212 : meaning (940867582,false) :=
  row_sound (r:=⟨940867582,false,[(12,0)]⟩)
    (pushSound (k:=(1339390,true)) (emptySound) step6078) (by decide +kernel)

theorem step8213 : meaning (35166912510,false) :=
  row_sound (r:=⟨35166912510,false,[(35,0)]⟩)
    (pushSound (k:=(807174142,true)) (emptySound) step7885) (by decide +kernel)

theorem step8214 : meaning (35032694782,false) :=
  row_sound (r:=⟨35032694782,false,[(29,0)]⟩)
    (pushSound (k:=(34495823870,true)) (emptySound) step6085) (by decide +kernel)

theorem step8215 : meaning (34764259326,false) :=
  row_sound (r:=⟨34764259326,false,[(28,0)]⟩)
    (pushSound (k:=(34495823870,true)) (emptySound) step6085) (by decide +kernel)

theorem step8216 : meaning (35301130238,true) :=
  row_sound (r:=⟨35301130238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(27,16),(28,17),(29,18),(35,19)]⟩)
    (pushSound (k:=(941391870,false)) (pushSound (k:=(34764259326,false)) (pushSound (k:=(35032694782,false)) (pushSound (k:=(35166912510,false)) (pushSound (k:=(940343294,false)) (pushSound (k:=(940867582,false)) (pushSound (k:=(941129726,false)) (pushSound (k:=(136069118,false)) (pushSound (k:=(136077310,false)) (pushSound (k:=(1863678,false)) (pushSound (k:=(538736638,false)) (pushSound (k:=(806124542,false)) (pushSound (k:=(806911486,false)) (pushSound (k:=(34764259070,false)) (pushSound (k:=(136068990,false)) (pushSound (k:=(1601470,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5379) step5534) step4279) step5695) step7881) step7882) step5389) step6074) step5537) step8211) step8212) step7969) step8213) step8214) step8215) step7886) (by decide +kernel)

theorem step8217 : meaning (52481130494,false) :=
  row_sound (r:=⟨52481130494,false,[(17,0)]⟩)
    (pushSound (k:=(35301130238,true)) (emptySound) step8216) (by decide +kernel)

theorem step8218 : meaning (17727125502,false) :=
  row_sound (r:=⟨17727125502,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step8219 : meaning (17190240254,false) :=
  row_sound (r:=⟨17190240254,false,[(10,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step8220 : meaning (34906865662,false) :=
  row_sound (r:=⟨34906865662,false,[(14,0)]⟩)
    (pushSound (k:=(10239998,true)) (emptySound) step5526) (by decide +kernel)

theorem step8221 : meaning (34906734590,false) :=
  row_sound (r:=⟨34906734590,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8222 : meaning (17726078974,false) :=
  row_sound (r:=⟨17726078974,false,[(7,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step8223 : meaning (52078477310,false) :=
  row_sound (r:=⟨52078477310,false,[(9,0)]⟩)
    (pushSound (k:=(538607102,true)) (emptySound) step7462) (by decide +kernel)

theorem step8224 : meaning (51549995006,false) :=
  row_sound (r:=⟨51549995006,false,[(9,0)]⟩)
    (pushSound (k:=(10124798,true)) (emptySound) step7467) (by decide +kernel)

theorem step8225 : meaning (34906996734,false) :=
  row_sound (r:=⟨34906996734,false,[(35,0)]⟩)
    (pushSound (k:=(547258366,true)) (emptySound) step7469) (by decide +kernel)

theorem step8226 : meaning (17727127550,false) :=
  row_sound (r:=⟨17727127550,false,[(34,0)]⟩)
    (pushSound (k:=(547258366,true)) (emptySound) step7469) (by decide +kernel)

theorem step8227 : meaning (52086865918,true) :=
  row_sound (r:=⟨52086865918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(29,18),(34,19),(35,20)]⟩)
    (pushSound (k:=(17727127550,false)) (pushSound (k:=(34906996734,false)) (pushSound (k:=(51549995006,false)) (pushSound (k:=(52078477310,false)) (pushSound (k:=(17726078974,false)) (pushSound (k:=(546734078,false)) (pushSound (k:=(34906734590,false)) (pushSound (k:=(34906865662,false)) (pushSound (k:=(17190240254,false)) (pushSound (k:=(10379262,false)) (pushSound (k:=(34906992638,false)) (pushSound (k:=(17727125502,false)) (pushSound (k:=(546208766,false)) (pushSound (k:=(546995710,false)) (pushSound (k:=(1998590,false)) (pushSound (k:=(1982334,false)) (pushSound (k:=(34906730430,false)) (pushSound (k:=(9337822,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step4716) step8195) step7449) step4195) step6898) step7450) step8218) step8198) step6988) step8219) step8220) step8221) step7455) step8222) step8223) step8224) step8225) step8226) (by decide +kernel)

theorem step8228 : meaning (52355301374,false) :=
  row_sound (r:=⟨52355301374,false,[(28,0)]⟩)
    (pushSound (k:=(52086865918,true)) (emptySound) step8227) (by decide +kernel)

theorem step8229 : meaning (52221083646,false) :=
  row_sound (r:=⟨52221083646,false,[(27,0)]⟩)
    (pushSound (k:=(52086865918,true)) (emptySound) step8227) (by decide +kernel)

theorem step8230 : meaning (34370121726,false) :=
  row_sound (r:=⟨34370121726,false,[(13,0)]⟩)
    (pushSound (k:=(10375166,true)) (emptySound) step7392) (by decide +kernel)

theorem step8231 : meaning (34638299134,false) :=
  row_sound (r:=⟨34638299134,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8232 : meaning (17457643518,false) :=
  row_sound (r:=⟨17457643518,false,[(7,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step8233 : meaning (51810041854,false) :=
  row_sound (r:=⟨51810041854,false,[(10,0)]⟩)
    (pushSound (k:=(269384702,true)) (emptySound) step6208) (by decide +kernel)

theorem step8234 : meaning (34638561278,false) :=
  row_sound (r:=⟨34638561278,false,[(35,0)]⟩)
    (pushSound (k:=(278822910,true)) (emptySound) step7815) (by decide +kernel)

theorem step8235 : meaning (51818430462,true) :=
  row_sound (r:=⟨51818430462,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(28,18),(34,19),(35,20)]⟩)
    (pushSound (k:=(17458692094,false)) (pushSound (k:=(34638561278,false)) (pushSound (k:=(51549995006,false)) (pushSound (k:=(51810041854,false)) (pushSound (k:=(17457643518,false)) (pushSound (k:=(278298622,false)) (pushSound (k:=(34638299134,false)) (pushSound (k:=(34638430206,false)) (pushSound (k:=(17190240254,false)) (pushSound (k:=(10379262,false)) (pushSound (k:=(34370121726,false)) (pushSound (k:=(17458690046,false)) (pushSound (k:=(277773310,false)) (pushSound (k:=(278560254,false)) (pushSound (k:=(270434046,false)) (pushSound (k:=(1982334,false)) (pushSound (k:=(10121150,false)) (pushSound (k:=(277773278,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step6939) step7802) step7449) step7803) step7804) step7472) step3338) step8230) step6988) step8219) step6053) step8231) step7813) step8232) step8233) step8224) step8234) step7816) (by decide +kernel)

theorem step8236 : meaning (51952648190,false) :=
  row_sound (r:=⟨51952648190,false,[(27,0)]⟩)
    (pushSound (k:=(51818430462,true)) (emptySound) step8235) (by decide +kernel)

theorem step8237 : meaning (35175301118,false) :=
  row_sound (r:=⟨35175301118,false,[(14,0)]⟩)
    (pushSound (k:=(10239998,true)) (emptySound) step5526) (by decide +kernel)

theorem step8238 : meaning (35175170046,false) :=
  row_sound (r:=⟨35175170046,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8239 : meaning (815169534,false) :=
  row_sound (r:=⟨815169534,false,[(7,0)]⟩)
    (pushSound (k:=(1458046,true)) (emptySound) step3752) (by decide +kernel)

theorem step8240 : meaning (814645246,false) :=
  row_sound (r:=⟨814645246,false,[(7,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step8241 : meaning (1974270,false) :=
  row_sound (r:=⟨1974270,false,[(8,0)]⟩)
    (pushSound (k:=(1974014,true)) (emptySound) step7211) (by decide +kernel)

theorem step8242 : meaning (1466366,false) :=
  row_sound (r:=⟨1466366,false,[(20,0)]⟩)
    (pushSound (k:=(417790,true)) (emptySound) step6528) (by decide +kernel)

theorem step8243 : meaning (1990654,true) :=
  row_sound (r:=⟨1990654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(19,14),(20,15)]⟩)
    (pushSound (k:=(942078,false)) (pushSound (k:=(1466366,false)) (pushSound (k:=(1728510,false)) (pushSound (k:=(1859582,false)) (pushSound (k:=(1974270,false)) (pushSound (k:=(1986558,false)) (pushSound (k:=(1988606,false)) (pushSound (k:=(941054,false)) (pushSound (k:=(1727998,false)) (pushSound (k:=(1990398,false)) (pushSound (k:=(925566,false)) (pushSound (k:=(1200062,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(1199542,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step891) step3605) FiniteStrategy.ThirteenCert.step55) FiniteStrategy.ThirteenCert.step892) step6483) step6981) FiniteStrategy.ThirteenCert.step2425) step4682) step1498) step7200) step8241) step6081) FiniteStrategy.ThirteenCert.step2434) step8242) step7768) (by decide +kernel)

theorem step8244 : meaning (35167043582,false) :=
  row_sound (r:=⟨35167043582,false,[(13,0)]⟩)
    (pushSound (k:=(1990654,true)) (emptySound) step8243) (by decide +kernel)

theorem step8245 : meaning (35175432190,true) :=
  row_sound (r:=⟨35175432190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(28,18),(29,19),(35,20)]⟩)
    (pushSound (k:=(815693822,false)) (pushSound (k:=(34638561278,false)) (pushSound (k:=(34906996734,false)) (pushSound (k:=(35167043582,false)) (pushSound (k:=(814645246,false)) (pushSound (k:=(815169534,false)) (pushSound (k:=(35175170046,false)) (pushSound (k:=(35175301118,false)) (pushSound (k:=(10371070,false)) (pushSound (k:=(10379262,false)) (pushSound (k:=(34906992638,false)) (pushSound (k:=(815691774,false)) (pushSound (k:=(814644222,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(270434046,false)) (pushSound (k:=(1982334,false)) (pushSound (k:=(34906730430,false)) (pushSound (k:=(277773278,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step6939) step8195) step7449) step7803) step6893) step4727) step7440) step8198) step6988) step7452) step8237) step8238) step8239) step8240) step8244) step8225) step8234) step7470) (by decide +kernel)

theorem step8246 : meaning (35309649918,false) :=
  row_sound (r:=⟨35309649918,false,[(27,0)]⟩)
    (pushSound (k:=(35175432190,true)) (emptySound) step8245) (by decide +kernel)

theorem step8247 : meaning (52489519102,true) :=
  row_sound (r:=⟨52489519102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(27,18),(28,19),(29,20),(34,21),(35,22)]⟩)
    (pushSound (k:=(18129780734,false)) (pushSound (k:=(35309649918,false)) (pushSound (k:=(51952648190,false)) (pushSound (k:=(52221083646,false)) (pushSound (k:=(52355301374,false)) (pushSound (k:=(52481130494,false)) (pushSound (k:=(18128732158,false)) (pushSound (k:=(949387262,false)) (pushSound (k:=(35309387774,false)) (pushSound (k:=(35309518846,false)) (pushSound (k:=(17324457982,false)) (pushSound (k:=(144596990,false)) (pushSound (k:=(34906992638,false)) (pushSound (k:=(17995560958,false)) (pushSound (k:=(948861950,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(34764390142,false)) (pushSound (k:=(17316069246,false)) (pushSound (k:=(34906730430,false)) (pushSound (k:=(277773278,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step6939) step8195) step8196) step8197) step6893) step7388) step7905) step8198) step7313) step8207) step8190) step8208) step8209) step8210) step8217) step8228) step8229) step8236) step8246) step7923) (by decide +kernel)

theorem step8248 : meaning (602262110206,false) :=
  row_sound (r:=⟨602262110206,false,[(24,0)]⟩)
    (pushSound (k:=(52489519102,true)) (emptySound) step8247) (by decide +kernel)

theorem step8249 : meaning (43933694,false) :=
  row_sound (r:=⟨43933694,false,[(12,0)]⟩)
    (pushSound (k:=(10375166,true)) (emptySound) step7392) (by decide +kernel)

theorem step8250 : meaning (17223794686,false) :=
  row_sound (r:=⟨17223794686,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step8251 : meaning (35208724478,false) :=
  row_sound (r:=⟨35208724478,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8252 : meaning (848723966,false) :=
  row_sound (r:=⟨848723966,false,[(9,0)]⟩)
    (pushSound (k:=(546471422,true)) (emptySound) step4598) (by decide +kernel)

theorem step8253 : meaning (18028068862,false) :=
  row_sound (r:=⟨18028068862,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step8254 : meaning (52380467198,false) :=
  row_sound (r:=⟨52380467198,false,[(12,0)]⟩)
    (pushSound (k:=(572420094,true)) (emptySound) step7725) (by decide +kernel)

theorem step8255 : meaning (52120420350,false) :=
  row_sound (r:=⟨52120420350,false,[(25,0)]⟩)
    (pushSound (k:=(52086865918,true)) (emptySound) step8227) (by decide +kernel)

theorem step8256 : meaning (51851984894,false) :=
  row_sound (r:=⟨51851984894,false,[(17,0)]⟩)
    (pushSound (k:=(34671984638,true)) (emptySound) step6055) (by decide +kernel)

theorem step8257 : meaning (35208986622,false) :=
  row_sound (r:=⟨35208986622,false,[(25,0)]⟩)
    (pushSound (k:=(35175432190,true)) (emptySound) step8245) (by decide +kernel)

theorem step8258 : meaning (18029117438,false) :=
  row_sound (r:=⟨18029117438,false,[(17,0)]⟩)
    (pushSound (k:=(849117182,true)) (emptySound) step5774) (by decide +kernel)

theorem step8259 : meaning (52388855806,true) :=
  row_sound (r:=⟨52388855806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(25,18),(28,19),(29,20),(34,21),(35,22)]⟩)
    (pushSound (k:=(18029117438,false)) (pushSound (k:=(35208986622,false)) (pushSound (k:=(51851984894,false)) (pushSound (k:=(52120420350,false)) (pushSound (k:=(52355301374,false)) (pushSound (k:=(52380467198,false)) (pushSound (k:=(18028068862,false)) (pushSound (k:=(848723966,false)) (pushSound (k:=(35208724478,false)) (pushSound (k:=(35208855550,false)) (pushSound (k:=(17223794686,false)) (pushSound (k:=(43933694,false)) (pushSound (k:=(34940547070,false)) (pushSound (k:=(18029115390,false)) (pushSound (k:=(814644222,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(303988478,false)) (pushSound (k:=(35536766,false)) (pushSound (k:=(34940284862,false)) (pushSound (k:=(277773278,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step6939) step7075) step7076) step4150) step6893) step4727) step2385) step8178) step8249) step8250) step8191) step8251) step8252) step8253) step8254) step8228) step8255) step8256) step8257) step8258) (by decide +kernel)

theorem step8260 : meaning (602161446910,false) :=
  row_sound (r:=⟨602161446910,false,[(24,0)]⟩)
    (pushSound (k:=(52388855806,true)) (emptySound) step8259) (by decide +kernel)

theorem step8261 : meaning (151935998,false) :=
  row_sound (r:=⟨151935998,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8262 : meaning (562854910,false) :=
  row_sound (r:=⟨562854910,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step8263 : meaning (696941566,false) :=
  row_sound (r:=⟨696941566,false,[(27,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step8264 : meaning (17868684286,false) :=
  row_sound (r:=⟨17868684286,false,[(11,0)]⟩)
    (pushSound (k:=(554595326,true)) (emptySound) step1386) (by decide +kernel)

theorem step8265 : meaning (17340201982,false) :=
  row_sound (r:=⟨17340201982,false,[(18,0)]⟩)
    (pushSound (k:=(160070654,true)) (emptySound) step6187) (by decide +kernel)

theorem step8266 : meaning (688815102,false) :=
  row_sound (r:=⟨688815102,false,[(11,0)]⟩)
    (pushSound (k:=(554595326,true)) (emptySound) step1386) (by decide +kernel)

theorem step8267 : meaning (697203710,true) :=
  row_sound (r:=⟨697203710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(23,15),(24,16),(27,17),(29,18)]⟩)
    (pushSound (k:=(160332798,false)) (pushSound (k:=(562985982,false)) (pushSound (k:=(680426494,false)) (pushSound (k:=(688815102,false)) (pushSound (k:=(159808510,false)) (pushSound (k:=(696941566,false)) (pushSound (k:=(562854910,false)) (pushSound (k:=(143539198,false)) (pushSound (k:=(151935998,false)) (pushSound (k:=(546204670,false)) (pushSound (k:=(562983934,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(562985950,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4754) step4616) step3707) step4010) RootLocalSteps.step274) step3271) step4678) step8261) step7850) step8262) step8263) step8174) step8266) step7383) step4757) step6217) (by decide +kernel)

theorem step8268 : meaning (550453017598,false) :=
  row_sound (r:=⟨550453017598,false,[(39,0)]⟩)
    (pushSound (k:=(697203710,true)) (emptySound) step8267) (by decide +kernel)

theorem step8269 : meaning (17877072894,false) :=
  row_sound (r:=⟨17877072894,false,[(34,0)]⟩)
    (pushSound (k:=(697203710,true)) (emptySound) step8267) (by decide +kernel)

theorem step8270 : meaning (567632886782,true) :=
  row_sound (r:=⟨567632886782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(23,15),(24,16),(27,17),(29,18),(34,19),(39,20)]⟩)
    (pushSound (k:=(17877072894,false)) (pushSound (k:=(550453017598,false)) (pushSound (k:=(17340201982,false)) (pushSound (k:=(567498669054,false)) (pushSound (k:=(680426494,false)) (pushSound (k:=(17868684286,false)) (pushSound (k:=(159808510,false)) (pushSound (k:=(696941566,false)) (pushSound (k:=(562854910,false)) (pushSound (k:=(143539198,false)) (pushSound (k:=(151935998,false)) (pushSound (k:=(546204670,false)) (pushSound (k:=(17742853118,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(567498669022,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4730) step4616) step3707) step4010) RootLocalSteps.step274) step3572) step4678) step8261) step7850) step8262) step8263) step8174) step8264) step7383) step4735) step8265) step8268) step8269) (by decide +kernel)

theorem step8271 : meaning (602027229182,false) :=
  row_sound (r:=⟨602027229182,false,[(10,0)]⟩)
    (pushSound (k:=(567632886782,true)) (emptySound) step8270) (by decide +kernel)

theorem step8272 : meaning (567263787006,false) :=
  row_sound (r:=⟨567263787006,false,[(7,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step8273 : meaning (193880062,false) :=
  row_sound (r:=⟨193880062,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8274 : meaning (549949685758,false) :=
  row_sound (r:=⟨549949685758,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step8275 : meaning (462192638,false) :=
  row_sound (r:=⟨462192638,false,[(9,0)]⟩)
    (pushSound (k:=(277380606,true)) (emptySound) step5215) (by decide +kernel)

theorem step8276 : meaning (461799422,false) :=
  row_sound (r:=⟨461799422,false,[(10,0)]⟩)
    (pushSound (k:=(428243966,true)) (emptySound) step8175) (by decide +kernel)

theorem step8277 : meaning (17633804286,false) :=
  row_sound (r:=⟨17633804286,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step8278 : meaning (310802430,false) :=
  row_sound (r:=⟨310802430,false,[(7,0)]⟩)
    (pushSound (k:=(145278,true)) (emptySound) step917) (by decide +kernel)

theorem step8279 : meaning (444891134,false) :=
  row_sound (r:=⟨444891134,false,[(13,0)]⟩)
    (pushSound (k:=(176447486,true)) (emptySound) step6516) (by decide +kernel)

theorem step8280 : meaning (444760062,false) :=
  row_sound (r:=⟨444760062,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8281 : meaning (436633598,false) :=
  row_sound (r:=⟨436633598,false,[(10,0)]⟩)
    (pushSound (k:=(403078142,true)) (emptySound) step7762) (by decide +kernel)

theorem step8282 : meaning (411467774,false) :=
  row_sound (r:=⟨411467774,false,[(8,0)]⟩)
    (pushSound (k:=(425726,true)) (emptySound) step4057) (by decide +kernel)

theorem step8283 : meaning (310804478,false) :=
  row_sound (r:=⟨310804478,false,[(10,0)]⟩)
    (pushSound (k:=(277249022,true)) (emptySound) step4713) (by decide +kernel)

theorem step8284 : meaning (142769150,false) :=
  row_sound (r:=⟨142769150,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step8285 : meaning (143031294,true) :=
  row_sound (r:=⟨143031294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(23,14),(27,15)]⟩)
    (pushSound (k:=(8813566,false)) (pushSound (k:=(134642686,false)) (pushSound (k:=(142769150,false)) (pushSound (k:=(8682494,false)) (pushSound (k:=(143014910,false)) (pushSound (k:=(134634494,false)) (pushSound (k:=(8809470,false)) (pushSound (k:=(8811518,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(277374,false)) (pushSound (k:=(8547262,false)) (pushSound (k:=(8813534,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step6703) step4697) step3739) step3837) RootLocalSteps.step274) step1238) step4698) step6203) step6423) step5320) step8284) step7761) step4712) (by decide +kernel)

theorem step8286 : meaning (176586750,false) :=
  row_sound (r:=⟨176586750,false,[(10,0)]⟩)
    (pushSound (k:=(143031294,true)) (emptySound) step8285) (by decide +kernel)

theorem step8287 : meaning (445022206,true) :=
  row_sound (r:=⟨445022206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(23,15),(25,16),(27,17),(28,18)]⟩)
    (pushSound (k:=(176586750,false)) (pushSound (k:=(310804478,false)) (pushSound (k:=(411467774,false)) (pushSound (k:=(436633598,false)) (pushSound (k:=(444760062,false)) (pushSound (k:=(444891134,false)) (pushSound (k:=(176570366,false)) (pushSound (k:=(176578558,false)) (pushSound (k:=(42364926,false)) (pushSound (k:=(310802430,false)) (pushSound (k:=(411466750,false)) (pushSound (k:=(8551934,false)) (pushSound (k:=(33980158,false)) (pushSound (k:=(33963902,false)) (pushSound (k:=(8548286,false)) (pushSound (k:=(277248990,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step4696) step6453) step3746) step4063) step4596) step8172) step8278) step6708) step6517) step6421) step8279) step8280) step8281) step8282) step8283) step8286) (by decide +kernel)

theorem step8288 : meaning (17625415678,false) :=
  row_sound (r:=⟨17625415678,false,[(19,0)]⟩)
    (pushSound (k:=(445022206,true)) (emptySound) step8287) (by decide +kernel)

theorem step8289 : meaning (567364452350,false) :=
  row_sound (r:=⟨567364452350,false,[(12,0)]⟩)
    (pushSound (k:=(9334782,true)) (emptySound) step6472) (by decide +kernel)

theorem step8290 : meaning (567263789054,false) :=
  row_sound (r:=⟨567263789054,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step8291 : meaning (193355774,false) :=
  row_sound (r:=⟨193355774,false,[(14,0)]⟩)
    (pushSound (k:=(59121662,true)) (emptySound) step6675) (by decide +kernel)

theorem step8292 : meaning (193347582,false) :=
  row_sound (r:=⟨193347582,false,[(12,0)]⟩)
    (pushSound (k:=(42348542,true)) (emptySound) step6397) (by decide +kernel)

theorem step8293 : meaning (193232894,false) :=
  row_sound (r:=⟨193232894,false,[(11,0)]⟩)
    (pushSound (k:=(59013118,true)) (emptySound) step1296) (by decide +kernel)

theorem step8294 : meaning (193101822,false) :=
  row_sound (r:=⟨193101822,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8295 : meaning (184975358,false) :=
  row_sound (r:=⟨184975358,false,[(11,0)]⟩)
    (pushSound (k:=(50755582,true)) (emptySound) step987) (by decide +kernel)

theorem step8296 : meaning (159809534,false) :=
  row_sound (r:=⟨159809534,false,[(8,0)]⟩)
    (pushSound (k:=(425726,true)) (emptySound) step4057) (by decide +kernel)

theorem step8297 : meaning (193363966,true) :=
  row_sound (r:=⟨193363966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(23,15),(24,16),(25,17),(27,18)]⟩)
    (pushSound (k:=(59146238,false)) (pushSound (k:=(159809534,false)) (pushSound (k:=(176586750,false)) (pushSound (k:=(184975358,false)) (pushSound (k:=(193101822,false)) (pushSound (k:=(193232894,false)) (pushSound (k:=(193347582,false)) (pushSound (k:=(193355774,false)) (pushSound (k:=(42364926,false)) (pushSound (k:=(59144190,false)) (pushSound (k:=(159808510,false)) (pushSound (k:=(8551934,false)) (pushSound (k:=(33980158,false)) (pushSound (k:=(50741118,false)) (pushSound (k:=(8548286,false)) (pushSound (k:=(8813534,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step6703) step6453) step6376) step4063) step4596) step8174) step6707) step6708) step8291) step8292) step8293) step8294) step8295) step8286) step8296) step6714) (by decide +kernel)

theorem step8298 : meaning (567129571326,false) :=
  row_sound (r:=⟨567129571326,false,[(19,0)]⟩)
    (pushSound (k:=(193363966,true)) (emptySound) step8297) (by decide +kernel)

theorem step8299 : meaning (428768254,false) :=
  row_sound (r:=⟨428768254,false,[(18,0)]⟩)
    (pushSound (k:=(160070654,true)) (emptySound) step6187) (by decide +kernel)

theorem step8300 : meaning (193871870,false) :=
  row_sound (r:=⟨193871870,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step8301 : meaning (453935102,false) :=
  row_sound (r:=⟨453935102,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step8302 : meaning (445546494,false) :=
  row_sound (r:=⟨445546494,false,[(19,0)]⟩)
    (pushSound (k:=(445022206,true)) (emptySound) step8287) (by decide +kernel)

theorem step8303 : meaning (428769278,false) :=
  row_sound (r:=⟨428769278,false,[(12,0)]⟩)
    (pushSound (k:=(9334782,true)) (emptySound) step6472) (by decide +kernel)

theorem step8304 : meaning (328105982,false) :=
  row_sound (r:=⟨328105982,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step8305 : meaning (193888254,false) :=
  row_sound (r:=⟨193888254,false,[(19,0)]⟩)
    (pushSound (k:=(193363966,true)) (emptySound) step8297) (by decide +kernel)

theorem step8306 : meaning (462323710,true) :=
  row_sound (r:=⟨462323710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(23,16),(24,17),(25,18),(27,19),(28,20)]⟩)
    (pushSound (k:=(193888254,false)) (pushSound (k:=(328105982,false)) (pushSound (k:=(428769278,false)) (pushSound (k:=(445546494,false)) (pushSound (k:=(453935102,false)) (pushSound (k:=(461799422,false)) (pushSound (k:=(462061566,false)) (pushSound (k:=(462192638,false)) (pushSound (k:=(193871870,false)) (pushSound (k:=(193880062,false)) (pushSound (k:=(42889214,false)) (pushSound (k:=(328103934,false)) (pushSound (k:=(428768254,false)) (pushSound (k:=(277511678,false)) (pushSound (k:=(168722174,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(294550494,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step6175) step6173) step6663) step4100) step6686) step8299) step3102) step6473) step8273) step8300) step8275) step6645) step8276) step8301) step8302) step8303) step8304) step8305) (by decide +kernel)

theorem step8307 : meaning (550218137598,false) :=
  row_sound (r:=⟨550218137598,false,[(39,0)]⟩)
    (pushSound (k:=(462323710,true)) (emptySound) step8306) (by decide +kernel)

theorem step8308 : meaning (17642192894,false) :=
  row_sound (r:=⟨17642192894,false,[(34,0)]⟩)
    (pushSound (k:=(462323710,true)) (emptySound) step8306) (by decide +kernel)

theorem step8309 : meaning (567398006782,true) :=
  row_sound (r:=⟨567398006782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(23,16),(24,17),(25,18),(27,19),(28,20),(34,21),(39,22)]⟩)
    (pushSound (k:=(17642192894,false)) (pushSound (k:=(550218137598,false)) (pushSound (k:=(567129571326,false)) (pushSound (k:=(567263789054,false)) (pushSound (k:=(567364452350,false)) (pushSound (k:=(17625415678,false)) (pushSound (k:=(17633804286,false)) (pushSound (k:=(461799422,false)) (pushSound (k:=(462061566,false)) (pushSound (k:=(462192638,false)) (pushSound (k:=(549949685758,false)) (pushSound (k:=(193880062,false)) (pushSound (k:=(42889214,false)) (pushSound (k:=(567263787006,false)) (pushSound (k:=(17608637438,false)) (pushSound (k:=(277511678,false)) (pushSound (k:=(168722174,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(294550494,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step6175) step6173) step6663) step4100) step6686) step6188) step8272) step6473) step8273) step8274) step8275) step6645) step8276) step8277) step8288) step8289) step8290) step8298) step8307) step8308) (by decide +kernel)

theorem step8310 : meaning (601758793726,false) :=
  row_sound (r:=⟨601758793726,false,[(20,0)]⟩)
    (pushSound (k:=(567398006782,true)) (emptySound) step8309) (by decide +kernel)

theorem step8311 : meaning (831421406,false) :=
  row_sound (r:=⟨831421406,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8312 : meaning (965639166,false) :=
  row_sound (r:=⟨965639166,false,[(19,0)]⟩)
    (pushSound (k:=(428243966,true)) (emptySound) step8175) (by decide +kernel)

theorem step8313 : meaning (35225761790,false) :=
  row_sound (r:=⟨35225761790,false,[(17,0)]⟩)
    (pushSound (k:=(34957195262,true)) (emptySound) step1088) (by decide +kernel)

theorem step8314 : meaning (194920446,false) :=
  row_sound (r:=⟨194920446,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step8315 : meaning (999718910,false) :=
  row_sound (r:=⟨999718910,false,[(9,0)]⟩)
    (pushSound (k:=(546471422,true)) (emptySound) step4598) (by decide +kernel)

theorem step8316 : meaning (999194622,false) :=
  row_sound (r:=⟨999194622,false,[(12,0)]⟩)
    (pushSound (k:=(579760126,true)) (emptySound) step7690) (by decide +kernel)

theorem step8317 : meaning (35351592958,false) :=
  row_sound (r:=⟨35351592958,false,[(12,0)]⟩)
    (pushSound (k:=(572420094,true)) (emptySound) step7725) (by decide +kernel)

theorem step8318 : meaning (35343204350,false) :=
  row_sound (r:=⟨35343204350,false,[(17,0)]⟩)
    (pushSound (k:=(35343073278,true)) (emptySound) step8193) (by decide +kernel)

theorem step8319 : meaning (554597342,false) :=
  row_sound (r:=⟨554597342,false,[(14,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step8320 : meaning (152977278,false) :=
  row_sound (r:=⟨152977278,false,[(18,0)]⟩)
    (pushSound (k:=(152715134,true)) (emptySound) step3770) (by decide +kernel)

theorem step8321 : meaning (807042558,false) :=
  row_sound (r:=⟨807042558,false,[(20,0)]⟩)
    (pushSound (k:=(269123070,true)) (emptySound) step7749) (by decide +kernel)

theorem step8322 : meaning (537553918,false) :=
  row_sound (r:=⟨537553918,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step8323 : meaning (554204158,false) :=
  row_sound (r:=⟨554204158,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step8324 : meaning (151157758,false) :=
  row_sound (r:=⟨151157758,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step8325 : meaning (671775742,false) :=
  row_sound (r:=⟨671775742,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step8326 : meaning (688552958,true) :=
  row_sound (r:=⟨688552958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(24,14),(27,15),(29,16)]⟩)
    (pushSound (k:=(151682046,false)) (pushSound (k:=(554335230,false)) (pushSound (k:=(671775742,false)) (pushSound (k:=(151157758,false)) (pushSound (k:=(554204158,false)) (pushSound (k:=(134888446,false)) (pushSound (k:=(151673854,false)) (pushSound (k:=(537553918,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(162302,false)) (pushSound (k:=(134904574,false)) (pushSound (k:=(539518,false)) (pushSound (k:=(682942,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) RootLocalSteps.step92) step4646) step3717) step4010) step4563) step1384) step8322) step6182) step6323) step8323) step8324) step8325) step4660) step6185) (by decide +kernel)

theorem step8327 : meaning (957250558,false) :=
  row_sound (r:=⟨957250558,false,[(18,0)]⟩)
    (pushSound (k:=(688552958,true)) (emptySound) step8326) (by decide +kernel)

theorem step8328 : meaning (35183818750,false) :=
  row_sound (r:=⟨35183818750,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step8329 : meaning (152985598,false) :=
  row_sound (r:=⟨152985598,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8330 : meaning (152977406,false) :=
  row_sound (r:=⟨152977406,false,[(5,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step8331 : meaning (35317907454,false) :=
  row_sound (r:=⟨35317907454,false,[(24,0)]⟩)
    (pushSound (k:=(35301130238,true)) (emptySound) step8216) (by decide +kernel)

theorem step8332 : meaning (35317776382,false) :=
  row_sound (r:=⟨35317776382,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8333 : meaning (957775870,false) :=
  row_sound (r:=⟨957775870,false,[(7,0)]⟩)
    (pushSound (k:=(152452990,true)) (emptySound) step3764) (by decide +kernel)

theorem step8334 : meaning (957251582,false) :=
  row_sound (r:=⟨957251582,false,[(9,0)]⟩)
    (pushSound (k:=(269123070,true)) (emptySound) step7749) (by decide +kernel)

theorem step8335 : meaning (35301261310,false) :=
  row_sound (r:=⟨35301261310,false,[(17,0)]⟩)
    (pushSound (k:=(35301130238,true)) (emptySound) step8216) (by decide +kernel)

theorem step8336 : meaning (1982078,false) :=
  row_sound (r:=⟨1982078,false,[(5,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) FiniteStrategy.ThirteenCert.step32) (by decide +kernel)

theorem step8337 : meaning (17702782,false) :=
  row_sound (r:=⟨17702782,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step8338 : meaning (17710974,false) :=
  row_sound (r:=⟨17710974,false,[(11,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step8339 : meaning (18759550,true) :=
  row_sound (r:=⟨18759550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(11,8),(12,9),(13,10),(17,11),(18,12),(19,13),(20,14),(24,15)]⟩)
    (pushSound (k:=(1982334,false)) (pushSound (k:=(17710974,false)) (pushSound (k:=(18235262,false)) (pushSound (k:=(18497406,false)) (pushSound (k:=(1851262,false)) (pushSound (k:=(17702782,false)) (pushSound (k:=(1453950,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(1719678,false)) (pushSound (k:=(1982078,false)) (pushSound (k:=(134974,false)) (pushSound (k:=(273246,false)) (pushSound (k:=(140910,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step58) step450) step3688) FiniteStrategy.ThirteenCert.step76) step8336) RootLocalSteps.step496) step3707) step791) step3748) step8337) step5523) step3769) step3763) step8338) step7449) (by decide +kernel)

theorem step8340 : meaning (35183820798,false) :=
  row_sound (r:=⟨35183820798,false,[(7,0)]⟩)
    (pushSound (k:=(18759550,true)) (emptySound) step8339) (by decide +kernel)

theorem step8341 : meaning (35049603070,false) :=
  row_sound (r:=⟨35049603070,false,[(9,0)]⟩)
    (pushSound (k:=(538607102,true)) (emptySound) step7462) (by decide +kernel)

theorem step8342 : meaning (34781167614,false) :=
  row_sound (r:=⟨34781167614,false,[(12,0)]⟩)
    (pushSound (k:=(1994750,true)) (emptySound) step7412) (by decide +kernel)

theorem step8343 : meaning (822901758,false) :=
  row_sound (r:=⟨822901758,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step8344 : meaning (555513854,false) :=
  row_sound (r:=⟨555513854,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step8345 : meaning (152854526,false) :=
  row_sound (r:=⟨152854526,false,[(20,0)]⟩)
    (pushSound (k:=(151805950,true)) (emptySound) step5261) (by decide +kernel)

theorem step8346 : meaning (152846334,false) :=
  row_sound (r:=⟨152846334,false,[(12,0)]⟩)
    (pushSound (k:=(1847294,true)) (emptySound) step5521) (by decide +kernel)

theorem step8347 : meaning (957906942,false) :=
  row_sound (r:=⟨957906942,false,[(12,0)]⟩)
    (pushSound (k:=(1601534,true)) (emptySound) step5383) (by decide +kernel)

theorem step8348 : meaning (957644798,false) :=
  row_sound (r:=⟨957644798,false,[(12,0)]⟩)
    (pushSound (k:=(1339390,true)) (emptySound) step6078) (by decide +kernel)

theorem step8349 : meaning (823951358,false) :=
  row_sound (r:=⟨823951358,false,[(24,0)]⟩)
    (pushSound (k:=(807174142,true)) (emptySound) step7885) (by decide +kernel)

theorem step8350 : meaning (537689086,false) :=
  row_sound (r:=⟨537689086,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step8351 : meaning (672694270,false) :=
  row_sound (r:=⟨672694270,false,[(12,0)]⟩)
    (pushSound (k:=(1601534,true)) (emptySound) step5383) (by decide +kernel)

theorem step8352 : meaning (672432126,false) :=
  row_sound (r:=⟨672432126,false,[(12,0)]⟩)
    (pushSound (k:=(1339390,true)) (emptySound) step6078) (by decide +kernel)

theorem step8353 : meaning (672956414,true) :=
  row_sound (r:=⟨672956414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(27,16),(29,17)]⟩)
    (pushSound (k:=(136085502,false)) (pushSound (k:=(538738686,false)) (pushSound (k:=(671907838,false)) (pushSound (k:=(672432126,false)) (pushSound (k:=(672694270,false)) (pushSound (k:=(136069118,false)) (pushSound (k:=(136077310,false)) (pushSound (k:=(1863678,false)) (pushSound (k:=(538736638,false)) (pushSound (k:=(537689086,false)) (pushSound (k:=(538476030,false)) (pushSound (k:=(136085246,false)) (pushSound (k:=(136068990,false)) (pushSound (k:=(1601470,false)) (pushSound (k:=(818142,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4930) step5379) step5534) step4173) step7459) step8350) step7882) step5389) step6074) step5537) step8351) step8352) step5298) step7883) step6084) (by decide +kernel)

theorem step8354 : meaning (689733630,false) :=
  row_sound (r:=⟨689733630,false,[(24,0)]⟩)
    (pushSound (k:=(672956414,true)) (emptySound) step8353) (by decide +kernel)

theorem step8355 : meaning (421298174,false) :=
  row_sound (r:=⟨421298174,false,[(5,0)]⟩)
    (pushSound (k:=(17595358,true)) (emptySound) step4931) (by decide +kernel)

theorem step8356 : meaning (958169086,true) :=
  row_sound (r:=⟨958169086,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(18,13),(19,14),(20,15),(24,16),(27,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(421298174,false)) (pushSound (k:=(689733630,false)) (pushSound (k:=(823951358,false)) (pushSound (k:=(941391870,false)) (pushSound (k:=(957120510,false)) (pushSound (k:=(957644798,false)) (pushSound (k:=(957906942,false)) (pushSound (k:=(152846334,false)) (pushSound (k:=(152854526,false)) (pushSound (k:=(1863678,false)) (pushSound (k:=(555513854,false)) (pushSound (k:=(822901758,false)) (pushSound (k:=(806911486,false)) (pushSound (k:=(404520702,false)) (pushSound (k:=(136068990,false)) (pushSound (k:=(1601470,false)) (pushSound (k:=(554466270,false)) (pushSound (k:=(290542,false)) (pushSound (k:=(28086,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4922) step3607) step4932) step5379) step5534) step4036) step5695) step8343) step8344) step5389) step8345) step8346) step8347) step8348) step5262) step7886) step8349) step8354) step8355) (by decide +kernel)

theorem step8357 : meaning (958300158,false) :=
  row_sound (r:=⟨958300158,false,[(17,0)]⟩)
    (pushSound (k:=(958169086,true)) (emptySound) step8356) (by decide +kernel)

theorem step8358 : meaning (35318038526,true) :=
  row_sound (r:=⟨35318038526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(24,17),(27,18),(28,19),(29,20),(35,21)]⟩)
    (pushSound (k:=(958300158,false)) (pushSound (k:=(34781167614,false)) (pushSound (k:=(35049603070,false)) (pushSound (k:=(35183820798,false)) (pushSound (k:=(35301261310,false)) (pushSound (k:=(957251582,false)) (pushSound (k:=(957775870,false)) (pushSound (k:=(35317776382,false)) (pushSound (k:=(35317907454,false)) (pushSound (k:=(152977406,false)) (pushSound (k:=(152985598,false)) (pushSound (k:=(538865662,false)) (pushSound (k:=(35183818750,false)) (pushSound (k:=(957250558,false)) (pushSound (k:=(807042558,false)) (pushSound (k:=(34764390142,false)) (pushSound (k:=(152977278,false)) (pushSound (k:=(1732542,false)) (pushSound (k:=(554597342,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3614) step8319) step4868) step8320) step8197) step8321) step8327) step8328) step7413) step8329) step8330) step8331) step8332) step8333) step8334) step8335) step8340) step8341) step8342) step8357) (by decide +kernel)

theorem step8359 : meaning (35326427134,false) :=
  row_sound (r:=⟨35326427134,false,[(23,0)]⟩)
    (pushSound (k:=(35318038526,true)) (emptySound) step8358) (by decide +kernel)

theorem step8360 : meaning (52313982,false) :=
  row_sound (r:=⟨52313982,false,[(25,0)]⟩)
    (pushSound (k:=(18759550,true)) (emptySound) step8339) (by decide +kernel)

theorem step8361 : meaning (34688890878,false) :=
  row_sound (r:=⟨34688890878,false,[(19,0)]⟩)
    (pushSound (k:=(328628222,true)) (emptySound) step1312) (by decide +kernel)

theorem step8362 : meaning (34403676158,false) :=
  row_sound (r:=⟨34403676158,false,[(13,0)]⟩)
    (pushSound (k:=(10375166,true)) (emptySound) step7392) (by decide +kernel)

theorem step8363 : meaning (60710910,false) :=
  row_sound (r:=⟨60710910,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8364 : meaning (60702718,false) :=
  row_sound (r:=⟨60702718,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step8365 : meaning (34688630782,false) :=
  row_sound (r:=⟨34688630782,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8366 : meaning (328630270,false) :=
  row_sound (r:=⟨328630270,false,[(11,0)]⟩)
    (pushSound (k:=(328628222,true)) (emptySound) step1312) (by decide +kernel)

theorem step8367 : meaning (17726430,false) :=
  row_sound (r:=⟨17726430,false,[(14,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step8368 : meaning (17726462,false) :=
  row_sound (r:=⟨17726462,false,[(18,0)]⟩)
    (pushSound (k:=(17464318,true)) (emptySound) step4659) (by decide +kernel)

theorem step8369 : meaning (52322302,false) :=
  row_sound (r:=⟨52322302,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step8370 : meaning (52314110,false) :=
  row_sound (r:=⟨52314110,false,[(5,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step8371 : meaning (34411937790,false) :=
  row_sound (r:=⟨34411937790,false,[(5,0)]⟩)
    (pushSound (k:=(17595358,true)) (emptySound) step4931) (by decide +kernel)

theorem step8372 : meaning (34411806718,false) :=
  row_sound (r:=⟨34411806718,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8373 : meaning (51806206,false) :=
  row_sound (r:=⟨51806206,false,[(9,0)]⟩)
    (pushSound (k:=(1211902,true)) (emptySound) step4584) (by decide +kernel)

theorem step8374 : meaning (51281918,false) :=
  row_sound (r:=⟨51281918,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step8375 : meaning (35545086,false) :=
  row_sound (r:=⟨35545086,false,[(18,0)]⟩)
    (pushSound (k:=(35282942,true)) (emptySound) FiniteStrategy.ThirteenCert.step2440) (by decide +kernel)

theorem step8376 : meaning (35536894,false) :=
  row_sound (r:=⟨35536894,false,[(5,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step8377 : meaning (35291134,false) :=
  row_sound (r:=⟨35291134,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8378 : meaning (35028990,false) :=
  row_sound (r:=⟨35028990,false,[(9,0)]⟩)
    (pushSound (k:=(1211902,true)) (emptySound) step4584) (by decide +kernel)

theorem step8379 : meaning (34504702,false) :=
  row_sound (r:=⟨34504702,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step8380 : meaning (1998846,false) :=
  row_sound (r:=⟨1998846,false,[(12,0)]⟩)
    (pushSound (k:=(1994750,true)) (emptySound) step7412) (by decide +kernel)

theorem step8381 : meaning (35553278,true) :=
  row_sound (r:=⟨35553278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(25,17)]⟩)
    (pushSound (k:=(1998846,false)) (pushSound (k:=(34504702,false)) (pushSound (k:=(35028990,false)) (pushSound (k:=(35291134,false)) (pushSound (k:=(35422206,false)) (pushSound (k:=(35536894,false)) (pushSound (k:=(35545086,false)) (pushSound (k:=(35549182,false)) (pushSound (k:=(35551230,false)) (pushSound (k:=(949246,false)) (pushSound (k:=(1736190,false)) (pushSound (k:=(35553022,false)) (pushSound (k:=(35536766,false)) (pushSound (k:=(35286974,false)) (pushSound (k:=(949214,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3614) step4737) step4889) step7076) step4196) step7461) step4722) step2986) step7433) step8375) step8376) step5770) step8377) step8378) step8379) step8380) (by decide +kernel)

theorem step8382 : meaning (34395291646,false) :=
  row_sound (r:=⟨34395291646,false,[(35,0)]⟩)
    (pushSound (k:=(35553278,true)) (emptySound) step8381) (by decide +kernel)

theorem step8383 : meaning (34378514430,false) :=
  row_sound (r:=⟨34378514430,false,[(7,0)]⟩)
    (pushSound (k:=(18759550,true)) (emptySound) step8339) (by decide +kernel)

theorem step8384 : meaning (52330494,false) :=
  row_sound (r:=⟨52330494,false,[(11,0)]⟩)
    (pushSound (k:=(52328446,true)) (emptySound) step2988) (by decide +kernel)

theorem step8385 : meaning (34412068862,true) :=
  row_sound (r:=⟨34412068862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(24,17),(25,18),(35,19)]⟩)
    (pushSound (k:=(52330494,false)) (pushSound (k:=(34378514430,false)) (pushSound (k:=(34395291646,false)) (pushSound (k:=(51281918,false)) (pushSound (k:=(51806206,false)) (pushSound (k:=(34411806718,false)) (pushSound (k:=(34411937790,false)) (pushSound (k:=(52314110,false)) (pushSound (k:=(52322302,false)) (pushSound (k:=(35549182,false)) (pushSound (k:=(34412066814,false)) (pushSound (k:=(17726462,false)) (pushSound (k:=(1736190,false)) (pushSound (k:=(35553022,false)) (pushSound (k:=(52313982,false)) (pushSound (k:=(35286974,false)) (pushSound (k:=(17726430,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3614) step8367) step4889) step8360) step4196) step7461) step8368) step3313) step7433) step8369) step8370) step8371) step8372) step8373) step8374) step8382) step8383) step8384) (by decide +kernel)

theorem step8386 : meaning (34680504318,false) :=
  row_sound (r:=⟨34680504318,false,[(28,0)]⟩)
    (pushSound (k:=(34412068862,true)) (emptySound) step8385) (by decide +kernel)

theorem step8387 : meaning (34672115710,false) :=
  row_sound (r:=⟨34672115710,false,[(11,0)]⟩)
    (pushSound (k:=(312375294,true)) (emptySound) step2398) (by decide +kernel)

theorem step8388 : meaning (34655338494,false) :=
  row_sound (r:=⟨34655338494,false,[(7,0)]⟩)
    (pushSound (k:=(18759550,true)) (emptySound) step8339) (by decide +kernel)

theorem step8389 : meaning (34420457470,false) :=
  row_sound (r:=⟨34420457470,false,[(9,0)]⟩)
    (pushSound (k:=(10124798,true)) (emptySound) step7467) (by decide +kernel)

theorem step8390 : meaning (270171646,false) :=
  row_sound (r:=⟨270171646,false,[(19,0)]⟩)
    (pushSound (k:=(1211902,true)) (emptySound) step4584) (by decide +kernel)

theorem step8391 : meaning (320634878,false) :=
  row_sound (r:=⟨320634878,false,[(5,0)]⟩)
    (pushSound (k:=(17595358,true)) (emptySound) step4931) (by decide +kernel)

theorem step8392 : meaning (320503806,false) :=
  row_sound (r:=⟨320503806,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step8393 : meaning (320241662,false) :=
  row_sound (r:=⟨320241662,false,[(9,0)]⟩)
    (pushSound (k:=(1211902,true)) (emptySound) step4584) (by decide +kernel)

theorem step8394 : meaning (319717374,false) :=
  row_sound (r:=⟨319717374,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step8395 : meaning (303988734,false) :=
  row_sound (r:=⟨303988734,false,[(10,0)]⟩)
    (pushSound (k:=(269384702,true)) (emptySound) step6208) (by decide +kernel)

theorem step8396 : meaning (287211518,false) :=
  row_sound (r:=⟨287211518,false,[(7,0)]⟩)
    (pushSound (k:=(18759550,true)) (emptySound) step8339) (by decide +kernel)

theorem step8397 : meaning (320765950,true) :=
  row_sound (r:=⟨320765950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(24,17),(25,18),(28,19)]⟩)
    (pushSound (k:=(52330494,false)) (pushSound (k:=(287211518,false)) (pushSound (k:=(303988734,false)) (pushSound (k:=(319717374,false)) (pushSound (k:=(320241662,false)) (pushSound (k:=(320503806,false)) (pushSound (k:=(320634878,false)) (pushSound (k:=(52314110,false)) (pushSound (k:=(52322302,false)) (pushSound (k:=(35549182,false)) (pushSound (k:=(320763902,false)) (pushSound (k:=(286161918,false)) (pushSound (k:=(270171646,false)) (pushSound (k:=(303988478,false)) (pushSound (k:=(52313982,false)) (pushSound (k:=(35286974,false)) (pushSound (k:=(17726430,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(1207734,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4561) step3614) step8367) step4889) step8360) step4150) step8390) step6694) step1391) step7433) step8369) step8370) step8391) step8392) step8393) step8394) step8395) step8396) step8384) (by decide +kernel)

theorem step8398 : meaning (329154558,false) :=
  row_sound (r:=⟨329154558,false,[(23,0)]⟩)
    (pushSound (k:=(320765950,true)) (emptySound) step8397) (by decide +kernel)

theorem step8399 : meaning (34688892926,true) :=
  row_sound (r:=⟨34688892926,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(24,18),(25,19),(28,20),(35,21)]⟩)
    (pushSound (k:=(329154558,false)) (pushSound (k:=(34420457470,false)) (pushSound (k:=(34655338494,false)) (pushSound (k:=(34672115710,false)) (pushSound (k:=(34680504318,false)) (pushSound (k:=(328105982,false)) (pushSound (k:=(328630270,false)) (pushSound (k:=(34688630782,false)) (pushSound (k:=(34688761854,false)) (pushSound (k:=(60702718,false)) (pushSound (k:=(60710910,false)) (pushSound (k:=(34403676158,false)) (pushSound (k:=(34688890878,false)) (pushSound (k:=(294550526,false)) (pushSound (k:=(278560254,false)) (pushSound (k:=(303988478,false)) (pushSound (k:=(52313982,false)) (pushSound (k:=(43675582,false)) (pushSound (k:=(294550494,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step6175) step7332) step8360) step4150) step7804) step6696) step8361) step8362) step8363) step8364) step5988) step8365) step8366) step8304) step8386) step8387) step8388) step8389) step8398) (by decide +kernel)

theorem step8400 : meaning (35225763838,false) :=
  row_sound (r:=⟨35225763838,false,[(29,0)]⟩)
    (pushSound (k:=(34688892926,true)) (emptySound) step8399) (by decide +kernel)

theorem step8401 : meaning (35091546110,false) :=
  row_sound (r:=⟨35091546110,false,[(10,0)]⟩)
    (pushSound (k:=(697203710,true)) (emptySound) step8267) (by decide +kernel)

theorem step8402 : meaning (34823110654,false) :=
  row_sound (r:=⟨34823110654,false,[(20,0)]⟩)
    (pushSound (k:=(462323710,true)) (emptySound) step8306) (by decide +kernel)

theorem step8403 : meaning (1000243198,false) :=
  row_sound (r:=⟨1000243198,false,[(8,0)]⟩)
    (pushSound (k:=(438206206,true)) (emptySound) step4288) (by decide +kernel)

theorem step8404 : meaning (35359981566,true) :=
  row_sound (r:=⟨35359981566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(24,18),(25,19),(27,20),(28,21),(29,22),(35,23)]⟩)
    (pushSound (k:=(1000243198,false)) (pushSound (k:=(34823110654,false)) (pushSound (k:=(35091546110,false)) (pushSound (k:=(35225763838,false)) (pushSound (k:=(35326427134,false)) (pushSound (k:=(35343204350,false)) (pushSound (k:=(35351592958,false)) (pushSound (k:=(999194622,false)) (pushSound (k:=(999718910,false)) (pushSound (k:=(35359719422,false)) (pushSound (k:=(35359850494,false)) (pushSound (k:=(194920446,false)) (pushSound (k:=(194928638,false)) (pushSound (k:=(34940547070,false)) (pushSound (k:=(35225761790,false)) (pushSound (k:=(965639166,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(34797944574,false)) (pushSound (k:=(186531710,false)) (pushSound (k:=(34940284862,false)) (pushSound (k:=(831421406,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step8311) step7075) step3781) step4289) step6893) step8312) step8313) step8178) step8179) step8314) step8181) step8182) step8315) step8316) step8317) step8318) step8359) step8400) step8401) step8402) step8403) (by decide +kernel)

theorem step8405 : meaning (585115795454,false) :=
  row_sound (r:=⟨585115795454,false,[(39,0)]⟩)
    (pushSound (k:=(35359981566,true)) (emptySound) step8404) (by decide +kernel)

theorem step8406 : meaning (567935926270,false) :=
  row_sound (r:=⟨567935926270,false,[(8,0)]⟩)
    (pushSound (k:=(438206206,true)) (emptySound) step4288) (by decide +kernel)

theorem step8407 : meaning (52539850750,false) :=
  row_sound (r:=⟨52539850750,false,[(34,0)]⟩)
    (pushSound (k:=(35359981566,true)) (emptySound) step8404) (by decide +kernel)

theorem step8408 : meaning (602295664638,true) :=
  row_sound (r:=⟨602295664638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(23,17),(24,18),(25,19),(27,20),(28,21),(29,22),(34,23),(35,24),(39,25)]⟩)
    (pushSound (k:=(52539850750,false)) (pushSound (k:=(567935926270,false)) (pushSound (k:=(585115795454,false)) (pushSound (k:=(601758793726,false)) (pushSound (k:=(602027229182,false)) (pushSound (k:=(602161446910,false)) (pushSound (k:=(602262110206,false)) (pushSound (k:=(52523073534,false)) (pushSound (k:=(52531462142,false)) (pushSound (k:=(567934877694,false)) (pushSound (k:=(550755532798,false)) (pushSound (k:=(35359719422,false)) (pushSound (k:=(35359850494,false)) (pushSound (k:=(567130603518,false)) (pushSound (k:=(194928638,false)) (pushSound (k:=(34940547070,false)) (pushSound (k:=(602161444862,false)) (pushSound (k:=(567901322238,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(34797944574,false)) (pushSound (k:=(17366400894,false)) (pushSound (k:=(34940284862,false)) (pushSound (k:=(567767104478,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3614) step8168) step7075) step3771) step4289) step6893) step8176) step8177) step8178) step8179) step8180) step8181) step8182) step8183) step8184) step8185) step8194) step8248) step8260) step8271) step8310) step8405) step8406) step8407) (by decide +kernel)

theorem step8409 : meaning (563560839020542,false) :=
  row_sound (r:=⟨563560839020542,false,[(33,0)]⟩)
    (pushSound (k:=(602295664638,true)) (emptySound) step8408) (by decide +kernel)

theorem step8410 : meaning (37509118,false) :=
  row_sound (r:=⟨37509118,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step8411 : meaning (34380462078,false) :=
  row_sound (r:=⟨34380462078,false,[(9,0)]⟩)
    (pushSound (k:=(2635262,true)) (emptySound) step827) (by decide +kernel)

theorem step8412 : meaning (34411935742,false) :=
  row_sound (r:=⟨34411935742,false,[(18,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step8413 : meaning (34380478462,false) :=
  row_sound (r:=⟨34380478462,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step8414 : meaning (20723710,false) :=
  row_sound (r:=⟨20723710,false,[(9,0)]⟩)
    (pushSound (k:=(2635262,true)) (emptySound) step827) (by decide +kernel)

theorem step8415 : meaning (20740094,false) :=
  row_sound (r:=⟨20740094,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step8416 : meaning (54294526,true) :=
  row_sound (r:=⟨54294526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(24,16),(25,17)]⟩)
    (pushSound (k:=(20740094,false)) (pushSound (k:=(37517310,false)) (pushSound (k:=(52197374,false)) (pushSound (k:=(53245950,false)) (pushSound (k:=(53770238,false)) (pushSound (k:=(54032382,false)) (pushSound (k:=(20723710,false)) (pushSound (k:=(37509118,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(17593342,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(17593310,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2014) step81) step132) step257) step884) step1389) step1197) step8410) step8414) step899) step1170) step1820) step1082) step1210) step8415) (by decide +kernel)

theorem step8417 : meaning (68773771262,false) :=
  row_sound (r:=⟨68773771262,false,[(36,0)]⟩)
    (pushSound (k:=(54294526,true)) (emptySound) step8416) (by decide +kernel)

theorem step8418 : meaning (34414032894,false) :=
  row_sound (r:=⟨34414032894,false,[(35,0)]⟩)
    (pushSound (k:=(54294526,true)) (emptySound) step8416) (by decide +kernel)

theorem step8419 : meaning (103133509630,true) :=
  row_sound (r:=⟨103133509630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(18,12),(19,13),(20,14),(21,15),(24,16),(25,17),(35,18),(36,19)]⟩)
    (pushSound (k:=(34414032894,false)) (pushSound (k:=(68773771262,false)) (pushSound (k:=(34380478462,false)) (pushSound (k:=(68756994046,false)) (pushSound (k:=(34411935742,false)) (pushSound (k:=(53245950,false)) (pushSound (k:=(53770238,false)) (pushSound (k:=(54032382,false)) (pushSound (k:=(34380462078,false)) (pushSound (k:=(37509118,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(17593342,false)) (pushSound (k:=(2651646,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(17593310,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2014) step81) step132) step257) step884) step1389) step1197) step8410) step8411) step899) step1170) step1820) step8412) step7149) step8413) step8417) step8418) (by decide +kernel)

theorem step8420 : meaning (103670380542,false) :=
  row_sound (r:=⟨103670380542,false,[(29,0)]⟩)
    (pushSound (k:=(103133509630,true)) (emptySound) step8419) (by decide +kernel)

theorem step8421 : meaning (54009854,false) :=
  row_sound (r:=⟨54009854,false,[(10,0)]⟩)
    (pushSound (k:=(2628606,true)) (emptySound) FiniteStrategy.ThirteenCert.step942) (by decide +kernel)

theorem step8422 : meaning (187719678,false) :=
  row_sound (r:=⟨187719678,false,[(9,0)]⟩)
    (pushSound (k:=(3169790,true)) (emptySound) FiniteStrategy.ThirteenCert.step1813) (by decide +kernel)

theorem step8424 : meaning (171466750,false) :=
  row_sound (r:=⟨171466750,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) FiniteStrategy.ThirteenCert.step52) (by decide +kernel)

theorem step8425 : meaning (154689534,false) :=
  row_sound (r:=⟨154689534,false,[(20,0)]⟩)
    (pushSound (k:=(153640958,true)) (emptySound) step5245) (by decide +kernel)

theorem step8426 : meaning (54026238,false) :=
  row_sound (r:=⟨54026238,false,[(21,0)]⟩)
    (pushSound (k:=(51929086,true)) (emptySound) step5977) (by decide +kernel)

theorem step8427 : meaning (188243966,true) :=
  row_sound (r:=⟨188243966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(19,12),(20,13),(21,14),(24,15),(25,16),(27,17)]⟩)
    (pushSound (k:=(54026238,false)) (pushSound (k:=(154689534,false)) (pushSound (k:=(171466750,false)) (pushSound (k:=(186146814,false)) (pushSound (k:=(187195390,false)) (pushSound (k:=(187719678,false)) (pushSound (k:=(54009854,false)) (pushSound (k:=(3690494,false)) (pushSound (k:=(37246974,false)) (pushSound (k:=(19422206,false)) (pushSound (k:=(3694078,false)) (pushSound (k:=(135814910,false)) (pushSound (k:=(532350,false)) (pushSound (k:=(1068990,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step756) FiniteStrategy.ThirteenCert.step249) FiniteStrategy.ThirteenCert.step53) FiniteStrategy.ThirteenCert.step1435) FiniteStrategy.ThirteenCert.step1260) step4016) FiniteStrategy.ThirteenCert.step2499) FiniteStrategy.ThirteenCert.step1519) FiniteStrategy.ThirteenCert.step699) step5920) step8421) step8422) FiniteStrategy.ThirteenCert.step1530) FiniteStrategy.ThirteenCert.step2382) step8424) step8425) step8426) (by decide +kernel)

theorem step8428 : meaning (188506110,false) :=
  row_sound (r:=⟨188506110,false,[(18,0)]⟩)
    (pushSound (k:=(188243966,true)) (emptySound) step8427) (by decide +kernel)

theorem step8429 : meaning (20199422,false) :=
  row_sound (r:=⟨20199422,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step8430 : meaning (53747710,false) :=
  row_sound (r:=⟨53747710,false,[(8,0)]⟩)
    (pushSound (k:=(1318654,true)) (emptySound) step4981) (by decide +kernel)

theorem step8431 : meaning (187711486,false) :=
  row_sound (r:=⟨187711486,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step8432 : meaning (186925054,false) :=
  row_sound (r:=⟨186925054,false,[(24,0)]⟩)
    (pushSound (k:=(170147838,true)) (emptySound) step5467) (by decide +kernel)

theorem step8433 : meaning (34873342,false) :=
  row_sound (r:=⟨34873342,false,[(8,0)]⟩)
    (pushSound (k:=(1318654,true)) (emptySound) step4981) (by decide +kernel)

theorem step8434 : meaning (168837118,false) :=
  row_sound (r:=⟨168837118,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step8435 : meaning (135544830,false) :=
  row_sound (r:=⟨135544830,false,[(27,0)]⟩)
    (pushSound (k:=(1327102,true)) (emptySound) step5864) (by decide +kernel)

theorem step8436 : meaning (169099262,true) :=
  row_sound (r:=⟨169099262,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(18,12),(20,13),(25,14),(27,15)]⟩)
    (pushSound (k:=(34881534,false)) (pushSound (k:=(135544830,false)) (pushSound (k:=(168050686,false)) (pushSound (k:=(168837118,false)) (pushSound (k:=(34873342,false)) (pushSound (k:=(34877438,false)) (pushSound (k:=(1325054,false)) (pushSound (k:=(277502,false)) (pushSound (k:=(1064446,false)) (pushSound (k:=(1326846,false)) (pushSound (k:=(169099134,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(277470,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) step4684) step4792) step3741) step5861) RootLocalSteps.step427) step5323) step5862) step7429) step8433) step8434) step5413) step8435) step5761) (by decide +kernel)

theorem step8437 : meaning (185876478,false) :=
  row_sound (r:=⟨185876478,false,[(24,0)]⟩)
    (pushSound (k:=(169099262,true)) (emptySound) step8436) (by decide +kernel)

theorem step8438 : meaning (50610174,false) :=
  row_sound (r:=⟨50610174,false,[(24,0)]⟩)
    (pushSound (k:=(33832958,true)) (emptySound) step5331) (by decide +kernel)

theorem step8439 : meaning (52707326,true) :=
  row_sound (r:=⟨52707326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(18,12),(21,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(19152894,false)) (pushSound (k:=(35930110,false)) (pushSound (k:=(50610174,false)) (pushSound (k:=(52445182,false)) (pushSound (k:=(52699134,false)) (pushSound (k:=(35926014,false)) (pushSound (k:=(19150846,false)) (pushSound (k:=(2374654,false)) (pushSound (k:=(2113022,false)) (pushSound (k:=(2375422,false)) (pushSound (k:=(33832830,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(277470,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) step4684) step4792) step5319) step5458) step5400) step5449) step1019) step5460) step5582) step6788) step8438) step5466) step5853) (by decide +kernel)

theorem step8440 : meaning (53755902,false) :=
  row_sound (r:=⟨53755902,false,[(20,0)]⟩)
    (pushSound (k:=(52707326,true)) (emptySound) step8439) (by decide +kernel)

theorem step8441 : meaning (187973630,true) :=
  row_sound (r:=⟨187973630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(18,12),(20,13),(21,14),(24,15),(25,16),(27,17)]⟩)
    (pushSound (k:=(53755902,false)) (pushSound (k:=(154419198,false)) (pushSound (k:=(171196414,false)) (pushSound (k:=(185876478,false)) (pushSound (k:=(186925054,false)) (pushSound (k:=(187711486,false)) (pushSound (k:=(53747710,false)) (pushSound (k:=(36974590,false)) (pushSound (k:=(20199422,false)) (pushSound (k:=(2374654,false)) (pushSound (k:=(3161598,false)) (pushSound (k:=(3423998,false)) (pushSound (k:=(169099134,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(277470,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) step4684) step4792) step3741) step3931) RootLocalSteps.step476) step5449) step8429) step5453) step8430) step8431) step8432) step8437) step5468) step5556) step8440) (by decide +kernel)

theorem step8442 : meaning (34548236286,false) :=
  row_sound (r:=⟨34548236286,false,[(19,0)]⟩)
    (pushSound (k:=(187973630,true)) (emptySound) step8441) (by decide +kernel)

theorem step8443 : meaning (993558526,false) :=
  row_sound (r:=⟨993558526,false,[(13,0)]⟩)
    (pushSound (k:=(188243966,true)) (emptySound) step8427) (by decide +kernel)

theorem step8444 : meaning (993296382,false) :=
  row_sound (r:=⟨993296382,false,[(12,0)]⟩)
    (pushSound (k:=(36990974,true)) (emptySound) step6107) (by decide +kernel)

theorem step8445 : meaning (1855486,false) :=
  row_sound (r:=⟨1855486,false,[(9,0)]⟩)
    (pushSound (k:=(1592830,true)) (emptySound) FiniteStrategy.ThirteenCert.step894) (by decide +kernel)

theorem step8446 : meaning (52174846,false) :=
  row_sound (r:=⟨52174846,false,[(10,0)]⟩)
    (pushSound (k:=(793598,true)) (emptySound) step4990) (by decide +kernel)

end Sylver.RootExtensions
