--Proofs.lean:证明层:T1-T7 与综合结论(框架文档§15)
--章节顺序:
--   1. HistoricalTitle
--   2. InvalidOccupation
--   3. PostwarRestoration
--   4. USAdminNotSovereignty
--   5. MainTheorem
--检索定位:在文件内搜索「章节:X」;对外引用写「Proofs.lean · 章节 X」。

import Concepts
import Law
import History

namespace DiaoyuLean

/- === 章节:HistoricalTitle === -/

--HistoricalTitle:定理一(框架文档§9.1/§13.1)
--T1:1895年前中国对钓鱼岛具有持续历史联系
--输入:《顺风相送》名称记录、册封使航路与分界、明代海防、清代行政材料、日本1895年前无公开主张
--输出:continuous_historical_link
--注意:「历史联系」不是「现代国际法意义上的完整有效占领」(§9.1);本定理结论用HasHistoricalConnection而非HasSovereignTitle,避免混淆不同法律标准


--T1结论谓词:持续历史联系(命名、航路、海防、行政材料的连续性主张)
axiom HasHistoricalConnection {a o:Type} (time:Date) (s:a) (tty:o) : Prop--主体s在time对tty具有持续历史联系

--§9.1组合规则(本项目核心解释性前提):早期命名+册封使航路分界+明代海防+清代地理命名记录+日本无先前公开主张 → 持续历史联系
--输入与§9.1证明策略逐条对应;该规则是立场选择,若审查者不接受,T1失败且影响T2(但T3可经公开性要件独立成立,见InvalidOccupation.lean)
--明清之间的连续性由PolitySuccession主张(Concepts§3.3),本规则以1895年1月为评价时点、以清朝为当时政治体
--清代环节采用 hQingGeo(H6c《中山传信录》徐葆光1719,原件级);hAdmin(H6《台海使槎录》,指认争议)仅作背景;
--  H6c直接记载「釣魚臺」且卷四三十六岛不含钓鱼台(反证钓鱼台非琉球属),证据强、争议小,规避H6的版本句读异文与五说之争;H6保留于QingAdministration作背景,不再进入T1承重链;本定理结论仅为「历史联系」非主权(§9.1)
axiom build_historical_connection
  (hNaming : earlyNaming shunfengxiangsong.doc "钓鱼屿" DiaoyuDao "约15世纪初" MingDynasty)
  (hRoute : voyageRoute chenkan_shiliuqiulu.doc "陈侃使团" [DiaoyuDao, HuangweiYu, ChiweiYu])
  (hBoundary : boundaryAwareness chenkan_shiliuqiulu.doc "陈侃使团" ChiweiYu GumiIsland)
  (hDefense : coastalDefenseInclusion zhengruozeng_chouhai.doc "1561" DiaoyuDao MingDynasty)
  (hQingGeo : Supports xubaoguang_zhongshan.doc (IsNamedBy "1719" DiaoyuDao "钓鱼台" QingDynasty))
  (hAbsence : AbsenceOfPublicClaim ⟨"1403","1895-01","公历"⟩ JapanEmpire DiaoyuDao) :
  HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao

--T1:1895年前中国对钓鱼岛具有持续历史联系(评价时点取1895年1月日本秘密编入时,§12.2)
theorem t1_china_historical_connection : HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao :=
  build_historical_connection h1_shunfeng_diaoyu h3_chenkan_route h_chenkan_boundary h5_ming_coastal_defense h6c_zhongshan_geography h8_japan_no_public_claim

/- === 章节:InvalidOccupation === -/

--InvalidOccupation:定理二与定理三(框架文档§9.2/§13.2/§13.3)
--T2:日本不能证明1895年前钓鱼岛为无主地
--T3:日本1895年行为不能单独构成有效先占
--
--单线与双线(§9.2):
-- 第一线(先占无效):攻击取得环节本身——无主地前提不成立(T2)+战争期间+秘密无公开性(T3)
-- 第二线(战时夺取/条约割让):不碰取得,攻击取得后的命运——见Proofs.lean · 章节 PostwarRestoration的T4/T5
-- 两条路线可以同时准备,但不能互相代替;本文件同时给出T3的两个独立推导,任一成立即可


--T2规则(本方立场,争议前提):持续历史联系足以否定无主地状态
--该规则是法律解释选择而非逻辑真理;若替换它,T2失败,但T3仍可经公开性要件独立证明(见下)
axiom rule_historical_connection_negates_nullius {a o:Type} (time:Date) (s:a) (tty:o)
  (hConn : HasHistoricalConnection time s tty) : ¬IsTerraNullius time tty

--T2:1895年1月(日本秘密编入时)钓鱼岛并非无主地
theorem t2_not_terra_nullius : ¬IsTerraNullius "1895-01" DiaoyuDao :=
  rule_historical_connection_negates_nullius "1895-01" QingDynasty DiaoyuDao t1_china_historical_connection

--T3推导一(经公开性要件):秘密内阁决议未公开通知→不满足有效先占的公开性必要条件→非有效先占
--此推导只依赖A3(秘密性)与Law.lean · 章节 TerritorialAcquisition的rule_valid_occupation_requires_publicity,不依赖T1/T2
theorem t3_via_publicity : ¬IsValidOccupation "1895-01" JapanEmpire DiaoyuDao :=
  fun hValid => a3_not_publicly_announced (rule_valid_occupation_requires_publicity "1895-01" JapanEmpire DiaoyuDao hValid)

--T3推导二(经无主地要件):非无主地→不满足有效先占的无主地必要条件→非有效先占
--此推导依赖T2;与推导一合起来构成第一线的两个进攻点
theorem t3_via_nullius : ¬IsValidOccupation "1895-01" JapanEmpire DiaoyuDao :=
  fun hValid => t2_not_terra_nullius (rule_valid_occupation_requires_nullius "1895-01" JapanEmpire DiaoyuDao hValid)

--T3(合并):日本1895年行为不能单独构成有效先占——两个独立推导任一即可,此处并列备录
theorem t3_not_valid_occupation : ¬IsValidOccupation "1895-01" JapanEmpire DiaoyuDao := t3_via_publicity

--第二线说明(§9.2):若把1895年行为当作战时夺取或随《马关条约》的割让处理,其法律命运由战后法律秩序决定
--战争背景A2与条约时序A4是该定性的依据;其归宿是T4(属战后放弃范围)与T5(中国权利战后恢复),见PostwarRestoration.lean
--该路线不要求证明先占无效,与第一线互相独立

/- === 章节:PostwarRestoration === -/

--PostwarRestoration:定理四与定理五(框架文档§9.3/§13.4/§13.5)
--T4:钓鱼岛属于战后日本应放弃的历史权利范围
--T5:中国权利在战后恢复或被确认
--
--第二线(双线中的战时夺取/条约割让线,§9.2):不攻击1895年取得的有效性,而主张其命运由战后法律秩序决定
--链条:核心中间命题(钓鱼岛属被夺取领土范围)+归还义务(开罗宣言经波茨坦公告第八条与日本接受,Law.lean · 章节 Surrender定理)→T4→T5
--即使日本在战后放弃台湾澎湖权利,也仍须证明权利不是自动转移给日本或处于悬而未决状态(W7,见History.lean · 章节 Postwar)


--T4结论谓词:属于战后日本应放弃/归还的范围
axiom BelongsToPostwarRenunciation {o:Type} (tty:o) : Prop--tty属于战后日本应放弃或归还的中国相关领土范围

--§9.3规则:核心中间命题+归还义务 → 属于战后放弃范围
--MustReturnSeizedTerritories由Law.lean · 章节 Surrender的obligation_to_restore_seized_territories定理给出(真证明,非前提)
--IsPartOfSeizedTerritories DiaoyuDao由Law.lean · 章节 Shimonoseki的显式待证前提给出(其证明需要附属岛屿条约解释+地理附属+日本随后处置,留待反驳层充实)
axiom rule_seized_territory_in_return_scope {a b o:Type} (seizer:a) (to:b) (tty:o)
  (hObligation : MustReturnSeizedTerritories seizer to)
  (hPart : IsPartOfSeizedTerritories tty) :
  BelongsToPostwarRenunciation tty

--T4:钓鱼岛属于战后日本应放弃的历史权利范围
theorem t4_diaoyu_in_renunciation_scope : BelongsToPostwarRenunciation DiaoyuDao :=
  rule_seized_territory_in_return_scope JapanEmpire RepublicOfChina_1912 DiaoyuDao
    obligation_to_restore_seized_territories diaoyu_belongs_to_seized_china_territories

--权源承接谓词:dst 对 tty 的权源承接自 src
--承接关系必须是显式前提,不能由rule_return_restores_title在内部吞掉
--否则「清的历史联系如何变成中华民国的权源」这一步会被规则隐去,证明失去自足性
--注:参数名不用 from——Lean4 中 from 为保留字
axiom TitleSucceeds {a b o:Type} (src:a) (dst:b) (tty:o) : Prop

--政治体→国家的连续性支持权源承接(1912年清帝退位即属此类)
axiom rule_polity_continuity_yields_title_succeeds {o:Type} (pol:Polity) (st:State) (tty:o) (event:String)
  (h : PolityToStateContinuity pol st event) : TitleSucceeds pol st tty

--清→民国的权源承接:独立定理,可被单独审查或替换,不再藏于T5的规则内部
theorem qing_to_roc_title_succeeds : TitleSucceeds QingDynasty RepublicOfChina_1912 DiaoyuDao :=
  rule_polity_continuity_yields_title_succeeds QingDynasty RepublicOfChina_1912 DiaoyuDao
    "1912年清帝退位,中华民国继承清朝领土" qing_to_roc_polity_continuity

--§9.3/§13.5战后恢复规则(解释性前提+条约法依据):既有历史联系+战后归还义务覆盖+权源承接 → 权利恢复或确认
--该规则把「恢复/确认」与「重新分配」区分开(§6.3追问清单);其实例化仍受W7约束(放弃≠自动确定新归属)
--hSucc前提不可省略:承接关系不由s与to的任意类型差异隐式提供
axiom rule_return_restores_title {a b o:Type} (linkTime:Date) (postwarTime:Date) (s:a) (to:b) (tty:o)
  (hConn : HasHistoricalConnection linkTime s tty)
  (hScope : BelongsToPostwarRenunciation tty)
  (hSucc : TitleSucceeds s to tty) :
  HasSovereignTitle postwarTime to tty

--T5:中国(时为中华民国)权利在战后恢复或被确认
theorem t5_china_title_resumed : HasSovereignTitle "1945-1952" RepublicOfChina_1912 DiaoyuDao :=
  rule_return_restores_title "1895-01" "1945-1952" QingDynasty RepublicOfChina_1912 DiaoyuDao
    t1_china_historical_connection t4_diaoyu_in_renunciation_scope qing_to_roc_title_succeeds

/- === 章节:USAdminNotSovereignty === -/

--USAdminNotSovereignty:定理六(框架文档§9.4/§13.6)
--T6:美日1953年和1971年安排不转移主权
--输入:美国托管权限、行政权性质、1971年协议措辞、中国反对和第三方权利
--输出:后续美日安排不能消灭中国权利
--§9.4:还须证明美国本身不拥有主权、托管或施政权不蕴含处分主权的权限、1971年安排没有获得权利所有者同意、第三方权利不因美日行政协议而消灭
--这四类命题已在Law.lean · 章节 OkinawaReversion以显式前提引入作支撑;T6的形式证明仅用R7与reversionAct定义(W10为建模依据,不在依赖集)


--1971年归还协定的行政权移交行为(范围RightScope.Administrative为建模选择,与Law.lean · 章节 OkinawaReversion的okinawa_reversion_scope一致;该登记项已按C级改为注释,不在T6依赖集)
def reversionAct : TerritorialAct := TerritorialAct.administrativeTransfer UnitedStates JapanContemporary DiaoyuDao RightScope.Administrative "1971-06-17"

--T6:1971年安排未完成主权转移(经Law.lean · 章节 TerritorialAcquisition的rule_administration_not_sovereignty)
--规则:行政权范围的移交行为不产生主权转移;此处act即reversionAct本身,等式由rfl给出
theorem t6_no_sovereignty_transfer :
    ¬IsSovereigntyTransferred "1971-06-17" UnitedStates JapanContemporary reversionAct :=
  rule_administration_not_sovereignty "1971-06-17" UnitedStates JapanContemporary DiaoyuDao reversionAct rfl

--1953年第27号布告同属行政范围扩张,不对主权作出裁决(W9,引自Law.lean · 章节 OkinawaReversion)
theorem uscar27_not_adjudication : ¬AdjudicatesSovereignty uscar27_proclamation := us_arrangement_not_adjudication
--1971年协定亦不对主权作出裁决(W9)
theorem reversion_not_adjudication' : ¬AdjudicatesSovereignty okinawa_reversion_agreement := reversion_not_adjudication

/- === 章节:MainTheorem === -/

--MainTheorem:定理七与综合结论(框架文档§13.7/§14.2/§16.4/§18)
--T7:日本当代主权主张不成立;综合结论:钓鱼岛主权属于中国
--
--依赖结构(§14.2四条证明线汇合):
-- 线1中方持续权源:T1(HistoricalTitle)
-- 线2日本取得瑕疵:T2/T3(InvalidOccupation)
-- 线3战后法律秩序:T4/T5(PostwarRestoration)
-- 线4后续安排限制:T6(USAdminNotSovereignty)
-- 加上PRC权利继承(§11.5当前选用路线B·人格继承说,可替换;继承前提由调用方显式给出)
--
--§18:本项目最终能证明的是「在以下前提成立的情况下,钓鱼岛的主权属于中国」
-- Lean4的True仅表示前提推出结论;所有解释性规则均为显式前提,可替换、可审查


--继承规则(§11.5):代表权/国家继承下,前任主权者的权源由继承者继续
--规则本身中立;ROC→PRC的实例取决于继承路线;当前选用路线B(人格继承说),备选路线A(唯一合法政府继承说)见Law.lean · 章节 StateSuccession末尾注释
axiom rule_succession_continues_title {a b o:Type} (t1:Date) (t2:Date) (predecessor:a) (successor:b) (right:o)
  (hTitle : HasSovereignTitle t1 predecessor right)
  (hCont : ContinuityOfTitle predecessor successor right) :
  HasSovereignTitle t2 successor right

--主权排他性原则在本项目中的具体化(§17:主权是最高权威,不等于实际控制)
--同一时点上中国享有主权,则日本不享有;此为规范性前提,替代方案是逐条证明日本各取得路径均不成立(T2/T3/T6)
axiom rule_exclusive_sovereignty_china_japan
  (hChina : HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao) :
  ¬HasSovereignTitle "当代" JapanContemporary DiaoyuDao

--综合结论(核心推导):历史联系+战后归还范围 → 中国战后恢复权源;再经继承 → 中华人民共和国当代主权
--三个前提分别对应T1、T4与§11.5继承;规则为rule_return_restores_title与rule_succession_continues_title
--清→民国的权源承接经具名定理qing_to_roc_title_succeeds传入,不由规则隐式吞掉
--  该承接若被否,本定理在中间步骤失败,而非在结论处含糊,故承重点可见
theorem china_sovereignty_conclusion
  (h_historical : HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao)
  (h_postwar : BelongsToPostwarRenunciation DiaoyuDao)
  (h_succession : ContinuityOfTitle RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao) :
  HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao :=
  rule_succession_continues_title "1945-1952" "当代" RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao
    (rule_return_restores_title "1895-01" "1945-1952" QingDynasty RepublicOfChina_1912 DiaoyuDao
      h_historical h_postwar qing_to_roc_title_succeeds)
    h_succession

--T7:日本当代对钓鱼岛不享有合法主权
theorem japan_no_sovereignty_conclusion
  (h_china : HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao) :
  ¬HasSovereignTitle "当代" JapanContemporary DiaoyuDao :=
  rule_exclusive_sovereignty_china_japan h_china

--§16.4五项前提版本:明确显示最终结论依赖五项前提;若其中某项前提未能建立,证明就在具体位置失败,而不是在文件中隐藏缺陷
--带下划线的两项为记录性前提:T3(InvalidOccupation)与T6(USAdminNotSovereignty)封死日本侧各取得路径,本推导经排他性已达结论,故不进入推导链
theorem sovereignty_conclusion
  (h_historical : HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao)
  (_h_invalid_occupation : ¬IsValidOccupation "1895-01" JapanEmpire DiaoyuDao)
  (h_postwar : BelongsToPostwarRenunciation DiaoyuDao)
  (_h_us_admin : ¬IsSovereigntyTransferred "1971-06-17" UnitedStates JapanContemporary reversionAct)
  (h_succession : ContinuityOfTitle RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao) :
  HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao :=
  china_sovereignty_conclusion h_historical h_postwar h_succession

--§1主权命题(完整形式):钓鱼岛及其附属岛屿的主权属于中华人民共和国,日本国对该岛屿不享有合法主权
--在显式前提下成立;前提清单见文件头与§18
theorem diaoyu_sovereignty_proposition
  (h_historical : HasHistoricalConnection "1895-01" QingDynasty DiaoyuDao)
  (h_postwar : BelongsToPostwarRenunciation DiaoyuDao)
  (h_succession : ContinuityOfTitle RepublicOfChina_1912 PeopleRepublicOfChina DiaoyuDao) :
  HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao ∧ ¬HasSovereignTitle "当代" JapanContemporary DiaoyuDao :=
  ⟨china_sovereignty_conclusion h_historical h_postwar h_succession,
   japan_no_sovereignty_conclusion (china_sovereignty_conclusion h_historical h_postwar h_succession)⟩

--实例化版结论:继承前提h_succession由Law.lean · 章节 StateSuccession的roc_to_prc_continuity给出(路线B默认假设)
--剩余依赖:build_historical_connection、rule_return_restores_title、diaoyu_belongs_to_seized_china_territories与主权排他规则——均为显式可替换前提
--§18纪律:本定理仍不是无条件真理;它显示"当前证据状态下"结论如何由具体前提收拢而成
theorem diaoyu_sovereignty_proposition_instantiated :
    HasSovereignTitle "当代" PeopleRepublicOfChina DiaoyuDao ∧ ¬HasSovereignTitle "当代" JapanContemporary DiaoyuDao :=
  diaoyu_sovereignty_proposition t1_china_historical_connection t4_diaoyu_in_renunciation_scope roc_to_prc_continuity

end DiaoyuLean
