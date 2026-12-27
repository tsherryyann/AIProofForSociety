--Law.lean:法律规则层:领土取得与转移规则及各法律文件(框架文档§15)
--章节顺序:
--   1. TerritorialAcquisition
--   2. CairoDeclaration
--   3. PotsdamProclamation
--   4. Surrender
--   5. Shimonoseki
--   6. SanFrancisco
--   7. OkinawaReversion
--   8. StateSuccession
--检索定位:在文件内搜索「章节:X」;对外引用写「Law.lean · 章节 X」。

import Concepts

namespace DiaoyuLean

/- === 章节:TerritorialAcquisition === -/

--TerritorialAcquisition:领土取得与转移规则(框架文档§6)
--大前提来自条约文本、国际法原则或明确引入的法律公理,本项目不自行编造国际法规则
--本模块定义Law层共享谓词、§6.2行为法律效果规则、§6.3取得与丧失词汇
--行为命题描述谁在何时以何种方式对待某岛屿;法律命题判断该行为是否产生主权取得、放弃、归还或继承效果,两者不能自动等价


--Law层共享谓词

axiom Asserts (instrument:LegalInstrument) (proposition:Prop) : Prop--法律文件作出某项主张或规定
axiom AcceptanceBy {a:Type} (s:a) (instrument:LegalInstrument) : Prop--主体接受某法律文件
axiom BoundByInstrument {a:Type} (s:a) (instrument:LegalInstrument) : Prop--主体受某法律文件约束
axiom ScopeOfTransfer (instrument:LegalInstrument) (scope:RightScope) : Prop--文件移交的权利范围
axiom AdjudicatesSovereignty (instrument:LegalInstrument) : Prop--文件对主权归属作出裁决
axiom IsValidTreaty (treaty:Treaty) : Prop--条约有效:缔约权限+同意+标的可识别(§6.2)
axiom MustReturnSeizedTerritories {a b:Type} (seizer:a) (to:b) : Prop--从seizer夺取的领土应归还to(战后归还义务)
axiom IsPartOfSeizedTerritories {o:Type} (tty:o) : Prop--属于被夺取的中国领土范围(§9.3核心概念)
axiom HasOccupationIntent {a o:Type} (time:Date) (s:a) (tty:o) : Prop--先占的国家意图
axiom WasPubliclyNotified {a o:Type} (time:Date) (s:a) (tty:o) : Prop--先占的公开性(通知相对人)
axiom HadLegalAuthority {a:Type} (time:Date) (s:a) : Prop--主体在time具有相应权限
axiom IsUnlawfulWar (war:String) : Prop--战争非法(前提性判断;实例化须显式声明并经法律专家确认)

--§6.2效果规则:发现只能支持联系和优先权源线索,命名支持认知与持续联系,巡海支持活动范围,海防编图可能支持防御意识,行政纳入才更接近管辖实践
--规则层面不存在从发现到主权权源的推导;有效先占的要件以下列必要条件表达(反向用于T3证明)

axiom rule_valid_occupation_requires_nullius {a o:Type} (time:Date) (s:a) (tty:o)
  (h:IsValidOccupation time s tty) : IsTerraNullius time tty--有效先占以无主地为前提
axiom rule_valid_occupation_requires_intent {a o:Type} (time:Date) (s:a) (tty:o)
  (h:IsValidOccupation time s tty) : HasOccupationIntent time s tty
axiom rule_valid_occupation_requires_publicity {a o:Type} (time:Date) (s:a) (tty:o)
  (h:IsValidOccupation time s tty) : WasPubliclyNotified time s tty
axiom rule_valid_occupation_requires_authority {a o:Type} (time:Date) (s:a) (tty:o)
  (h:IsValidOccupation time s tty) : HadLegalAuthority time s
axiom rule_valid_occupation_requires_control {a o:Type} (time:Date) (s:a) (tty:o)
  (h:IsValidOccupation time s tty) : ExercisesEffectiveControl time s tty
--四要素俱备只是可能有效,仍须结合当时法律与相对人状态(§6.2);必要条件不构成充分条件

axiom rule_cession_requires_valid_treaty {a b o:Type} (treaty:Treaty) (time:Date) (transferor:a) (transferee:b) (tty:o)
  (hCeded:IsCededByTreaty treaty tty transferor transferee) (hValid:IsValidTreaty treaty) : HasSovereignTitle time transferee tty--有效条约割让产生主权权源
axiom rule_administration_not_sovereignty (time:Date) (transferor:State) (transferee:State) (tty:MaritimeFeature)
  (act:TerritorialAct) (h:act = TerritorialAct.administrativeTransfer transferor transferee tty RightScope.Administrative time) :
  ¬IsSovereigntyTransferred time transferor transferee act--托管或归还安排下的行政权移交不产生主权转移(§6.2)
axiom rule_surrender_acceptance_binds {a:Type} (s:a) (instrument:LegalInstrument)
  (h:AcceptanceBy s instrument) : BoundByInstrument s instrument--接受文件即受其义务约束(§6.2)
axiom rule_bound_instrument_applies {a:Type} (s:a) (instrument:LegalInstrument) (p:Prop)
  (hBound:BoundByInstrument s instrument) (hAsserts:Asserts instrument p) : p--受文件约束时文件规定的内容对该主体产生义务
--本规则形式强度确高(p为任意命题),但这是「条约必须遵守」的正确形式——
--  条约内容的开放性决定了p不可预先限定,强行收窄反而误model。真实风险不在规则,而在Asserts实例的可靠性:
--  每条Asserts都须经作准文本核验。本工程仅L2(obligation_to_restore_seized_territories)使用本规则一次,
--  其两项输入W1(potsdam_restates_cairo)、W3(japan_accepts_potsdam)均为可查文本事实,故风险可控;
--  若日后复用本规则,须逐案重新审查其Asserts实例的文本依据,不得默认继承本次的核验结论。
axiom rule_conquest_validation_limited {a o:Type} (time:Date) (s:a) (tty:o) (war:String)
  (hSeizure:IsAcquiredByConquest time s tty war) (hUnlawful:IsUnlawfulWar war) : ¬IsValidOccupation time s tty--非法战争期间的夺取不构成有效先占;战争合法性实例化须显式声明(待法律专家确认)

--§6.3权利取得和丧失词汇:须分别证明,不能在一条规则中全部解决

axiom acquire_by_discovery {a o:Type} (time:Date) (s:a) (tty:o) : Prop--经发现取得(须结合其他要件)
axiom acquire_by_prescription {a o:Type} (time:Date) (s:a) (tty:o) : Prop--经时效取得
axiom acquire_by_cession {a o:Type} (time:Date) (s:a) (tty:o) : Prop--经割让取得
axiom acquire_by_effective_control {a o:Type} (time:Date) (s:a) (tty:o) : Prop--经有效控制取得
axiom lose_by_cession {a o:Type} (time:Date) (s:a) (tty:o) : Prop--因割让丧失
axiom lose_by_conquest {a o:Type} (time:Date) (s:a) (tty:o) : Prop--因征服丧失
axiom lose_by_renunciation {a o:Type} (time:Date) (s:a) (tty:o) : Prop--因放弃丧失
axiom suspend_by_wartime_occupation {a o:Type} (time:Date) (s:a) (tty:o) : Prop--因战时占领而中止
axiom extinguish_by_postwar_instrument {a o:Type} (time:Date) (s:a) (tty:o) : Prop--因战后文件而消灭
--须分别追问(§6.3):中国原有权利是否中断;中断是暂时还是永久;中断是否经合法方式;战后文件是恢复、确认还是重新分配权利;日本放弃是否等于中国自动恢复;中国恢复是否还需要后续国家行为

/- === 章节:CairoDeclaration === -/

--CairoDeclaration:《开罗宣言》(框架文档§8.1)
--1943年12月1日,中美英三国发表;关键措辞三要素:剥夺日本自1914年后取得的太平洋岛屿;日本从中国夺取的所有领土应归还中国;朝鲜在适当时机独立
--不能把宣言中针对台湾、澎湖的部分直接写成宣言逐字列举钓鱼岛
--证明目标:钓鱼岛属于日本从中国夺取、并与台湾共同构成历史问题的领土范围,或日本战后的返还义务通过台湾的战后处置覆盖相关岛屿


--法源核验(外国法查明报告):FRUS 1943, Conferences at Cairo and Tehran, pp. 448-449;
--Department of State Bulletin IX(232): 393(印刷版出处);FRUS官方网页(history.state.gov)沙箱内连接失败,列入后续查明任务(浏览器复核)
--关键措辞英文原文:"all the territories Japan has stolen from the Chinese, such as Manchuria, Formosa and
-- The Pescadores, shall be restored to the Republic of China"
--措辞结构:一般条款"all the territories"+"such as"列举式(满洲、台湾、澎湖列岛)——列举为示例而非穷尽,
--故宣言未逐字列举钓鱼岛,与工程摘要一致,未越界;其效力经波茨坦公告第8条与日本投降书转化为投降条款

def cairo_declaration : LegalInstrument :=
  { nature := "宣言", parties := ["美国","英国","中国"], signature := none, ratification := none, entryIntoForce := none,
    text := "开罗公报(1943年12月1日):日本自中国人所窃取之所有领土,如满洲、台湾及澎湖列岛等,应归还中华民国" }

--§8.1适用范围拆分:文件作出、日本接受、适用范围、归还义务、未规定事项
--归还义务的法律效果:日本从中国夺取的所有领土应归还中国(当时即中华民国;PRC继承问题另见Law.lean · 章节 StateSuccession)
axiom cairo_asserts_restoration : Asserts cairo_declaration (MustReturnSeizedTerritories JapanEmpire RepublicOfChina_1912)

/- === 章节:PotsdamProclamation === -/

--PotsdamProclamation:《波茨坦公告》(框架文档§8.1/§8.2)
--1945年7月26日;第八条限制日本主权范围,并重申开罗宣言之条件必须实施
--日本接受该公告是战后义务链条的起点(W3);投降文件与盟国受降文件必须配对处理(见Law.lean · 章节 Surrender)


--法源核验(外国法查明报告):日本国立国会图书馆官方数字化页(依外务省《日本外交年表并主要文书》转载)
--https://www.ndl.go.jp/constitution/e/etc/c06.html 当日实测200;第八条英文原文逐字核验与中文译本对应无误

def potsdam_proclamation : LegalInstrument :=
  { nature := "公告", parties := ["美国","英国","苏联","中国"], signature := none, ratification := none, entryIntoForce := none,
    text := "波茨坦公告(1945年7月26日):促令日本无条件投降;第八条规定日本主权范围并重申开罗宣言条件" }

--第八条(官方中译文关键措辞;英文原文经NDL官方页逐字核验)
--英文原文:"The terms of the Cairo Declaration shall be carried out and Japanese sovereignty shall be limited
-- to the islands of Honshu, Hokkaido, Kyushu, Shikoku and such minor islands as we determine."
def potsdam_article8 : String := "开罗宣言之条件必将实施,而日本之主权,必将限于本州、北海道、九州、四国及吾人所决定其他小岛之内"

axiom SovereigntyLimitedTo {a:Type} (s:a) (islands:List String) : Prop--主权限于所列岛屿(第八条)

--第八条:日本主权限于本州、北海道、九州、四国及盟国决定之小岛(W2)
-- [C级登记,不参与证明] axiom potsdam_article8_limits_sovereignty : Asserts potsdam_proclamation (SovereigntyLimitedTo JapanEmpire ["本州","北海道","九州","四国"])
--第八条重申开罗宣言条件:归还从中国夺取领土的义务经波茨坦公告链条适用(W1)
axiom potsdam_restates_cairo : Asserts potsdam_proclamation (MustReturnSeizedTerritories JapanEmpire RepublicOfChina_1912)
--日本接受《波茨坦公告》(W3)
axiom japan_accepts_potsdam : AcceptanceBy JapanEmpire potsdam_proclamation

/- === 章节:Surrender === -/

--Surrender:日本投降与盟国受降(框架文档§8.2)
--仅有日本单方声明不能完整证明义务来源;日本投降文件与盟国受降文件必须配对处理,不能只引用单方声明
--义务链条(§8.2):日本接受波茨坦公告→受其约束→经第八条受开罗宣言归还义务约束→负有归还所窃取中国领土的义务


--法源核验(外国法查明报告):日本国立国会图书馆官方数字化页(转载外务省《日本占领及管理重要文书》第1卷,1949)
--当日实测200;另见Bevans, Treaties and Other International Agreements of the United States of America, vol. 3, pp. 1251-53
--投降书关键两句英文原文(NDL页逐字核验):
-- "hereby accept the provisions set forth in the declaration issued by the heads of the Governments of the United States,
--  China and Great Britain on 26 July 1945, at Potsdam, and subsequently adhered to by the Union of Soviet Socialist Republics"
-- "We hereby undertake for the Emperor, the Japanese Government and their successors to carry out the provisions
--  of the Potsdam Declaration in good faith"
--受文主体为"天皇、日本政府及其继承者"(the Emperor, the Japanese Government and their successors)

def japanese_surrender_date : Date := "1945-09-02"

def japanese_surrender_instrument : LegalInstrument :=
  { nature := "投降书", parties := ["日本"], signature := none, ratification := none, entryIntoForce := none,
    text := "日本投降书(1945年9月2日签署):日本天皇、日本政府及大本营接受波茨坦公告条款,承诺忠诚履行" }

--盟国受降记录:接受方为各同盟国;投降文件与受降文件配对(W4)
--受降方九国在投降书页内逐一列名(NDL官方页核验);盟国受降文件(1945年9月2日密苏里号受降签字;各受降区分别受降)
def allied_acceptance_record : SurrenderAcceptance :=
  { surrenderInstrument := japanese_surrender_instrument,
    acceptingParties := ["美国","英国","苏联","中国","澳大利亚","加拿大","法国","荷兰","新西兰"],
    acceptanceAct := "盟国受降文件(1945年9月2日密苏里号受降签字;各受降区分别受降)",
    date := japanese_surrender_date }

axiom AcceptanceByAlliedPowers (record:SurrenderAcceptance) : Prop--盟国接受投降(配对生效)
-- [C级登记,不参与证明] axiom allied_acceptance : AcceptanceByAlliedPowers allied_acceptance_record

--§8.2义务链条:以下为可检验的证明步骤,每一步只使用显式前提与规则
--日本接受波茨坦公告→受该公告约束(rule_surrender_acceptance_binds)
theorem japan_bound_by_potsdam : BoundByInstrument JapanEmpire potsdam_proclamation :=
  rule_surrender_acceptance_binds JapanEmpire potsdam_proclamation japan_accepts_potsdam

--受公告约束+公告第八条重申开罗宣言归还义务→归还义务适用于日本(rule_bound_instrument_applies)
theorem obligation_to_restore_seized_territories : MustReturnSeizedTerritories JapanEmpire RepublicOfChina_1912 :=
  rule_bound_instrument_applies JapanEmpire potsdam_proclamation _ japan_bound_by_potsdam potsdam_restates_cairo

--还应区分(§8.2):日本在1945年接受《波茨坦公告》;日本签署或接受投降条款;盟国接受投降;投降文件对战后领土安排的法律效力
--投降接受只产生公告与投降文件项下义务,不直接产生领土归属结论;归属命题须结合T1-T4历史与条约前提(见Proofs模块,待写)

/- === 章节:Shimonoseki === -/

--Shimonoseki:《马关条约》(框架文档§8.3)
--1895年4月17日签署;应拆为对象、效力与战后命运
--需要证明钓鱼岛属于被割让的台湾附属岛屿,不能说在附近所以必然包括
--日本方面也不能以条约没有逐字列出钓鱼岛,就直接证明其不属于割让范围;附属岛屿是否涵盖应根据条约解释、地理关系、行政实践、地图及双方行为综合判断
--
--法源核验(外国法查明报告):
-- 中文作准本:王铁崖编《中外旧约章汇编》第1册(三联书店1957)——具体页码待图书馆实体核验
-- 英文本:Hertslet's China Treaties;经OPIL与IBRU两源核对一致
-- 无官方电子作准本(1895年早于国际联盟条约登记制度,LNTS/UNTS均不收录)


--条款为摘要,正式引用须核对条约原文(§4.3原件—译本—条款—效力链条)
--边界说明(方法论,非证明前提):
--  本工程不主张任何"民国或新中国继承马关条约"的命题;T4/T5的权源恢复经战后归还规则(rule_return_restores_title),
--  不以马关条约继续有效为据。
--  史实层面:民国初年曾概括承认前清旧约;1941-12-09对日宣战布告宣布废止中日间一切条约;
--  战后依开罗宣言、波茨坦公告与日本投降归还台湾。1949年《共同纲领》第55条对旧条约审查后分别处理(承认/废除/修改/重订)。
--  本条约仅作1895年日本割占台湾及附属岛屿之历史事实根据(A6/M1),不承认其作为剥夺中国领土主权之合法依据。
--  不对历代王朝正统性作判断:清为1895年时中国的执政政治体(Polity)。
def shimonoseki_treaty : Treaty :=
  { name := "马关条约(下关条约)", parties := ["清朝","日本帝国"],
    articles := ["第二款(b):台湾全岛及所有附属各岛屿、澎湖列岛永远让与日本(中文作准本摘要)",
      "英文本第2(b)条原文(已核验,OPIL/IBRU两源一致):The island of Formosa together with all islands appertaining or belonging to the said island of Formosa"],
    reservations := [],
    succession := "abrogated_or_terminated_after_war(战后地位经日本投降与战后安排处理,具体效果待战后文件确认)",
    date := "1895-04-17" }

--割让事实(历史事实层):清政府将台湾全岛及所有附属各岛屿、澎湖列岛割让与日本
--注意:TerritorialAct.treatyCession的actor限State;清政府作为Polity的割让用多态谓词IsCededByTreaty表达(Concepts遗留注意第1条)
axiom shimonoseki_ceded_taiwan : IsCededByTreaty shimonoseki_treaty Taiwan QingDynasty JapanEmpire

--条约解释规则(C类解释性前提;法律查明报告建议显式引入)
--1969年《维也纳条约法公约》第31条:条约应依其上下文并参照其目的与宗旨善意解释;马关条约早于VCLT,第31-32条作为习惯国际法规则适用
--本规则是M1条约解释环节的解释性前提:第2(b)条"appertaining or belonging to the said island of Formosa"的范围须解释确定
--(英文本原文经OPIL与IBRU两源核验一致),不能仅以文本未逐字列举钓鱼岛为由确定其不在范围内(§10.4双向认定标准)
--VCLT第31条授权按上下文与目的宗旨解释特定条约用语;须先满足解释要件(上下文、目的宗旨、善意)方得授权;
--  该授权是「附属岛屿认定」(CounterArguments的rule_dependent_island_criteria)进入推理链的合法入口
axiom InterpretationConditionsMet (treaty:Treaty) (term:String) : Prop--解释要件:依上下文、参照目的与宗旨、善意解释(VCLT第31条第1项)
axiom InterpretationPermitted (treaty:Treaty) (term:String) : Prop
axiom rule_treaty_interpretation_vclt31 (treaty:Treaty) (term:String) (hConditions : InterpretationConditionsMet treaty term) : InterpretationPermitted treaty term
--§9.3/§13.4核心中间命题:钓鱼岛属于日本从中国夺取、并与台湾共同构成历史问题的领土范围
--在此之前作为显式前提引入,以避免把结论伪装成已证定理;若该前提被推翻,综合结论将在T4处失败而非隐藏缺陷
--M1的条约解释落点(法律查明报告衔接):英文本第2(b)条"appertaining or belonging"措辞未逐字列举钓鱼岛,范围须解释确定
--充实途径四项:①谈判缔约背景——《马关议和中日谈话录》及李鸿章—伊藤博文往来文牍(《中日战争》丛刊、《日本外交文书》第28卷);
-- ②条约解释规则——rule_treaty_interpretation_vclt31(VCLT第31条作为习惯国际法,已显式引入);
-- ③日本随后处置——1895-01-14阁议决定原件(jacar.go.jp检索)及1896年编入冲绳县八重山郡敕令(第13号号次与「八重山諸島」正文已核验,史料库06/11批;见History.lean的imperial_ordinance_13_1896);
-- ④双向认定标准(§10.4)——日方"不包含在马关割让范围内"的主张同样需要给出"附属岛屿"认定标准,双方共用同一解释框架
--★M1必要条件A(马关链09批 kh55/tw24释读)/B(1894-12-27→1895-01-11密文,MOFA《日本外交文書》第23卷 pp.531-532影印)均已到位;
--  待第二复核人按§7直链抽查重签(签收表见 命题证据状态与M1复核口径.md §四(9页合卷见 史料库/_M1复核最小包/_M1复核_9页合卷.pdf));重签后方可解除"待充实";本体仍为显式 axiom，E8 路径未通电
axiom diaoyu_belongs_to_seized_china_territories : IsPartOfSeizedTerritories DiaoyuDao

/- === 章节:SanFrancisco === -/

--SanFrancisco:旧金山对日和约(框架文档§8.4)
--1951年9月8日签署,1952年4月28日生效;当时中华人民共和国与中华民国均未被邀请参加缔约(W8,在争议情形下被排除)
--不能先写所有旧金山和约条款对中国无效,再用来证明其中某一条无效
--正确顺序:先审查代表性、缔约权限、第三国权利和具体条款;然后判断中国是否受其约束


--法源核验(外国法查明报告):联合国条约集(UNTS)第136卷No.1832作准英文文本,当日实测200;
--缔约方名单与生效日(1952-04-28)经作准文本核验一致;OPIL中日双视角条目交叉核对

--条款为摘要,正式引用须核对条约原文(§4.3原件—译本—条款—效力链条)
def san_francisco_treaty : Treaty :=
  { name := "旧金山对日和约", parties := ["美国","日本","英国","法国","等四十九国(摘要)"],
    articles := ["第二条:日本放弃对朝鲜、台湾及澎湖之权利、权原与请求(摘要)",
      "第三条:日本同意美国向联合国提出将琉球诸岛、小笠原群岛等置于托管制度下,美国有权行使行政、立法与司法权力(摘要)"],
    reservations := [],
    succession := "待战后安排处理", date := "1951-09-08" }

--§8.4对中国至少存在以下独立问题,须分别处理
--中国是否参与缔约;当时代表中国的政治实体为何;盟国内部对中国代表权存在何种分歧
--和约第二条与第三条如何处分日本权利;相关行政安排是否包括钓鱼岛;和约能否处分第三国原有权利;中华人民共和国是否受该条约约束

--第二条:日本放弃台湾、澎湖权利(W6);放弃不等于自动确定新权利归属,也不等于自动转移给日本或处于悬而未决状态
axiom sf_treaty_japan_renounces_taiwan : IsRenouncedBy san_francisco_treaty JapanEmpire Taiwan

--旧金山和约的法律文件形态:约束关系谓词(BoundByInstrument/Asserts)收LegalInstrument,而契约为Treaty,
--故在此作形态转换,使W8与§8.4的命题可进入形式推理
def san_francisco_instrument : LegalInstrument :=
  { nature := "和约", parties := san_francisco_treaty.parties, signature := none,
    ratification := none, entryIntoForce := none,
    text := "旧金山对日和约(1951-09-08签署,1952-04-28生效)" }

--事实层命题(已核验,外国法查明报告经UNTS作准文本):和约第二条与第三条均未逐字提及钓鱼岛
--和约未作出「日本对钓鱼岛享有主权」的规定
axiom sf_articles_do_not_enumerate_diaoyu :
  ¬Asserts san_francisco_instrument (HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao)

--和约对钓鱼岛的主权归属既未作肯定亦未作否定(即「未处分」);与本文件上一条合起来排除「和约已定其归属」
--报告衔接要求:不得写成「第3条包含钓鱼岛」或「第3条不包含钓鱼岛」的定论,故此条只表达未处分
axiom sf_treaty_disposition_of_diaoyu_disputed :
  ¬Asserts san_francisco_instrument (¬HasSovereignTitle "1952-04-28" JapanEmpire DiaoyuDao)

--中华人民共和国未被邀请参加缔约,故不受该和约约束(W8:当时PRC与ROC在争议情形下均被排除)
-- [C级登记,不参与证明] axiom sf_treaty_excludes_prc : ¬BoundByInstrument PeopleRepublicOfChina san_francisco_instrument

--和约不能未经第三国同意或有拘束力的法律依据而消灭该国既有权利(pacta tertiis nec nocent nec prosunt类原则)
--非缔约方对该标的的权利,不因该文件的处分而消灭
axiom rule_nonparty_title_not_extinguished {a o:Type} (s:a) (tty:o) (ins:LegalInstrument) (t:Date)
  (hNotBound : ¬BoundByInstrument s ins) : ¬IsTitleExtinguished t s tty

/- === 章节:OkinawaReversion === -/

--OkinawaReversion:1953年行政布告与1971年日美协定(框架文档§5.3/§9.4/§11.6)
--W9:美国行政安排不对主权作出裁决;W10:1971年归还协定移交行政权而非主权
--W9和W10须有美日官方文本或声明支持,不能只从中方反对反推
--尤其需要区分:美日认为其处理的是行政权,不意味着中方必须接受该行为具有主权效力


--法源核验(外国法查明报告):联合国条约集(UNTS)第841卷No.12037(841 UNTS 249)作准英日文本,当日实测200
--两文件均经该作准文本核验;USCAR 27布告经1971协定第1条并合条款而入作准文本(布告原始发布载体待后续查明)
--
--【并合条款结构(本文件核心发现,报告核验)】1971年协定第1条第2款以并合条款(incorporation by reference)
--界定移交范围:"as designated under Civil Administration Proclamation Number 27 of December 25, 1953"
--——即以1953年第27号布告的经纬度坐标线划定;钓鱼岛之列入系由该坐标线划定,协定正文未逐字列举
--该结构把"钓鱼岛是否在移交范围内"化约为"坐标线是否覆盖";坐标线(28°N/124°40′E–24°N/122°E–
--24°N/133°E–27°N/131°50′E–27°N/128°18′E)经作准文本逐字核验包含钓鱼岛所在海域
--同时佐证T6"移交施政权非主权":协定第1条用语为"territories with respect to which the right to exercise
--all and any powers of administration, legislation and jurisdiction was accorded to the United States under
--Article 3 of the Treaty of Peace with Japan"——行政立法司法权之授予,无主权处分语

--1953年美国琉球民政府第27号布告(1953年12月25日):将钓鱼岛列屿纳入琉球美国民政府行政范围(行政范围扩张)
--坐标线经UNTS作准文本核验包含钓鱼岛所在海域;布告性质为美国占领时期行政行为(不适用规范效力标签)
def uscar27_proclamation : LegalInstrument :=
  { nature := "行政布告", parties := ["美国(琉球民政府)"], signature := none, ratification := none, entryIntoForce := none,
    text := "琉球民政府第27号布告(1953年12月25日):琉球诸岛地理边界坐标线(28°N/124°40′E–24°N/122°E–24°N/133°E–27°N/131°50′E–27°N/128°18′E,经作准文本核验含钓鱼岛所在海域)" }

--1971年《关于琉球诸岛及大东诸岛的日美协定》(1971年6月17日签署,1972年5月15日生效实施)
--范围经第1条第2款并合USCAR 27坐标线界定(见上方并合条款结构说明);正文无主权处分语
def okinawa_reversion_agreement : LegalInstrument :=
  { nature := "协定", parties := ["日本","美国"], signature := none, ratification := none, entryIntoForce := none,
    text := "关于琉球诸岛及大东诸岛的日美协定(1971年6月17日):经USCAR 27坐标线并合界定范围的施政权(行政、立法、司法权)移交安排" }

--§11.6:1971年协定签署与1972年实际行政移交是同一行政安排的连续步骤,法律效力、时间和主体不同,不能把1972年发生的事实全部写入1971年协议
def reversion_signed : Date := "1971-06-17"
def reversion_effective : Date := "1972-05-15"

--两文件的范围均限行政权或施政权
axiom uscar27_scope : ScopeOfTransfer uscar27_proclamation RightScope.Administrative--1953年布告属行政范围扩张
-- [C级登记,不参与证明] axiom okinawa_reversion_scope : ScopeOfTransfer okinawa_reversion_agreement RightScope.Administrative--1971年协定范围限行政权/施政权(W10)

--两文件均不对主权归属作出裁决(W9)
axiom us_arrangement_not_adjudication : ¬AdjudicatesSovereignty uscar27_proclamation
axiom reversion_not_adjudication : ¬AdjudicatesSovereignty okinawa_reversion_agreement

--§9.4四类支撑命题:共同支持1971年安排不产生主权转移,而不是仅凭某一句外交声明完成证明
--美国本身不拥有钓鱼岛主权(美国自认仅有行政权;托管授权不含主权处分)
axiom us_lacks_sovereignty_over_diaoyu : ¬HasSovereignTitle "1951-1972" UnitedStates DiaoyuDao
--托管或施政权不蕴含处分主权的权限:和约第三条只授行政、立法、司法权,未将主权授予美国
axiom trusteeship_no_disposition_power :
  ¬Asserts san_francisco_instrument (HasSovereignTitle "1951-1972" UnitedStates DiaoyuDao)
--1971年安排没有获得权利所有者同意:中华人民共和国未接受该协定
axiom reversion_without_owner_consent : ¬AcceptanceBy PeopleRepublicOfChina okinawa_reversion_agreement
--第三方权利不因美日行政协议而消灭:中国对钓鱼岛的权利未因该安排而消灭
axiom third_party_rights_not_extinguished :
  ¬IsTitleExtinguished "1971-06-17" PeopleRepublicOfChina DiaoyuDao

/- === 章节:StateSuccession === -/

--StateSuccession:国家、条约与权利继承(框架文档§7.1/§11.5)
--国家继承、条约继承和权利继承具有不同条件
--不能把1949年政权更替与1952年对日条约生效自动写成两次主权转移
--前者涉及中国内部代表权或国家继承,后者涉及日本放弃台湾及相关岛屿权利后的战后安排
--国家连续性(领土/主体)与条约承受为两个层面:本文件不设TreatySuccession实例;旧条约处理见《共同纲领》第55条审查原则与Shimonoseki章节之边界说明。


--§11.5继承路线枚举(文档载体;模型不应同时把PRC视为完全新国家,又视为与1949年前中国毫无法律连续性的主体)
inductive SuccessionRoute where
  | soleLegalGovernment--路线A(备选,未启用):唯一合法政府继承说——中华人民共和国是中国的唯一合法政府,继承既有全部领土权利
  | representationChangeOnly--路线B(已确认启用):人格继承说——1949年前后中国为同一国际人格,中央人民政府代表权变化,而非国家重新成立
--当前选用:路线B,即人格继承说
--人格继承说的两个支柱:①国际人格同一(中国作为国际法主体未更新);②代表权变化(中央人民政府取代前政府为代表)
--本说同时否定"1949年成立新国家"与"主权曾经中断"两种错误表述;同一人格下领土权利自动延续,rule_succession_continues_title的ContinuityOfTitle前提因此成立
--改选路线A(唯一合法政府继承说)的方法:注释掉prc_representation_change与rule_representation_change_continues_title,
--启用文件末尾注释的prc_sole_legal_government,另行改写roc_to_prc_continuity(仿照人格继承说补一条StateSuccession→ContinuityOfTitle的规则与实例化定理)
axiom prc_representation_change : RepresentationChange RepublicOfChina_1912 PeopleRepublicOfChina "人格继承:同一国际人格下代表权变化(非新国家)"

--人格继承说下的连续性依据:同一国际人格的代表权变化不改变领土权利连续性
--注意:RepresentationChange按Concepts§3.3签名收State(ROC_1912与PRC均为State);ContinuityOfTitle多态,right可为任意对象类型
axiom rule_representation_change_continues_title {o:Type} (predecessor:State) (successor:State) (right:o)
  (hRep : RepresentationChange predecessor successor "人格继承:同一国际人格下代表权变化(非新国家)") :
  ContinuityOfTitle predecessor successor right

--ROC→PRC连续性实例:Proofs.lean · 章节 MainTheorem的china_sovereignty_conclusion的h_succession前提由本定理给出
--评价时点:战后(1945-1952,ROC恢复权源)至当代(PRC);人格继承说下不需要"继承动作",同一人格的权利延续
theorem roc_to_prc_continuity : ContinuityOfTitle RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao :=
  rule_representation_change_continues_title RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao prc_representation_change

--§11.5补充:前现代政治共同体→现代国家的权源承接(1912年清帝退位,中华民国继承清朝领土)
--对象是Polity而接收者是State,现有PolitySuccession(收Polity)与StateSuccession(收State)均不适用,故另设
--此承接须独立成为前提:rule_return_restores_title的前提主体s与结论主体to类型不同,若不显式给出承接,该跨越便隐于规则内部
axiom PolityToStateContinuity (predecessor:Polity) (successor:State) (event:String) : Prop
axiom qing_to_roc_polity_continuity :
  PolityToStateContinuity QingDynasty RepublicOfChina_1912 "1912年清帝退位,中华民国继承清朝领土"

--备选路线A(未启用):唯一合法政府继承说——中华人民共和国是中国的唯一合法政府,继承既有全部领土权利
--axiom prc_sole_legal_government : StateSuccession RepublicOfChina_1912 PeopleRepublicOfChina "1949"

--§7.2时间线:每个节点包含事实事件、法律文件、权利效果三类信息
--1895年4月不能只写日本取得,而必须标明条约、战争背景、割让对象、日本控制开始时间及是否存在持续中国反对
structure TimelineEvent where
  date:Date--时间
  factEvent:String--事实事件
  legalInstrument:Option String--法律文件
  rightEffect:String--权利效果

def timeline_events : List TimelineEvent :=
  [ ⟨"约1403","早期航海与命名记录(顺风相送)",none,"历史联系线索"⟩,
    ⟨"1534","陈侃使琉球录记载航路与分界意识",some "使琉球录","中琉航路与边界意识记录"⟩,
    ⟨"1561","筹海图编初刻,钓鱼屿列入福建沿海山沙",some "筹海图编","海防体系覆盖记录"⟩,
    ⟨"1879","日本废琉球王国,置冲绳县",none,"琉球处置(与钓鱼岛归属的关系待析)"⟩,
    ⟨"1894-1895","甲午战争",none,"战争背景"⟩,
    ⟨"1895-01","日本秘密内阁决定将钓鱼岛编入冲绳",some "明治内阁文件","秘密编入行为(公开性待核)"⟩,
    ⟨"1895-04","马关条约签署",some "马关条约","台湾全岛及所有附属各岛屿、澎湖列岛割让(钓鱼岛是否涵盖为核心争议)"⟩,
    ⟨"1912","清帝退位,中华民国承继清朝领土",none,"国家主体与领土主权连续(非王朝正统性判断)"⟩,
    ⟨"1941-12-09","国民政府对日宣战布告",some "对日宣战布告","中日间一切条约、协定、合同一律废止"⟩,
    ⟨"1943-12","开罗宣言",some "开罗宣言","日本从中国夺取的领土应归还中国"⟩,
    ⟨"1945-07","波茨坦公告",some "波茨坦公告","第八条限制日本主权;重申开罗宣言条件"⟩,
    ⟨"1945-08/09","日本接受波茨坦公告并投降,盟国受降",some "日本投降书","投降与受降文件配对生效"⟩,
    ⟨"1949","中华人民共和国中央人民政府成立",some "共同纲领", "同一国际人格下代表权变化;旧条约审查后分别处理(第55条)"⟩,
    ⟨"1951","旧金山对日和约签署",some "旧金山对日和约","日本放弃台湾、澎湖权利;中国未被邀请参加"⟩,
    ⟨"1953","美国琉球民政府第27号布告",some "第27号布告","行政范围扩张(不涉主权)"⟩,
    ⟨"1971","日美归还冲绳协定签署",some "日美协定","施政权(行政权)安排"⟩,
    ⟨"1972","冲绳行政权实际移交",none,"行政移交完成(与1971年签署不能混写)"⟩ ]

end DiaoyuLean
