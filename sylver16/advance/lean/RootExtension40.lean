import RootExtension39
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step10240 : meaning (2260708561420286,false) :=
  row_sound (r:=⟨2260708561420286,false,[(20,0)]⟩)
    (pushSound (k:=(8805667471358,true)) (emptySound) step7699) (by decide +kernel)

theorem step10241 : meaning (2311610859518,false) :=
  row_sound (r:=⟨2311610859518,false,[(7,0)]⟩)
    (pushSound (k:=(8692580222,true)) (emptySound) step7586) (by decide +kernel)

theorem step10242 : meaning (2254111290327038,false) :=
  row_sound (r:=⟨2254111290327038,false,[(8,0)]⟩)
    (pushSound (k:=(2242748776190,true)) (emptySound) step4252) (by decide +kernel)

theorem step10243 : meaning (11107301228542,false) :=
  row_sound (r:=⟨11107301228542,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10244 : meaning (11073478361086,false) :=
  row_sound (r:=⟨11073478361086,false,[(12,0)]⟩)
    (pushSound (k:=(2208263204862,true)) (emptySound) step7537) (by decide +kernel)

theorem step10245 : meaning (11039118622718,false) :=
  row_sound (r:=⟨11039118622718,false,[(11,0)]⟩)
    (pushSound (k:=(851343358,true)) (emptySound) step1511) (by decide +kernel)

theorem step10246 : meaning (2254111558762494,false) :=
  row_sound (r:=⟨2254111558762494,false,[(10,0)]⟩)
    (pushSound (k:=(9540893694,true)) (emptySound) step6945) (by decide +kernel)

theorem step10247 : meaning (11107838099454,false) :=
  row_sound (r:=⟨11107838099454,false,[(33,0)]⟩)
    (pushSound (k:=(11099248164862,true)) (emptySound) step7524) (by decide +kernel)

theorem step10248 : meaning (2262907651784702,true) :=
  row_sound (r:=⟨2262907651784702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(26,20),(27,21),(28,22),(29,23),(33,24),(35,25),(36,26),(41,27),(43,28),(51,29)]⟩)
    (pushSound (k:=(11107838099454,false)) (pushSound (k:=(2254111558762494,false)) (pushSound (k:=(2260708628529150,false)) (pushSound (k:=(11039118622718,false)) (pushSound (k:=(11073478361086,false)) (pushSound (k:=(2262899061850110,false)) (pushSound (k:=(11107301228542,false)) (pushSound (k:=(2254111290327038,false)) (pushSound (k:=(2311610859518,false)) (pushSound (k:=(2260708561420286,false)) (pushSound (k:=(2260708594974718,false)) (pushSound (k:=(2262907643396094,false)) (pushSound (k:=(2243023503358,false)) (pushSound (k:=(11004757835774,false)) (pushSound (k:=(78361559038,false)) (pushSound (k:=(11030528425982,false)) (pushSound (k:=(8900224778238,false)) (pushSound (k:=(2242220277758,false)) (pushSound (k:=(77489659902,false)) (pushSound (k:=(2242622943230,false)) (pushSound (k:=(69570820094,false)) (pushSound (k:=(8805633915902,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(2262907643395838,false)) (pushSound (k:=(8826797950,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step4677) step3687) step7604) step4453) step4608) step6946) step1216) step4919) step7620) step10235) step7513) step7016) step7557) step10236) step10237) step10238) step10239) step10240) step10241) step10242) step10243) step7525) step10244) step10245) step7707) step10246) step10247) (by decide +kernel)

theorem step10249 : meaning (3388824738496510,false) :=
  row_sound (r:=⟨3388824738496510,false,[(34,0)]⟩)
    (pushSound (k:=(2262907651784702,true)) (emptySound) step10248) (by decide +kernel)

theorem step10250 : meaning (3384426691985406,false) :=
  row_sound (r:=⟨3384426691985406,false,[(10,0)]⟩)
    (pushSound (k:=(9540893694,true)) (emptySound) step6945) (by decide +kernel)

theorem step10251 : meaning (289371799123034110,false) :=
  row_sound (r:=⟨289371799123034110,false,[(41,0)]⟩)
    (pushSound (k:=(289369600099778558,true)) (emptySound) step10233) (by decide +kernel)

theorem step10252 : meaning (291623598936719358,true) :=
  row_sound (r:=⟨291623598936719358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(26,20),(27,21),(28,22),(29,23),(33,24),(34,25),(35,26),(36,27),(41,28),(42,29),(43,30),(50,31),(51,32),(58,33)]⟩)
    (pushSound (k:=(3393222785007614,false)) (pushSound (k:=(289371799123034110,false)) (pushSound (k:=(290497699029876734,false)) (pushSound (k:=(3384426691985406,false)) (pushSound (k:=(3388824738496510,false)) (pushSound (k:=(291621399913463806,false)) (pushSound (k:=(1141354251845630,false)) (pushSound (k:=(288245864856453118,false)) (pushSound (k:=(2267305698295806,false)) (pushSound (k:=(291623590346784766,false)) (pushSound (k:=(1141422434451454,false)) (pushSound (k:=(2258526516707326,false)) (pushSound (k:=(1128228697571326,false)) (pushSound (k:=(2260725741289470,false)) (pushSound (k:=(290495499973066750,false)) (pushSound (k:=(291623598928330750,false)) (pushSound (k:=(1128160110215166,false)) (pushSound (k:=(11021937704958,false)) (pushSound (k:=(4476408070142,false)) (pushSound (k:=(11030528425982,false)) (pushSound (k:=(13298271289342,false)) (pushSound (k:=(2259400146942,false)) (pushSound (k:=(94669529086,false)) (pushSound (k:=(2242622943230,false)) (pushSound (k:=(86750689278,false)) (pushSound (k:=(8805633915902,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(291623598928330494,false)) (pushSound (k:=(2225029922686,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step4677) step3687) step6932) step4528) step4608) step6946) step2740) step4919) step7934) step9441) step7015) step7016) step7017) step9442) step10217) step10218) step9445) step7939) step7237) step9507) step10219) step10220) step8150) step9500) step10221) step10234) step10249) step10250) step9515) step10251) step8154) (by decide +kernel)

theorem step10253 : meaning (291624148709310462,false) :=
  row_sound (r:=⟨291624148709310462,false,[(24,0)]⟩)
    (pushSound (k:=(291623598936719358,true)) (emptySound) step10252) (by decide +kernel)

theorem step10254 : meaning (147508960633454590,false) :=
  row_sound (r:=⟨147508960633454590,false,[(8,0)]⟩)
    (pushSound (k:=(3393222776618750,true)) (emptySound) step4527) (by decide +kernel)

theorem step10255 : meaning (435739336785166334,true) :=
  row_sound (r:=⟨435739336785166334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(28,23),(29,24),(33,25),(34,26),(35,27),(36,28),(39,29),(41,30),(42,31),(43,32),(50,33),(51,34),(57,35),(58,36)]⟩)
    (pushSound (k:=(147508960633454590,false)) (pushSound (k:=(291624148709310462,false)) (pushSound (k:=(433487536971481086,false)) (pushSound (k:=(434613436878323710,false)) (pushSound (k:=(147500164540432382,false)) (pushSound (k:=(3389374511087614,false)) (pushSound (k:=(291621949686054910,false)) (pushSound (k:=(435738787029352446,false)) (pushSound (k:=(145257092100292606,false)) (pushSound (k:=(288246414629044222,false)) (pushSound (k:=(434613419698454526,false)) (pushSound (k:=(435739328195231742,false)) (pushSound (k:=(145257160282898430,false)) (pushSound (k:=(146374264365154302,false)) (pushSound (k:=(3380578283847678,false)) (pushSound (k:=(3387175420723198,false)) (pushSound (k:=(290496049745657854,false)) (pushSound (k:=(435738787012575230,false)) (pushSound (k:=(435738787020963838,false)) (pushSound (k:=(1128709882806270,false)) (pushSound (k:=(11571710296062,false)) (pushSound (k:=(288244198425395198,false)) (pushSound (k:=(144131166423384062,false)) (pushSound (k:=(288245873463033854,false)) (pushSound (k:=(2809172738046,false)) (pushSound (k:=(94686306302,false)) (pushSound (k:=(2242622943230,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(9372586376190,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(291623598928330494,false)) (pushSound (k:=(2225046699902,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(576357039070,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step3638) step3687) step3787) step4528) step4608) step8692) step1515) step4919) step8693) step9106) step6169) step6170) step6171) step9438) step9439) step9440) step9518) step9519) step9720) step8713) step9729) step9730) step9279) step9731) step9732) step9733) step9734) step9735) step9736) step9737) step9738) step10216) step10253) step10254) (by decide +kernel)

theorem step10256 : meaning (9445168705076075593726,false) :=
  row_sound (r:=⟨9445168705076075593726,false,[(73,0)]⟩)
    (pushSound (k:=(435739336785166334,true)) (emptySound) step10255) (by decide +kernel)

theorem step10257 : meaning (9445168142126122172414,false) :=
  row_sound (r:=⟨9445168142126122172414,false,[(26,0)]⟩)
    (pushSound (k:=(2824225467301886,true)) (emptySound) step8711) (by decide +kernel)

theorem step10258 : meaning (37327538634344005630,false) :=
  row_sound (r:=⟨37327538634344005630,false,[(33,0)]⟩)
    (pushSound (k:=(433487528381546494,true)) (emptySound) step10215) (by decide +kernel)

theorem step10259 : meaning (37185675246081835006,false) :=
  row_sound (r:=⟨37185675246081835006,false,[(8,0)]⟩)
    (pushSound (k:=(292186548881751806,true)) (emptySound) step4537) (by decide +kernel)

theorem step10260 : meaning (37041560058005979134,false) :=
  row_sound (r:=⟨37041560058005979134,false,[(24,0)]⟩)
    (pushSound (k:=(37041559508233388030,true)) (emptySound) step8160) (by decide +kernel)

theorem step10261 : meaning (148071360805895934,false) :=
  row_sound (r:=⟨148071360805895934,false,[(49,0)]⟩)
    (pushSound (k:=(3393222776618750,true)) (emptySound) step4527) (by decide +kernel)

theorem step10262 : meaning (13822273683454,false) :=
  row_sound (r:=⟨13822273683454,false,[(9,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step10263 : meaning (148071360822673406,false) :=
  row_sound (r:=⟨148071360822673406,false,[(9,0)]⟩)
    (pushSound (k:=(35235986942,true)) (emptySound) step6930) (by decide +kernel)

theorem step10264 : meaning (2828623547367422,false) :=
  row_sound (r:=⟨2828623547367422,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step10265 : meaning (3950125374144510,false) :=
  row_sound (r:=⟨3950125374144510,false,[(50,0)]⟩)
    (pushSound (k:=(2824225467301886,true)) (emptySound) step8711) (by decide +kernel)

theorem step10266 : meaning (145820110236319742,false) :=
  row_sound (r:=⟨145820110236319742,false,[(9,0)]⟩)
    (pushSound (k:=(34707504638,true)) (emptySound) step7298) (by decide +kernel)

theorem step10267 : meaning (147508952043519998,false) :=
  row_sound (r:=⟨147508952043519998,false,[(27,0)]⟩)
    (pushSound (k:=(3380569693913086,true)) (emptySound) step9278) (by decide +kernel)

theorem step10268 : meaning (146383043546742782,false) :=
  row_sound (r:=⟨146383043546742782,false,[(11,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step10269 : meaning (578988430753790,false) :=
  row_sound (r:=⟨578988430753790,false,[(12,0)]⟩)
    (pushSound (k:=(2208263204862,true)) (emptySound) step7537) (by decide +kernel)

theorem step10270 : meaning (145820042053713918,false) :=
  row_sound (r:=⟨145820042053713918,false,[(17,0)]⟩)
    (pushSound (k:=(15428591845374,true)) (emptySound) step6168) (by decide +kernel)

theorem step10271 : meaning (148071360831062014,false) :=
  row_sound (r:=⟨148071360831062014,false,[(11,0)]⟩)
    (pushSound (k:=(121127204862,true)) (emptySound) step8689) (by decide +kernel)

theorem step10272 : meaning (3954523487764478,false) :=
  row_sound (r:=⟨3954523487764478,false,[(7,0)]⟩)
    (pushSound (k:=(26023444350,true)) (emptySound) step3786) (by decide +kernel)

theorem step10273 : meaning (3952324464508926,false) :=
  row_sound (r:=⟨3952324464508926,false,[(17,0)]⟩)
    (pushSound (k:=(11099264811006,true)) (emptySound) step9313) (by decide +kernel)

theorem step10274 : meaning (146946010680033278,false) :=
  row_sound (r:=⟨146946010680033278,false,[(26,0)]⟩)
    (pushSound (k:=(2824225467301886,true)) (emptySound) step8711) (by decide +kernel)

theorem step10275 : meaning (1689460745863166,false) :=
  row_sound (r:=⟨1689460745863166,false,[(49,0)]⟩)
    (pushSound (k:=(1126510792441854,true)) (emptySound) step9719) (by decide +kernel)

theorem step10276 : meaning (1134825842835454,false) :=
  row_sound (r:=⟨1134825842835454,false,[(17,0)]⟩)
    (pushSound (k:=(104073035774,true)) (emptySound) step8467) (by decide +kernel)

theorem step10277 : meaning (1126579379798014,false) :=
  row_sound (r:=⟨1126579379798014,false,[(10,0)]⟩)
    (pushSound (k:=(576359136254,true)) (emptySound) step4779) (by decide +kernel)

theorem step10278 : meaning (563629292158974,false) :=
  row_sound (r:=⟨563629292158974,false,[(9,0)]⟩)
    (pushSound (k:=(549092862,true)) (emptySound) step7084) (by decide +kernel)

theorem step10279 : meaning (1698325023588350,false) :=
  row_sound (r:=⟨1698325023588350,false,[(12,0)]⟩)
    (pushSound (k:=(42995707902,true)) (emptySound) step8494) (by decide +kernel)

theorem step10280 : meaning (1698256840982526,false) :=
  row_sound (r:=⟨1698256840982526,false,[(34,0)]⟩)
    (pushSound (k:=(9389800849406,true)) (emptySound) step8683) (by decide +kernel)

theorem step10281 : meaning (1697775804645374,false) :=
  row_sound (r:=⟨1697775804645374,false,[(11,0)]⟩)
    (pushSound (k:=(121127204862,true)) (emptySound) step8689) (by decide +kernel)

theorem step10282 : meaning (1689529467437054,false) :=
  row_sound (r:=⟨1689529467437054,false,[(8,0)]⟩)
    (pushSound (k:=(112646323966,true)) (emptySound) step4224) (by decide +kernel)

theorem step10283 : meaning (1135375607037950,false) :=
  row_sound (r:=⟨1135375607037950,false,[(21,0)]⟩)
    (pushSound (k:=(1126510792441854,true)) (emptySound) step9719) (by decide +kernel)

theorem step10284 : meaning (1698325560459262,true) :=
  row_sound (r:=⟨1698325560459262,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(27,21),(28,22),(29,23),(33,24),(34,25),(35,26),(36,27),(39,28),(43,29),(49,30),(50,31)]⟩)
    (pushSound (k:=(572425653616638,false)) (pushSound (k:=(1135375607037950,false)) (pushSound (k:=(1689529467437054,false)) (pushSound (k:=(1697775804645374,false)) (pushSound (k:=(1698256840982526,false)) (pushSound (k:=(572391293878270,false)) (pushSound (k:=(9458520326142,false)) (pushSound (k:=(1135367017103358,false)) (pushSound (k:=(1698325023588350,false)) (pushSound (k:=(563629292158974,false)) (pushSound (k:=(1126579379798014,false)) (pushSound (k:=(572425620062206,false)) (pushSound (k:=(571875881025534,false)) (pushSound (k:=(1134825842835454,false)) (pushSound (k:=(1689460745863166,false)) (pushSound (k:=(572322573352958,false)) (pushSound (k:=(9424160063486,false)) (pushSound (k:=(9381210652670,false)) (pushSound (k:=(104081424382,false)) (pushSound (k:=(563560035794942,false)) (pushSound (k:=(563044639727614,false)) (pushSound (k:=(43532578814,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(572322539797502,false)) (pushSound (k:=(817528318,false)) (pushSound (k:=(8908739346174,false)) (pushSound (k:=(17366400894,false)) (pushSound (k:=(34940284862,false)) (pushSound (k:=(576357039070,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(9596342,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4590) step3616) step3638) step7075) step3771) step4512) step7085) step4780) step1515) step7109) step4920) step8163) step8164) step8165) step8166) step8167) step10275) step10276) step8138) step8469) step10277) step10278) step10279) step9954) step8703) step8498) step10280) step10281) step10282) step10283) step8710) (by decide +kernel)

theorem step10285 : meaning (145820110773190654,false) :=
  row_sound (r:=⟨145820110773190654,false,[(26,0)]⟩)
    (pushSound (k:=(1698325560459262,true)) (emptySound) step10284) (by decide +kernel)

theorem step10286 : meaning (3956722511020030,false) :=
  row_sound (r:=⟨3956722511020030,false,[(24,0)]⟩)
    (pushSound (k:=(3956172738428926,true)) (emptySound) step8157) (by decide +kernel)

theorem step10287 : meaning (148071910586875902,true) :=
  row_sound (r:=⟨148071910586875902,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(28,23),(29,24),(33,25),(34,26),(35,27),(36,28),(39,29),(41,30),(42,31),(43,32),(49,33),(50,34),(51,35),(57,36)]⟩)
    (pushSound (k:=(3956722511020030,false)) (pushSound (k:=(145820110773190654,false)) (pushSound (k:=(146946010680033278,false)) (pushSound (k:=(147508960633454590,false)) (pushSound (k:=(148063114493853694,false)) (pushSound (k:=(3952324464508926,false)) (pushSound (k:=(3954523487764478,false)) (pushSound (k:=(148071360831062014,false)) (pushSound (k:=(145820042053713918,false)) (pushSound (k:=(578988430753790,false)) (pushSound (k:=(146383043546742782,false)) (pushSound (k:=(147508952043519998,false)) (pushSound (k:=(145820110236319742,false)) (pushSound (k:=(146937214318575614,false)) (pushSound (k:=(3380578283847678,false)) (pushSound (k:=(3950125374144510,false)) (pushSound (k:=(2828623547367422,false)) (pushSound (k:=(148071360814284798,false)) (pushSound (k:=(148071360822673406,false)) (pushSound (k:=(1691659836227582,false)) (pushSound (k:=(574521663717374,false)) (pushSound (k:=(13822273683454,false)) (pushSound (k:=(144131166423384062,false)) (pushSound (k:=(15497311322110,false)) (pushSound (k:=(565759126159358,false)) (pushSound (k:=(563044639727614,false)) (pushSound (k:=(2242622943230,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(572322539797502,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(148071360805895934,false)) (pushSound (k:=(2225046699902,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(576357039070,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step3638) step3687) step3787) step10261) step4608) step4780) step1515) step4919) step4920) step4921) step10198) step6170) step10262) step6887) step6905) step10263) step8159) step10264) step10265) step8713) step9194) step10266) step10267) step10268) step10269) step10270) step10271) step10272) step10273) step9437) step10254) step10274) step10285) step10286) (by decide +kernel)

theorem step10288 : meaning (9445169268026029015038,false) :=
  row_sound (r:=⟨9445169268026029015038,false,[(58,0)]⟩)
    (pushSound (k:=(148071910586875902,true)) (emptySound) step10287) (by decide +kernel)

theorem step10289 : meaning (37329790434157690878,false) :=
  row_sound (r:=⟨37329790434157690878,false,[(49,0)]⟩)
    (pushSound (k:=(435739336785166334,true)) (emptySound) step10255) (by decide +kernel)

theorem step10290 : meaning (9482062756173448118270,true) :=
  row_sound (r:=⟨9482062756173448118270,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(24,19),(25,20),(26,21),(27,22),(28,23),(29,24),(33,25),(34,26),(35,27),(36,28),(39,29),(41,30),(42,31),(43,32),(49,33),(50,34),(51,35),(57,36),(58,37),(65,38),(73,39)]⟩)
    (pushSound (k:=(37329790434157690878,false)) (pushSound (k:=(9445169268026029015038,false)) (pushSound (k:=(37041560058005979134,false)) (pushSound (k:=(37185675246081835006,false)) (pushSound (k:=(37327538634344005630,false)) (pushSound (k:=(9445168142126122172414,false)) (pushSound (k:=(9445168705076075593726,false)) (pushSound (k:=(148063114493853694,false)) (pushSound (k:=(36897440471883612158,false)) (pushSound (k:=(37185673047058579454,false)) (pushSound (k:=(9482062755623692304382,false)) (pushSound (k:=(37039308189472817150,false)) (pushSound (k:=(288809364582465534,false)) (pushSound (k:=(9445167579158988881918,false)) (pushSound (k:=(435739328195231742,false)) (pushSound (k:=(37039308257655422974,false)) (pushSound (k:=(146937214318575614,false)) (pushSound (k:=(3380578283847678,false)) (pushSound (k:=(36897438272793247742,false)) (pushSound (k:=(291058999699079166,false)) (pushSound (k:=(9482062755623675527166,false)) (pushSound (k:=(9482062755623683915774,false)) (pushSound (k:=(1691659836227582,false)) (pushSound (k:=(574521663717374,false)) (pushSound (k:=(288244198425395198,false)) (pushSound (k:=(144131166423384062,false)) (pushSound (k:=(288245873463033854,false)) (pushSound (k:=(565759126159358,false)) (pushSound (k:=(563044639727614,false)) (pushSound (k:=(2242622943230,false)) (pushSound (k:=(1126570789861374,false)) (pushSound (k:=(572322539797502,false)) (pushSound (k:=(35244375550,false)) (pushSound (k:=(9482062755623667138302,false)) (pushSound (k:=(2225046699902,false)) (pushSound (k:=(2234030649278,false)) (pushSound (k:=(576357039070,false)) (pushSound (k:=(9162878702,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step3592) step3616) step3638) step3687) step3787) step4538) step4608) step4780) step1515) step4919) step4920) step4921) step6169) step6170) step6171) step6887) step6905) step6931) step8161) step8162) step8712) step8713) step9194) step9195) step9279) step9280) step9281) step9282) step9283) step9284) step9314) step9437) step10256) step10257) step10258) step10259) step10260) step10288) step10289) (by decide +kernel)

theorem step10291 : meaning (70313918,false) :=
  row_sound (r:=⟨70313918,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step10292 : meaning (2249779134,false) :=
  row_sound (r:=⟨2249779134,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10293 : meaning (70838206,false) :=
  row_sound (r:=⟨70838206,false,[(15,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step10294 : meaning (104392638,false) :=
  row_sound (r:=⟨104392638,false,[(26,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step10295 : meaning (2251876286,true) :=
  row_sound (r:=⟨2251876286,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8),(14,9),(15,10),(19,11),(20,12),(21,13),(25,14),(26,15),(31,16)]⟩)
    (pushSound (k:=(104392638,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(70838206,false)) (pushSound (k:=(2249779134,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(34137022,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step44) FiniteStrategy.ThirteenCert.step70) step37) step38) step47) FiniteStrategy.ThirteenCert.step554) step71) step81) step10291) step88) step10292) step10293) step92) step10294) (by decide +kernel)

theorem step10296 : meaning (139690829758,false) :=
  row_sound (r:=⟨139690829758,false,[(37,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10297 : meaning (84587902,false) :=
  row_sound (r:=⟨84587902,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) FiniteStrategy.ThirteenCert.step557) (by decide +kernel)

theorem step10298 : meaning (68728702,false) :=
  row_sound (r:=⟨68728702,false,[(26,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step10299 : meaning (84588414,false) :=
  row_sound (r:=⟨84588414,false,[(15,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step10300 : meaning (68859774,false) :=
  row_sound (r:=⟨68859774,false,[(19,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10301 : meaning (85636990,true) :=
  row_sound (r:=⟨85636990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(12,8),(13,9),(15,10),(17,11),(19,12),(20,13),(24,14),(26,15)]⟩)
    (pushSound (k:=(18528126,false)) (pushSound (k:=(68859774,false)) (pushSound (k:=(84588414,false)) (pushSound (k:=(18003838,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(84587902,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(140910,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step450) step103) FiniteStrategy.ThirteenCert.step70) step793) step10297) step115) step423) FiniteStrategy.ThirteenCert.step555) step791) step10298) step1726) step10299) step10300) step2930) (by decide +kernel)

theorem step10302 : meaning (2233120638,false) :=
  row_sound (r:=⟨2233120638,false,[(31,0)]⟩)
    (pushSound (k:=(85636990,true)) (emptySound) step10301) (by decide +kernel)

theorem step10303 : meaning (138079037182,false) :=
  row_sound (r:=⟨138079037182,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10304 : meaning (607565566,false) :=
  row_sound (r:=⟨607565566,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step10305 : meaning (138046404350,false) :=
  row_sound (r:=⟨138046404350,false,[(18,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10306 : meaning (305329918,false) :=
  row_sound (r:=⟨305329918,false,[(17,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10307 : meaning (69527294,false) :=
  row_sound (r:=⟨69527294,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10308 : meaning (606385918,false) :=
  row_sound (r:=⟨606385918,false,[(15,0)]⟩)
    (pushSound (k:=(2373374,true)) (emptySound) step801) (by decide +kernel)

theorem step10309 : meaning (539260670,false) :=
  row_sound (r:=⟨539260670,false,[(14,0)]⟩)
    (pushSound (k:=(2373374,true)) (emptySound) step801) (by decide +kernel)

theorem step10310 : meaning (67434238,false) :=
  row_sound (r:=⟨67434238,false,[(18,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step10311 : meaning (69531390,false) :=
  row_sound (r:=⟨69531390,false,[(26,0)]⟩)
    (pushSound (k:=(2422526,true)) (emptySound) step2964) (by decide +kernel)

theorem step10312 : meaning (606402302,true) :=
  row_sound (r:=⟨606402302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(18,12),(21,13),(26,14),(29,15)]⟩)
    (pushSound (k:=(69531390,false)) (pushSound (k:=(539293438,false)) (pushSound (k:=(67434238,false)) (pushSound (k:=(2160382,false)) (pushSound (k:=(539260670,false)) (pushSound (k:=(606385918,false)) (pushSound (k:=(317182,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(62206,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step134) step37) step134) step208) step209) step10307) step1891) step10308) step10309) step233) step10310) step2965) step10311) (by decide +kernel)

theorem step10313 : meaning (138079041278,false) :=
  row_sound (r:=⟨138079041278,false,[(17,0)]⟩)
    (pushSound (k:=(606402302,true)) (emptySound) step10312) (by decide +kernel)

theorem step10314 : meaning (69090080510,false) :=
  row_sound (r:=⟨69090080510,false,[(18,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step10315 : meaning (67561214,false) :=
  row_sound (r:=⟨67561214,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10316 : meaning (68597502,false) :=
  row_sound (r:=⟨68597502,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step10317 : meaning (68482814,false) :=
  row_sound (r:=⟨68482814,false,[(26,0)]⟩)
    (pushSound (k:=(1373950,true)) (emptySound) step2008) (by decide +kernel)

theorem step10318 : meaning (67565310,false) :=
  row_sound (r:=⟨67565310,false,[(26,0)]⟩)
    (pushSound (k:=(456446,true)) (emptySound) step2966) (by decide +kernel)

theorem step10319 : meaning (68613886,false) :=
  row_sound (r:=⟨68613886,false,[(18,0)]⟩)
    (pushSound (k:=(1242878,true)) (emptySound) step2033) (by decide +kernel)

theorem step10320 : meaning (337049342,true) :=
  row_sound (r:=⟨337049342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(26,15),(28,16)]⟩)
    (pushSound (k:=(68613886,false)) (pushSound (k:=(269940478,false)) (pushSound (k:=(67565310,false)) (pushSound (k:=(269678334,false)) (pushSound (k:=(68482814,false)) (pushSound (k:=(269907710,false)) (pushSound (k:=(68597502,false)) (pushSound (k:=(269932286,false)) (pushSound (k:=(67561214,false)) (pushSound (k:=(193278,false)) (pushSound (k:=(62718,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step609) FiniteStrategy.ThirteenCert.step123) step58) step793) step227) step1539) step10315) step2075) step10316) step1128) step10317) step2034) step10318) step2044) step10319) (by decide +kernel)

theorem step10321 : meaning (138314970878,false) :=
  row_sound (r:=⟨138314970878,false,[(21,0)]⟩)
    (pushSound (k:=(337049342,true)) (emptySound) step10320) (by decide +kernel)

theorem step10322 : meaning (69561939710,false) :=
  row_sound (r:=⟨69561939710,false,[(20,0)]⟩)
    (pushSound (k:=(572978942,true)) (emptySound) step2969) (by decide +kernel)

theorem step10323 : meaning (103212798,false) :=
  row_sound (r:=⟨103212798,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10324 : meaning (70694654,false) :=
  row_sound (r:=⟨70694654,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step10325 : meaning (70579966,false) :=
  row_sound (r:=⟨70579966,false,[(18,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10326 : meaning (103216894,false) :=
  row_sound (r:=⟨103216894,false,[(15,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step10327 : meaning (101115646,false) :=
  row_sound (r:=⟨101115646,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10328 : meaning (67548926,false) :=
  row_sound (r:=⟨67548926,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step10329 : meaning (101119742,true) :=
  row_sound (r:=⟨101119742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(34010878,false)) (pushSound (k:=(67565310,false)) (pushSound (k:=(33748734,false)) (pushSound (k:=(67434238,false)) (pushSound (k:=(33978110,false)) (pushSound (k:=(67548926,false)) (pushSound (k:=(34002686,false)) (pushSound (k:=(101115646,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(62718,false)) (pushSound (k:=(145022,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step609) FiniteStrategy.ThirteenCert.step123) step58) step914) step227) step2027) step10327) step1885) step10328) step934) step10310) step2031) step10318) step2967) (by decide +kernel)

theorem step10330 : meaning (102168318,false) :=
  row_sound (r:=⟨102168318,false,[(20,0)]⟩)
    (pushSound (k:=(101119742,true)) (emptySound) step10329) (by decide +kernel)

theorem step10331 : meaning (70711038,false) :=
  row_sound (r:=⟨70711038,false,[(26,0)]⟩)
    (pushSound (k:=(3602174,true)) (emptySound) step2666) (by decide +kernel)

theorem step10332 : meaning (104265470,true) :=
  row_sound (r:=⟨104265470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(37156606,false)) (pushSound (k:=(70711038,false)) (pushSound (k:=(102168318,false)) (pushSound (k:=(103216894,false)) (pushSound (k:=(36894462,false)) (pushSound (k:=(70579966,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(70694654,false)) (pushSound (k:=(35051262,false)) (pushSound (k:=(103212798,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step600) FiniteStrategy.ThirteenCert.step123) step37) step793) step208) step2027) step10323) step2669) step10324) step1168) step10325) step2685) step10326) step10330) step10331) step2667) (by decide +kernel)

theorem step10333 : meaning (138080089854,false) :=
  row_sound (r:=⟨138080089854,false,[(29,0)]⟩)
    (pushSound (k:=(104265470,true)) (emptySound) step10332) (by decide +kernel)

theorem step10334 : meaning (69092177662,false) :=
  row_sound (r:=⟨69092177662,false,[(28,0)]⟩)
    (pushSound (k:=(104265470,true)) (emptySound) step10332) (by decide +kernel)

theorem step10335 : meaning (640083710,false) :=
  row_sound (r:=⟨640083710,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10336 : meaning (607450878,false) :=
  row_sound (r:=⟨607450878,false,[(18,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10337 : meaning (640087806,false) :=
  row_sound (r:=⟨640087806,false,[(17,0)]⟩)
    (pushSound (k:=(606402302,true)) (emptySound) step10312) (by decide +kernel)

theorem step10338 : meaning (370603774,false) :=
  row_sound (r:=⟨370603774,false,[(18,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step10339 : meaning (876017406,false) :=
  row_sound (r:=⟨876017406,false,[(21,0)]⟩)
    (pushSound (k:=(337049342,true)) (emptySound) step10320) (by decide +kernel)

theorem step10340 : meaning (641136382,false) :=
  row_sound (r:=⟨641136382,false,[(29,0)]⟩)
    (pushSound (k:=(104265470,true)) (emptySound) step10332) (by decide +kernel)

theorem step10341 : meaning (372700926,false) :=
  row_sound (r:=⟨372700926,false,[(28,0)]⟩)
    (pushSound (k:=(104265470,true)) (emptySound) step10332) (by decide +kernel)

theorem step10342 : meaning (909571838,true) :=
  row_sound (r:=⟨909571838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15),(25,16),(26,17),(28,18),(29,19)]⟩)
    (pushSound (k:=(372700926,false)) (pushSound (k:=(641136382,false)) (pushSound (k:=(842462974,false)) (pushSound (k:=(876017406,false)) (pushSound (k:=(370603774,false)) (pushSound (k:=(640087806,false)) (pushSound (k:=(305329918,false)) (pushSound (k:=(607450878,false)) (pushSound (k:=(842430206,false)) (pushSound (k:=(607565566,false)) (pushSound (k:=(303486718,false)) (pushSound (k:=(640083710,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step9) FiniteStrategy.ThirteenCert.step123) step37) step793) step208) step2027) step10335) step2167) step10304) step1122) step10336) step10306) step10337) step10338) step10339) step3237) step10340) step10341) (by decide +kernel)

theorem step10343 : meaning (138348525310,false) :=
  row_sound (r:=⟨138348525310,false,[(37,0)]⟩)
    (pushSound (k:=(909571838,true)) (emptySound) step10342) (by decide +kernel)

theorem step10344 : meaning (69629048574,false) :=
  row_sound (r:=⟨69629048574,false,[(36,0)]⟩)
    (pushSound (k:=(909571838,true)) (emptySound) step10342) (by decide +kernel)

theorem step10345 : meaning (207068002046,true) :=
  row_sound (r:=⟨207068002046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15),(25,16),(26,17),(28,18),(29,19),(36,20),(37,21)]⟩)
    (pushSound (k:=(69629048574,false)) (pushSound (k:=(138348525310,false)) (pushSound (k:=(69092177662,false)) (pushSound (k:=(138080089854,false)) (pushSound (k:=(69561939710,false)) (pushSound (k:=(138314970878,false)) (pushSound (k:=(69090080510,false)) (pushSound (k:=(138079041278,false)) (pushSound (k:=(305329918,false)) (pushSound (k:=(138046404350,false)) (pushSound (k:=(69561906942,false)) (pushSound (k:=(607565566,false)) (pushSound (k:=(303486718,false)) (pushSound (k:=(138079037182,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step9) FiniteStrategy.ThirteenCert.step123) step37) step793) step208) step2027) step10303) step2167) step10304) step807) step10305) step10306) step10313) step10314) step10321) step10322) step10333) step10334) step10343) step10344) (by decide +kernel)

theorem step10346 : meaning (592900197939299153662,false) :=
  row_sound (r:=⟨592900197939299153662,false,[(23,0)]⟩)
    (pushSound (k:=(207068002046,true)) (emptySound) step10345) (by decide +kernel)

theorem step10348 : meaning (67823102,false) :=
  row_sound (r:=⟨67823102,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10349 : meaning (69907966,false) :=
  row_sound (r:=⟨69907966,false,[(12,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step10350 : meaning (77788670,false) :=
  row_sound (r:=⟨77788670,false,[(17,0)]⟩)
    (pushSound (k:=(10548734,true)) (emptySound) step344) (by decide +kernel)

theorem step10351 : meaning (344651262,false) :=
  row_sound (r:=⟨344651262,false,[(17,0)]⟩)
    (pushSound (k:=(8975870,true)) (emptySound) step1712) (by decide +kernel)

theorem step10352 : meaning (67810814,false) :=
  row_sound (r:=⟨67810814,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step10353 : meaning (67302910,false) :=
  row_sound (r:=⟨67302910,false,[(17,0)]⟩)
    (pushSound (k:=(62974,true)) (emptySound) step318) (by decide +kernel)

theorem step10354 : meaning (67827198,false) :=
  row_sound (r:=⟨67827198,false,[(26,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step10355 : meaning (336262654,true) :=
  row_sound (r:=⟨336262654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(26,14),(28,15)]⟩)
    (pushSound (k:=(67827198,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(67302910,false)) (pushSound (k:=(587262,false)) (pushSound (k:=(269121022,false)) (pushSound (k:=(67810814,false)) (pushSound (k:=(269145598,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(193022,false)) (pushSound (k:=(62718,false)) (pushSound (k:=(67810686,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) RootLocalSteps.step490) step227) step1670) step10348) FiniteStrategy.ThirteenCert.step2531) step10352) step1355) step1666) step10353) step2048) step10354) (by decide +kernel)

theorem step10356 : meaning (138851055102,false) :=
  row_sound (r:=⟨138851055102,false,[(21,0)]⟩)
    (pushSound (k:=(336262654,true)) (emptySound) step10355) (by decide +kernel)

theorem step10358 : meaning (1076426238,false) :=
  row_sound (r:=⟨1076426238,false,[(30,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10359 : meaning (69400062,false) :=
  row_sound (r:=⟨69400062,false,[(26,0)]⟩)
    (pushSound (k:=(2291198,true)) (emptySound) step1673) (by decide +kernel)

theorem step10360 : meaning (69924350,false) :=
  row_sound (r:=⟨69924350,false,[(17,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10361 : meaning (1143666174,true) :=
  row_sound (r:=⟨1143666174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(26,15),(30,16)]⟩)
    (pushSound (k:=(69924350,false)) (pushSound (k:=(1076557310,false)) (pushSound (k:=(67827198,false)) (pushSound (k:=(69400062,false)) (pushSound (k:=(1076426238,false)) (pushSound (k:=(2782718,false)) (pushSound (k:=(69907966,false)) (pushSound (k:=(1076549118,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(193022,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(67810686,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) RootLocalSteps.step490) step208) step1670) step10348) FiniteStrategy.ThirteenCert.step2562) step10349) step1676) step10358) step10359) step10354) step2668) step10360) (by decide +kernel)

theorem step10362 : meaning (1152054782,false) :=
  row_sound (r:=⟨1152054782,false,[(23,0)]⟩)
    (pushSound (k:=(1143666174,true)) (emptySound) step10361) (by decide +kernel)

theorem step10363 : meaning (338359806,false) :=
  row_sound (r:=⟨338359806,false,[(17,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10364 : meaning (78312958,false) :=
  row_sound (r:=⟨78312958,false,[(26,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step10365 : meaning (346748414,true) :=
  row_sound (r:=⟨346748414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(23,15),(26,16),(28,17)]⟩)
    (pushSound (k:=(78312958,false)) (pushSound (k:=(279639550,false)) (pushSound (k:=(338359806,false)) (pushSound (k:=(344651262,false)) (pushSound (k:=(77788670,false)) (pushSound (k:=(11073022,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(69907966,false)) (pushSound (k:=(279631358,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(67810686,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) RootLocalSteps.step490) step164) RootLocalSteps.step271) step10348) FiniteStrategy.ThirteenCert.step570) step10349) step808) step2564) step10350) step10351) step10363) step2738) step10364) (by decide +kernel)

theorem step10366 : meaning (137785701886,false) :=
  row_sound (r:=⟨137785701886,false,[(37,0)]⟩)
    (pushSound (k:=(346748414,true)) (emptySound) step10365) (by decide +kernel)

theorem step10367 : meaning (551176304126,false) :=
  row_sound (r:=⟨551176304126,false,[(30,0)]⟩)
    (pushSound (k:=(346748414,true)) (emptySound) step10365) (by decide +kernel)

theorem step10368 : meaning (138859443710,false) :=
  row_sound (r:=⟨138859443710,false,[(26,0)]⟩)
    (pushSound (k:=(1353381374,true)) (emptySound) step2822) (by decide +kernel)

theorem step10369 : meaning (688615257598,true) :=
  row_sound (r:=⟨688615257598,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(23,15),(26,16),(28,17),(30,18),(37,19),(39,20)]⟩)
    (pushSound (k:=(138859443710,false)) (pushSound (k:=(551176304126,false)) (pushSound (k:=(137785701886,false)) (pushSound (k:=(1152054782,false)) (pushSound (k:=(551109195262,false)) (pushSound (k:=(138851055102,false)) (pushSound (k:=(344651262,false)) (pushSound (k:=(77788670,false)) (pushSound (k:=(1084814846,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(69907966,false)) (pushSound (k:=(1353373182,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(67810686,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) RootLocalSteps.step490) step164) RootLocalSteps.step271) step10348) step2484) step10349) step808) step2821) step10350) step10351) step10356) step2823) step10362) step10366) step10367) step10368) (by decide +kernel)

theorem step10370 : meaning (71091735950846,false) :=
  row_sound (r:=⟨71091735950846,false,[(24,0)]⟩)
    (pushSound (k:=(688615257598,true)) (emptySound) step10369) (by decide +kernel)

theorem step10371 : meaning (67298814,false) :=
  row_sound (r:=⟨67298814,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10372 : meaning (540452862,false) :=
  row_sound (r:=⟨540452862,false,[(13,0)]⟩)
    (pushSound (k:=(3573758,true)) (emptySound) step646) (by decide +kernel)

theorem step10373 : meaning (67168254,false) :=
  row_sound (r:=⟨67168254,false,[(26,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step10374 : meaning (100722686,true) :=
  row_sound (r:=⟨100722686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(25,12),(26,13)]⟩)
    (pushSound (k:=(33613822,false)) (pushSound (k:=(67168254,false)) (pushSound (k:=(33581054,false)) (pushSound (k:=(43006,false)) (pushSound (k:=(51198,false)) (pushSound (k:=(33612798,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step469) step137) step228) step310) step465) FiniteStrategy.ThirteenCert.step616) step472) step852) step10373) step475) (by decide +kernel)

theorem step10375 : meaning (102819838,false) :=
  row_sound (r:=⟨102819838,false,[(21,0)]⟩)
    (pushSound (k:=(100722686,true)) (emptySound) step10374) (by decide +kernel)

theorem step10376 : meaning (101771262,false) :=
  row_sound (r:=⟨101771262,false,[(20,0)]⟩)
    (pushSound (k:=(100722686,true)) (emptySound) step10374) (by decide +kernel)

theorem step10377 : meaning (69265406,true) :=
  row_sound (r:=⟨69265406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(21,12),(26,13)]⟩)
    (pushSound (k:=(2156542,false)) (pushSound (k:=(67168254,false)) (pushSound (k:=(2123774,false)) (pushSound (k:=(2140158,false)) (pushSound (k:=(2148350,false)) (pushSound (k:=(58366,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(2156286,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step85) step137) step210) step310) step470) FiniteStrategy.ThirteenCert.step632) step467) step893) step10373) step476) (by decide +kernel)

theorem step10378 : meaning (70313982,false) :=
  row_sound (r:=⟨70313982,false,[(20,0)]⟩)
    (pushSound (k:=(69265406,true)) (emptySound) step10377) (by decide +kernel)

theorem step10379 : meaning (103868414,true) :=
  row_sound (r:=⟨103868414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(20,12),(21,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(36759550,false)) (pushSound (k:=(70313982,false)) (pushSound (k:=(101771262,false)) (pushSound (k:=(102819838,false)) (pushSound (k:=(36726782,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(3196926,false)) (pushSound (k:=(33612798,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(2156286,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step10291) step120) step210) step310) step465) FiniteStrategy.ThirteenCert.step610) step488) step5056) step10375) step10376) step10378) step478) (by decide +kernel)

theorem step10380 : meaning (137543084030,false) :=
  row_sound (r:=⟨137543084030,false,[(18,0)]⟩)
    (pushSound (k:=(103868414,true)) (emptySound) step10379) (by decide +kernel)

theorem step10381 : meaning (103999486,false) :=
  row_sound (r:=⟨103999486,false,[(17,0)]⟩)
    (pushSound (k:=(103868414,true)) (emptySound) step10379) (by decide +kernel)

theorem step10382 : meaning (100984830,false) :=
  row_sound (r:=⟨100984830,false,[(18,0)]⟩)
    (pushSound (k:=(100722686,true)) (emptySound) step10374) (by decide +kernel)

theorem step10383 : meaning (69527550,false) :=
  row_sound (r:=⟨69527550,false,[(18,0)]⟩)
    (pushSound (k:=(69265406,true)) (emptySound) step10377) (by decide +kernel)

theorem step10384 : meaning (103081982,true) :=
  row_sound (r:=⟨103081982,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(21,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(35973118,false)) (pushSound (k:=(69527550,false)) (pushSound (k:=(100984830,false)) (pushSound (k:=(102819838,false)) (pushSound (k:=(35940350,false)) (pushSound (k:=(2402302,false)) (pushSound (k:=(2410494,false)) (pushSound (k:=(33874942,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step85) step137) step10307) step310) step458) step718) step655) step1017) step10375) step10382) step10383) step479) (by decide +kernel)

theorem step10385 : meaning (138079037438,false) :=
  row_sound (r:=⟨138079037438,false,[(17,0)]⟩)
    (pushSound (k:=(103081982,true)) (emptySound) step10384) (by decide +kernel)

theorem step10386 : meaning (68216766,false) :=
  row_sound (r:=⟨68216766,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step10387 : meaning (67430142,false) :=
  row_sound (r:=⟨67430142,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step10388 : meaning (68216830,true) :=
  row_sound (r:=⟨68216830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(20,12),(26,13)]⟩)
    (pushSound (k:=(1107966,false)) (pushSound (k:=(67168254,false)) (pushSound (k:=(1075198,false)) (pushSound (k:=(1091582,false)) (pushSound (k:=(1099774,false)) (pushSound (k:=(58366,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(68216766,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step10386) step120) step228) step310) step470) FiniteStrategy.ThirteenCert.step682) step482) step5048) step10373) step484) (by decide +kernel)

theorem step10389 : meaning (68478974,false) :=
  row_sound (r:=⟨68478974,false,[(18,0)]⟩)
    (pushSound (k:=(68216830,true)) (emptySound) step10388) (by decide +kernel)

theorem step10390 : meaning (102033406,true) :=
  row_sound (r:=⟨102033406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(20,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(34924542,false)) (pushSound (k:=(68478974,false)) (pushSound (k:=(100984830,false)) (pushSound (k:=(101771262,false)) (pushSound (k:=(34891774,false)) (pushSound (k:=(1353726,false)) (pushSound (k:=(1361918,false)) (pushSound (k:=(33874942,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(67430142,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(68216766,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step10386) step120) step10387) step310) step458) step548) step549) step5750) step10376) step10382) step10389) step486) (by decide +kernel)

theorem step10391 : meaning (639035390,false) :=
  row_sound (r:=⟨639035390,false,[(17,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10392 : meaning (70576126,true) :=
  row_sound (r:=⟨70576126,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(20,13),(21,14),(26,15)]⟩)
    (pushSound (k:=(3467262,false)) (pushSound (k:=(68478974,false)) (pushSound (k:=(69527550,false)) (pushSound (k:=(70313982,false)) (pushSound (k:=(3434494,false)) (pushSound (k:=(3450878,false)) (pushSound (k:=(3459070,false)) (pushSound (k:=(320510,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step10291) step120) step10307) step310) step547) step461) step462) step5066) step10378) step10383) step10389) step491) (by decide +kernel)

theorem step10393 : meaning (607578110,false) :=
  row_sound (r:=⟨607578110,false,[(17,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10394 : meaning (104130558,false) :=
  row_sound (r:=⟨104130558,false,[(18,0)]⟩)
    (pushSound (k:=(103868414,true)) (emptySound) step10379) (by decide +kernel)

theorem step10395 : meaning (103213054,false) :=
  row_sound (r:=⟨103213054,false,[(17,0)]⟩)
    (pushSound (k:=(103081982,true)) (emptySound) step10384) (by decide +kernel)

theorem step10396 : meaning (102164478,false) :=
  row_sound (r:=⟨102164478,false,[(17,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10397 : meaning (70707198,false) :=
  row_sound (r:=⟨70707198,false,[(17,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10398 : meaning (104261630,true) :=
  row_sound (r:=⟨104261630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(37152766,false)) (pushSound (k:=(70707198,false)) (pushSound (k:=(102164478,false)) (pushSound (k:=(103213054,false)) (pushSound (k:=(103999486,false)) (pushSound (k:=(104130558,false)) (pushSound (k:=(37119998,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(3590142,false)) (pushSound (k:=(34006014,false)) (pushSound (k:=(67298814,false)) (pushSound (k:=(103212798,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step457) step10291) step423) step10323) step10371) step611) step632) step647) step1169) step10394) step10381) step10395) step10396) step10397) step607) (by decide +kernel)

theorem step10399 : meaning (137543215102,false) :=
  row_sound (r:=⟨137543215102,false,[(37,0)]⟩)
    (pushSound (k:=(104261630,true)) (emptySound) step10398) (by decide +kernel)

theorem step10400 : meaning (641132542,false) :=
  row_sound (r:=⟨641132542,false,[(29,0)]⟩)
    (pushSound (k:=(104261630,true)) (emptySound) step10398) (by decide +kernel)

theorem step10401 : meaning (138080086014,true) :=
  row_sound (r:=⟨138080086014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15),(25,16),(26,17),(29,18),(37,19)]⟩)
    (pushSound (k:=(641132542,false)) (pushSound (k:=(137543215102,false)) (pushSound (k:=(574023678,false)) (pushSound (k:=(607578110,false)) (pushSound (k:=(639035390,false)) (pushSound (k:=(138079037438,false)) (pushSound (k:=(103999486,false)) (pushSound (k:=(137543084030,false)) (pushSound (k:=(573990910,false)) (pushSound (k:=(540452862,false)) (pushSound (k:=(3590142,false)) (pushSound (k:=(34006014,false)) (pushSound (k:=(67298814,false)) (pushSound (k:=(138079037182,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step457) step10291) step423) step10303) step10371) step611) step632) step10372) step1091) step10380) step10381) step10385) step10391) step10393) step525) step10399) step10400) (by decide +kernel)

theorem step10402 : meaning (4539348346878,false) :=
  row_sound (r:=⟨4539348346878,false,[(19,0)]⟩)
    (pushSound (k:=(138080086014,true)) (emptySound) step10401) (by decide +kernel)

theorem step10404 : meaning (140826923423742,false) :=
  row_sound (r:=⟨140826923423742,false,[(17,0)]⟩)
    (pushSound (k:=(70912890878,true)) (emptySound) step787) (by decide +kernel)

theorem step10405 : meaning (35376131389438,false) :=
  row_sound (r:=⟨35376131389438,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step10406 : meaning (9222947939874814,false) :=
  row_sound (r:=⟨9222947939874814,false,[(13,0)]⟩)
    (pushSound (k:=(70912890878,true)) (emptySound) step787) (by decide +kernel)

theorem step10407 : meaning (70406654064638,false) :=
  row_sound (r:=⟨70406654064638,false,[(15,0)]⟩)
    (pushSound (k:=(34688628734,true)) (emptySound) step1656) (by decide +kernel)

theorem step10408 : meaning (553291282430,false) :=
  row_sound (r:=⟨553291282430,false,[(10,0)]⟩)
    (pushSound (k:=(42660862,true)) (emptySound) step1693) (by decide +kernel)

theorem step10409 : meaning (70956378421246,false) :=
  row_sound (r:=⟨70956378421246,false,[(10,0)]⟩)
    (pushSound (k:=(25883646,true)) (emptySound) step1700) (by decide +kernel)

theorem step10410 : meaning (70954264492030,false) :=
  row_sound (r:=⟨70954264492030,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step10411 : meaning (553308059646,false) :=
  row_sound (r:=⟨553308059646,false,[(14,0)]⟩)
    (pushSound (k:=(2176497662,true)) (emptySound) step1751) (by decide +kernel)

theorem step10412 : meaning (70956411975678,true) :=
  row_sound (r:=⟨70956411975678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20),(30,21),(31,22),(35,23),(39,24),(46,25)]⟩)
    (pushSound (k:=(587667798014,false)) (pushSound (k:=(70406656161790,false)) (pushSound (k:=(553308059646,false)) (pushSound (k:=(70954264492030,false)) (pushSound (k:=(586594056190,false)) (pushSound (k:=(37643548670,false)) (pushSound (k:=(70956378421246,false)) (pushSound (k:=(553291282430,false)) (pushSound (k:=(37903595518,false)) (pushSound (k:=(70406654064638,false)) (pushSound (k:=(585519265790,false)) (pushSound (k:=(552233793534,false)) (pushSound (k:=(3283679230,false)) (pushSound (k:=(584446539774,false)) (pushSound (k:=(36536236030,false)) (pushSound (k:=(1387976702,false)) (pushSound (k:=(2184898558,false)) (pushSound (k:=(34419176446,false)) (pushSound (k:=(551125972478,false)) (pushSound (k:=(552217016062,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step61) step92) step142) step3406) step347) step1565) step524) FiniteStrategy.ThirteenCert.step3251) step1630) step912) step1759) step3407) step1994) step10407) step1684) step10408) step10409) step1764) step3410) step10410) step10411) step1768) step3412) (by decide +kernel)

theorem step10413 : meaning (9082691219290110,false) :=
  row_sound (r:=⟨9082691219290110,false,[(26,0)]⟩)
    (pushSound (k:=(70956411975678,true)) (emptySound) step10412) (by decide +kernel)

theorem step10414 : meaning (592900197939315931134,false) :=
  row_sound (r:=⟨592900197939315931134,false,[(12,0)]⟩)
    (pushSound (k:=(138080086014,true)) (emptySound) step10401) (by decide +kernel)

theorem step10415 : meaning (35339639387902,false) :=
  row_sound (r:=⟨35339639387902,false,[(18,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step10417 : meaning (94565886,false) :=
  row_sound (r:=⟨94565886,false,[(26,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step10418 : meaning (92993022,false) :=
  row_sound (r:=⟨92993022,false,[(26,0)]⟩)
    (pushSound (k:=(25884158,true)) (emptySound) step1714) (by decide +kernel)

theorem step10419 : meaning (1160443390,false) :=
  row_sound (r:=⟨1160443390,false,[(24,0)]⟩)
    (pushSound (k:=(1143666174,true)) (emptySound) step10361) (by decide +kernel)

theorem step10420 : meaning (95090174,false) :=
  row_sound (r:=⟨95090174,false,[(17,0)]⟩)
    (pushSound (k:=(27850238,true)) (emptySound) step2864) (by decide +kernel)

theorem step10421 : meaning (1168831998,true) :=
  row_sound (r:=⟨1168831998,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(23,15),(24,16),(26,17),(30,18)]⟩)
    (pushSound (k:=(95090174,false)) (pushSound (k:=(1101723134,false)) (pushSound (k:=(1152054782,false)) (pushSound (k:=(1160443390,false)) (pushSound (k:=(92993022,false)) (pushSound (k:=(94565886,false)) (pushSound (k:=(1101592062,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(86685182,false)) (pushSound (k:=(1084937726,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(84587902,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) step10297) step164) RootLocalSteps.step166) step10348) step3544) RootLocalSteps.step553) step1443) step3426) step10417) step10418) step10419) step10362) step2852) step10420) (by decide +kernel)

theorem step10422 : meaning (35528570366,false) :=
  row_sound (r:=⟨35528570366,false,[(35,0)]⟩)
    (pushSound (k:=(1168831998,true)) (emptySound) step10421) (by decide +kernel)

theorem step10423 : meaning (1076807678,false) :=
  row_sound (r:=⟨1076807678,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step10424 : meaning (3057662,false) :=
  row_sound (r:=⟨3057662,false,[(9,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step10425 : meaning (36595710,false) :=
  row_sound (r:=⟨36595710,false,[(9,0)]⟩)
    (pushSound (k:=(681470,true)) (emptySound) step509) (by decide +kernel)

theorem step10426 : meaning (1177348094,false) :=
  row_sound (r:=⟨1177348094,false,[(13,0)]⟩)
    (pushSound (k:=(2934782,true)) (emptySound) step722) (by decide +kernel)

theorem step10427 : meaning (137542428670,false) :=
  row_sound (r:=⟨137542428670,false,[(26,0)]⟩)
    (pushSound (k:=(36366334,true)) (emptySound) step523) (by decide +kernel)

theorem step10428 : meaning (137542166526,false) :=
  row_sound (r:=⟨137542166526,false,[(17,0)]⟩)
    (pushSound (k:=(103081982,true)) (emptySound) step10384) (by decide +kernel)

theorem step10429 : meaning (101246974,false) :=
  row_sound (r:=⟨101246974,false,[(19,0)]⟩)
    (pushSound (k:=(100722686,true)) (emptySound) step10374) (by decide +kernel)

theorem step10430 : meaning (100853758,false) :=
  row_sound (r:=⟨100853758,false,[(14,0)]⟩)
    (pushSound (k:=(174078,true)) (emptySound) step1606) (by decide +kernel)

theorem step10431 : meaning (67692542,true) :=
  row_sound (r:=⟨67692542,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(19,12),(26,13)]⟩)
    (pushSound (k:=(583678,false)) (pushSound (k:=(67168254,false)) (pushSound (k:=(550910,false)) (pushSound (k:=(567294,false)) (pushSound (k:=(575486,false)) (pushSound (k:=(582654,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(583614,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step495) step86) step137) step228) step514) step1690) FiniteStrategy.ThirteenCert.step871) step517) step1468) step10373) step519) (by decide +kernel)

theorem step10432 : meaning (67823614,false) :=
  row_sound (r:=⟨67823614,false,[(17,0)]⟩)
    (pushSound (k:=(67692542,true)) (emptySound) step10431) (by decide +kernel)

theorem step10433 : meaning (101378046,true) :=
  row_sound (r:=⟨101378046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(34269182,false)) (pushSound (k:=(67823614,false)) (pushSound (k:=(100853758,false)) (pushSound (k:=(101246974,false)) (pushSound (k:=(34236414,false)) (pushSound (k:=(698366,false)) (pushSound (k:=(706558,false)) (pushSound (k:=(34268158,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(33744638,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(34138046,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step495) step513) step496) step2028) step10348) step498) FiniteStrategy.ThirteenCert.step2887) step2063) step1463) step10429) step10430) step10432) step521) (by decide +kernel)

theorem step10434 : meaning (1175382014,false) :=
  row_sound (r:=⟨1175382014,false,[(18,0)]⟩)
    (pushSound (k:=(101378046,true)) (emptySound) step10433) (by decide +kernel)

theorem step10435 : meaning (1143924734,false) :=
  row_sound (r:=⟨1143924734,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step10436 : meaning (103606270,false) :=
  row_sound (r:=⟨103606270,false,[(13,0)]⟩)
    (pushSound (k:=(2934782,true)) (emptySound) step722) (by decide +kernel)

theorem step10437 : meaning (103475198,false) :=
  row_sound (r:=⟨103475198,false,[(21,0)]⟩)
    (pushSound (k:=(101378046,true)) (emptySound) step10433) (by decide +kernel)

theorem step10438 : meaning (101640190,false) :=
  row_sound (r:=⟨101640190,false,[(18,0)]⟩)
    (pushSound (k:=(101378046,true)) (emptySound) step10433) (by decide +kernel)

theorem step10439 : meaning (70182910,false) :=
  row_sound (r:=⟨70182910,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step10440 : meaning (103737342,true) :=
  row_sound (r:=⟨103737342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(21,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(36628478,false)) (pushSound (k:=(70182910,false)) (pushSound (k:=(101640190,false)) (pushSound (k:=(103213054,false)) (pushSound (k:=(103475198,false)) (pushSound (k:=(103606270,false)) (pushSound (k:=(36595710,false)) (pushSound (k:=(3057662,false)) (pushSound (k:=(3065854,false)) (pushSound (k:=(34530302,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(103212798,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step422) step88) step496) step10323) step10348) step602) step1954) step10424) step10425) step10436) step10437) step10395) step10438) step10439) step608) (by decide +kernel)

theorem step10441 : meaning (137542690814,false) :=
  row_sound (r:=⟨137542690814,false,[(37,0)]⟩)
    (pushSound (k:=(103737342,true)) (emptySound) step10440) (by decide +kernel)

theorem step10442 : meaning (1177479166,false) :=
  row_sound (r:=⟨1177479166,false,[(30,0)]⟩)
    (pushSound (k:=(103737342,true)) (emptySound) step10440) (by decide +kernel)

theorem step10443 : meaning (138616432638,true) :=
  row_sound (r:=⟨138616432638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(21,15),(25,16),(26,17),(30,18),(37,19)]⟩)
    (pushSound (k:=(1177479166,false)) (pushSound (k:=(137542690814,false)) (pushSound (k:=(1110370302,false)) (pushSound (k:=(1143924734,false)) (pushSound (k:=(1175382014,false)) (pushSound (k:=(137542166526,false)) (pushSound (k:=(137542428670,false)) (pushSound (k:=(1177348094,false)) (pushSound (k:=(36595710,false)) (pushSound (k:=(3057662,false)) (pushSound (k:=(1076807678,false)) (pushSound (k:=(34530302,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(103212798,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step422) step88) step496) step10323) step10348) step602) step10423) step10424) step10425) step10426) step10427) step10428) step10434) step10435) step1799) step10441) step10442) (by decide +kernel)

theorem step10444 : meaning (139153303550,false) :=
  row_sound (r:=⟨139153303550,false,[(29,0)]⟩)
    (pushSound (k:=(138616432638,true)) (emptySound) step10443) (by decide +kernel)

theorem step10445 : meaning (18298623998,false) :=
  row_sound (r:=⟨18298623998,false,[(14,0)]⟩)
    (pushSound (k:=(11442174,true)) (emptySound) step1812) (by decide +kernel)

theorem step10446 : meaning (172430899198,false) :=
  row_sound (r:=⟨172430899198,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step10447 : meaning (539277054,false) :=
  row_sound (r:=⟨539277054,false,[(15,0)]⟩)
    (pushSound (k:=(2373374,true)) (emptySound) step801) (by decide +kernel)

theorem step10448 : meaning (556054526,false) :=
  row_sound (r:=⟨556054526,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10449 : meaning (554481662,false) :=
  row_sound (r:=⟨554481662,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10450 : meaning (539801598,false) :=
  row_sound (r:=⟨539801598,false,[(18,0)]⟩)
    (pushSound (k:=(2668542,true)) (emptySound) step1620) (by decide +kernel)

theorem step10451 : meaning (34379446270,false) :=
  row_sound (r:=⟨34379446270,false,[(35,0)]⟩)
    (pushSound (k:=(19707902,true)) (emptySound) step3063) (by decide +kernel)

theorem step10452 : meaning (34916317182,true) :=
  row_sound (r:=⟨34916317182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(19,13),(21,14),(24,15),(29,16),(35,17)]⟩)
    (pushSound (k:=(556578814,false)) (pushSound (k:=(34379446270,false)) (pushSound (k:=(539801598,false)) (pushSound (k:=(554481662,false)) (pushSound (k:=(556054526,false)) (pushSound (k:=(19445758,false)) (pushSound (k:=(19675134,false)) (pushSound (k:=(2922494,false)) (pushSound (k:=(2926590,false)) (pushSound (k:=(537703422,false)) (pushSound (k:=(19445246,false)) (pushSound (k:=(539277054,false)) (pushSound (k:=(571262,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(275422,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step2345) step71) step140) step10447) RootLocalSteps.step467) step2011) step3055) step3058) step3059) step1621) step10448) step10449) step10450) step10451) step3064) (by decide +kernel)

theorem step10453 : meaning (70404843304958,false) :=
  row_sound (r:=⟨70404843304958,false,[(26,0)]⟩)
    (pushSound (k:=(36032018430,true)) (emptySound) step3448) (by decide +kernel)

theorem step10454 : meaning (173001078782,false) :=
  row_sound (r:=⟨173001078782,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step10455 : meaning (17291474686,false) :=
  row_sound (r:=⟨17291474686,false,[(15,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step10456 : meaning (10786814,false) :=
  row_sound (r:=⟨10786814,false,[(12,0)]⟩)
    (pushSound (k:=(2394110,true)) (emptySound) step641) (by decide +kernel)

theorem step10457 : meaning (44357630,true) :=
  row_sound (r:=⟨44357630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(18,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(10803198,false)) (pushSound (k:=(35969022,false)) (pushSound (k:=(42260478,false)) (pushSound (k:=(44095486,false)) (pushSound (k:=(44324862,false)) (pushSound (k:=(10786814,false)) (pushSound (k:=(2410494,false)) (pushSound (k:=(33870846,false)) (pushSound (k:=(10540542,false)) (pushSound (k:=(8705790,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step598) FiniteStrategy.ThirteenCert.step630) FiniteStrategy.ThirteenCert.step607) step239) FiniteStrategy.ThirteenCert.step608) step1778) step718) step10456) step5599) FiniteStrategy.ThirteenCert.step628) step1839) step1967) step2489) (by decide +kernel)

theorem step10458 : meaning (17224357886,false) :=
  row_sound (r:=⟨17224357886,false,[(17,0)]⟩)
    (pushSound (k:=(44357630,true)) (emptySound) step10457) (by decide +kernel)

theorem step10459 : meaning (137533765630,false) :=
  row_sound (r:=⟨137533765630,false,[(12,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step10460 : meaning (128251902,false) :=
  row_sound (r:=⟨128251902,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10461 : meaning (128120830,false) :=
  row_sound (r:=⟨128120830,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step10462 : meaning (67430398,true) :=
  row_sound (r:=⟨67430398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(26,13)]⟩)
    (pushSound (k:=(321534,false)) (pushSound (k:=(67168254,false)) (pushSound (k:=(288766,false)) (pushSound (k:=(305150,false)) (pushSound (k:=(313342,false)) (pushSound (k:=(320510,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(67430142,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step469) step137) step10387) step310) step547) step621) step622) step966) step10373) step551) (by decide +kernel)

theorem step10463 : meaning (67561470,false) :=
  row_sound (r:=⟨67561470,false,[(17,0)]⟩)
    (pushSound (k:=(67430398,true)) (emptySound) step10462) (by decide +kernel)

theorem step10464 : meaning (101115902,true) :=
  row_sound (r:=⟨101115902,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(25,14),(26,15)]⟩)
    (pushSound (k:=(34007038,false)) (pushSound (k:=(67561470,false)) (pushSound (k:=(100853758,false)) (pushSound (k:=(100984830,false)) (pushSound (k:=(33974270,false)) (pushSound (k:=(436222,false)) (pushSound (k:=(444414,false)) (pushSound (k:=(34006014,false)) (pushSound (k:=(67298814,false)) (pushSound (k:=(101115646,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step457) step469) step496) step10327) step10371) step611) step2090) step660) step983) step10382) step10430) step10463) step625) (by decide +kernel)

theorem step10465 : meaning (17306155006,false) :=
  row_sound (r:=⟨17306155006,false,[(12,0)]⟩)
    (pushSound (k:=(101115902,true)) (emptySound) step10464) (by decide +kernel)

theorem step10466 : meaning (137558947838,false) :=
  row_sound (r:=⟨137558947838,false,[(10,0)]⟩)
    (pushSound (k:=(50787326,true)) (emptySound) step2976) (by decide +kernel)

theorem step10467 : meaning (42398718,true) :=
  row_sound (r:=⟨42398718,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(8844286,false)) (pushSound (k:=(34010110,false)) (pushSound (k:=(42136574,false)) (pushSound (k:=(42267646,false)) (pushSound (k:=(8811518,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(34001918,false)) (pushSound (k:=(34006014,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(42136318,false)) (pushSound (k:=(45950,false)) (pushSound (k:=(58302,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1000) step1550) step136) step1518) RootLocalSteps.step271) step611) step1964) step409) step1238) step1781) step1686) step2579) step3178) (by decide +kernel)

theorem step10468 : meaning (154730428414,false) :=
  row_sound (r:=⟨154730428414,false,[(10,0)]⟩)
    (pushSound (k:=(42398718,true)) (emptySound) step10467) (by decide +kernel)

theorem step10469 : meaning (77903614,false) :=
  row_sound (r:=⟨77903614,false,[(12,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step10470 : meaning (75822846,false) :=
  row_sound (r:=⟨75822846,false,[(26,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step10471 : meaning (77919998,true) :=
  row_sound (r:=⟨77919998,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(18,12),(21,13),(23,14),(26,15)]⟩)
    (pushSound (k:=(10811134,false)) (pushSound (k:=(69531390,false)) (pushSound (k:=(75822846,false)) (pushSound (k:=(10548990,false)) (pushSound (k:=(2389758,false)) (pushSound (k:=(77903614,false)) (pushSound (k:=(8705790,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(8450814,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step134) step37) step134) step164) step165) step10307) step239) step10469) step929) step1530) step10470) step10311) step259) (by decide +kernel)

theorem step10472 : meaning (17257920254,false) :=
  row_sound (r:=⟨17257920254,false,[(17,0)]⟩)
    (pushSound (k:=(77919998,true)) (emptySound) step10471) (by decide +kernel)

theorem step10473 : meaning (17205490686,false) :=
  row_sound (r:=⟨17205490686,false,[(34,0)]⟩)
    (pushSound (k:=(25621502,true)) (emptySound) step3179) (by decide +kernel)

theorem step10474 : meaning (69658622,false) :=
  row_sound (r:=⟨69658622,false,[(14,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step10475 : meaning (94812158,false) :=
  row_sound (r:=⟨94812158,false,[(12,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step10476 : meaning (27686910,false) :=
  row_sound (r:=⟨27686910,false,[(17,0)]⟩)
    (pushSound (k:=(27555838,true)) (emptySound) step1334) (by decide +kernel)

theorem step10477 : meaning (94697470,false) :=
  row_sound (r:=⟨94697470,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10478 : meaning (94566398,false) :=
  row_sound (r:=⟨94566398,false,[(15,0)]⟩)
    (pushSound (k:=(27424766,true)) (emptySound) step9238) (by decide +kernel)

theorem step10479 : meaning (17272600574,false) :=
  row_sound (r:=⟨17272600574,false,[(15,0)]⟩)
    (pushSound (k:=(25589758,true)) (emptySound) step1006) (by decide +kernel)

theorem step10480 : meaning (86439934,false) :=
  row_sound (r:=⟨86439934,false,[(15,0)]⟩)
    (pushSound (k:=(19298302,true)) (emptySound) step1187) (by decide +kernel)

theorem step10481 : meaning (10926078,false) :=
  row_sound (r:=⟨10926078,false,[(12,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step10482 : meaning (10811390,false) :=
  row_sound (r:=⟨10811390,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10483 : meaning (10680318,false) :=
  row_sound (r:=⟨10680318,false,[(14,0)]⟩)
    (pushSound (k:=(10663934,true)) (emptySound) step1609) (by decide +kernel)

theorem step10484 : meaning (17188714494,false) :=
  row_sound (r:=⟨17188714494,false,[(9,0)]⟩)
    (pushSound (k:=(8582654,true)) (emptySound) step3460) (by decide +kernel)

theorem step10485 : meaning (2553854,false) :=
  row_sound (r:=⟨2553854,false,[(9,0)]⟩)
    (pushSound (k:=(2291198,true)) (emptySound) step1673) (by decide +kernel)

theorem step10486 : meaning (10942462,false) :=
  row_sound (r:=⟨10942462,false,[(13,0)]⟩)
    (pushSound (k:=(10934270,true)) (emptySound) step2493) (by decide +kernel)

theorem step10487 : meaning (17190811646,true) :=
  row_sound (r:=⟨17190811646,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(21,15),(23,16),(34,17)]⟩)
    (pushSound (k:=(10942462,false)) (pushSound (k:=(2553854,false)) (pushSound (k:=(17188714494,false)) (pushSound (k:=(10680318,false)) (pushSound (k:=(10811390,false)) (pushSound (k:=(10909694,false)) (pushSound (k:=(10926078,false)) (pushSound (k:=(17190803454,false)) (pushSound (k:=(2549758,false)) (pushSound (k:=(8844286,false)) (pushSound (k:=(10679806,false)) (pushSound (k:=(10942206,false)) (pushSound (k:=(178046,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step1000) step85) step1595) step3289) step345) step3178) step662) step2494) step10481) step1339) step10482) step10483) step10484) step10485) step10486) (by decide +kernel)

theorem step10488 : meaning (17257920510,false) :=
  row_sound (r:=⟨17257920510,false,[(26,0)]⟩)
    (pushSound (k:=(17190811646,true)) (emptySound) step10487) (by decide +kernel)

theorem step10489 : meaning (17207588862,false) :=
  row_sound (r:=⟨17207588862,false,[(9,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step10490 : meaning (94828542,false) :=
  row_sound (r:=⟨94828542,false,[(10,0)]⟩)
    (pushSound (k:=(25621502,true)) (emptySound) step3179) (by decide +kernel)

theorem step10491 : meaning (17274697726,true) :=
  row_sound (r:=⟨17274697726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(21,15),(23,16),(24,17),(26,18),(34,19)]⟩)
    (pushSound (k:=(94828542,false)) (pushSound (k:=(17207588862,false)) (pushSound (k:=(17257920510,false)) (pushSound (k:=(86439934,false)) (pushSound (k:=(17272600574,false)) (pushSound (k:=(94566398,false)) (pushSound (k:=(94697470,false)) (pushSound (k:=(27686910,false)) (pushSound (k:=(94812158,false)) (pushSound (k:=(17190803454,false)) (pushSound (k:=(69658622,false)) (pushSound (k:=(17205490686,false)) (pushSound (k:=(94565886,false)) (pushSound (k:=(17257920254,false)) (pushSound (k:=(16955262,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(8811486,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step1000) step85) step1868) step10472) step10417) step10473) step10474) step2494) step10475) step10476) step10477) step10478) step10479) step10480) step10488) step10489) step10490) (by decide +kernel)

theorem step10492 : meaning (154713651198,false) :=
  row_sound (r:=⟨154713651198,false,[(37,0)]⟩)
    (pushSound (k:=(17274697726,true)) (emptySound) step10491) (by decide +kernel)

theorem step10493 : meaning (111605502,false) :=
  row_sound (r:=⟨111605502,false,[(15,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step10494 : meaning (44488702,false) :=
  row_sound (r:=⟨44488702,false,[(17,0)]⟩)
    (pushSound (k:=(44357630,true)) (emptySound) step10457) (by decide +kernel)

theorem step10495 : meaning (126285822,false) :=
  row_sound (r:=⟨126285822,false,[(12,0)]⟩)
    (pushSound (k:=(101115902,true)) (emptySound) step10464) (by decide +kernel)

end Sylver.RootExtensions
