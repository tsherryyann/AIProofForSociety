--Evidence.lean:证据层:文献/档案/地图/可靠性分级(框架文档§15)
--章节顺序:
--   1. Document
--   2. Map
--   3. Archive
--   4. Reliability
--检索定位:在文件内搜索「章节:X」;对外引用写「Evidence.lean · 章节 X」。

import Concepts

namespace DiaoyuLean

/- === 章节:Document === -/

--Document:文献结构层(框架文档§4)
--建立最小文献库:每条文献绑定题名、责任者、年代、版本、页码、影印来源、证据等级
--文献本身只是对象,对命题的支持关系(Supports)须另行证明
--史料命题应从原始版本推出,不能用现代教科书或新闻转述充当第一层证据;原始史料与二手研究冲突时以原始证据为主,解释分歧保留在模型中
--注:Lean结构体实例的续行须比实例的{更缩进,故内层Document实例的字段比外层多缩进一级


structure SourceEntry where--文献条目:完整出处链
  doc:Document--文献本体
  modernEdition:Option String--现代整理本
  pageRef:Option String--页码
  facsimile:Option String--影印来源
  grade:EvidenceStrength--证据等级
  remark:String--版本争议等备注

--§4.1中国文献证据

def shunfengxiangsong : SourceEntry :=--顺风相送
  { doc :=
      { title := "顺风相送", version := DocumentVersion.Manuscript, author := "佚名", date := "约15世纪初",
        metadata := ⟨"佚名(航海文献)", "现存抄本年代须以版本研究为准", "抄本", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.direct_contemporaneous,
    remark := "早期航海记录与地名(钓鱼屿、赤坎屿);年代与传抄关系有版本争议(§11.1):现存抄本年代与内容可能形成年代分开记录,推定与直接证据分开" }

def chenkan_shiliuqiulu : SourceEntry :=--使琉球录(陈侃)
  { doc :=
      { title := "使琉球录", version := DocumentVersion.PrintedEdition, author := "陈侃", date := "1534年出使、1534年刊刻",
        metadata := ⟨"陈侃(册封使)", "1534", "1534年刊刻", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "中琉航路及边界意识:经钓鱼屿、黄毛屿、赤屿后至古米山;官方使团记录" }

def guorulin_chongbian : SourceEntry :=--重编使琉球录(郭汝霖)
  { doc :=
      { title := "重编使琉球录", version := DocumentVersion.PrintedEdition, author := "郭汝霖", date := "1562年",
        metadata := ⟨"郭汝霖(册封使)", "1562", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "航路与册封使实践;相关海程及郊或界的描述" }

def xiaochongye_liuqiulu : SourceEntry :=--琉球录(萧崇业等)
  { doc :=
      { title := "琉球录", version := DocumentVersion.PrintedEdition, author := "萧崇业等", date := "1579年使事",
        metadata := ⟨"萧崇业等(册封使)", "1579", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "航海记录:经过钓鱼屿等地" }

def wangji_zalu : SourceEntry :=--使琉球杂录(汪楫);作者为康熙册封使汪楫(字舟次),1683年册封尚贞
  { doc :=
      { title := "使琉球杂录", version := DocumentVersion.PrintedEdition, author := "汪楫", date := "1683",
        metadata := ⟨"汪楫(舟次)", "康熙二十二年册封", "清代刻本", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "卷五两层(史料库16批,官方引文级):①针路「单卯针十更船取钓鱼屿…取黄尾屿…取赤屿…取枯米山」;②「薄暮过郊[沟]…问郊之义何取?曰中外之界也…然顷者恰当其处非臆度也」——清方航海共同体界线常识的首次直接文字" }

def zhengshungong_ribenyijian : SourceEntry :=--日本一鉴(郑舜功);史料库16批
  { doc :=
      { title := "日本一鉴", version := DocumentVersion.PrintedEdition, author := "郑舜功", date := "1556",
        metadata := ⟨"郑舜功", "嘉靖三十五年", "明代刻本", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "「钓鱼屿,小东小屿也」(小东=台湾)——明代台湾附属说一环;系郑舜功奉使日本侦倭情时的记录;原件未在库,官方引文级" }

def xubaoguang_zhongshan : SourceEntry :=--中山传信录(徐葆光)
  { doc :=
      { title := "中山传信录", version := DocumentVersion.PrintedEdition, author := "徐葆光", date := "1719年以后",
        metadata := ⟨"徐葆光(册封使)", "1719", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "航路、地理与中琉关系:钓鱼台、赤尾屿和姑米山等" }

def zhouhuang_zhilue : SourceEntry :=--琉球国志略(周煌)
  { doc :=
      { title := "琉球国志略", version := DocumentVersion.PrintedEdition, author := "周煌", date := "1758年成书等",
        metadata := ⟨"周煌", "1758", "以版本页为准", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "使琉球制度与地理:相关岛屿和航路" }

def zhengruozeng_chouhai : SourceEntry :=--筹海图编(郑若曾)
  { doc :=
      { title := "筹海图编", version := DocumentVersion.PrintedEdition, author := "郑若曾", date := "1561年成书,1562年初刻,后增修",
        metadata := ⟨"郑若曾", "1561", "1562初刻及增修本", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "海防部署:钓鱼屿等列入福建沿海山沙图;海防意识不等于完整民事行政管辖(§11.2)" }

def huangshujing_taihai : SourceEntry :=--台海使槎录(黄叔璥)
  { doc :=
      { title := "台海使槎录", version := DocumentVersion.PrintedEdition, author := "黄叔璥", date := "1722年前后",
        metadata := ⟨"黄叔璥", "约1722", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "台湾及附属海疆材料:管辖实践、台湾附属岛屿意识" }

def fujiantongzhi : SourceEntry :=--福建通志/重纂福建通志
  { doc :=
      { title := "福建通志·重纂福建通志", version := DocumentVersion.PrintedEdition, author := "福建地方官修", date := "不同年代版本",
        metadata := ⟨"地方官修", "多版本", "各版本分别核定", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "地方行政与海防资料:地方志所载岛屿及海防范围" }

--§4.2日本及琉球文献证据

def linziping_sanguo : SourceEntry :=--林子平三国通览图说
  { doc :=
      { title := "三国通览图说", version := DocumentVersion.PrintedEdition, author := "林子平", date := "1785",
        metadata := ⟨"林子平(日本)", "1785", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.map_record,
    remark := "日本知识界当时对区域地理的认识;地图颜色不能单独证明国际边界(§4.2),须结合图例、作者意图与其他文本" }

def ryukyu_official_docs : SourceEntry :=--琉球王国官方文书
  { doc :=
      { title := "琉球王国官方文书", version := DocumentVersion.Manuscript, author := "琉球王国", date := "多年代",
        metadata := ⟨"琉球王国(首里王府)", "多年代", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "琉球自身的边界、贡封和航海关系;不能把朝贡关系直接等同现代主权" }

def meiji_cabinet_files : SourceEntry :=--日本明治时期内阁文件
  { doc :=
      { title := "日本明治时期内阁文件", version := DocumentVersion.Manuscript, author := "日本内阁", date := "1895年前后",
        metadata := ⟨"日本内阁", "1895", "待核", "日本国立公文书馆等"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "1895年编入决定的过程;需区分公开生效文件与秘密决议(§4.2)" }

def gaimushou_postwar : SourceEntry :=--日本外务省战后声明及地图
  { doc :=
      { title := "日本外务省战后声明及地图", version := DocumentVersion.PrintedEdition, author := "日本外务省", date := "战后至今",
        metadata := ⟨"日本外务省", "多年代", "待核", "待核"⟩ },
    modernEdition := none, pageRef := none, facsimile := none,
    grade := EvidenceStrength.official_record,
    remark := "日本当代法律主张;主张文件不能自动证明历史事实(§4.2)" }

--§2.4陈述层范例:StatedIn只表示文献作出陈述,Supports(文献支持事实)留待History模块逐步证明
-- [C级重复登记,不参与证明] axiom chenkan1534_states_sailedpast : StatedIn chenkan_shiliuqiulu.doc (SailedPast "陈侃使团" [DiaoyuDao, HuangweiYu, ChiweiYu])--陈侃1534年记录:过钓鱼屿、过黄毛屿、过赤屿
-- [C级重复登记,不参与证明] axiom chenkan1534_states_arrived : StatedIn chenkan_shiliuqiulu.doc (ArrivedAt "陈侃使团" GumiIsland)--继而见古米山
-- [C级重复登记,不参与证明] axiom chenkan1534_states_boundary : StatedIn chenkan_shiliuqiulu.doc (RecognizedAsBoundary "陈侃使团" ChiweiYu GumiIsland)--古米山乃属琉球者:中琉分界意识(传统分界意识不等于现代法律边界,§11.3)
--例:《顺风相送》说钓鱼屿只是文本陈述;1403年前后中国航海文献已记录钓鱼屿才是需要版本、年代和术语分析的历史事实(§2.4)

/- === 章节:Map === -/

--Map:地图与图例(框架文档§4.4)
--地图可以作为航行、命名、制图知识和行政观念的证据,但不一定能够直接证明边界
--应记录制图者、出版年、图例、着色、比例尺与投影、馆藏出处
--证明力约束:钓鱼岛与台湾、中国本土使用同一颜色只能支持制图者对区域联系的理解
--地图把某地标为中国领土则必须进一步证明地图具有官方性、权威性及边界表达功能
--注:Lean结构体实例的续行须比实例的{更缩进,故内层Map实例的字段比外层多缩进一级


structure CartographicRecord where--地图表示记录:图上名称、标注地物、着色与图例
  map:Map--地图本体
  cartographer:Person--制图者
  date:Date--成图或出版时间
  titleOnMap:String--图上名称
  islandsNamed:List MaritimeFeature--图上标注地物
  colorCoding:Option String--着色与图例
  scaleAndProjection:Option String--比例尺与投影
  archivalSource:String--馆藏或出处
  remark:String--证明力备注

--林子平《三国通览图说》(1785):当时日本知识界对区域地理的认识
def sanguotonglan_map : CartographicRecord :=
  { map :=
      { title := "三国通览图说", cartographer := ⟨"林子平", "日本地理学者", none⟩, publicationYear := "1785",
        legend := "待核", coloring := "待核" },
    cartographer := ⟨"林子平", "日本地理学者", none⟩,
    date := "1785",
    titleOnMap := "钓鱼台",
    islandsNamed := [DiaoyuDao, HuangweiYu, ChiweiYu],
    colorCoding := some "颜色归属须结合图例与作者意图判断",
    scaleAndProjection := none,
    archivalSource := "待核",
    remark := "可作当时日本知识界承认中国、琉球、朝鲜地域区分的旁证;配色不能单独推导钓鱼岛是有确定国际边界的中国领土(§4.2)" }

--郑若曾《筹海图编》福建沿海山沙图(1561年成书,1562年初刻):钓鱼屿等列入福建沿海山沙
def chouhaitubian_chart : CartographicRecord :=
  { map :=
      { title := "筹海图编·福建沿海山沙图", cartographer := ⟨"郑若曾", "明代海防学者", none⟩, publicationYear := "1561",
        legend := "山沙图", coloring := "待核" },
    cartographer := ⟨"郑若曾", "明代海防学者", none⟩,
    date := "1561",
    titleOnMap := "钓鱼屿",
    islandsNamed := [DiaoyuDao],
    colorCoding := some "列入福建沿海山沙(官方海防图)",
    scaleAndProjection := none,
    archivalSource := "待核",
    remark := "证明海防意识与海防区域;一幅海防地图不能自动证明完整民事、行政、司法和立法管辖(§11.2)" }

--徐葆光《中山传信录》附图(1719年以后):记载钓鱼台、赤尾屿和姑米山
def zhongshan_chart : CartographicRecord :=
  { map :=
      { title := "中山传信录附图", cartographer := ⟨"徐葆光", "清册封使", none⟩, publicationYear := "1719",
        legend := "待核", coloring := "待核" },
    cartographer := ⟨"徐葆光", "清册封使", none⟩,
    date := "1719",
    titleOnMap := "钓鱼台/赤尾屿/姑米山",
    islandsNamed := [DiaoyuDao, ChiweiYu, GumiIsland],
    colorCoding := some "待核",
    scaleAndProjection := none,
    archivalSource := "待核",
    remark := "使琉球记录中的航路与地物;配合航路次序证明中琉分界意识,不单独证明现代国际法边界" }

/- === 章节:Archive === -/

--Archive:出处和版本(框架文档§4/§12.1)
--关键文献保存:影印页、版本信息、页码、馆藏或数据库、原文转录、现代译文、相关命题、证据等级
--史料校勘链:Source → Authenticity → Date → Content → HistoricalProposition
--引用现代著作只能用于辅助解释,不能直接替代原始史料


structure ArchiveSource where--出处:馆藏、版本链与数字化状态
  name:String--出处名称
  repository:String--馆藏机构
  versionChain:List String--版本流传(抄本→刊本→影印→整理本)
  digitized:Option String--数字化或数据库
  remark:String

def archive_first_historical : ArchiveSource :=--中国第一历史档案馆
  { name := "中国第一历史档案馆", repository := "中国第一历史档案馆",
    versionChain := ["明清宫藏台湾档案汇编(整理本)"], digitized := none,
    remark := "清代行政与海防档案;《明清宫藏台湾档案汇编》为其整理出版物(框架文档数据来源第13项)" }

def archive_diaoyudao_db : ArchiveSource :=--钓鱼岛专题历史文献数据库
  { name := "钓鱼岛专题历史文献数据库", repository := "待核",
    versionChain := ["专题数据库"], digitized := some "https://www.diaoyudao.org.cn",
    remark := "资料整理参考(框架文档数据来源);引用仍须回溯原始版本与页码" }

def archive_japan_national : ArchiveSource :=--日本国立公文书馆
  { name := "日本国立公文书馆", repository := "日本国立公文书馆",
    versionChain := ["明治时期内阁文件"], digitized := none,
    remark := "1895年编入决定过程材料;须区分公开生效文件与秘密决议" }

def archive_ryukyu_docs : ArchiveSource :=--琉球王国官方文书
  { name := "琉球王国官方文书", repository := "待核(琉球及日本各收藏机构)",
    versionChain := ["王府文书"], digitized := none,
    remark := "琉球自身边界、贡封和航海关系;朝贡关系不能直接等同现代主权(§4.2)" }

--§11.1《顺风相送》版本争议记录:现存抄本年代、内容可能形成年代、名称对应、版本页码、学界不同意见
structure VersionDispute where
  document:String--文献
  extantManuscriptDate:String--现存抄本年代
  contentFormationDate:String--内容可能形成年代
  nameCorrespondence:String--名称对应关系
  pageRef:String--具体版本页码
  scholarlyViews:String--学界不同意见
  remark:String

def shunfeng_version_dispute : VersionDispute :=
  { document := "顺风相送", extantManuscriptDate := "以版本研究为准",
    contentFormationDate := "约15世纪初(待核)",
    nameCorrespondence := "钓鱼屿、赤坎屿(通常对应赤尾屿)",
    pageRef := "待核", scholarlyViews := "待补",
    remark := "材料可能晚于现代整理本推定不等于材料无效;推定与直接证据分开(§11.1)" }

/- === 章节:Reliability === -/

--Reliability:证据等级和证明责任(框架文档§5.4/§10/§11/§12.5)
--不把证据权重直接硬编码成True;为每个命题设置ProofObligation,显式记录标准、现状与待补证据
--证明标准分层(§5.4):某文献是否存在用较高书证标准;某文献反映行政实践需文本语境、制度和执行证据
--1895年前是否持续管辖用综合证据标准;国际文件法律效果必须结合条约法和习惯国际法;当代主权归属综合历史权源与战后法律秩序


--§12.5证明责任结构:主张者对其命题承担证明责任,不能把全部争议压给另一方
structure Burden where
  proposition:String--命题
  standard:ProofStandard--证明标准
  currentStatus:String--现状:已满足/部分满足/证据不足/法律争议/待核
  requiredFurtherEvidence:String--待补证据

--中方证明责任

def burden_china_continuous_jurisdiction : Burden :=
  { proposition := "1895年前中国对钓鱼岛形成持续有效管辖", standard := ProofStandard.ComprehensiveEvidence,
    currentStatus := "部分满足",
    requiredFurtherEvidence := "明清行政、巡海、海防和渔业材料;仅有海防地图只达纳入海防认知(§11.2)" }

def burden_china_dependent_island : Burden :=
  { proposition := "钓鱼岛属台湾附属岛屿", standard := ProofStandard.ComprehensiveEvidence,
    currentStatus := "证据整理中",
    requiredFurtherEvidence := "地理邻近、地质与海文关系、历史行政联系、条约与官方文件表述、双方长期行为综合判断(§11.4)" }

def burden_china_early_link : Burden :=
  { proposition := "1895年前中国对钓鱼岛的历史联系(命名、航路、海防)", standard := ProofStandard.PreponderanceOfEvidence,
    currentStatus := "基本满足",
    requiredFurtherEvidence := "《顺风相送》版本年代核定;册封使录航路与分界记载的逐条核对(§11.1/§11.3)" }

--日方证明责任(§10.1:举证责任不能只由中方承担;日本主张无主地先占时也须证明无主状态)

def burden_japan_terra_nullius : Burden :=
  { proposition := "钓鱼岛在1895年前为无主地", standard := ProofStandard.ClearAndConvincing,
    currentStatus := "证据不足",
    requiredFurtherEvidence := "日本须证明对象在相关时间处于无主状态;中国命名、航路、海防材料存在时日本应承担更强反驳义务(§10.1)" }

def burden_japan_incorporation : Burden :=
  { proposition := "日本1895年公开、有效编入钓鱼岛", standard := ProofStandard.BookEvidence,
    currentStatus := "待核",
    requiredFurtherEvidence := "公开正式编入文件、管辖机关设立、持续行政措施、通知相关国家、战争背景与马关条约制度联系(§10.2)" }

def burden_japan_sf_title : Burden :=
  { proposition := "旧金山和约及后续安排已处理钓鱼岛法律地位", standard := ProofStandard.TreatyLaw,
    currentStatus := "法律争议",
    requiredFurtherEvidence := "分别处理中国代表性、缔约方权限、第三国权利和行政权性质,不能先称和约全部条款对中国无效(§10.3)" }

--美日安排性质(§5.3:W9/W10须有美日官方文本或声明支持,不能只从中方反对反推)

def burden_us_japan_admin : Burden :=
  { proposition := "1971年归还协定只涉及行政权或施政权", standard := ProofStandard.TreatyLaw,
    currentStatus := "待核",
    requiredFurtherEvidence := "美日协定原文与美国官方说明;美日自认处理行政权不意味着中方必须接受其主权效力(§5.3)" }

--§11中方弱点自检:达不到预定标准就标记证据不足或法律争议,不用高层结论覆盖

def weakness_map_only : Burden :=
  { proposition := "地图着色直接证明国际边界", standard := ProofStandard.BookEvidence,
    currentStatus := "法律争议",
    requiredFurtherEvidence := "地图仅作旁证;需图例、作者、制图目的与官方性证明(§11配套§4.4)" }

def weakness_route_boundary : Burden :=
  { proposition := "中琉航路直接证明现代国际法边界", standard := ProofStandard.ComprehensiveEvidence,
    currentStatus := "法律争议",
    requiredFurtherEvidence := "区分航路节点、传统分界意识与法律边界(§11.3)" }

def weakness_succession_route : Burden :=
  { proposition := "中华人民共和国权利继承的具体路线", standard := ProofStandard.TreatyLaw,
    currentStatus := "已确认:人格继承说——1949年前后中国为同一国际人格,代表权变化而非国家重新成立",
    requiredFurtherEvidence := "已定;若学术审查遇更强挑战,再评估唯一合法政府继承说(路线A在Law.lean · 章节 StateSuccession注释中,切换方法见该文件)" }

def weakness_reversion_years : Burden :=
  { proposition := "1971年协定与1972年实际移交的法律效力区分", standard := ProofStandard.BookEvidence,
    currentStatus := "待核",
    requiredFurtherEvidence := "1971为协定签署、1972为行政移交完成,法律效力、时间和主体不同,不能混写(§11.6)" }

end DiaoyuLean
