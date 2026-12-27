--CounterArguments.lean:反驳层:日方三类主张的逐条回应(框架文档§15)
--章节顺序:
--   1. JapanTerraNullius
--   2. JapanIncorporation
--   3. JapanSanFrancisco
--   4. Rebuttals
--检索定位:在文件内搜索「章节:X」;对外引用写「CounterArguments.lean · 章节 X」。

import Concepts
import Evidence
import Law
import History
import Proofs

namespace DiaoyuLean

/- === 章节:JapanTerraNullius === -/

--JapanTerraNullius:反驳日本"无主地先占"异议(框架文档§10.1)
--异议:钓鱼岛在1895年前为无主地,日本通过和平先占取得主权
--反驳链(§10.1):
-- japanese_terra_nullius_claim(异议命题)
-- → requires proof of absence of prior title(无主地主张以不存在先前权源为前提)
-- → china_has_early_naming_and_route / china_has_coastal_defense_records(中国命名、航路、海防材料存在)
-- → japan_lacks_public_act_before_1895(日本1895年前无公开行为,H8/H9)
-- → nullius_fails(T2:非无主地)
--举证责任(§10.1):不能只由中方承担;日本主张无主地先占时,也须证明对象在相关时间处于无主状态
--若大量中国材料显示命名、航路、海防和行政联系,则日本应承担更强的反驳义务


--§10.1异议命题(改写为明确命题):钓鱼岛在日本秘密编入时点(1895年1月)为无主地
--登记为命题类型(def,非公理):体系不主张其为真,反驳以该命题为假设参数推出False
abbrev japanese_terra_nullius_claim : Prop := IsTerraNullius "1895-01" DiaoyuDao

--材料链一:中国早期命名与航路记录存在(§10.1反驳链第二级;H1/H3)
theorem china_has_early_naming_and_route :
    earlyNaming shunfengxiangsong.doc "钓鱼屿" DiaoyuDao "约15世纪初" MingDynasty ∧
    voyageRoute chenkan_shiliuqiulu.doc "陈侃使团" [DiaoyuDao, HuangweiYu, ChiweiYu] :=
  ⟨h1_shunfeng_diaoyu, h3_chenkan_route⟩

--材料链二:中国海防记录存在(H5;海防意识不等于完整民事行政管辖,§11.2)
theorem china_has_coastal_defense_records :
    coastalDefenseInclusion zhengruozeng_chouhai.doc "1561" DiaoyuDao MingDynasty :=
  h5_ming_coastal_defense

--材料链三:日本1895年前无公开主权主张或行为(负面事实,须以档案检索为据;H8)
theorem japan_lacks_public_act_before_1895 :
    AbsenceOfPublicClaim ⟨"1403","1895-01","公历"⟩ JapanEmpire DiaoyuDao :=
  h8_japan_no_public_claim

--反驳一(经T2):异议命题与T2直接矛盾
theorem rebuttal_via_not_nullius (hClaim : IsTerraNullius "1895-01" DiaoyuDao) : False :=
  t2_not_terra_nullius hClaim

--反驳二(经T3公开性要件,不依赖T2):即便在"是否无主地"的争议上退让,秘密决议未满足公开性必要条件,先占仍不成立
--两个反驳互相独立:若审查者不接受rule_historical_connection_negates_nullius(T2失败),反驳二仍然成立——双线结构的独立性在此体现
theorem rebuttal_via_publicity (hOccupation : IsValidOccupation "1895-01" JapanEmpire DiaoyuDao) : False :=
  t3_via_publicity hOccupation

--§10.1结论:无主地先占异议在两个独立进攻点上均不成立
--举证责任结构见Evidence.lean · 章节 Reliability的burden_japan_terra_nullius(标准ClearAndConvincing,现状证据不足)

/- === 章节:JapanIncorporation === -/

--JapanIncorporation:反驳日本"1895年编入冲绳"异议(框架文档§10.2)
--异议:日本已将钓鱼岛正式编入冲绳县,因此具备合法权源
--§10.2六项核查:公开正式编入文件/管辖机关/持续行政措施/通知相关国家/战争期间/与马关条约制度联系
--原则(§10.2):控制事实可以成立,但控制与合法主权取得之间仍须填补法律步骤


--§10.2六项核查清单
structure IncorporationChecklist where
  publicInstrument : String--是否存在公开、正式、具有法律效力的编入文件
  authorityOrgan : String--是否设立管辖机关
  sustainedMeasures : String--是否持续实施行政措施
  notifiedStates : String--是否通知相关国家
  warContext : String--是否处于战争期间
  treatyLink : String--是否与《马关条约》的割让安排具有制度联系

--日本1895年编入行为的六项核查现状(以A1-A5/H8/H9为据;各项待核状态显式标注,不用结论覆盖)
def japan_1895_incorporation_checklist : IncorporationChecklist :=
  { publicInstrument := "不成立:1895-01为秘密内阁决议,未公开生效(待明治内阁文件核实)",
    authorityOrgan := "待核:冲绳县管辖机关是否及于钓鱼岛,须查地方行政档案",
    sustainedMeasures := "部分成立:A5控制事实成立,但控制不等于合法主权取得(§5.2)",
    notifiedStates := "不成立:A3秘密决议,未以与其他领土行为相同的方式向外国公开通知",
    warContext := "成立:A2甲午战争期间",
    treatyLink := "成立:A4先于或伴随《马关条约》割让安排" }

--§10.2异议命题(改写为明确命题):1895年编入行为构成有效先占,日本因此具备合法权源
--登记为命题类型(abbrev,非公理):体系不主张其为真,反驳以该命题为假设参数推出False
abbrev japanese_incorporation_claim : Prop := IsValidOccupation "1895-01" JapanEmpire DiaoyuDao

--反驳:异议命题与T3直接矛盾(取公开性推导,不依赖T2;经无主地要件的推导见Proofs.lean · 章节 InvalidOccupation)
theorem rebuttal_incorporation (hClaim : IsValidOccupation "1895-01" JapanEmpire DiaoyuDao) : False :=
  t3_not_valid_occupation hClaim

--§10.2对称登记(只登记不评判):日方自身文书中与"1895编入"相关的两项表述,供统一框架下并置处理
structure SymmetricRegistration where
  selfDescription:String--日方自身表述
  source:String--出处
  registeredDate:String--登记时间(本工程登记日,非文书日期)

def japan_self_descriptions : List SymmetricRegistration :=
  [ { selfDescription := "1933年该部将1895年1月事件追认为'已完成先占事例'(与硫黄岛先占并列)",
      source := "外務省《国際法先例彙輯(2)》昭和8年10月(机密),JACAR B04120002200,史料库08批",
      registeredDate := "2026-10-16" },
    { selfDescription := "1896年勅令第13号以「八重山諸島」概括纳入行政,未逐字列举钓鱼岛",
      source := "勅令第13号(官報第3804号1896-03-07刊载/JACAR A03020225300),史料库06/11批;见History.lean · 章节 Japan1895的imperial_ordinance_13_1896",
      registeredDate := "2026-10-16" } ]

--§10.2原则的Lean形态:控制事实(A5)成立也不推出有效先占——否则与T3矛盾
--此定理把"控制与合法主权取得之间仍须填补法律步骤"钉成可检验命题:任何"控制即权源"的论证都会推出False
theorem control_fact_does_not_establish_title :
    ¬(ExercisesEffectiveControl "1895-1945" JapanEmpire DiaoyuDao → IsValidOccupation "1895-01" JapanEmpire DiaoyuDao) :=
  fun h => t3_not_valid_occupation (h a5_administrative_control)

/- === 章节:JapanSanFrancisco === -/

--JapanSanFrancisco:反驳日本"旧金山和约"异议(框架文档§10.3)
--异议:旧金山和约及后续美日安排已经处理钓鱼岛的法律地位
--反驳链(§10.3):
-- japanese_postwar_title(异议命题:日本据战后安排取得钓鱼岛主权)
-- → depends on SF treaty disposition(依赖旧金山和约的处置)
-- → PRC excluded from SF treaty(W8:中国未被邀请参加缔约;独立登记,反驳四不调用)
-- → SF cannot extinguish PRC right without consent or binding legal basis(不能未经第三国同意消灭其权利;R11,独立登记)
-- → US only transferred administration(W10:1971年仅移交行政权;为建模依据,证明项用R7与定义)
-- → Japan did not acquire sovereignty by reversion(日本未因归还安排取得主权)
--原则(§10.3):不是简单声称"和约无效",而是分别处理中国代表性、缔约方权限、第三国权利和行政权性质
--不能先写所有旧金山和约条款对中国无效,再用来证明其中某一条无效(Law.lean · 章节 SanFrancisco同款纪律)


--§10.3异议命题(改写为明确命题):日本依旧金山对日和约取得对钓鱼岛的主权(时点取和约生效日1952-04-28)
--登记为命题类型(abbrev,非公理):体系不主张其为真,反驳以该命题为假设参数推出False
abbrev japanese_postwar_title_claim : Prop := HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao

--异议方的论证结构(内部归谬的入口):该异议主张日本战后主权来自旧金山和约的处分
--故若该主张成立,和约必曾作出「日本对钓鱼岛享有主权」的规定
--该前提与「和约未作此项规定」共同构成推理;若规则的两个参数为任意Prop且不出现在结论中,
--  其实质等于直接断言结论,不成其为推理
--该论证结构作为反驳的前提参数(hBasis)显式传入,体系不预先断言其成立(原先以公理形式登记,已改为参数)
--若规则的两个参数为任意Prop且不出现在结论中,其实质等于直接断言结论,不成其为推理;
--本条结论中出现Asserts,故hBasis须由反驳者给出,反驳仅在与和约未作该项规定核验并用时成立

--反驳一(经旧金山和约链):异议命题推出和约曾作此项规定,而该规定经UNTS作准文本核验不存在
--若异议方改称日本主权来自其他依据(如先占),本反驳不适用,该主张转入T2/T3处理
theorem rebuttal_via_san_francisco (hClaim : HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao)
  (hBasis : HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao → Asserts san_francisco_instrument (HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao)) : False :=
  sf_articles_do_not_enumerate_diaoyu (hBasis hClaim)

--规则二(行政权性质):行政权范围的移交未完成主权转移时,受让方不因该安排取得主权
--实例化:经Proofs.lean · 章节 USAdminNotSovereignty的t6_no_sovereignty_transfer(T6,真定理,等式由rfl给出)
axiom rule_administration_transfer_no_title (time:Date) (transferor:State) (transferee:State) (tty:MaritimeFeature)
  (hNoTransfer : ¬IsSovereigntyTransferred time transferor transferee (TerritorialAct.administrativeTransfer transferor transferee tty RightScope.Administrative time)) :
  ¬HasSovereignTitle time transferee tty

--反驳二(经1971年归还安排链):即便把主张时点取1971年协定签署,日本亦未因归还安排取得主权
theorem rebuttal_via_reversion (hClaim : HasSovereignTitle "1971-06-17" JapanContemporary DiaoyuDao) : False :=
  rule_administration_transfer_no_title "1971-06-17" UnitedStates JapanContemporary DiaoyuDao t6_no_sovereignty_transfer hClaim

/- === 章节:Rebuttals === -/

--Rebuttals:其余异议反驳与汇合反驳表(框架文档§10.4/§10.5/§14.3)
--§10.4日本"《马关条约》不包括钓鱼岛"异议 + §10.5日本"1970年代石油发现后才主张"异议 + §14.3对抗性审查表


--§10.4附属岛屿认定的五项材料
structure DependentIslandEvidence where
  negotiationBackground : String--谈判和缔约背景
  partiesUnderstanding : String--双方对台湾、澎湖及附属岛屿的理解
  subsequentDisposal : String--日本随后对该岛的处置
  geographicAttachment : String--地理上的附属关系
  routeAndAdminMaterials : String--中琉航路和行政资料

--钓鱼岛附属岛屿认定的五项材料现状(§11.4:综合判断,单一材料不足;待核项显式标注)
--经外国法查明报告核验,英文本第2(b)条"appertaining or belonging"措辞未逐字列举钓鱼岛(已核验),
--范围确定须经VCLT第31条解释(习惯国际法适用,规则已显式引入Law.lean · 章节 Shimonoseki)
def diaoyu_dependent_island_evidence : DependentIslandEvidence :=
  { negotiationBackground := "有方向待核:《马关议和中日谈话录》及李鸿章—伊藤博文往来文牍(《中日战争》丛刊、《日本外交文书》第28卷),用于'附属岛屿'当时的双方理解",
    partiesUnderstanding := "待核:双方对台湾、澎湖及附属岛屿范围的当时理解(条约解释对象)",
    subsequentDisposal := "部分满足:1895-01-14阁议决定原件(国公档秘別133号,史料库12批)及1896-03-05勅令13号御署名原本(06批)/官报3804号(11批)已核验;八重山郡作「八重山諸島」,未逐字列举",
    geographicAttachment := "部分满足:钓鱼岛位于台湾东北海域、与琉球诸岛以海槽分隔(关系谓词见Concepts§3.2);1971协定坐标线经作准文本核验含钓鱼岛所在海域(USCAR 27并合条款)",
    routeAndAdminMaterials := "部分满足:中琉航路与清代台湾附属岛屿行政材料(History/模块H3-H7)" }

--§10.4认定标准规则(解释性前提):五项材料综合认定附属岛屿;单一材料(如现代地图距离)不足以认定
--§10.4同时要求双向说明:否认"钓鱼岛必然包括"也须给出认定标准,不能只依据条约文本未逐字列举
--本规则有实质结论的蕴含,并接入VCLT第31条的解释授权,使其真正进入推理链
--「材料是否齐备」现为可单独争论的显式前提(DependentIslandCriteriaMet),而非隐含在规则内部
--这也是M1充实的形式接口:五项材料齐备即可据此推出IsPartOfSeizedTerritories,进而支撑T4
axiom DependentIslandCriteriaMet (ev:DependentIslandEvidence) : Prop
axiom rule_dependent_island_criteria {o:Type} (treaty:Treaty) (term:String)
  (ev:DependentIslandEvidence) (tty:o)
  (hPermit : InterpretationPermitted treaty term)
  (hMet : DependentIslandCriteriaMet ev) : IsPartOfSeizedTerritories tty

--承重前提声明:本异议反驳的承重前提即Law.lean · 章节 Shimonoseki的diaoyu_belongs_to_seized_china_territories
--该前提的充实依赖上列五项材料;它同时支撑T4(Proofs.lean · 章节 PostwarRestoration),是全证明链最关键、最需史料充实的一环
--若该前提被驳,T4/T5与综合结论按§14.2明确退化,不在文件中隐藏缺陷

--§10.5三个时间命题(必须区分):历史权源形成时间/当代公开主张时间/争端重新激活时间
structure ClaimTiming where
  rightFormationTime : Date--历史权源形成时间
  publicClaimTime : Date--当代公开主张时间
  disputeReactivationTime : Date--争端重新激活时间

--中国一方的三个时间(§10.5)
def china_claim_timing : ClaimTiming :=
  { rightFormationTime := "约15世纪初至1895-01(命名、航路、海防、行政材料的评价时点)",
    publicClaimTime := "1940年代(中华民国)至1949年后(中华人民共和国)",
    disputeReactivationTime := "1969年后(东海石油勘探激活争端)" }

--§10.5异议命题(改写为明确命题):中国在1969年以后发现石油资源才开始主张权利
--该异议的核心事实主张是「1950年代中国未提出抗议」,
--  而其否定即回应二所引的china_protests_1950s,故与回应二构成直接对立
--登记为命题类型(abbrev,非公理):体系不主张其为真,不构成与china_protests_1950s的对立公理
abbrev japanese_oil_timing_claim : Prop := ¬HasDiplomaticProtest "1950年代" PeopleRepublicOfChina DiaoyuDao

--回应一:历史权源的形成与石油时间无关——T1的评价时点为1895年1月,权源材料(命名/航路/海防)均在此之前
theorem rebuttal_oil_timing_formation : HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao :=
  t1_china_historical_connection

--回应二:日本控制期间中国持续提出外交抗议(1950年代),并非1970年代才开始主张
--证据已补(21/23/25批):外交部6件正式文本、1951-08-15事前声明、1951-09-18声明原版影印;时间与法律性质已纳入evidence_matrix W11;china_protests_1950s仍为显式axiom,不因史料闭合而升级为定理
theorem rebuttal_oil_timing_protest : HasDiplomaticProtest "1950年代" PeopleRepublicOfChina DiaoyuDao :=
  china_protests_1950s

--§14.3对抗性审查表:每条可能反驳对应本框架的应对命题与待补证据
structure RebuttalEntry where
  possibleRebuttal : String--可能反驳
  responseProposition : String--本框架的应对命题
  evidenceNeeded : String--需要补充的证据

def rebuttal_table : List RebuttalEntry :=
  [ { possibleRebuttal := "古书无法证明行政管辖",
      responseProposition := "历史联系不等于完整现代管辖;分层证据(T1结论用HasHistoricalConnection而非HasSovereignTitle,Proofs.lean · 章节 HistoricalTitle)",
      evidenceNeeded := "明清行政、巡海、海防和渔业材料" },
    { possibleRebuttal := "地图只是颜色",
      responseProposition := "地图仅作旁证,不单独证明边界(Evidence.lean · 章节 Map的证明力约束)",
      evidenceNeeded := "图例、作者、制图目的" },
    { possibleRebuttal := "日本1895年完成合法编入",
      responseProposition := "T3公开性要件失败(CounterArguments.lean · 章节 JapanIncorporation)",
      evidenceNeeded := "日本内阁档案、生效文件" },
    { possibleRebuttal := "旧金山和约已最终处分",
      responseProposition := "中国未参加及第三方权利不得任意处分(CounterArguments.lean · 章节 JapanSanFrancisco)",
      evidenceNeeded := "和约文本、缔约史、外交档案" },
    { possibleRebuttal := "1971年已移交日本",
      responseProposition := "T6:移交的是行政权或施政权(Proofs.lean · 章节 USAdminNotSovereignty)",
      evidenceNeeded := "美日协定原文、美国官方说明" },
    { possibleRebuttal := "中国1970年代才主张",
      responseProposition := "区分权源形成与当代公开主张;1950年代持续抗议(本节rebuttal_oil_timing_protest)",
      evidenceNeeded := "1950—1960年代外交文件" } ]

end DiaoyuLean
