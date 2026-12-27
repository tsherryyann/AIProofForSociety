/-文件:Concepts.lean
目的:钓鱼岛主权Lean4形式化工程的本体定义层,定义各种概念、类型、谓词等词汇表,供后续历史命题、法律规则与证明模块共同使用
依据:《钓鱼岛主权_Lean4形式化框架.md》§2/§3/§6.1/§12.5/§16.1
约束:纯Lean核心(v4.34.1),不import任何外部库;所有定义位于namespace DiaoyuLean
说明:Lean4.34.1编译器硬性拒绝tab缩进(缩进按列计算),故本文件采用2空格缩进-/

namespace DiaoyuLean

--§2.1领土法本体类型(22个):后续证明的共同语言

abbrev Date := String--日期先用字符串承载,后续可替换为严格历法时间库;明清文献应使用农历或原始历法并注明转换

structure TimeInterval where--时段:起止与历法
  startDate:Date--起始日期
  endDate:Date--结束日期
  calendar:String--历法说明(农历/公历及转换)

structure Location where--地点:历史地图坐标可能不精确,需留误差语义
  longitude:String--经度
  latitude:String--纬度
  relativePosition:String--相对位置
  extent:String--范围
  errorMargin:String--误差语义

structure MaritimeFeature where--海洋地物:岛、岩礁、海槽、岛群等类别;需注明分类依据,避免循环论证
  name:String--地物名称
  category:String--类别
  classificationBasis:String--分类依据

structure Territory where--领土单元:不应把台湾与钓鱼岛视作完全相同对象
  name:String--领土名称
  geoRange:Location--地理范围
  affiliation:Option MaritimeFeature--附属关系

structure State where--国家主体:名称、法律身份、国际人格;王朝、政权与国家应分层处理
  name:String--国家名称
  legalStatus:String--法律身份
  internationalPersonality:Bool--是否具有国际人格

structure Polity where--前现代政治共同体:统治机构、行政体系、对外行为;不机械套用现代国家概念
  name:String--政治体名称
  rulingInstitution:String--统治机构
  administrativeSystem:String--行政体系
  externalActs:String--对外行为

structure InternationalOrganization where--国际组织或盟国集合:成员、权限、文件效力;需注明法律权限来源
  name:String--组织名称
  members:List String--成员
  powers:String--权限
  instrumentEffect:String--文件效力
  legalBasis:String--法律权限来源

structure Person where--个人:姓名、职务、代表关系;区分个人观点和官方行为
  name:String--姓名
  role:String--职务
  represents:Option String--代表关系

structure Official where--官员:任职者、职务、所代表机关;区分个人观点和官方行为
  officeholder:Person--任职者
  post:String--职务
  represents:String--所代表机关

--§2.4史料形态分层与元数据(Document依赖之,前置定义)

inductive DocumentVersion where--史料形态:原始写本到译本,证明力与论证步骤不同
  | Manuscript--原始写本
  | PrintedEdition--刊本
  | Photocopy--影印件
  | TypesetEdition--整理本
  | Transcription--转录文本
  | Translation--译本

structure Metadata where--史料元数据:责任者、年代、版本、馆藏或出处
  author:String--责任者
  date:Date--年代
  version:String--版本
  repository:String--馆藏或出处

structure Document where--文献:题名、版本、责任者、时间;原文、影印本和辑校本应区分
  title:String--题名
  version:DocumentVersion--版本形态
  author:String--责任者
  date:Date--时间
  metadata:Metadata--元数据

structure Map where--地图:制图者、出版年、图例、着色;着色和边界不一定直接证明主权
  title:String--图名
  cartographer:Person--制图者
  publicationYear:Date--出版年
  legend:String--图例
  coloring:String--着色

structure Treaty where--条约:缔约方、条款、保留、继承;需区分签署、批准、生效与适用
  name:String--条约名称
  parties:List String--缔约方
  articles:List String--条款
  reservations:List String--保留
  succession:String--继承情况
  date:Date--订立日期

structure Deed where--法律行为:主体、对象、方式、时间、公开性;如先占、割让、归还、托管
  actor:String--主体
  object:String--对象
  mode:String--方式
  date:Date--时间
  publicity:Bool--公开性

structure Claim where--权利主张:主体、对象、依据、时间;主张存在不等于主张有效
  claimant:String--主张主体
  object:String--主张对象
  basis:String--依据
  date:Date--主张时间

structure Title where--权利权源:基础、连续、中断、转移;不预设有效或无效
  holder:String--权利主体
  object:String--权利对象
  basis:String--权源基础
  continuity:String--连续性
  interruption:Option String--中断事由
  transfer:Option String--转移事由

structure Jurisdiction where--管辖权:立法、行政、司法、军事等维度;可与主权并存,但不必然等于主权
  holder:String--管辖主体
  object:String--管辖对象
  legislative:Bool--立法权
  administrative:Bool--行政权
  judicial:Bool--司法权
  military:Bool--军事权

structure Administration where--行政权或施政权:管理机关、权限、来源;不能自动升级为主权
  organ:String--管理机关
  scope:String--权限
  source:String--权力来源

structure Sovereignty where--主权:主体、对象、依据、时间;应避免被当作不可分析的单一谓词
  holder:String--主权主体
  object:String--主权对象
  basis:String--依据
  date:Date--时间

structure Evidence where--证据:来源、时间、引文、可靠性;区分直接证据与间接证据
  source:String--来源
  date:Date--时间
  quote:String--引文
  reliability:Nat--0至3的证据等级,仅作标注

structure Argument where--论证:前提、规则、结论、责任方;每条结论都对应一个论证结构
  premises:List String--前提
  rules:List String--规则
  conclusion:String--结论
  responsibleParty:String--责任方

structure ProofObligation where--证明责任:主张者、命题、标准、期限或时点;不能把全部争议压给另一方
  claimant:String--主张者
  proposition:String--命题
  standard:String--标准
  deadline:Option Date--期限或时点

--§16.1历史命题与法律规则结构

structure HistoricalFact where--历史命题:必须绑定证据列表与时间区间
  proposition:String--命题内容
  evidence:List Evidence--证据列表
  dateInterval:String--时间区间

structure LegalRule where--法律规则:文本、出处与适用范围
  text:String--规则文本
  source:String--出处
  appliesTo:String→Prop--适用范围

--§2.3历史行为类型(区分主观陈述与可客观审查的行为事实)

structure VoyageRecord where--航行记录:需有出发地、目的地、途经点和文本来源
  envoys:List Person--航行人员
  departure:String--出发地
  destination:String--目的地
  waypoints:List MaritimeFeature--途经点
  source:Document--文本来源
  date:Date--时间

structure OfficialReport where--官方报告:需说明作者职务及代表关系
  author:Official--作者
  content:String--报告内容
  date:Date--时间
  source:Document--文本来源

structure CartographicRepresentation where--地图表示:需说明颜色、符号和图例
  map:Map--地图
  feature:MaritimeFeature--所表示地物
  colorCoding:String--颜色
  symbol:String--符号
  legend:String--图例
  date:Date--时间

structure CoastalDefenseOrder where--海防部署:需说明执行机关和覆盖范围
  issuingOrgan:String--执行机关
  coveringArea:String--覆盖范围
  feature:MaritimeFeature--涉及地物
  date:Date--时间
  source:Document--文本来源

structure CabinetDecision where--内阁决定:需说明公开性、登记和生效方式;1895年秘密决议与公开生效文件必须区分
  content:String--决定内容
  date:Date--决定时间
  isPublic:Bool--公开性
  registered:Bool--是否登记
  entryIntoForceMode:String--生效方式

structure TreatySignature where--条约签署:签署、批准和生效不能混写
  treaty:Treaty--条约
  signatories:List String--签署方
  place:String--签署地
  date:Date--签署日期

structure TreatyRatification where--条约批准:批准、签署和生效不能混写
  treaty:Treaty--条约
  ratifyingState:State--批准国
  instrument:String--批准文书
  date:Date--批准日期

structure TreatyEntryIntoForce where--条约生效:生效、签署和批准不能混写
  treaty:Treaty--条约
  date:Date--生效日期
  conditions:String--生效条件

--§2.1法律文件LegalInstrument(依赖上述三类条约行为结构,故在此定义)

structure LegalInstrument where--法律文件:性质、缔约方、签署、批准、生效;宣言、公告、条约和行政布告分开
  nature:String--性质:宣言、公告、条约、行政布告等
  parties:List String--缔约方或当事方
  signature:Option TreatySignature--签署行为
  ratification:Option TreatyRatification--批准行为
  entryIntoForce:Option TreatyEntryIntoForce--生效行为
  text:String--文本

structure SurrenderAcceptance where--投降接受:需对应投降文件和接受行为
  surrenderInstrument:LegalInstrument--投降文件
  acceptingParties:List String--接受方
  acceptanceAct:String--接受行为
  date:Date--时间

structure TrusteeshipArrangement where--托管安排:需说明授权依据;托管行政不等于主权
  territory:Territory--托管领土
  administering:State--管理国
  authorizingInstrument:LegalInstrument--授权依据
  date:Date--时间

--§6.1权利范围RightScope(§2.3的AdministrativeTransfer与§6.1的TerritorialAct均依赖之,前置)

inductive RightScope where--权利范围:行政权范围不能调用主权转移规则
  | Sovereign--主权范围
  | Administrative--行政权或施政权范围

structure AdministrativeTransfer where--行政权移交:需区分主权与施政权
  transferor:State--移交方
  transferee:State--接收方
  of:MaritimeFeature--移交对象
  scope:RightScope--权利范围
  instrument:LegalInstrument--依据文件
  date:Date--时间

--§6.1TerritorialAct领土行为归纳类型(12个构造器)

inductive TerritorialAct where
  | discovery (actor:Polity) (of:MaritimeFeature) (time:Date)--发现
  | naming (actor:Polity) (of:MaritimeFeature) (name:String) (time:Date)--命名
  | navigation (actor:Polity) (through:List MaritimeFeature) (time:Date)--航行
  | mapping (actor:Polity) (of:MaritimeFeature) (chart:Map) (time:Date)--制图
  | coastalDefensePlanning (actor:Polity) (of:MaritimeFeature) (defenseWork:String) (time:Date)--海防部署
  | administrativeInclusion (actor:Polity) (of:Territory) (time:Date)--行政纳入
  | cabinetIncorporation (actor:State) (of:MaritimeFeature) (secret:Bool) (time:Date)--内阁编入(secret标记公开性)
  | warTimeSeizure (actor:State) (of:MaritimeFeature) (during:String) (time:Date)--战时夺取
  | treatyCession (actor:State) (transferee:State) (of:Territory) (treaty:Treaty) (time:Date)--条约割让(actor为割让方;清政府作为Polity的割让应用多态谓词IsCededByTreaty表达)
  | surrenderAcceptance (actor:State) (terms:LegalInstrument) (time:Date)--投降接受(actor为接受投降条款的一方)
  | trusteeship (administering:State) (of:Territory) (under:LegalInstrument) (time:Date)--托管
  | administrativeTransfer (transferor:State) (transferee:State) (of:MaritimeFeature) (scope:RightScope) (time:Date)--行政权移交(必须携带RightScope;若范围为行政权,就不能直接调用主权转移规则)

--§2.2关键法律谓词词汇表(18个原始谓词符号)
--以下只声明谓词类型,不替其编造定义;具体公理与实例由后续History/、Law/模块提供
--主体参数采用隐式多态{a:Type}:Polity(前现代政治共同体)与State(现代国家)均可作为行为主体
--对象参数采用隐式多态{o:Type}:MaritimeFeature(岛屿地物)与Territory(领土单元)均可作为权利对象

axiom IsDiscoveredBy {a:Type} (time:Date) (actor:a) (feature:MaritimeFeature) : Prop--主体actor在time发现地物feature并有相应记录;发现不等于主权取得
axiom IsNamedBy {a:Type} (time:Date) (feature:MaritimeFeature) (name:String) (actor:a) : Prop--主体actor在time赋予地物feature名称name
axiom IsRoutinelyNavigated {a:Type} (time:Date) (actor:a) (route:List MaritimeFeature) : Prop--主体actor在time存在可验证的惯常航行路线route
axiom IsMappedInOfficialChart (time:Date) (feature:MaritimeFeature) (chart:Map) : Prop--地物feature在time被官方海图chart收录;地图证明力受图例和制作目的约束
axiom IsWithinCoastalDefense {a:Type} (time:Date) (feature:MaritimeFeature) (actor:a) : Prop--地物feature在time被纳入actor的海防体系
axiom IsAdministeredBy {a o:Type} (time:Date) (actor:a) (tty:o) : Prop--主体actor在time对tty存在行政管理实践
axiom HasSovereignTitle {a o:Type} (time:Date) (s:a) (tty:o) : Prop--主体s在time对tty拥有主权权源;与ExercisesEffectiveControl必须分开:历史控制可以是证据,但控制本身不能自动产生主权
axiom ExercisesEffectiveControl {a o:Type} (time:Date) (s:a) (tty:o) : Prop--主体s在time对tty存在有效控制;与HasSovereignTitle必须分开:暂时失去控制也不必然消灭既有主权
axiom IsTerraNullius {o:Type} (time:Date) (tty:o) : Prop--tty在time是无主地
axiom IsValidOccupation {a o:Type} (time:Date) (s:a) (tty:o) : Prop--主体s在time对tty的先占符合当时法律要求
axiom IsAcquiredByConquest {a o:Type} (time:Date) (s:a) (tty:o) (war:String) : Prop--主体s通过战争war在time取得tty
axiom IsCededByTreaty {a b o:Type} (treaty:Treaty) (of:o) (transferor:a) (transferee:b) : Prop--条约treaty将of从transferor割让给transferee
axiom IsRenouncedBy {a o:Type} (treaty:Treaty) (s:a) (tty:o) : Prop--主体s通过条约treaty放弃tty;放弃不等于自动确定新权利归属
axiom IsReturnedAfterWar {a o:Type} (time:Date) (s:a) (tty:o) (instrument:LegalInstrument) : Prop--tty在time依据instrument战后归还主体s
axiom IsAdministeredUnderTrust {a o:Type} (time:Date) (admin:a) (tty:o) : Prop--tty在time处于admin的托管行政之下;托管行政不等于主权
axiom IsSovereigntyTransferred {a b:Type} (time:Date) (transferor:a) (transferee:b) (act:TerritorialAct) : Prop--主权在time经由act从transferor完成转移给transferee
axiom IsTitleExtinguished {a o:Type} (time:Date) (s:a) (tty:o) : Prop--主体s对tty的原有权利在time消灭
axiom IsTitleInherited {a b o:Type} (time:Date) (predecessor:a) (successor:b) (right:o) : Prop--successor在time继承predecessor的权利right

--§2.4史料陈述与史料事实必须分开

axiom StatedIn (document:Document) (proposition:Prop) : Prop--文献作出某项陈述
axiom Supports (document:Document) (proposition:Prop) : Prop--根据文本方法,该文献支持某项事实
--「文献作出陈述」≠「文献支持事实」:StatedIn只说明文本写了什么,Supports才主张文本作为证据支持某事实,两者之间必须保留论证步骤
--例:《顺风相送》说钓鱼屿只是文本陈述;1403年前后中国航海文献已记录钓鱼屿才是需要经过版本、年代和术语分析的历史事实

--§3.1地物常量与历史名称

def DiaoyuDao : MaritimeFeature := ⟨"钓鱼岛","岛","历史地理文献与考察"⟩--钓鱼岛(文献中作钓鱼屿、钓鱼台)
def HuangweiYu : MaritimeFeature := ⟨"黄尾屿","岛","历史地理文献与考察"⟩--黄尾屿(文献中作黄毛屿)
def ChiweiYu : MaritimeFeature := ⟨"赤尾屿","岛","历史地理文献与考察"⟩--赤尾屿(文献中作赤坎屿)
def GumiIsland : MaritimeFeature := ⟨"古米山／久米岛","岛","历史地理文献与考察"⟩--古米山／久米岛,中琉航路分界
def SenkakuIslands : MaritimeFeature := ⟨"钓鱼岛列屿","岛群","地理邻近与历史文献"⟩--岛群
def KeramaIslands : MaritimeFeature := ⟨"庆良间列岛","岛群","地理邻近与历史文献"⟩--庆良间列岛
def Taiwan : Territory := ⟨"台湾",⟨"约东经120度至122度","约北纬22度至25度","台湾海峡东侧","台湾本岛及附属岛屿","历史文献坐标不精确"⟩,none⟩--台湾(工程补充常量,供条约割让与战后处置命题使用)
def Okinawa : Territory := ⟨"冲绳",⟨"约东经127度至128度","约北纬26度至27度","琉球群岛中部","冲绳本岛及周边诸岛","历史文献坐标不精确"⟩,none⟩--冲绳

structure HistoricalName where--历史名称必须与地物、文字、出处、年代绑定
  feature:MaritimeFeature--对应地物
  name:String--名称(钓鱼屿、钓鱼台、钓鱼山、和平山等)
  script:String--文字体系(框架文档Script类型未定义,先用字符串承载)
  source:Document--出处文献
  attestedDate:Date--确证年代
--不同历史文本中的相近名称不应直接当作同一证据反复使用

--§3.2群岛、附属关系和地理位置谓词

axiom isPartOf (part:MaritimeFeature) (whole:MaritimeFeature) : Prop--part是whole的组成部分;群岛附属关系必须显式表示
axiom locatedBetween (feature:MaritimeFeature) (a:MaritimeFeature) (b:MaritimeFeature) : Prop--feature位于a与b之间
axiom separatedByTrough (f1:MaritimeFeature) (f2:MaritimeFeature) : Prop--f1与f2之间为海槽相隔;钓鱼岛与琉球主岛之间为冲绳海槽
axiom northeastOfTaiwan (feature:MaritimeFeature) : Prop--feature位于台湾东北
axiom westOfRyukyuMainIslands (feature:MaritimeFeature) : Prop--feature位于琉球主岛以西
axiom SailedPast (mission:String) (route:List MaritimeFeature) : Prop--使团mission沿route依次经过各地物
axiom ArrivedAt (mission:String) (feature:MaritimeFeature) : Prop--使团mission抵达feature
axiom RecognizedAsBoundary (mission:String) (f1:MaritimeFeature) (f2:MaritimeFeature) : Prop--mission认识到f1与f2之间存在边界;传统分界意识不等于现代法律边界
axiom RecognizedAsAffiliated (mission:String) (f:MaritimeFeature) (t:Territory) : Prop--mission认识到f附属/从属于t;附属表述是文献内的归属认知,不直接等于现代国际法上的领土归属(§11.3)
--中琉航路要证明的是:在当时航行体系下,赤尾屿以东的久米岛被理解为进入琉球,而赤尾屿及其以西地物被置于中国航海与海防活动范围内

--§3.3历史主体常量与继承谓词

def MingDynasty : Polity := ⟨"明朝","皇帝与朝廷","省府州县体系","册封与朝贡往来"⟩--明朝(前现代政治共同体)
--历史行为主体(1895年时中国的执政政治体);不含王朝正统性判断
def QingDynasty : Polity := ⟨"清朝","皇帝与军机处","省府州县体系","册封与朝贡往来"⟩--清朝(前现代政治共同体)
def RepublicOfChina_1912 : State := ⟨"中华民国(1912)","共和国",true⟩--中华民国
def PeopleRepublicOfChina : State := ⟨"中华人民共和国","共和国",true⟩--中华人民共和国
def JapanMeiji : State := ⟨"日本国(明治时期)","君主立宪制",true⟩--日本(明治时期)
def JapanEmpire : State := ⟨"日本帝国(1895-1945)","君主立宪制",true⟩--日本帝国(工程补充常量:Concepts§3.3未列,供法律文件模块引用;含甲午战争至二战投降期间)
def JapanContemporary : State := ⟨"日本国(当代)","君主立宪制",true⟩--日本(当代)
def UnitedStates : State := ⟨"美利坚合众国","联邦共和国",true⟩--美国
def AlliedPowers : InternationalOrganization := ⟨"盟国",["美国","英国","苏联","中国"],"受降与战后安排","日本投降书及盟国受降文件","波茨坦公告及盟国共同授权"⟩--盟国(国际组织或盟国集合)

axiom PolitySuccession (predecessor:Polity) (successor:Polity) (event:String) : Prop--政治体继承事件
axiom StateSuccession (predecessor:State) (successor:State) (event:String) : Prop--国家继承
axiom TreatySuccession (oldState:State) (newState:State) (treaty:Treaty) (disposition:String) : Prop--条约继承;与PolitySuccession、StateSuccession必须分开
axiom RepresentationChange (before:State) (after:State) (mode:String) : Prop--代表权变化;不必然构成新国家
axiom ContinuityOfTitle {a b o:Type} (predecessor:a) (successor:b) (right:o) : Prop--权利连续性
--政权更替/代表权变化≠主权转移:不能把1949年政权更替与1952年对日条约生效自动写成两次主权转移
--前者涉及中国内部代表权或国家继承,后者涉及日本放弃台湾及相关岛屿权利后的战后安排

--§12.5证据强度分层

inductive EvidenceStrength where--证据强度:不把证据权重直接硬编码成True,而是配合ProofObligation显式记录
  | direct_contemporaneous--同时代直接证据
  | official_record--官方记录
  | map_record--地图记录
  | secondary_source--二手转述
  | assertion_without_support--无根据主张

--§5.4证明标准:不同命题应设置不同阈值

inductive ProofStandard where
  | PreponderanceOfEvidence--优势证据:历史事实常用内部标准
  | ClearAndConvincing--清晰且令人信服
  | BookEvidence--书证标准:某文献是否存在
  | ComprehensiveEvidence--综合证据标准:1895年前是否持续管辖
  | TreatyLaw--条约法标准:国际文件法律效果
  | ProjectInternationalLegal--当代法律结论:本项目统一规定的国际法标准

def HistoricalStandard : ProofStandard := ProofStandard.PreponderanceOfEvidence--历史事实标准
def InternationalLegalStandard : ProofStandard := ProofStandard.ProjectInternationalLegal--当代法律结论标准
--Lean4的True仅表示前提推出结论,不代表现实世界中已证实;若前提不成立,结论可能需要调整

--§16.2史料公理范式(显式引入基础材料,不把结论伪装成定理)

def chenkan_record : Evidence :=
  ⟨"陈侃《使琉球录》,1534年刊刻","1534","渡海之处,过钓鱼屿,过黄毛屿,过赤屿,见古米山,乃属琉球者",3⟩--范式:陈侃1534年使琉球录,中琉航路及边界意识

def ming_coastal_defense : Evidence :=
  ⟨"郑若曾《筹海图编》,1561年成书(1562年初刻)","1561","钓鱼屿等被列入福建沿海山沙图",2⟩--范式:明代海防部署

end DiaoyuLean
