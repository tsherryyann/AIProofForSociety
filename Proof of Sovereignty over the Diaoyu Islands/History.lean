--History.lean:历史事实层:早期航路/册封使录/海防/清代行政/1895日本处置/战后安排(框架文档§15)
--章节顺序:
--   1. MingNavigation
--   2. Envoys
--   3. CoastalDefense
--   4. QingAdministration
--   5. Japan1895
--   6. Postwar
--检索定位:在文件内搜索「章节:X」;对外引用写「History.lean · 章节 X」。

import Concepts
import Evidence
import Law

namespace DiaoyuLean

/- === 章节:MingNavigation === -/

--MingNavigation:早期航路与命名(框架文档§5.1)
--H1/H2:《顺风相送》所载钓鱼屿、赤坎屿名称;约15世纪初
--§5.1辅助谓词:把证据与中间命题连接,记录推理规则(earlyNaming/voyageRoute/boundaryAwareness/coastalDefenseInclusion/administrativePractice)
--注意:H1的成立依赖《顺风相送》版本与年代研究(§11.1);现存抄本年代与内容可能形成年代分开记录,推定与直接证据分开


--§5.1共享辅助谓词(供Envoys/CoastalDefense/QingAdministration复用;evidence职责由Supports绑定的文献承担)

def earlyNaming {a:Type} (doc:Document) (name:String) (feature:MaritimeFeature) (date:Date) (actor:a) : Prop :=
  Supports doc (IsNamedBy date feature name actor)--早期命名记录:文献支持某主体在某时赋予某地物某名称
def voyageRoute (doc:Document) (mission:String) (route:List MaritimeFeature) : Prop :=
  Supports doc (SailedPast mission route)--惯常航行路线:文献支持某使团沿既定次序经过各地物
def boundaryAwareness (doc:Document) (mission:String) (f1:MaritimeFeature) (f2:MaritimeFeature) : Prop :=
  Supports doc (RecognizedAsBoundary mission f1 f2)--分界意识:文献支持某使团认识到两地物之间存在边界
def coastalDefenseInclusion {a:Type} (doc:Document) (date:Date) (feature:MaritimeFeature) (actor:a) : Prop :=
  Supports doc (IsWithinCoastalDefense date feature actor)--海防收录:文献支持某地物在某时被纳入某主体海防体系
def administrativePractice {a o:Type} (doc:Document) (date:Date) (actor:a) (tty:o) : Prop :=
  Supports doc (IsAdministeredBy date actor tty)--行政实践:文献支持某主体在某时对某对象存在行政管理
def notedAsAffiliated (doc:Document) (mission:String) (f:MaritimeFeature) (t:Territory) : Prop :=
  Supports doc (RecognizedAsAffiliated mission f t)--附属表述:文献支持某使团/作者认识到某地物附属某领土单元
axiom AbsenceOfPublicClaim {a o:Type} (interval:TimeInterval) (authority:a) (tty:o) : Prop--interval内authority对tty无公开主权主张或行为;负面事实须以档案检索为据(§5.1)
--负面事实命题在Lean中易写,但在史学上证明标准最高——只能逼近不可穷尽。
--  本工程以检索范围与证级承担其可靠性,而非以逻辑加固:H8依托1885年链全件原件级(JACAR B03041152300
--  全48页含井上馨「目下建設ヲ要セサル」决定件),A3依托秘別133号分类性质与1896年敕令官报刊载的对照。
--  引用本命题时须同时声明检索范围与截止时点;不得因形式化通过而视为已穷尽证明。

--H1:顺风相送载有钓鱼屿(约15世纪初;年代以版本研究为准)
--证据状态(2026-12-24补取):Bodleian MS.Laud Or.145 孤本150幅逐页影像已入库(史料库/_外部补取_20261224/H1_顺风相送_Bodleian_MS.Laud.Or.145/),
--亲验fol.62r–62v(p129–p130)「福建往琉球」:「用甲卯及单卯取釣魚與(屿)」「用单乙取釣魚與南邊」「用卯針取赤坎與(屿)」「枯美山」「古巴山即馬齒山是麻山赤與」;原抄「與」2017排印本录作「屿」——原件影印级;年代两说(1403/16世纪后期,§11.1)不变
axiom h1_shunfeng_diaoyu : earlyNaming shunfengxiangsong.doc "钓鱼屿" DiaoyuDao "约15世纪初" MingDynasty
--H2:顺风相送载有赤坎屿(通常对应赤尾屿;名称对应关系本身是解释步骤,§4.1)
--证据状态(2026-12-24补取):孤本fol.62r–62v逐页影像亲验「用卯针取赤坎與(屿)」(同H1来源);针序「釣魚與→赤坎與→枯美山」与《指南广义》《中山传信录》同位对应
-- [C级登记,不参与证明] axiom h2_shunfeng_chiwei : earlyNaming shunfengxiangsong.doc "赤坎屿" ChiweiYu "约15世纪初" MingDynasty
--郑舜功1556年《日本一鉴》:钓鱼屿为「小东(台湾)小屿」
--证据状态(史料库16批):「钓鱼屿,小东小屿也」官方引文级(中国网官方专页等多源);系明代台湾附属说一环,与清代册封使录航路链互补;
--注意:附属表述是文献内的归属认知,不直接等于现代国际法上的领土归属(§11.3);原件未在库,待刻本复核
-- [C级登记,不参与证明] axiom h_zhengshungong_taiwan : notedAsAffiliated zhengshungong_ribenyijian.doc "郑舜功" DiaoyuDao Taiwan

/- === 章节:Envoys === -/

--Envoys:册封使与边界记录(框架文档§5.1)
--H3/H4:陈侃1534年《使琉球录》记载过钓鱼屿、黄毛屿、赤屿后至古米山
--H7:中琉双方共享跨越赤尾屿前往久米岛的航路
--注意:册封使材料支持的是航路节点与传统分界意识,不直接证明现代国际法精确边界(§11.3)
--StatedIn层已在Evidence.lean · 章节 Document建立(chenkan1534_states_*),此处升级为Supports层,中间步骤是版本、年代与术语分析(§2.4)


--H3:陈侃1534年记录使团经过钓鱼屿、黄毛屿、赤屿
--✅刻本系统复核:通行刻本系统均载「过平嘉山、过钓鱼屿、过黄毛屿、过赤屿,目不暇接,一昼夜兼三日之路」——嘉靖刻本(北平图书馆藏,1937商务印书馆影印;平江县图书馆藏本)/《纪录汇编》卷66/维基文库及ctext通行本逐字一致,并与外交部/中新网/台湾网引文相符;江户写本(内阁文库286-161/番号2242)与识典NA03953缺该列举句,但保留其前后文,系节抄/删略异文,不足否定陈侃原文;嘉靖原刊本原件影像未在线获取(列馆藏线索),两本记载不得互代
axiom h3_chenkan_route : voyageRoute chenkan_shiliuqiulu.doc "陈侃使团" [DiaoyuDao, HuangweiYu, ChiweiYu]
--H4:陈侃1534年记录过赤屿后抵达古米山
--✅原件级亲验:江户写本(内阁文库286-161)第06幅逐字「十一日夕見古米山乃屬琉球者 夷人鼓舞于舟」;本件只支持「分界意识」,不升格为现代国际法边界(§11.3);引用须注明版本为江户写本286-161
--链条佐证(16批,官方引文级):汪楫1683「薄暮过郊[沟]…中外之界也…恰当其处非臆度也」/周煌1756「海面西距黑水沟与闽海界」/齐鲲1808「午刻见赤尾屿,过沟祭海」——分界意识1534-1808连续274年
-- [C级登记,不参与证明] axiom h4_chenkan_gumi : Supports chenkan_shiliuqiulu.doc (ArrivedAt "陈侃使团" GumiIsland)
--分界意识:古米山乃属琉球者——赤尾屿与久米岛之间的传统分界(不等于现代法律边界,§11.3)
axiom h_chenkan_boundary : boundaryAwareness chenkan_shiliuqiulu.doc "陈侃使团" ChiweiYu GumiIsland

--郭汝霖1562年《重编使琉球录》同类航路记载(海程及郊或界的描述)
--✅官方引文级(史料库16批):「闰五月初一日过钓屿[异文:钓鱼屿],初三日至赤屿焉。赤屿者,界琉球地方山也」「土纳己山,琉球之案山」
--全链最强直接界山句(五源一致:中国网官方专页/气象局/雅安档案馆/人民日报1972井上清引/人大清史所);原件未在库,异文待刻本定字
-- [C级登记,不参与证明] axiom h3b_guorulin_route : voyageRoute guorulin_chongbian.doc "郭汝霖使团" [DiaoyuDao, HuangweiYu, ChiweiYu]
--郭汝霖直接界山表述:「赤屿者,界琉球地方山也」——比航路记录更贴切的boundaryAwareness形态
--证据状态(史料库16批):同「赤屿者界琉球地方山也」句,五源一致(中国网官方专页/气象局/雅安档案馆/人民日报1972井上清引/人大清史所);
--与h_chenkan_boundary同一分界对(赤尾屿↔古米山),陈侃从琉球侧表述、郭汝霖为中国侧正表述,两者独立成证
axiom h3b_boundary : boundaryAwareness guorulin_chongbian.doc "郭汝霖使团" ChiweiYu GumiIsland
--汪楫1683年《使琉球杂录》界线问答:「薄暮过郊[沟]…问郊之义何取?曰中外之界也…然顷者恰当其处非臆度也」
--证据状态(史料库16批,官方引文级):船工答语(航海共同体常识)+汪楫亲验认可;「郊」为福建音注「沟」(黑水沟);
--文献条目:wangji_zalu 作者为汪楫(Evidence.lean 章节 Document)
-- [C级登记,不参与证明] axiom h_wangji_boundary : boundaryAwareness wangji_zalu.doc "汪楫使团" ChiweiYu GumiIsland
--萧崇业1579年《琉球录》经过钓鱼屿等地
--✅官方引文级·转录性质(16批):萧录此段系转录郭汝霖行程(与h3b同源,证据力合并计算不得双计);独立价值=1579年官方照录证明认可
-- [C级登记,不参与证明] axiom h3c_xiaochongye_route : voyageRoute xiaochongye_liuqiulu.doc "萧崇业等使团" [DiaoyuDao, HuangweiYu, ChiweiYu]

--H7:中琉双方共享跨越赤尾屿前往久米岛的航路;琉球一侧的对应记载待琉球王国官方文书核实(§4.2)
--原件级亲验:本件针路条记明言「本于」琉球大夫程順則《指南廣義》,即该航路为双方共用(aipId 4768029「針路」節,zs4768029_025)
--同節原文并列「釣魚臺/黃尾嶼/赤尾嶼/姑米山〔琉球西南方界上鎮山〕」,界线落于赤尾嶼与姑米山之间
--一级文本核验(史料库15批):识典LQ002001《指南广义》尾题「以上十條三十六姓所傳針本抄」——针本出自明初闽人三十六姓,中琉共用航路得一级佐证;
--括注「琉球西南方界上鎮山」归属澄清为徐葆光所加(《指南广义》正文无此注)
-- [C级登记,不参与证明] axiom h7_shared_route : voyageRoute xubaoguang_zhongshan.doc "中琉双方使团" [ChiweiYu, GumiIsland]

/- === 章节:CoastalDefense === -/

--CoastalDefense:海防体系(框架文档§5.1)
--H5:《筹海图编》(郑若曾,1561年成书,1562年初刻)将钓鱼屿等列入福建沿海山沙图
--注意:《筹海图编》证明的是海防意识、海防区域或军事规划,不自动证明完整的民事、行政、司法和立法管辖(§11.2)
--要达更强管辖结论,还须巡逻记录、地方志条目、海关或渔业政令等材料(§11.2组合链)


--H5:钓鱼屿列入福建沿海山沙图(明代海防体系覆盖)
--原件级:目标幅=史料库02批影像c38,即《福建沿海山沙图》「福建七/福建八」幅(罗源-宁德段);上排自右至左逐字亲验雞籠山・彭加山・〔釗角嶼〕・〔瓶山〕・橄榄山・赤嶼,与钓鱼屿列屿序列位置一一对应(最右第5岛为鸡笼山)
--⚠️存疑:本藏本(国立公文书馆和刻/后印本)该处刻作「釗角嶼」(次字作角)、「瓶山」,未见「釣魚嶼」字样——须与嘉靖原刊本/《武备志·海防二·福建沿海山沙图》对校;禁止径称「亲验釣魚嶼」;详见 史料库/史料库说明.md「二·02」
axiom h5_ming_coastal_defense : coastalDefenseInclusion zhengruozeng_chouhai.doc "1561" DiaoyuDao MingDynasty

/- === 章节:QingAdministration === -/

--QingAdministration:清代行政与方志(框架文档§5.1)
--H6:清代地方行政材料涉及台湾附属岛屿意识(《台海使槎录》《福建通志》等)
--注意:此命题的对象是台湾附属岛屿意识,与钓鱼岛的关联须经附属岛屿认定(§11.4),不能直接当作对钓鱼岛的完整管辖证明


--H6:《台海使槎录》(黄叔璥,约1722)所载台湾及附属海疆管辖实践
--⚠️冲突诊断(文本命中级·指认争议不可承重):
--   【文本层成立】卷二·赤嵌笔谈·武备载「山後大洋(,)北有山名釣魚臺,可泊大船十餘;崇爻之薛坡蘭,可進杉板」(台银本系统逐字+央视/维基引文三源一致);
--   【版本句读异文】「山後大洋,北有山名釣魚臺」/「山後大洋北,有山名釣魚臺」两读并存(断句不同);
--   【指认诸说】日方石井望/黎蜗藤/平野聪:非尖阁,或台湾北方三岛(彭佳/棉花/花瓶)或台东三仙台;中方鞠德源:即钓鱼岛(「薛坡兰=橄榄山」说被驳);白寿彝=秀姑峦溪口,程大学=台东,安倍明义=三仙台;
--   【关键考订】「崇爻」为山名、「薛坡兰」系「泗波澜」同音异写(今花莲,清界外),削弱「此条=钓鱼岛」强解读;
--工程纪律:本axiom为弱命题(清代武备文献著录过名为钓鱼台之岛并视为水师泊船地),不得独立承重,仅与h3/h6c/h7航路分界链配合;T1中经「台湾附属岛屿认定」间接联系,受此争议影响;引用须同时声明句读异文与指认诸说
-- [C级登记,不参与证明] axiom h6_qing_admin_taiwan : administrativePractice huangshujing_taihai.doc "约1722" QingDynasty Taiwan
--《福建通志》各版本所载岛屿及海防范围(版本分别核定)
-- [C级登记,不参与证明] axiom h6b_fujian_gazetteer : administrativePractice fujiantongzhi.doc "清代" QingDynasty Taiwan
--《中山传信录》(徐葆光,1719年以后)所载钓鱼台、赤尾屿和姑米山(航路地理,见Envoys.lean的h7)
--原件级亲验:和刻本八册(国立公文书馆 aipId 4768027-034;册序与卷序不符,卷一在4768029)
--卷一「針路」引琉球大夫程順則《指南廣義》针路条记(zs4768029_025):「用乙卯並單卯針十更取釣魚臺/用單卯針四更取黃尾嶼/用甲寅針十更取赤尾嶼/用乙卯針六更取姑米山〔自注:琉球西南方界上鎮山〕」
--卷一「前海行日記」二十八日庚子條(zs4768029_027):「將明 應見釣魚臺黃尾赤尾等嶼 皆不見」
--反证:卷四「琉球三十六島」全目逐叶亲验不含釣魚臺/黃尾/赤尾(zs4768032_007-013);报告见 史料库/史料库说明.md「二·03」
--一级文本核验(史料库15批):识典LQ002001《指南广义》针路条记逐字印证「釣魚臺→黃尾→赤尾嶼→古米山」针序;
--★归属澄清:「琉球西南方界上鎮山」括注系徐葆光引录时所加,非程顺则原文(识典/维基两本《指南广义》正文均无此注),对外引用须写明「徐葆光注」
axiom h6c_zhongshan_geography : Supports xubaoguang_zhongshan.doc (IsNamedBy "1719" DiaoyuDao "钓鱼台" QingDynasty)

/- === 章节:Japan1895 === -/

--Japan1895:日本1895年行为(框架文档§5.2)
--A1-A6:日本1895年将钓鱼岛编入冲绳的决定、战争背景、秘密性、与马关条约的时序和制度联系、行政控制、台湾澎湖割让
--H8/H9:1895年前日本无公开主权行为、无公开立法编入;X2(1933外務省《国際法先例彙輯(2)》):jp_1933_precedent_compilation(仅注释登记,未落地)
--注意:A5只证明控制事实,不能自动推出合法主权取得;A4不意味着条约文本必然逐字列出钓鱼岛(§5.2)


--本模块补充的时间与行为谓词
axiom DuringWar (war:String) (time:Date) : Prop--time处于war期间
axiom BeforeDate (d1:Date) (d2:Date) : Prop--d1早于d2
axiom ActOccurred (act:TerritorialAct) : Prop--领土行为确已发生(历史事实层)

--1895年1月秘密内阁决议的数据记录(决定内容、时间、公开性、登记、生效方式)
def japan_1895_cabinet_decision : CabinetDecision := { content := "将钓鱼岛列屿编入冲绳县", date := "1895-01", isPublic := false, registered := false, entryIntoForceMode := "秘密决议(未公开生效)" }
--1895年1月内阁编入行为(战争期间的秘密编入)
def japan_1895_act : TerritorialAct := TerritorialAct.cabinetIncorporation JapanEmpire DiaoyuDao true "1895-01"

--A1:日本1895年决定将钓鱼岛编入冲绳(原件级:国公档da11/2424035秘別133号4页亲验——1895-01-12野村靖呈文+01-14阁议决定「請議ノ通承認可ス 別段文ヲ要セス」,史料库12批;JACAR A01200793600为同件副本);X4(1894-12-27野村→陸奥密文,旧版《日本外交文書》第23巻pp.531-532):resolved_source_1894_docs(仅注释登记)
-- [C级登记,不参与证明] axiom a1_cabinet_incorporation : ActOccurred japan_1895_act
--A2:该行为发生于甲午战争期间
-- [C级登记,不参与证明] axiom a2_during_sino_japanese_war : DuringWar "甲午战争" "1895-01"
--A3:该行为未以与其他领土行为相同的方式向外国公开通知(秘密决议;原件级:秘別第一三三号分类即秘密,4页无公报/外国通知,与1896敕令13号官报3804号刊载形成对照,史料库11/12批;§10.2核查项)
axiom a3_not_publicly_announced : ¬WasPubliclyNotified "1895-01" JapanEmpire DiaoyuDao
--A4:该行为先于或伴随《马关条约》割让安排
-- [C级登记,不参与证明] axiom a4_preceded_shimonoseki : BeforeDate "1895-01" "1895-04-17"
--A5:日本1895年后对钓鱼岛实施行政控制(只证明控制事实,不推出合法主权取得,§5.2)
axiom a5_administrative_control : ExercisesEffectiveControl "1895-1945" JapanEmpire DiaoyuDao
--A6:台湾、澎湖及附属岛屿依1895年条约割让(引自Law.lean · 章节 Shimonoseki的shimonoseki_ceded_taiwan)
theorem a6_taiwan_ceded : IsCededByTreaty shimonoseki_treaty Taiwan QingDynasty JapanEmpire := shimonoseki_ceded_taiwan

--H8:1895年前日本对钓鱼岛无公开主权主张或行为(负面事实,须以档案检索为据;1885年链全件原件级:国公档1318卷21页+秘128号/秘203号内申原本(史料库12批)+JACAR外務省記録B03041152300全48页含井上馨「目下建設ヲ要セサル儀ト可心得事」指令案原件亲验(明治十八年十月三十日)(史料库13批)——所有1885年文书均为密件往来,无任何公开行为;X1(1885-10-09官房甲第38号井上照会「清国ニ属スル台湾地方ノ島嶼」):jp_1885_foreign_ministry_self_acknowledgment、X3(1885-09-22西村捨三报告):jp_1885_nishimura_report(均仅注释登记,未设为axiom)
axiom h8_japan_no_public_claim : AbsenceOfPublicClaim ⟨"1403","1895-01","公历"⟩ JapanEmpire DiaoyuDao
--H9:1895年前日本无公开立法编入钓鱼岛的行为
-- [C级登记,不参与证明] axiom h9_japan_no_legislative_incorporation : AbsenceOfPublicClaim ⟨"1403","1895-01","公历"⟩ JapanEmpire DiaoyuDao

--A7/X5:日本1896-03-05以勅令第13号编入冲绳县(设五郡;八重山郡作「八重山諸島」概括表述,未逐字列举钓鱼岛)
--原件级:JACAR A03020225300御署名原本5幅(史料库06批)+官報第3804号1896-03-07第1版刊载勅令13号全文(NDL pid 2947082,史料库11批);伊藤博文・芳川顕正署名
--附则「本令施行ノ時期ハ内務大臣之ヲ定ム」——施行时点4-01系内务省令第2号(著录级,原件未数字化,不得写入)
--与1895年秘密决议(japan_1895_cabinet_decision,isPublic:=false)形成公开性对照;本记录为数据登记,不含规范判断
def imperial_ordinance_13_1896 : CabinetDecision :=
  { content := "勅令第13号:冲绳县设五郡,八重山郡作「八重山諸島」(未逐字列举钓鱼岛)",
    date := "1896-03-05",
    isPublic := true,
    registered := true,
    entryIntoForceMode := "公布;附则另定施行期(内务省令第2号)" }

/- === 章节:Postwar === -/

--Postwar:战后事件(框架文档§5.3)
--W5:战后安排处理了台湾及相关岛屿——由开罗宣言归还义务(经波茨坦公告链条,Law.lean · 章节 Surrender定理)+旧金山和约放弃台湾共同构成
--W7:日本放弃台湾澎湖权利,但放弃不等于自动确定新权利归属;放弃未将主权移转给日本,亦非使权利悬置(§8.4/§17)
--W1-W4/W6/W8-W10已在Law/各文件以显式前提或定理建立,此处不重复
--§10.5:历史权源形成时间、当代公开主张时间、争端重新激活时间是三个不同命题;日本控制期间中国是否持续抗议,抗议文件的时间和法律性质必须纳入证据表


--中国持续抗议的记录谓词(抗议文件的时间与法律性质见evidence_matrix W11(21/23/25批))
axiom HasDiplomaticProtest (time:Date) (s:State) (tty:MaritimeFeature) : Prop--主体s在time对tty提出外交抗议

--W5(定理形式):战后安排处理台湾及相关岛屿=归还义务覆盖+旧金山和约放弃台湾澎湖
theorem w5_postwar_disposition_of_taiwan :
    MustReturnSeizedTerritories JapanEmpire RepublicOfChina_1912 ∧ IsRenouncedBy san_francisco_treaty JapanEmpire Taiwan :=
  ⟨obligation_to_restore_seized_territories, sf_treaty_japan_renounces_taiwan⟩

--W7:日本放弃台湾澎湖权利不等于自动确定新权利归属(解释性前提;术语表§17:放弃≠归还,放弃≠自动转移)
-- [C级登记,不参与证明] axiom w7_renunciation_not_transfer_to_japan : ¬HasSovereignTitle "1952-04-28" JapanEmpire Taiwan

--§10.5:中国在日本控制期间持续抗议(现状见evidence_matrix W11与Evidence.lean · 章节 Reliability的证明责任表)
axiom china_protests_1950s : HasDiplomaticProtest "1950年代" PeopleRepublicOfChina DiaoyuDao

--1972年实际行政移交晚于1971年协定签署(同一行政安排的连续步骤,法律效力、时间和主体不同,§11.6)
axiom handover_after_signing : BeforeDate "1971-06-17" "1972-05-15"

end DiaoyuLean
