# Section 54 "superficial loss", paragraph 40(2)(g), and related provisions

> Generated from the Lean sources by `scripts/blueprint.sh`. Do not edit by hand.

Each paragraph of the definition is quoted from the *Income Tax Act* (consolidation current to 2026-10-29; verbatim in `statute/`) and linked to the Lean definition that encodes it. Lean cannot check that an encoding matches the statute; that is what [`docs/review/superficial-loss.md`](../review/superficial-loss.md) is for. Everything built on the encoding is proven.

**Status of the 478 statements:** 459 proven, 16 encoded, 3 not formalized.

## Dependency graph

```mermaid
graph TD
  n0["P0 · Opening words: a loss"]:::encoded
  n1["Pa · (a) acquisition in the 61-day period"]:::encoded
  n2["Pb · (b) held at the end of the period"]:::encoded
  n3["Pc · (c) listed deemed dispositions"]:::encoded
  n4["Pd · (d) expiry of an option"]:::encoded
  n5["Pe · (e) paragraph 40(2)(e.1) applies"]:::encoded
  n6["Pf · (f) loss restriction event"]:::encoded
  n7["Pg · (g) change in exempt status"]:::encoded
  n8["Ph · (h) 40(3.4) or 69(5) applies"]:::encoded
  n9["Pi · (i) rights to acquire are identical"]:::encoded
  n10["Pj · (j) SIFT wind-up shares before 2013"]:::encoded
  n11["Pa+ · (a) with the deeming rules"]:::encoded
  n12["D · The definition as a whole"]:::encoded
  n13["E · The English explanation agrees"]:::proven
  n14["S · The definition in statute form"]:::proven
  n15["L1 · Restatement"]:::proven
  n16["L2 · No loss, no superficial loss"]:::proven
  n17["L3 · Exceptions always win"]:::proven
  n18["L4 · Option expiry"]:::proven
  n19["L5 · Death"]:::proven
  n20["L6 · Nothing acquired"]:::proven
  n21["L7 · Outside the period never matters"]:::proven
  n22["L8 · Not held at the end never matters"]:::proven
  n23["L9 · Unaffiliated buyers never matter"]:::proven
  n24["L10 · More acquisitions only add"]:::proven
  n25["L11 · Rights to acquire"]:::proven
  n26["L12 · SIFT shares from 2013"]:::proven
  n27["L13 · When nothing qualifies"]:::proven
  n28["L14 · The 31-day safe harbour"]:::proven
  n29["G0 · Opening words: the foreign affiliate carve-out"]:::encoded
  n30["G1 · The loss is nil"]:::encoded
  n31["GS · 40(2)(g)(i) in statute form"]:::proven
  n32["G2 · (ii) losses on debts"]:::proven
  n33["PUP · Personal-use and listed personal property"]:::encoded
  n34["G3 · (iii) losses on personal-use property"]:::proven
  n35["G4 · (iv) transfers to registered plans"]:::proven
  n36["G5 · Paragraph 40(2)(g) as a whole"]:::proven
  n37["R1 · Spouses are affiliated"]:::proven
  n38["R3 · Affiliated persons, paragraphs (a) to (h)"]:::proven
  n39["R4 · Related persons and arm's length"]:::proven
  n40["R7 · Amalgamations"]:::proven
  n41["R10 · Shares to an affiliated corporation; debts within a related group"]:::proven
  n42["R5 · A personal-use debt that goes bad"]:::proven
  n43["R6 · Suspended losses of corporations, trusts and partnerships"]:::proven
  n44["R8 · The tax result: capital gains and income"]:::proven
  n45["R9 · Net capital losses and taxable income"]:::proven
  n46["R12 · Transfers not at arm's length, and gifts"]:::proven
  n47["R13 · The spousal rollover"]:::proven
  n48["R14 · Death"]:::proven
  n49["R15 · Attribution of capital gains to the transferor"]:::proven
  n50["R16 · Change in use"]:::proven
  n51["R17 · Transfer of property to a corporation"]:::proven
  n52["R18 · Shares sold to a non-arm's length corporation"]:::proven
  n53["R19 · The capital gains deduction"]:::proven
  n54["R20 · Loss restriction events"]:::proven
  n55["R21 · Attribution of income to the transferor or lender"]:::proven
  n56["R22 · Taxable dividends: the gross-up and credit"]:::proven
  n57["R23 · Intercorporate dividends, and when they are gains"]:::proven
  n58["R24 · Depreciable property: recapture and terminal losses"]:::proven
  n59["R25 · Redemptions of shares"]:::proven
  n60["R26 · The capital dividend account"]:::proven
  n61["R27 · Share exchanges in a reorganization of capital"]:::proven
  n62["R28 · Replacement property"]:::proven
  n63["R29 · Identical properties: the average cost"]:::proven
  n64["R30 · Connected corporations"]:::proven
  n65["R31 · Returns of capital, and negative adjusted cost base"]:::proven
  n66["R32 · Winding up a subsidiary, and the bump"]:::proven
  n67["R33 · Amalgamations"]:::proven
  n68["R34 · Convertible property"]:::proven
  n69["R36 · The election for Canadian securities"]:::proven
  n70["R37 · Bad debts and worthless shares"]:::proven
  n71["R38 · Disposing of part of a property"]:::proven
  n72["R39 · Corporate attribution"]:::proven
  n73["R40 · Tax on split income"]:::proven
  n74["R41 · The federal rates"]:::proven
  n75["R42 · The basic personal, spouse, eligible dependant and caregiver amounts"]:::proven
  n76["R43 · The charitable donation credit"]:::proven
  n77["R44 · Corporate rates"]:::proven
  n78["R45 · Refundable taxes and the dividend refund"]:::proven
  n79["R46 · Shareholder loans"]:::proven
  n80["R47 · The general rate income pool"]:::proven
  n81["R49 · Interest on borrowed money"]:::proven
  n82["R50 · The medical expense credit"]:::proven
  n83["R51 · The disability tax credit"]:::proven
  n84["R52 · Pension income, the age and pension credits, and pension splitting"]:::proven
  n85["R53 · The OAS recovery tax"]:::proven
  n86["R54 · An increase in paid-up capital"]:::proven
  n87["R55 · The employment, CPP and EI credits"]:::proven
  n88["R56 · Indexing the dollar amounts"]:::proven
  n89["R57 · The adoption, home accessibility, home buyers' and volunteer credits"]:::proven
  n90["R58 · The tuition credit, its carryforward and its transfer"]:::proven
  n91["R59 · Support payments"]:::proven
  n92["R60 · Child care expenses"]:::proven
  n93["R61 · Moving expenses"]:::proven
  n94["R62 · The automobile standby charge"]:::proven
  n95["R63 · The stop-loss on shares"]:::proven
  n96["R64 · A distribution on winding-up"]:::proven
  n97["R65 · Shareholder benefits"]:::proven
  n98["R66 · The small business investment rollover"]:::proven
  n99["R67 · Personal-use property: the $1,000 rule"]:::proven
  n100["R68 · Employee stock options"]:::proven
  n101["R69 · A corporation's charitable gifts"]:::proven
  n102["R71 · Non-capital losses"]:::proven
  n103["R72 · The business limit"]:::proven
  n104["R73 · Associated corporations"]:::proven
  n105["R74 · Meals and entertainment"]:::proven
  n106["R75 · Financing expenses"]:::proven
  n107["R76 · Work space in the home"]:::proven
  n108["R77 · Doubtful and bad debts"]:::proven
  n109["R78 · Amounts received in advance"]:::proven
  n110["R79 · The reserve for unpaid amounts on property sold"]:::proven
  n111["R80 · Prepaid expenses"]:::proven
  n112["R81 · Thin capitalization"]:::proven
  n113["R82 · Part XIII tax on management fees, interest and dividends"]:::proven
  n114["R83 · A non-resident's rent: Part XIII or the 216 election"]:::proven
  n115["R85 · Taxable Canadian property"]:::proven
  n116["R84 · Buying from a non-resident"]:::proven
  n117["R86 · Becoming and ceasing to be resident"]:::proven
  n118["R88 · Reversionary trusts"]:::proven
  n119["R89 · Distributions of trust property"]:::proven
  n120["R90 · The 21-year rule"]:::proven
  n121["R91 · A trust's income paid to beneficiaries, and its tax"]:::proven
  n122["R92 · The Home Buyers' Plan"]:::proven
  n123["R93 · The First Home Savings Account deduction"]:::proven
  n124["R95 · The RRIF minimum amount"]:::proven
  n125["R96 · Capital cost allowance"]:::proven
  n126["R97 · Passenger vehicle limits"]:::proven
  n127["R98 · The prescribed rate of interest"]:::proven
  n128["R99 · The Canada workers benefit"]:::proven
  n129["R100 · The GST/HST credit"]:::proven
  n130["R101 · Partnerships, the at-risk rules and a limited partner's negative cost"]:::proven
  n131["R102 · Transferring property to a partnership"]:::proven
  n132["R103 · Selling a partnership interest to an exempt or non-resident person"]:::proven
  n133["R104 · Safe income, and who is related for section 55"]:::proven
  n134["R105 · Butterfly reorganizations"]:::proven
  n135["R106 · A partnership that ceases to exist"]:::proven
  n136["R107 · A residual interest in a partnership"]:::proven
  n137["R108 · A partnership's property to a corporation, and the wind-up after"]:::proven
  n138["R109 · Losses after a loss restriction event"]:::proven
  n139["R110 · Disposing of a partnership interest"]:::proven
  n140["R111 · What an amalgamated corporation inherits"]:::proven
  n141["R112 · Part III tax on an excessive capital dividend election"]:::proven
  n142["R113 · Capital dividends on shares bought for them, and late elections"]:::proven
  n143["R114 · Winding up a Canadian corporation"]:::proven
  n144["R115 · Shares sold by a non-resident to a non-arm's length Canadian corporation"]:::proven
  n145["R116 · Borrowed money after the source of income is lost"]:::proven
  n146["R117 · Stock dividends, forgiven debts, sales tax and relatives of shareholders"]:::proven
  n147["R118 · Indirect payments and conferred benefits"]:::proven
  n148["R119 · Support paid to others, and before the order"]:::proven
  n149["R120 · A building sold with its land"]:::proven
  n150["R121 · Change of use, mixed use and non-arm's length transfers of depreciable property"]:::proven
  n151["R122 · Replacing depreciable property, and when an involuntary disposition happens"]:::proven
  n152["R123 · The eligible amount of a gift, and split receipting"]:::proven
  n153["R124 · Designating the proceeds of a gift of capital property, and gifts of art"]:::proven
  n154["R125 · Gifts on death, and when a gift can be claimed"]:::proven
  n155["R126 · Gifts of non-qualifying securities, and loanbacks"]:::proven
  n156["R127 · Excepted gifts, and options granted to a qualified donee"]:::proven
  n157["R128 · Property returned to a donor"]:::proven
  n158["R129 · Partnership gifts, commuters, certified values, ecological servitudes"]:::proven
  n159["R130 · Medical expenses: attendant care, travel and reimbursements"]:::proven
  n160["R131 · The refundable medical expense supplement"]:::proven
  n161["R132 · The disability supports deduction"]:::proven
  n162["R133 · What a medical expense is"]:::proven
  n163["R134 · Property lent or transferred to a trust"]:::proven
  n164["R135 · Interest-free and low-interest loans"]:::proven
  n165["R136 · The small business deduction"]:::proven
  n166["R137 · Debt forgiveness"]:::proven
  n167["R138 · Relief from the debt forgiveness inclusion"]:::proven
  n168["R139 · The deferred gain on surrender, and transferring a forgiven amount"]:::proven
  n169["R140 · Deemed settlements of debts"]:::proven
  n170["R141 · The bump denial"]:::proven
  n171["R142 · The dividend deduction from non-residents, and its denials"]:::proven
  n172["R143 · A proprietor's off-calendar fiscal period"]:::proven
  n173["R144 · The excessive interest and financing expenses limitation"]:::proven
  n174["R145 · Restricted farm losses"]:::proven
  n175["R146 · A corporation's stub period accrual"]:::proven
  n176["R147 · Amalgamations: paid-up capital, options, obligations and triangular mergers"]:::proven
  n177["R148 · Valuing inventory"]:::proven
  n178["R149 · The low rate income pool"]:::proven
  n179["R150 · Restrictive covenants"]:::proven
  n180["R151 · Inducements and assistance"]:::proven
  n181["R152 · Terminal losses on transfers to affiliates"]:::proven
  n182["R153 · The expenses of a personal services business"]:::proven
  n183["R154 · Dispositions below value to use another's deductions"]:::proven
  n184["R155 · Conditions on the dividend refund, and associated corporations' payments"]:::proven
  n185["R156 · The tax on taxable preferred share dividends"]:::proven
  n186["R157 · Part IV.1, and the tax on personal services business income"]:::proven
  n187["R158 · When the parent last acquired control, for the bump"]:::proven
  n188["R159 · Additions to the general rate income pool"]:::proven
  n189["R160 · Qualified small business corporation shares"]:::proven
  n190["R161 · When the capital gains deduction is denied"]:::proven
  n191["R162 · The additional capital gains deduction for 2024"]:::proven
  n192["R163 · Partnership allocations, retired partners and limited partners"]:::proven
  n193["R164 · Intergenerational business transfers"]:::proven
  n194["R165 · The group ratio"]:::proven
  n195["R166 · Scientific research and experimental development"]:::proven
  n196["R167 · The cash method for farming and fishing"]:::proven
  n197["R168 · The manufacturing and processing profits deduction"]:::proven
  n198["R169 · The Canadian resource expense pools"]:::proven
  n199["R170 · Flow-through shares"]:::proven
  n200["R171 · Amounts owed by non-residents"]:::proven
  n201["R172 · Foreign affiliate dumping"]:::proven
  n202["R173 · Foreign accrual property income and foreign affiliate dividends"]:::proven
  n203["R174 · Foreign tax credits"]:::proven
  n204["R175 · Transfer pricing"]:::proven
  n205["R176 · Inadequate consideration"]:::proven
  n206["R177 · The general anti-avoidance rule"]:::proven
  n207["R178 · The branch tax"]:::proven
  n208["R179 · Back-to-back shareholder loans, and the 15(2) exceptions"]:::proven
  n209["R180 · Assistance and investment tax credits on depreciable property"]:::proven
  n210["R181 · Disposing of foreign affiliate shares"]:::proven
  n211["R182 · Mandatory disclosure"]:::proven
  n212["R183 · A foreign affiliate's active and passive income"]:::proven
  n213["R184 · Share-for-share exchanges"]:::proven
  n214["R185 · Expenditures paid with options or shares, and contingent amounts"]:::proven
  n215["R186 · Hybrid mismatch arrangements"]:::proven
  n216["R187 · Property surrendered to and seized by creditors"]:::proven
  n217["R188 · Capitalizing the cost of borrowed money"]:::proven
  n218["R189 · Amalgamations: uncancelled shares, resource pools, exchanged shares"]:::proven
  n219["R190 · What a parent inherits on a winding-up"]:::proven
  n220["R191 · Foreign mergers, and new shares deemed listed"]:::proven
  n221["R192 · Reserves, pools and carryforwards on an amalgamation"]:::proven
  n222["R193 · SR&ED pools and credits after an acquisition of control"]:::proven
  n223["R194 · Suspended losses on money lenders' and adventurers' property"]:::proven
  n224["R195 · CCPC and substantive CCPC status"]:::proven
  n225["R196 · Goodwill and class 14.1"]:::proven
  n226["R197 · Taxable capital employed in Canada"]:::proven
  n227["R198 · Aggregate and adjusted aggregate investment income"]:::proven
  n228["R199 · Film and video production credits"]:::proven
  n229["R200 · The clean technology investment tax credit"]:::proven
  n230["R201 · The clean hydrogen investment tax credit"]:::proven
  n231["R202 · The CCUS tax credit and its recovery"]:::proven
  n232["R203 · The clean electricity investment tax credit"]:::proven
  n233["R204 · The clean technology manufacturing credit, and one credit per property"]:::proven
  n234["R205 · Applying investment tax credits against tax"]:::proven
  n235["R206 · The Atlantic investment tax credit and the apprenticeship job creation credit"]:::proven
  n236["R207 · Foreign resource expenses"]:::proven
  n237["R208 · Successor resource pools, and pools after an acquisition of control"]:::proven
  n238["R209 · Immediate expensing"]:::proven
  n239["R210 · Capital cost allowance on rental property"]:::proven
  n240["R211 · Leasing property and specified leasing property"]:::proven
  n241["R212 · Specified investment business and active business"]:::proven
  n242["R213 · Upstream loans from foreign affiliates"]:::proven
  n243["R214 · Unpaid amounts"]:::proven
  n244["R215 · Deemed year-ends and short years"]:::proven
  n245["R216 · Corporate emigration"]:::proven
  n246["R217 · Available-for-use rules"]:::proven
  n247["R218 · Accrued interest on transfers of debt, and prepayment penalties"]:::proven
  n248["R219 · Reclassification, and acquisitions and dispositions of leased property"]:::proven
  n249["R220 · Corporate instalments"]:::proven
  n250["R221 · The surplus a foreign affiliate's dividend is paid from"]:::proven
  n251["R222 · Failing to withhold or remit, and directors' liability"]:::proven
  n252["R223 · Reporting in a functional currency"]:::proven
  n253["R224 · A limited partner's resource expenses"]:::proven
  n254["R225 · Foreign exchange gains and losses"]:::proven
  n255["R226 · The base erosion rules for foreign affiliates"]:::proven
  n256["R227 · Patronage dividends"]:::proven
  n257["R228 · Currency gains and losses on repaying an upstream loan"]:::proven
  n258["R229 · A landlord's payment to cancel a lease"]:::proven
  n259["R230 · Reorganizations among foreign affiliates"]:::proven
  n260["R231 · The capital tax on financial institutions"]:::proven
  n261["R232 · A foreign affiliate's exempt, taxable and hybrid surplus"]:::proven
  n262["R233 · SR&ED expenditures and the prescribed proxy amount"]:::proven
  n263["R234 · Tax deferred cooperative shares"]:::proven
  n264["R235 · Credit unions"]:::proven
  n265["R236 · Which capital cost allowance class a property joins"]:::proven
  n266["R237 · Recapture of SR&ED investment tax credits"]:::proven
  n267["R238 · Computing a foreign affiliate's gains, and in what currency"]:::proven
  n268["R239 · The Canada Carbon Rebate for Small Businesses"]:::proven
  n269["R240 · SR&ED bought from non-arm's length suppliers"]:::proven
  n270["R241 · A financial institution's securities and debt obligations"]:::proven
  n271["R242 · Accruing a financial institution's return on debt"]:::proven
  n272["R243 · Financial institutions and mark-to-market property"]:::proven
  n273["R244 · An employer's registered pension plan contributions"]:::proven
  n274["R245 · Assistance applied to investment tax credits, and its repayment"]:::proven
  n275["R246 · Interest and penalties on a corporation's late tax"]:::proven
  n276["R247 · Foreign property and foreign affiliate reporting"]:::proven
  n277["R248 · Corporate residence"]:::proven
  n278["R249 · Insurers' policy reserves and the IFRS 17 transition"]:::proven
  n279["R250 · Property moving in and out of mark-to-market"]:::proven
  n280["R251 · Partnerships, non-residents and foreign banks under Part XIII"]:::proven
  n281["R252 · A multinational insurer's Canadian investment income"]:::proven
  n282["R253 · The branch tax on non-resident insurers"]:::proven
  n283["R254 · Mutual fund corporations"]:::proven
  n284["R255 · Securities lending arrangements"]:::proven
  n285["R256 · A subsidiary's losses on its winding-up"]:::proven
  n286["R257 · Carrying costs of land and soft costs of construction"]:::proven
  n287["R258 · Electing to treat a lease as a purchase"]:::proven
  n288["R259 · Matchable expenditures"]:::proven
  n289["R260 · Tax shelter investments"]:::proven
  n290["R261 · Distress preferred shares"]:::proven
  n291["R262 · The Canadian journalism labour tax credit"]:::proven
  n292["R263 · Tax on dividend substitutes"]:::proven
  n293["R264 · The zero-emission technology manufacturing deduction"]:::proven
  n294["R265 · Offshore investment fund property"]:::proven
  n295["R266 · Livestock and bees in drought and flood regions"]:::proven
  n296["R267 · The Canada emergency wage subsidy"]:::proven
  n297["R268 · The Canada emergency rent subsidy"]:::proven
  n298["R269 · The Canada recovery hiring program"]:::proven
  n299["R270 · SIFT trusts and partnerships"]:::proven
  n300["R271 · Weak currency debt"]:::proven
  n301["R272 · Employee life and health trusts"]:::proven
  n302["R273 · Investments in non-resident commercial trusts"]:::proven
  n303["R274 · Transferee liability for a transferor's tax"]:::proven
  n304["R275 · Repaying the wage subsidy for executive pay and dividends"]:::proven
  n305["R276 · The tax on life insurers' investment income"]:::proven
  n306["R277 · Demutualization of insurance corporations"]:::proven
  n307["R278 · Taxable income earned in a province"]:::proven
  n308["R279 · Income earned in a province by an individual"]:::proven
  n309["R280 · Deemed acquisition of control: attribute trading"]:::proven
  n310["R281 · Amounts deemed paid to non-residents"]:::proven
  n311["R282 · Excluded dividends, substantial interest, and transfers of Part VI.1 tax"]:::proven
  n312["R283 · Farm and fishing property passed to a child"]:::proven
  n313["R284 · Back-to-back arrangements under Part XIII"]:::proven
  n314["R285 · Stapled securities"]:::proven
  n315["R286 · Labour requirements and partnership allocations for the clean economy credits"]:::proven
  n316["R287 · CCUS credit recovery on dispositions, outages and reporting"]:::proven
  n317["R288 · Thin capitalization: trusts, non-residents, back-to-back loans and partnerships"]:::proven
  n318["R289 · Qualified small business corporation shares: holding, relatedness and valuation rules"]:::proven
  n319["R290 · Successor resource rules: foreign and pre-1972 pools, conditions, original and predecessor owners"]:::proven
  n320["R291 · Foreign affiliate shares through partnerships: elections, stop-loss variants, exchanges, late elections"]:::proven
  n321["R292 · Foreign affiliate status: equity percentages, controlled foreign affiliates, qualifying interests, tracking interests"]:::proven
  n322["R293 · FAPI financial institution rules, base erosion details and the eligible bank affiliate election"]:::proven
  n323["R294 · Deemed acquisitions, fixed-place franchises, misclassified property and the class 14.1 transition"]:::proven
  n324["R295 · Investment tax credits through trusts and partnerships, and the limited partner cap"]:::proven
  n325["R296 · SR&ED expenditure limits across groups, transfers of qualified expenditures, and anti-avoidance"]:::proven
  n326["R297 · Hybrid mismatch extensions and deductible foreign affiliate dividends"]:::proven
  n327["R298 · EIFEL details: denied capitalized interest, capacity transfers, exclusions, groups and inter-affiliate interest"]:::proven
  n328["R299 · Partnerships: leaving members, income rights, inclusion rates, at-risk anti-avoidance, elections, becoming Canadian"]:::proven
  n329["R300 · SR&ED: related businesses, availability for use, foreign salary, foreign SR&ED, filing, non-arm's length work"]:::proven
  n330["R301 · Dividend refunds: set-off, interest, the 1981 relief and the opening eligible and non-eligible accounts"]:::proven
  n331["R302 · Capital dividend account resets, simultaneous dividends, the 2006 opening pool, and 89(11) revocations"]:::proven
  n332["R303 · Transfer pricing: order of operations, the documentation exemption, gross revenue, and affiliate carve-outs"]:::proven
  n333["R304 · Foreign spin-offs"]:::proven
  n334["R305 · Interest accrual, investment contracts, strip bonds, NISA Fund No. 2 and flipped property"]:::proven
  n335["R306 · Lenders' reserves and bad debts"]:::proven
  n336["R307 · Special bad debts, land mortgages, conventions, foreign taxes, terminal loss limits and assumed undertakings"]:::proven
  n337["R308 · Flow-through shares: the 36-month window, development expenses as exploration, prohibited relationships, filings and penalties"]:::proven
  n338["R309 · Resource pool adjustments: receivables, unitizations, foreign recoveries, short years, the offset designation and partnership timing"]:::proven
  n339["R310 · Wells reclassified, partners' pool amounts, and shares issued for resource expenses: cost and paid-up capital"]:::proven
  n340["R311 · The logging tax credit, the 20-year carry-forward, expenditure limit association, and qualified property rules"]:::proven
  n341["R312 · Carrying debt-forgiveness reductions of adjusted cost base over to a transferee"]:::proven
  n342["R313 · The branch interest tax on authorized foreign banks"]:::proven
  n343["R314 · Foreign affiliate dumping, the rest: investments, pertinent loans, cross-border classes, paid-up capital reinstatement and the exceptions' limits"]:::proven
  n344["R315 · Straddle losses deferred"]:::proven
  n345["R316 · Prepaid interest of corporations, partnerships and trusts"]:::proven
  n346["R317 · Foreign share-for-share exchanges and SIFT wind-up exchanges"]:::proven
  n347["R318 · Corporations becoming resident: immigration dividends and paid-up capital"]:::proven
  n348["R319 · Thin capitalization of non-residents and trusts; benefit plans abroad; borrowing for registered plans"]:::proven
  n349["R320 · Excess capacity after a loss restriction event, farm losses used elsewhere, non-residents' losses"]:::proven
  n350["R321 · Tax on repurchases of equity"]:::proven
  n351["R322 · Additional tax on banks and life insurers; the Canada Recovery Dividend"]:::proven
  n352["R323 · Clean hydrogen credit: modelling, revised plans, capital cost, tolerance and recapture"]:::proven
  n353["R324 · Clean electricity credit: leaseholds, capital cost, compliance, related transfers and temporary failures"]:::proven
  n354["R325 · Clean technology credit: leaseholds, filing, non-compliance, failures, timing and partnership recapture"]:::proven
  n355["R326 · CCUS credit: development and refurbishment credits, qualified expenditures, storage jurisdictions"]:::proven
  n356["R327 · Clean technology manufacturing credit: critical mineral certification, cost, transfers and partnerships"]:::proven
  n357["R328 · FAPI stub periods, blocked currency, foreign tax credit generators and carried-over cost adjustments"]:::proven
  n358["R329 · Foreign affiliate dividends, returns of capital, upstream loan continuity, bank deposits and cost reductions"]:::proven
  n359["R330 · Foreign tax credit restrictions: soak-up taxes, no-profit and short holdings, hybrids, oil and gas"]:::proven
  n360["R331 · The mark-to-market election for derivatives"]:::proven
  n361["R332 · Part XIII: foreign share lending, films, actors' corporations, the dealers' tax and coupon stripping"]:::proven
  n362["R333 · Patronage dividends: non-arm's-length customers, allocations, member income, payments, marketing boards"]:::proven
  n363["R334 · Mortgage investment corporations"]:::proven
  n364["R335 · Pre-1972 exploration expenses, foreign allocations, dealers, joint exploration corporations, trust LREs"]:::proven
  n365["R336 · Foreign bank affiliates converting to branches"]:::proven
  n366["R337 · Qualifying environmental trusts"]:::proven
  n367["R338 · Emissions allowances and emissions obligations"]:::proven
  n368["R339 · Insurers' property and business transfers"]:::proven
  n369["R340 · Insurers carrying on business in and outside Canada"]:::proven
  n370["R341 · The IFRS 17 transition: signs, reporting, excluded policies and continuity"]:::proven
  n371["R342 · Mutual fund corporations: refund interest, section 84, fund switches and start-ups"]:::proven
  n372["R343 · Foreign accrual business income of CCPCs"]:::proven
  n373["R344 · Non-share foreign corporations and specified unit trusts"]:::proven
  n374["R345 · Tax on carved-out income"]:::proven
  n375["R346 · Taxation years and a ceasing partnership's fiscal period"]:::proven
  n376["R347 · Surrenders and seizures: definitions, foreign-currency debts and reserves"]:::proven
  n377["R348 · Non-resident businesses: investment services, resource cessation, actors and agreements"]:::proven
  n378["R349 · Advertising in foreign newspapers, periodicals and broadcasters"]:::proven
  n379["R350 · Expropriation assets received for a business or affiliate taken abroad"]:::proven
  n380["R351 · Securities taken for an income debt, grain tickets, and debts moved into or out of a Canadian business"]:::proven
  n381["R352 · Outlays denied: bribes and non-compliant short-term rentals"]:::proven
  n382["R353 · Income and loss from a business or property, and a proprietor's fiscal periods"]:::proven
  n383["R354 · Mandatory disclosure: who files, when, exclusions and voluntary filing; GAAR assessments of others"]:::proven
  n384["R355 · Tax shelters: the definition, identification numbers, promoters, investors' claims and penalties"]:::proven
  n385["R356 · Partnerships: transfers without election, the bump denial, preserved capital cost, dilutions and Canadian partnerships"]:::proven
  n386["R357 · Non-residents disposing of taxable Canadian property: notices, payments, certificates and excluded property"]:::proven
  n387["R358 · Part XIII withholding: who withholds, exceptions and liability; the rental election's mechanics"]:::proven
  n388["R359 · Mutual fund mergers: qualifying exchanges"]:::proven
  n389["R360 · Mutual fund trusts' December 15 year-end"]:::proven
  n390["R361 · Deposit insurance corporations and their members; demutualized life insurers"]:::proven
  n391["R362 · Part XII.2: a trust's designated income where it has designated beneficiaries"]:::proven
  n392["R363 · Amounts withheld: the deemed trust, receivers, refunds, interest and the $500 threshold"]:::proven
  n393["R364 · Withholding at source: payments covered, option bonuses, adjustments, overpayments, unknown owners and non-resident employers"]:::proven
  n394["R365 · Instalments net of refunds and credits, interest relief, carrybacks, penalty interest and corporate interest offset"]:::proven
  n395["R366 · Penalties: repeated failure to report, gross negligence, flow-through renunciations, foreign reporting and trust returns"]:::proven
  n396["R367 · Penalties: information returns, missing identifiers, SR&ED claim preparers, partnership returns and non-resident corporations"]:::proven
  n397["R368 · Options: granting, expiry of treasury options, exercise of calls and puts, amended returns and extensions"]:::proven
  n398["R369 · Country-by-country reporting: multinational groups, who files in Canada, surrogate parents and the due date"]:::proven
  n399["R370 · Employees profit sharing plans: the plan, the employer's deduction, allocations, receipts, distributions and leaving"]:::proven
  n400["R371 · Information returns for transactions with non-arm's length non-residents and transfers to foreign trusts"]:::proven
  n401["R372 · A business owner's private health services plan premiums, and an employer's employee benefit plan contributions"]:::proven
  n402["R373 · Segregated funds: the deemed trust, policyholders' interests, transfers, acquisition fees, gains and losses, and cost bases"]:::proven
  n403["R374 · Authorized foreign banks: interest on the Canadian branch's liabilities and branch advances"]:::proven
  n404["R375 · Taxable capital of financial institutions and insurers, and partnership interests and loans through trusts in the investment allowance"]:::proven
  n405["R376 · Communal organizations: the congregation's deemed trust, the allocation election and gifts"]:::proven
  n406["R377 · Functional currency: pre-transition debts, instalments, carrybacks, wind-ups and amalgamations, and related-party rules"]:::proven
  n407["R378 · Reassessment periods: the normal period, extended periods, waivers, carrybacks and consequential reassessments"]:::proven
  n408["R379 · Objections and the restrictions on collection while disputed, with the large-corporation rules"]:::proven
  n409["R380 · Blended payments, deep-discount obligations of exempt, non-resident and government issuers, and indexed debt"]:::proven
  n410["R381 · Dispositions of foreign resource property, through partnerships, and negative resource pool inclusions"]:::proven
  n411["R382 · Mutual fund trusts: status, the capital gains refund, allocations to redeeming unitholders and TCP gains distributions"]:::proven
  n412["R383 · The Minister's discretions: waiving forms, cancelling penalties and interest, late elections, security and assigned refunds"]:::proven
  n413["R384 · Life insurance policies: dispositions, proceeds, adjusted cost basis, non-arm's length transfers and rollovers"]:::proven
  n414["R385 · Annual accrual on non-exempt life insurance policies and annuities"]:::proven
  n415["R386 · Refunds: overpayments, repayments pending objection, set-off, refund interest and carrybacks"]:::proven
  n416["R387 · Books and records, audits, requirements, foreign-based information and compliance orders"]:::proven
  n417["R388 · Collection: the limitation period, garnishment and the super-priority for withholdings"]:::proven
  n418["R389 · Third-party civil penalties: planners, valuators and preparers"]:::proven
  n419["R390 · Assessments and determinations: losses, GAAR amounts and partnerships"]:::proven
  n420["R391 · Stock options: the $200,000 vesting limit, the employer's deduction, cash-outs, exchanges and ordering"]:::proven
  n421["R392 · International shipping: foreign-incorporated shipping corporations, holding entities and the exemptions"]:::proven
  n422["R393 · Instalments by individuals: sole proprietors, farmers and fishers"]:::proven
  n423["R394 · Film credits: what labour counts, co-producers, tax shelters, revoked certificates and no doubling"]:::proven
  n424["R395 · Collection measures: certificates and memorials, seizure and sale, jeopardy orders and departing taxpayers"]:::proven
  n425["R396 · Segregated fund mergers"]:::proven
  n426["R397 · Corporate migration on amalgamation, and the emigration tax's paid-up capital restoration for foreign affiliate dumping"]:::proven
  n427["R398 · The capital gains exemption: the overall cap, residence, non-resident periods, reserves and NISA accounts"]:::proven
  n428["R399 · GST/HST and QST input tax credits as government assistance"]:::proven
  n429["R400 · General rules: available for use, partitions, accounting methods, debts, no double counting, limited-recourse gift repayments, synthetic equity and the substantive CCPC anti-avoidance rule"]:::proven
  n430["R401 · Substituted property, series of transactions, identical debt obligations and beneficial interests in trusts"]:::proven
  n431["R402 · Offences: evasion, false refund claims, failure to file or comply, shelter numbers, confidentiality and designated numbers"]:::proven
  n432["R403 · Procedure and evidence: prosecutions, the limitation period, when notices are sent and received, and partnerships"]:::proven
  n433["R404 · Return of fuel charge proceeds to farmers, and the small business carbon rebate's remaining rules"]:::proven
  n434["R405 · The air quality improvement tax credit"]:::proven
  n435["R406 · Shareholders' liability for Part III and III.1 tax, and returns under Parts III to VI.1"]:::proven
  n436["R407 · Exempt entities: public-sector corporations, business and non-profit organizations, and research corporations"]:::proven
  n437["R408 · Becoming or ceasing to be exempt, recreational clubs, part-year income, and exempt organizations' returns"]:::proven
  n438["R409 · Extensions of time to object and appeal, and appeals to the Tax Court"]:::proven
  n439["R410 · Returns of income: who files, the filing-due dates, and bare trusts"]:::proven
  n440["R411 · Transfers by a corporation denied the 61.3 deduction, and excess refunds"]:::proven
  n441["R412 · Electronic filing and payment"]:::proven
  n442["R413 · Interpretation rules: tax payable, real property interests, share series, mailing and remittance dates, indirect interests, related financial institutions, and farming and fishing"]:::proven
  n443["R414 · A trust's loss restriction event"]:::proven
  n444["R415 · Control and association: specified shares, safeguarding arrangements, executors and trustees, control in fact, simultaneous control, and corporations without share capital"]:::proven
  n445["R416 · Liquidating a foreign affiliate"]:::proven
  n446["R417 · Winding-up: a later-formed parent, resource pools, cash-method farm inventory, non-arm's length history and amended foreign affiliate designations"]:::proven
  n447["R418 · Wholly-owned subsidiaries, amalgamated insurers, foreign mergers followed by a sale outside the group, and same-country foreign mergers of taxable Canadian property"]:::proven
  n448["R419 · Financial institutions' mark-to-market shares, the 112(5.2) proceeds adjustment, share exchanges, synthetic dispositions and partnership share losses"]:::proven
  n449["R420 · Paid-up capital reductions on term preferred and guaranteed shares, contributed surplus limits, and the 84.1 arm's length, exemption and control rules"]:::proven
  n450["R421 · Part IV: assessable dividends, subject corporations, the Part IV.1 reduction and partnership dividends"]:::proven
  n451["R422 · Foreign currency debts on a loss restriction event"]:::proven
  n452["R423 · Business limit assigned away, and corporations deemed associated for the passive income grind"]:::proven
  n453["R424 · Connected persons, pertinent loans, partnership lending, the employee share trust and employee ownership trust exceptions, income bonds, and the deemed interest benefit"]:::proven
  n454["R425 · Bonds bought back, partnerships' Canadian securities, the business investment loss reduction, recovered debts, guarantees and repaid assistance"]:::proven
  n455["R426 · A partner's negative cost: professional partnerships, contributions returned in a series, specified members by design, excluded interests and priority; flow-through share gifts"]:::proven
  n456["R427 · Cost of property included in income, dividends in kind, shares for a branch's property, shares of a corporation becoming resident, and corporations formed in a series"]:::proven
  n457["R428 · Credit ordering: business foreign tax credits claimed, a cooperative's investment tax credit against patronage withholding, and partnership years for assistance"]:::proven
  n458["R429 · Dividends on term preferred and guaranteed shares of non-residents treated as interest, and pre-1978 income bonds"]:::proven
  n459["R430 · Bad debts on class 14.1 property, food and transportation reserves, soft costs against rent, the pandemic pause in replacement periods, and worthless shares revived"]:::proven
  n460["R431 · Interest capacity and adjusted taxable income carried up on a winding-up"]:::proven
  n461["R432 · Vessel conversion classes, the vessel proceeds election, and the pandemic pause in depreciable replacement periods"]:::proven
  n462["R433 · Limited partners not carrying on the partnership's business, small taints on partnership interest sales, and wholly owned corporations for 85(1)"]:::proven
  n463["R434 · Farm and fishing property passing from a spousal trust to the settlor's child or back to a parent, NISA accounts, and designated order of depreciable dispositions on death"]:::proven
  n464["R435 · Capital interests in trusts: adjusted cost base and cost, losses reduced by designated dividends, and losses that accrued in a trust"]:::proven
  n465["R436 · Trust distributions: depreciable property's capital cost, elections out of the rollover, spousal and alter ego trusts, non-resident beneficiaries, and the trust's income election"]:::proven
  n466["R437 · SIFT trust wind-ups: distributions of a single class of shares, and wind-ups into a corporate beneficiary as a subsidiary"]:::proven
  n467["R438 · Non-resident trusts deemed resident: contributors and beneficiaries, entry, electing trusts, ceasing to be deemed resident, and the recovery limit"]:::proven
  n468["R70 · A corporation's year, to taxable income and tax"]:::proven
  n469["R87 · The student loan interest credit"]:::proven
  n470["R94 · RRSPs: the deduction, earned income, withdrawals"]:::proven
  n471["R35 · An individual's year, to taxable income and tax"]:::proven
  n472["R48 · The minimum tax"]:::proven
  n473["R11 · The principal residence exemption"]:::proven
  n474["R2 · Cost of the substituted property"]:::proven
  n475["N1 · Inputs decided by other provisions"]:::notFormalized
  n476["N2 · How much is #quot;to the extent that#quot;"]:::notFormalized
  n477["N4 · Inputs for subparagraphs (ii) to (iv)"]:::notFormalized
  n1 --> n11
  n9 --> n11
  n10 --> n11
  n0 --> n12
  n1 --> n12
  n2 --> n12
  n3 --> n12
  n4 --> n12
  n5 --> n12
  n6 --> n12
  n7 --> n12
  n8 --> n12
  n9 --> n12
  n10 --> n12
  n11 --> n12
  n12 --> n13
  n12 --> n14
  n12 --> n15
  n0 --> n16
  n12 --> n16
  n3 --> n17
  n4 --> n17
  n5 --> n17
  n6 --> n17
  n7 --> n17
  n8 --> n17
  n12 --> n17
  n17 --> n18
  n17 --> n19
  n12 --> n20
  n11 --> n21
  n12 --> n21
  n2 --> n22
  n12 --> n22
  n11 --> n23
  n12 --> n23
  n12 --> n24
  n11 --> n25
  n11 --> n26
  n11 --> n27
  n2 --> n27
  n12 --> n27
  n27 --> n28
  n29 --> n30
  n13 --> n30
  n30 --> n31
  n14 --> n31
  n0 --> n32
  n0 --> n34
  n33 --> n34
  n0 --> n35
  n29 --> n36
  n30 --> n36
  n13 --> n36
  n32 --> n36
  n34 --> n36
  n35 --> n36
  n37 --> n38
  n1 --> n38
  n38 --> n40
  n39 --> n40
  n5 --> n41
  n12 --> n41
  n38 --> n41
  n39 --> n41
  n3 --> n43
  n4 --> n43
  n5 --> n43
  n6 --> n43
  n7 --> n43
  n8 --> n43
  n12 --> n43
  n38 --> n43
  n36 --> n44
  n43 --> n44
  n44 --> n45
  n39 --> n46
  n44 --> n46
  n46 --> n47
  n44 --> n48
  n3 --> n48
  n44 --> n49
  n47 --> n49
  n44 --> n50
  n12 --> n50
  n44 --> n51
  n44 --> n52
  n51 --> n52
  n44 --> n53
  n39 --> n54
  n6 --> n54
  n49 --> n55
  n44 --> n58
  n44 --> n59
  n56 --> n59
  n57 --> n59
  n44 --> n60
  n44 --> n61
  n51 --> n61
  n44 --> n62
  n44 --> n63
  n39 --> n64
  n44 --> n65
  n44 --> n66
  n44 --> n67
  n51 --> n67
  n44 --> n68
  n51 --> n68
  n44 --> n69
  n44 --> n70
  n12 --> n70
  n44 --> n71
  n55 --> n72
  n56 --> n72
  n56 --> n73
  n74 --> n75
  n74 --> n76
  n77 --> n78
  n77 --> n80
  n39 --> n104
  n74 --> n114
  n88 --> n114
  n115 --> n116
  n44 --> n117
  n115 --> n117
  n118 --> n119
  n44 --> n120
  n56 --> n121
  n74 --> n121
  n76 --> n121
  n88 --> n121
  n88 --> n128
  n88 --> n129
  n51 --> n131
  n57 --> n133
  n57 --> n134
  n130 --> n135
  n130 --> n136
  n51 --> n137
  n54 --> n138
  n102 --> n138
  n130 --> n139
  n66 --> n140
  n67 --> n140
  n60 --> n141
  n60 --> n142
  n60 --> n143
  n96 --> n143
  n52 --> n144
  n113 --> n144
  n81 --> n145
  n97 --> n146
  n91 --> n148
  n58 --> n149
  n58 --> n150
  n58 --> n151
  n62 --> n151
  n76 --> n152
  n76 --> n153
  n152 --> n153
  n76 --> n154
  n76 --> n155
  n152 --> n155
  n76 --> n156
  n76 --> n157
  n76 --> n158
  n82 --> n159
  n82 --> n160
  n88 --> n160
  n82 --> n162
  n166 --> n167
  n166 --> n168
  n166 --> n169
  n66 --> n170
  n165 --> n182
  n78 --> n184
  n185 --> n186
  n66 --> n187
  n80 --> n188
  n44 --> n193
  n52 --> n193
  n173 --> n194
  n77 --> n197
  n198 --> n199
  n79 --> n208
  n125 --> n209
  n195 --> n209
  n202 --> n210
  n206 --> n211
  n202 --> n212
  n198 --> n218
  n199 --> n218
  n66 --> n219
  n195 --> n221
  n203 --> n221
  n195 --> n222
  n12 --> n223
  n125 --> n225
  n103 --> n226
  n103 --> n227
  n209 --> n229
  n229 --> n230
  n229 --> n231
  n229 --> n232
  n229 --> n233
  n230 --> n233
  n231 --> n233
  n232 --> n233
  n195 --> n234
  n234 --> n235
  n198 --> n236
  n198 --> n237
  n125 --> n238
  n125 --> n239
  n125 --> n240
  n239 --> n240
  n165 --> n241
  n79 --> n242
  n202 --> n242
  n138 --> n244
  n165 --> n244
  n117 --> n245
  n207 --> n245
  n244 --> n245
  n125 --> n246
  n81 --> n247
  n125 --> n248
  n165 --> n249
  n202 --> n250
  n130 --> n253
  n198 --> n253
  n202 --> n255
  n212 --> n255
  n242 --> n257
  n254 --> n257
  n202 --> n259
  n250 --> n261
  n195 --> n262
  n256 --> n263
  n165 --> n264
  n125 --> n265
  n195 --> n266
  n262 --> n266
  n202 --> n267
  n254 --> n267
  n262 --> n269
  n270 --> n271
  n195 --> n274
  n249 --> n275
  n245 --> n277
  n270 --> n279
  n272 --> n279
  n113 --> n280
  n278 --> n281
  n207 --> n282
  n281 --> n282
  n78 --> n283
  n282 --> n283
  n78 --> n284
  n113 --> n284
  n283 --> n284
  n102 --> n285
  n138 --> n285
  n219 --> n285
  n284 --> n285
  n81 --> n286
  n177 --> n286
  n285 --> n286
  n81 --> n287
  n125 --> n287
  n258 --> n287
  n286 --> n287
  n287 --> n288
  n288 --> n289
  n166 --> n290
  n289 --> n290
  n209 --> n291
  n228 --> n291
  n290 --> n291
  n283 --> n292
  n291 --> n292
  n165 --> n293
  n197 --> n293
  n292 --> n293
  n293 --> n294
  n110 --> n295
  n196 --> n295
  n294 --> n295
  n209 --> n296
  n291 --> n296
  n295 --> n296
  n296 --> n297
  n296 --> n298
  n297 --> n298
  n121 --> n299
  n192 --> n299
  n298 --> n299
  n81 --> n300
  n254 --> n300
  n299 --> n300
  n273 --> n301
  n300 --> n301
  n202 --> n302
  n294 --> n302
  n301 --> n302
  n55 --> n303
  n205 --> n303
  n302 --> n303
  n296 --> n304
  n303 --> n304
  n278 --> n305
  n282 --> n305
  n304 --> n305
  n138 --> n306
  n305 --> n306
  n77 --> n307
  n306 --> n307
  n74 --> n308
  n307 --> n308
  n54 --> n309
  n138 --> n309
  n308 --> n309
  n113 --> n310
  n309 --> n310
  n185 --> n311
  n310 --> n311
  n48 --> n312
  n53 --> n312
  n311 --> n312
  n113 --> n313
  n310 --> n313
  n312 --> n313
  n299 --> n314
  n313 --> n314
  n229 --> n315
  n314 --> n315
  n231 --> n316
  n315 --> n316
  n112 --> n317
  n313 --> n317
  n316 --> n317
  n189 --> n318
  n317 --> n318
  n237 --> n319
  n318 --> n319
  n210 --> n320
  n319 --> n320
  n202 --> n321
  n259 --> n321
  n320 --> n321
  n212 --> n322
  n255 --> n322
  n321 --> n322
  n138 --> n323
  n151 --> n323
  n225 --> n323
  n322 --> n323
  n130 --> n324
  n234 --> n324
  n266 --> n324
  n315 --> n324
  n323 --> n324
  n195 --> n325
  n269 --> n325
  n274 --> n325
  n324 --> n325
  n215 --> n326
  n250 --> n326
  n320 --> n326
  n325 --> n326
  n173 --> n327
  n194 --> n327
  n321 --> n327
  n326 --> n327
  n130 --> n328
  n327 --> n328
  n195 --> n329
  n262 --> n329
  n325 --> n329
  n78 --> n330
  n80 --> n330
  n184 --> n330
  n329 --> n330
  n60 --> n331
  n80 --> n331
  n188 --> n331
  n330 --> n331
  n130 --> n332
  n200 --> n332
  n204 --> n332
  n331 --> n332
  n61 --> n333
  n97 --> n333
  n332 --> n333
  n81 --> n334
  n180 --> n334
  n333 --> n334
  n108 --> n335
  n270 --> n335
  n334 --> n335
  n58 --> n336
  n180 --> n336
  n203 --> n336
  n335 --> n336
  n198 --> n337
  n199 --> n337
  n226 --> n337
  n336 --> n337
  n198 --> n338
  n199 --> n338
  n337 --> n338
  n198 --> n339
  n199 --> n339
  n338 --> n339
  n195 --> n340
  n235 --> n340
  n339 --> n340
  n166 --> n341
  n340 --> n341
  n81 --> n342
  n113 --> n342
  n341 --> n342
  n200 --> n343
  n201 --> n343
  n321 --> n343
  n342 --> n343
  n223 --> n344
  n279 --> n344
  n343 --> n344
  n81 --> n345
  n166 --> n345
  n344 --> n345
  n213 --> n346
  n345 --> n346
  n117 --> n347
  n245 --> n347
  n346 --> n347
  n317 --> n348
  n347 --> n348
  n102 --> n349
  n138 --> n349
  n173 --> n349
  n348 --> n349
  n292 --> n350
  n299 --> n350
  n349 --> n350
  n77 --> n351
  n260 --> n351
  n350 --> n351
  n230 --> n352
  n351 --> n352
  n232 --> n353
  n352 --> n353
  n229 --> n354
  n353 --> n354
  n231 --> n355
  n354 --> n355
  n233 --> n356
  n355 --> n356
  n202 --> n357
  n356 --> n357
  n202 --> n358
  n242 --> n358
  n357 --> n358
  n203 --> n359
  n358 --> n359
  n177 --> n360
  n270 --> n360
  n359 --> n360
  n113 --> n361
  n360 --> n361
  n256 --> n362
  n361 --> n362
  n283 --> n363
  n362 --> n363
  n198 --> n364
  n319 --> n364
  n363 --> n364
  n51 --> n365
  n138 --> n365
  n207 --> n365
  n364 --> n365
  n77 --> n366
  n365 --> n366
  n138 --> n367
  n366 --> n367
  n51 --> n368
  n281 --> n368
  n282 --> n368
  n367 --> n368
  n281 --> n369
  n368 --> n369
  n278 --> n370
  n368 --> n370
  n369 --> n370
  n283 --> n371
  n370 --> n371
  n202 --> n372
  n371 --> n372
  n202 --> n373
  n372 --> n373
  n198 --> n374
  n373 --> n374
  n244 --> n375
  n374 --> n375
  n216 --> n376
  n375 --> n376
  n198 --> n377
  n376 --> n377
  n377 --> n378
  n202 --> n379
  n250 --> n379
  n378 --> n379
  n196 --> n380
  n254 --> n380
  n379 --> n380
  n239 --> n381
  n380 --> n381
  n125 --> n382
  n172 --> n382
  n381 --> n382
  n206 --> n383
  n211 --> n383
  n382 --> n383
  n289 --> n384
  n383 --> n384
  n131 --> n385
  n132 --> n385
  n384 --> n385
  n116 --> n386
  n385 --> n386
  n114 --> n387
  n386 --> n387
  n283 --> n388
  n371 --> n388
  n387 --> n388
  n283 --> n389
  n388 --> n389
  n165 --> n390
  n264 --> n390
  n389 --> n390
  n121 --> n391
  n390 --> n391
  n251 --> n392
  n387 --> n392
  n391 --> n392
  n251 --> n393
  n392 --> n393
  n249 --> n394
  n393 --> n394
  n275 --> n395
  n394 --> n395
  n275 --> n396
  n276 --> n396
  n395 --> n396
  n44 --> n397
  n341 --> n397
  n396 --> n397
  n276 --> n398
  n397 --> n398
  n121 --> n399
  n301 --> n399
  n398 --> n399
  n276 --> n400
  n399 --> n400
  n382 --> n401
  n400 --> n401
  n278 --> n402
  n401 --> n402
  n342 --> n403
  n402 --> n403
  n226 --> n404
  n402 --> n404
  n403 --> n404
  n121 --> n405
  n401 --> n405
  n404 --> n405
  n252 --> n406
  n405 --> n406
  n383 --> n407
  n406 --> n407
  n226 --> n408
  n407 --> n408
  n334 --> n409
  n408 --> n409
  n236 --> n410
  n198 --> n410
  n409 --> n410
  n283 --> n411
  n121 --> n411
  n410 --> n411
  n408 --> n412
  n411 --> n412
  n402 --> n413
  n412 --> n413
  n413 --> n414
  n407 --> n415
  n408 --> n415
  n412 --> n415
  n414 --> n415
  n407 --> n416
  n415 --> n416
  n407 --> n417
  n408 --> n417
  n415 --> n417
  n395 --> n418
  n417 --> n418
  n407 --> n419
  n418 --> n419
  n100 --> n420
  n398 --> n420
  n419 --> n420
  n277 --> n421
  n420 --> n421
  n394 --> n422
  n421 --> n422
  n228 --> n423
  n422 --> n423
  n408 --> n424
  n417 --> n424
  n423 --> n424
  n402 --> n425
  n424 --> n425
  n245 --> n426
  n425 --> n426
  n53 --> n427
  n426 --> n427
  n407 --> n428
  n427 --> n428
  n224 --> n429
  n428 --> n429
  n57 --> n430
  n118 --> n430
  n206 --> n430
  n429 --> n430
  n395 --> n431
  n396 --> n431
  n430 --> n431
  n419 --> n432
  n431 --> n432
  n174 --> n433
  n268 --> n433
  n432 --> n433
  n165 --> n434
  n433 --> n434
  n141 --> n435
  n80 --> n435
  n185 --> n435
  n186 --> n435
  n434 --> n435
  n39 --> n436
  n262 --> n436
  n435 --> n436
  n436 --> n437
  n408 --> n438
  n432 --> n438
  n437 --> n438
  n116 --> n439
  n407 --> n439
  n438 --> n439
  n167 --> n440
  n268 --> n440
  n439 --> n440
  n396 --> n441
  n439 --> n441
  n440 --> n441
  n430 --> n442
  n441 --> n442
  n38 --> n443
  n54 --> n443
  n442 --> n443
  n104 --> n444
  n54 --> n444
  n443 --> n444
  n66 --> n445
  n201 --> n445
  n212 --> n445
  n444 --> n445
  n66 --> n446
  n285 --> n446
  n445 --> n446
  n220 --> n447
  n346 --> n447
  n446 --> n447
  n95 --> n448
  n171 --> n448
  n270 --> n448
  n447 --> n448
  n52 --> n449
  n53 --> n449
  n65 --> n449
  n86 --> n449
  n171 --> n449
  n448 --> n449
  n64 --> n450
  n186 --> n450
  n449 --> n450
  n138 --> n451
  n254 --> n451
  n450 --> n451
  n103 --> n452
  n165 --> n452
  n227 --> n452
  n444 --> n452
  n451 --> n452
  n79 --> n453
  n127 --> n453
  n200 --> n453
  n208 --> n453
  n452 --> n453
  n44 --> n454
  n53 --> n454
  n69 --> n454
  n70 --> n454
  n453 --> n454
  n44 --> n455
  n130 --> n455
  n328 --> n455
  n454 --> n455
  n117 --> n456
  n183 --> n456
  n207 --> n456
  n455 --> n456
  n203 --> n457
  n234 --> n457
  n256 --> n457
  n274 --> n457
  n456 --> n457
  n171 --> n458
  n203 --> n458
  n448 --> n458
  n457 --> n458
  n62 --> n459
  n70 --> n459
  n109 --> n459
  n286 --> n459
  n336 --> n459
  n458 --> n459
  n66 --> n460
  n173 --> n460
  n219 --> n460
  n349 --> n460
  n459 --> n460
  n125 --> n461
  n151 --> n461
  n459 --> n461
  n460 --> n461
  n51 --> n462
  n132 --> n462
  n461 --> n462
  n312 --> n463
  n462 --> n463
  n95 --> n464
  n119 --> n464
  n121 --> n464
  n463 --> n464
  n119 --> n465
  n464 --> n465
  n66 --> n466
  n119 --> n466
  n465 --> n466
  n117 --> n467
  n400 --> n467
  n465 --> n467
  n44 --> n468
  n45 --> n468
  n57 --> n468
  n60 --> n468
  n77 --> n468
  n78 --> n468
  n80 --> n468
  n101 --> n468
  n102 --> n468
  n103 --> n468
  n44 --> n471
  n45 --> n471
  n53 --> n471
  n55 --> n471
  n56 --> n471
  n58 --> n471
  n73 --> n471
  n74 --> n471
  n75 --> n471
  n76 --> n471
  n81 --> n471
  n82 --> n471
  n83 --> n471
  n84 --> n471
  n85 --> n471
  n87 --> n471
  n88 --> n471
  n89 --> n471
  n90 --> n471
  n91 --> n471
  n92 --> n471
  n93 --> n471
  n94 --> n471
  n97 --> n471
  n100 --> n471
  n469 --> n471
  n470 --> n471
  n471 --> n472
  n44 --> n473
  n50 --> n473
  n11 --> n474
  n1 --> n475
  n5 --> n475
  n6 --> n475
  n8 --> n475
  n37 --> n475
  n474 --> n475
  n38 --> n475
  n30 --> n476
  n32 --> n477
  n34 --> n477
  n39 --> n477
  n42 --> n477
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
  classDef unproven fill:#ffcdd2,stroke:#c62828,color:#b71c1c
```

Green: proven in Lean. Blue: encoded (definitions). Grey: facts. Orange: judgment calls. Dashed red: not yet formalized. An arrow points from a statement to the statements that use it.

### What the Lean proofs use

The same statements, with the dependencies Lean finds in the proofs themselves (solid) and those stated only in the memo's reasoning (dotted). Every dependency a proof has is also stated in the memo: `Blueprint.check` refuses a memo that hides one.

```mermaid
graph TD
  n0["P0"]:::encoded
  n1["Pa"]:::encoded
  n2["Pb"]:::encoded
  n3["Pc"]:::encoded
  n4["Pd"]:::encoded
  n5["Pe"]:::encoded
  n6["Pf"]:::encoded
  n7["Pg"]:::encoded
  n8["Ph"]:::encoded
  n9["Pi"]:::encoded
  n10["Pj"]:::encoded
  n11["Pa+"]:::encoded
  n12["D"]:::encoded
  n13["E"]:::proven
  n14["S"]:::proven
  n15["L1"]:::proven
  n16["L2"]:::proven
  n17["L3"]:::proven
  n18["L4"]:::proven
  n19["L5"]:::proven
  n20["L6"]:::proven
  n21["L7"]:::proven
  n22["L8"]:::proven
  n23["L9"]:::proven
  n24["L10"]:::proven
  n25["L11"]:::proven
  n26["L12"]:::proven
  n27["L13"]:::proven
  n28["L14"]:::proven
  n29["G0"]:::encoded
  n30["G1"]:::encoded
  n31["GS"]:::proven
  n32["G2"]:::proven
  n33["PUP"]:::encoded
  n34["G3"]:::proven
  n35["G4"]:::proven
  n36["G5"]:::proven
  n37["R1"]:::proven
  n38["R3"]:::proven
  n39["R4"]:::proven
  n40["R7"]:::proven
  n41["R10"]:::proven
  n42["R5"]:::proven
  n43["R6"]:::proven
  n44["R8"]:::proven
  n45["R9"]:::proven
  n46["R12"]:::proven
  n47["R13"]:::proven
  n48["R14"]:::proven
  n49["R15"]:::proven
  n50["R16"]:::proven
  n51["R17"]:::proven
  n52["R18"]:::proven
  n53["R19"]:::proven
  n54["R20"]:::proven
  n55["R21"]:::proven
  n56["R22"]:::proven
  n57["R23"]:::proven
  n58["R24"]:::proven
  n59["R25"]:::proven
  n60["R26"]:::proven
  n61["R27"]:::proven
  n62["R28"]:::proven
  n63["R29"]:::proven
  n64["R30"]:::proven
  n65["R31"]:::proven
  n66["R32"]:::proven
  n67["R33"]:::proven
  n68["R34"]:::proven
  n69["R36"]:::proven
  n70["R37"]:::proven
  n71["R38"]:::proven
  n72["R39"]:::proven
  n73["R40"]:::proven
  n74["R41"]:::proven
  n75["R42"]:::proven
  n76["R43"]:::proven
  n77["R44"]:::proven
  n78["R45"]:::proven
  n79["R46"]:::proven
  n80["R47"]:::proven
  n81["R49"]:::proven
  n82["R50"]:::proven
  n83["R51"]:::proven
  n84["R52"]:::proven
  n85["R53"]:::proven
  n86["R54"]:::proven
  n87["R55"]:::proven
  n88["R56"]:::proven
  n89["R57"]:::proven
  n90["R58"]:::proven
  n91["R59"]:::proven
  n92["R60"]:::proven
  n93["R61"]:::proven
  n94["R62"]:::proven
  n95["R63"]:::proven
  n96["R64"]:::proven
  n97["R65"]:::proven
  n98["R66"]:::proven
  n99["R67"]:::proven
  n100["R68"]:::proven
  n101["R69"]:::proven
  n102["R71"]:::proven
  n103["R72"]:::proven
  n104["R73"]:::proven
  n105["R74"]:::proven
  n106["R75"]:::proven
  n107["R76"]:::proven
  n108["R77"]:::proven
  n109["R78"]:::proven
  n110["R79"]:::proven
  n111["R80"]:::proven
  n112["R81"]:::proven
  n113["R82"]:::proven
  n114["R83"]:::proven
  n115["R85"]:::proven
  n116["R84"]:::proven
  n117["R86"]:::proven
  n118["R88"]:::proven
  n119["R89"]:::proven
  n120["R90"]:::proven
  n121["R91"]:::proven
  n122["R92"]:::proven
  n123["R93"]:::proven
  n124["R95"]:::proven
  n125["R96"]:::proven
  n126["R97"]:::proven
  n127["R98"]:::proven
  n128["R99"]:::proven
  n129["R100"]:::proven
  n130["R101"]:::proven
  n131["R102"]:::proven
  n132["R103"]:::proven
  n133["R104"]:::proven
  n134["R105"]:::proven
  n135["R106"]:::proven
  n136["R107"]:::proven
  n137["R108"]:::proven
  n138["R109"]:::proven
  n139["R110"]:::proven
  n140["R111"]:::proven
  n141["R112"]:::proven
  n142["R113"]:::proven
  n143["R114"]:::proven
  n144["R115"]:::proven
  n145["R116"]:::proven
  n146["R117"]:::proven
  n147["R118"]:::proven
  n148["R119"]:::proven
  n149["R120"]:::proven
  n150["R121"]:::proven
  n151["R122"]:::proven
  n152["R123"]:::proven
  n153["R124"]:::proven
  n154["R125"]:::proven
  n155["R126"]:::proven
  n156["R127"]:::proven
  n157["R128"]:::proven
  n158["R129"]:::proven
  n159["R130"]:::proven
  n160["R131"]:::proven
  n161["R132"]:::proven
  n162["R133"]:::proven
  n163["R134"]:::proven
  n164["R135"]:::proven
  n165["R136"]:::proven
  n166["R137"]:::proven
  n167["R138"]:::proven
  n168["R139"]:::proven
  n169["R140"]:::proven
  n170["R141"]:::proven
  n171["R142"]:::proven
  n172["R143"]:::proven
  n173["R144"]:::proven
  n174["R145"]:::proven
  n175["R146"]:::proven
  n176["R147"]:::proven
  n177["R148"]:::proven
  n178["R149"]:::proven
  n179["R150"]:::proven
  n180["R151"]:::proven
  n181["R152"]:::proven
  n182["R153"]:::proven
  n183["R154"]:::proven
  n184["R155"]:::proven
  n185["R156"]:::proven
  n186["R157"]:::proven
  n187["R158"]:::proven
  n188["R159"]:::proven
  n189["R160"]:::proven
  n190["R161"]:::proven
  n191["R162"]:::proven
  n192["R163"]:::proven
  n193["R164"]:::proven
  n194["R165"]:::proven
  n195["R166"]:::proven
  n196["R167"]:::proven
  n197["R168"]:::proven
  n198["R169"]:::proven
  n199["R170"]:::proven
  n200["R171"]:::proven
  n201["R172"]:::proven
  n202["R173"]:::proven
  n203["R174"]:::proven
  n204["R175"]:::proven
  n205["R176"]:::proven
  n206["R177"]:::proven
  n207["R178"]:::proven
  n208["R179"]:::proven
  n209["R180"]:::proven
  n210["R181"]:::proven
  n211["R182"]:::proven
  n212["R183"]:::proven
  n213["R184"]:::proven
  n214["R185"]:::proven
  n215["R186"]:::proven
  n216["R187"]:::proven
  n217["R188"]:::proven
  n218["R189"]:::proven
  n219["R190"]:::proven
  n220["R191"]:::proven
  n221["R192"]:::proven
  n222["R193"]:::proven
  n223["R194"]:::proven
  n224["R195"]:::proven
  n225["R196"]:::proven
  n226["R197"]:::proven
  n227["R198"]:::proven
  n228["R199"]:::proven
  n229["R200"]:::proven
  n230["R201"]:::proven
  n231["R202"]:::proven
  n232["R203"]:::proven
  n233["R204"]:::proven
  n234["R205"]:::proven
  n235["R206"]:::proven
  n236["R207"]:::proven
  n237["R208"]:::proven
  n238["R209"]:::proven
  n239["R210"]:::proven
  n240["R211"]:::proven
  n241["R212"]:::proven
  n242["R213"]:::proven
  n243["R214"]:::proven
  n244["R215"]:::proven
  n245["R216"]:::proven
  n246["R217"]:::proven
  n247["R218"]:::proven
  n248["R219"]:::proven
  n249["R220"]:::proven
  n250["R221"]:::proven
  n251["R222"]:::proven
  n252["R223"]:::proven
  n253["R224"]:::proven
  n254["R225"]:::proven
  n255["R226"]:::proven
  n256["R227"]:::proven
  n257["R228"]:::proven
  n258["R229"]:::proven
  n259["R230"]:::proven
  n260["R231"]:::proven
  n261["R232"]:::proven
  n262["R233"]:::proven
  n263["R234"]:::proven
  n264["R235"]:::proven
  n265["R236"]:::proven
  n266["R237"]:::proven
  n267["R238"]:::proven
  n268["R239"]:::proven
  n269["R240"]:::proven
  n270["R241"]:::proven
  n271["R242"]:::proven
  n272["R243"]:::proven
  n273["R244"]:::proven
  n274["R245"]:::proven
  n275["R246"]:::proven
  n276["R247"]:::proven
  n277["R248"]:::proven
  n278["R249"]:::proven
  n279["R250"]:::proven
  n280["R251"]:::proven
  n281["R252"]:::proven
  n282["R253"]:::proven
  n283["R254"]:::proven
  n284["R255"]:::proven
  n285["R256"]:::proven
  n286["R257"]:::proven
  n287["R258"]:::proven
  n288["R259"]:::proven
  n289["R260"]:::proven
  n290["R261"]:::proven
  n291["R262"]:::proven
  n292["R263"]:::proven
  n293["R264"]:::proven
  n294["R265"]:::proven
  n295["R266"]:::proven
  n296["R267"]:::proven
  n297["R268"]:::proven
  n298["R269"]:::proven
  n299["R270"]:::proven
  n300["R271"]:::proven
  n301["R272"]:::proven
  n302["R273"]:::proven
  n303["R274"]:::proven
  n304["R275"]:::proven
  n305["R276"]:::proven
  n306["R277"]:::proven
  n307["R278"]:::proven
  n308["R279"]:::proven
  n309["R280"]:::proven
  n310["R281"]:::proven
  n311["R282"]:::proven
  n312["R283"]:::proven
  n313["R284"]:::proven
  n314["R285"]:::proven
  n315["R286"]:::proven
  n316["R287"]:::proven
  n317["R288"]:::proven
  n318["R289"]:::proven
  n319["R290"]:::proven
  n320["R291"]:::proven
  n321["R292"]:::proven
  n322["R293"]:::proven
  n323["R294"]:::proven
  n324["R295"]:::proven
  n325["R296"]:::proven
  n326["R297"]:::proven
  n327["R298"]:::proven
  n328["R299"]:::proven
  n329["R300"]:::proven
  n330["R301"]:::proven
  n331["R302"]:::proven
  n332["R303"]:::proven
  n333["R304"]:::proven
  n334["R305"]:::proven
  n335["R306"]:::proven
  n336["R307"]:::proven
  n337["R308"]:::proven
  n338["R309"]:::proven
  n339["R310"]:::proven
  n340["R311"]:::proven
  n341["R312"]:::proven
  n342["R313"]:::proven
  n343["R314"]:::proven
  n344["R315"]:::proven
  n345["R316"]:::proven
  n346["R317"]:::proven
  n347["R318"]:::proven
  n348["R319"]:::proven
  n349["R320"]:::proven
  n350["R321"]:::proven
  n351["R322"]:::proven
  n352["R323"]:::proven
  n353["R324"]:::proven
  n354["R325"]:::proven
  n355["R326"]:::proven
  n356["R327"]:::proven
  n357["R328"]:::proven
  n358["R329"]:::proven
  n359["R330"]:::proven
  n360["R331"]:::proven
  n361["R332"]:::proven
  n362["R333"]:::proven
  n363["R334"]:::proven
  n364["R335"]:::proven
  n365["R336"]:::proven
  n366["R337"]:::proven
  n367["R338"]:::proven
  n368["R339"]:::proven
  n369["R340"]:::proven
  n370["R341"]:::proven
  n371["R342"]:::proven
  n372["R343"]:::proven
  n373["R344"]:::proven
  n374["R345"]:::proven
  n375["R346"]:::proven
  n376["R347"]:::proven
  n377["R348"]:::proven
  n378["R349"]:::proven
  n379["R350"]:::proven
  n380["R351"]:::proven
  n381["R352"]:::proven
  n382["R353"]:::proven
  n383["R354"]:::proven
  n384["R355"]:::proven
  n385["R356"]:::proven
  n386["R357"]:::proven
  n387["R358"]:::proven
  n388["R359"]:::proven
  n389["R360"]:::proven
  n390["R361"]:::proven
  n391["R362"]:::proven
  n392["R363"]:::proven
  n393["R364"]:::proven
  n394["R365"]:::proven
  n395["R366"]:::proven
  n396["R367"]:::proven
  n397["R368"]:::proven
  n398["R369"]:::proven
  n399["R370"]:::proven
  n400["R371"]:::proven
  n401["R372"]:::proven
  n402["R373"]:::proven
  n403["R374"]:::proven
  n404["R375"]:::proven
  n405["R376"]:::proven
  n406["R377"]:::proven
  n407["R378"]:::proven
  n408["R379"]:::proven
  n409["R380"]:::proven
  n410["R381"]:::proven
  n411["R382"]:::proven
  n412["R383"]:::proven
  n413["R384"]:::proven
  n414["R385"]:::proven
  n415["R386"]:::proven
  n416["R387"]:::proven
  n417["R388"]:::proven
  n418["R389"]:::proven
  n419["R390"]:::proven
  n420["R391"]:::proven
  n421["R392"]:::proven
  n422["R393"]:::proven
  n423["R394"]:::proven
  n424["R395"]:::proven
  n425["R396"]:::proven
  n426["R397"]:::proven
  n427["R398"]:::proven
  n428["R399"]:::proven
  n429["R400"]:::proven
  n430["R401"]:::proven
  n431["R402"]:::proven
  n432["R403"]:::proven
  n433["R404"]:::proven
  n434["R405"]:::proven
  n435["R406"]:::proven
  n436["R407"]:::proven
  n437["R408"]:::proven
  n438["R409"]:::proven
  n439["R410"]:::proven
  n440["R411"]:::proven
  n441["R412"]:::proven
  n442["R413"]:::proven
  n443["R414"]:::proven
  n444["R415"]:::proven
  n445["R416"]:::proven
  n446["R417"]:::proven
  n447["R418"]:::proven
  n448["R419"]:::proven
  n449["R420"]:::proven
  n450["R421"]:::proven
  n451["R422"]:::proven
  n452["R423"]:::proven
  n453["R424"]:::proven
  n454["R425"]:::proven
  n455["R426"]:::proven
  n456["R427"]:::proven
  n457["R428"]:::proven
  n458["R429"]:::proven
  n459["R430"]:::proven
  n460["R431"]:::proven
  n461["R432"]:::proven
  n462["R433"]:::proven
  n463["R434"]:::proven
  n464["R435"]:::proven
  n465["R436"]:::proven
  n466["R437"]:::proven
  n467["R438"]:::proven
  n468["R70"]:::proven
  n469["R87"]:::proven
  n470["R94"]:::proven
  n471["R35"]:::proven
  n472["R48"]:::proven
  n473["R11"]:::proven
  n474["R2"]:::proven
  n475["N1"]:::notFormalized
  n476["N2"]:::notFormalized
  n477["N4"]:::notFormalized
  n10 --> n11
  n1 --> n11
  n9 -.-> n11
  n7 --> n12
  n11 --> n12
  n2 --> n12
  n6 --> n12
  n0 --> n12
  n3 --> n12
  n4 --> n12
  n5 --> n12
  n8 --> n12
  n1 -.-> n12
  n9 -.-> n12
  n10 -.-> n12
  n7 --> n13
  n2 --> n13
  n1 --> n13
  n6 --> n13
  n12 --> n13
  n11 --> n13
  n0 --> n13
  n3 --> n13
  n4 --> n13
  n5 --> n13
  n8 --> n13
  n7 --> n14
  n2 --> n14
  n6 --> n14
  n1 --> n14
  n0 --> n14
  n3 --> n14
  n4 --> n14
  n12 --> n14
  n5 --> n14
  n8 --> n14
  n11 --> n15
  n2 --> n15
  n12 --> n15
  n0 --> n15
  n12 --> n16
  n0 --> n16
  n12 --> n17
  n0 --> n17
  n3 -.-> n17
  n4 -.-> n17
  n5 -.-> n17
  n6 -.-> n17
  n7 -.-> n17
  n8 -.-> n17
  n7 --> n18
  n17 --> n18
  n6 --> n18
  n12 --> n18
  n3 --> n18
  n4 --> n18
  n5 --> n18
  n8 --> n18
  n7 --> n19
  n17 --> n19
  n3 --> n19
  n6 --> n19
  n12 --> n19
  n4 --> n19
  n5 --> n19
  n8 --> n19
  n12 --> n20
  n0 --> n20
  n11 --> n21
  n2 --> n21
  n1 --> n21
  n12 --> n21
  n0 --> n21
  n11 --> n22
  n2 --> n22
  n12 --> n22
  n0 --> n22
  n11 --> n23
  n2 --> n23
  n1 --> n23
  n12 --> n23
  n0 --> n23
  n12 --> n24
  n0 --> n24
  n11 --> n25
  n10 --> n25
  n11 --> n26
  n10 --> n26
  n11 --> n27
  n2 --> n27
  n1 --> n27
  n12 --> n27
  n0 --> n27
  n27 --> n28
  n1 --> n28
  n12 --> n28
  n29 --> n30
  n13 --> n30
  n0 --> n30
  n14 --> n31
  n30 --> n31
  n12 --> n31
  n0 --> n32
  n33 --> n34
  n0 --> n34
  n0 --> n35
  n32 --> n36
  n34 --> n36
  n13 --> n36
  n35 --> n36
  n0 --> n36
  n12 --> n36
  n30 --> n36
  n29 -.-> n36
  n1 --> n38
  n37 -.-> n38
  n38 -.-> n40
  n39 -.-> n40
  n38 --> n41
  n0 --> n41
  n39 --> n41
  n7 --> n41
  n6 --> n41
  n12 --> n41
  n3 --> n41
  n4 --> n41
  n5 --> n41
  n8 --> n41
  n7 --> n43
  n1 --> n43
  n6 --> n43
  n3 --> n43
  n4 --> n43
  n5 --> n43
  n0 --> n43
  n12 --> n43
  n8 --> n43
  n38 -.-> n43
  n36 --> n44
  n0 --> n44
  n43 --> n44
  n44 --> n45
  n39 -.-> n46
  n44 -.-> n46
  n46 --> n47
  n44 -.-> n48
  n3 -.-> n48
  n44 -.-> n49
  n47 -.-> n49
  n7 --> n50
  n6 --> n50
  n12 --> n50
  n0 --> n50
  n3 --> n50
  n4 --> n50
  n5 --> n50
  n8 --> n50
  n44 -.-> n50
  n44 -.-> n51
  n51 --> n52
  n44 -.-> n52
  n44 -.-> n53
  n39 -.-> n54
  n6 -.-> n54
  n49 --> n55
  n44 -.-> n58
  n57 --> n59
  n44 -.-> n59
  n56 -.-> n59
  n44 -.-> n60
  n44 -.-> n61
  n51 -.-> n61
  n44 -.-> n62
  n44 -.-> n63
  n39 -.-> n64
  n44 -.-> n65
  n44 -.-> n66
  n44 -.-> n67
  n51 -.-> n67
  n44 -.-> n68
  n51 -.-> n68
  n44 -.-> n69
  n7 --> n70
  n6 --> n70
  n12 --> n70
  n0 --> n70
  n3 --> n70
  n4 --> n70
  n5 --> n70
  n8 --> n70
  n44 -.-> n70
  n44 -.-> n71
  n56 --> n72
  n55 -.-> n72
  n56 --> n73
  n74 -.-> n75
  n74 -.-> n76
  n77 --> n78
  n77 --> n80
  n39 -.-> n104
  n74 --> n114
  n88 -.-> n114
  n115 --> n116
  n115 --> n117
  n44 -.-> n117
  n118 -.-> n119
  n44 -.-> n120
  n76 --> n121
  n56 --> n121
  n74 --> n121
  n88 -.-> n121
  n88 --> n128
  n88 --> n129
  n51 -.-> n131
  n57 -.-> n133
  n57 --> n134
  n130 -.-> n135
  n130 -.-> n136
  n51 --> n137
  n54 -.-> n138
  n102 -.-> n138
  n130 -.-> n139
  n66 --> n140
  n67 -.-> n140
  n60 --> n141
  n60 -.-> n142
  n60 --> n143
  n96 -.-> n143
  n52 -.-> n144
  n113 -.-> n144
  n81 -.-> n145
  n97 --> n146
  n91 -.-> n148
  n58 -.-> n149
  n58 -.-> n150
  n58 -.-> n151
  n62 -.-> n151
  n76 -.-> n152
  n76 -.-> n153
  n152 -.-> n153
  n76 -.-> n154
  n76 -.-> n155
  n152 -.-> n155
  n76 -.-> n156
  n76 -.-> n157
  n76 -.-> n158
  n82 -.-> n159
  n88 --> n160
  n82 -.-> n160
  n82 -.-> n162
  n166 -.-> n167
  n166 --> n168
  n166 --> n169
  n66 -.-> n170
  n165 -.-> n182
  n78 -.-> n184
  n185 -.-> n186
  n66 -.-> n187
  n80 -.-> n188
  n52 --> n193
  n44 -.-> n193
  n173 --> n194
  n77 --> n197
  n198 -.-> n199
  n79 -.-> n208
  n125 -.-> n209
  n195 -.-> n209
  n202 --> n210
  n206 --> n211
  n202 -.-> n212
  n198 -.-> n218
  n199 -.-> n218
  n66 -.-> n219
  n195 -.-> n221
  n203 -.-> n221
  n195 -.-> n222
  n12 -.-> n223
  n125 -.-> n225
  n103 -.-> n226
  n103 -.-> n227
  n209 -.-> n229
  n229 -.-> n230
  n229 -.-> n231
  n229 -.-> n232
  n229 -.-> n233
  n230 -.-> n233
  n231 -.-> n233
  n232 -.-> n233
  n195 -.-> n234
  n234 -.-> n235
  n198 -.-> n236
  n198 -.-> n237
  n125 -.-> n238
  n125 -.-> n239
  n125 -.-> n240
  n239 -.-> n240
  n165 -.-> n241
  n79 -.-> n242
  n202 -.-> n242
  n138 -.-> n244
  n165 -.-> n244
  n117 -.-> n245
  n207 -.-> n245
  n244 -.-> n245
  n125 -.-> n246
  n81 -.-> n247
  n125 -.-> n248
  n165 -.-> n249
  n202 -.-> n250
  n130 -.-> n253
  n198 -.-> n253
  n202 -.-> n255
  n212 -.-> n255
  n242 -.-> n257
  n254 -.-> n257
  n202 -.-> n259
  n250 -.-> n261
  n195 -.-> n262
  n256 -.-> n263
  n165 -.-> n264
  n125 -.-> n265
  n195 -.-> n266
  n262 -.-> n266
  n202 -.-> n267
  n254 -.-> n267
  n262 -.-> n269
  n270 -.-> n271
  n195 --> n274
  n249 -.-> n275
  n245 -.-> n277
  n270 -.-> n279
  n272 -.-> n279
  n113 --> n280
  n278 -.-> n281
  n207 -.-> n282
  n281 -.-> n282
  n78 -.-> n283
  n282 -.-> n283
  n78 -.-> n284
  n113 -.-> n284
  n283 -.-> n284
  n102 -.-> n285
  n138 -.-> n285
  n219 -.-> n285
  n284 -.-> n285
  n81 -.-> n286
  n177 -.-> n286
  n285 -.-> n286
  n81 -.-> n287
  n125 -.-> n287
  n258 -.-> n287
  n286 -.-> n287
  n287 -.-> n288
  n288 -.-> n289
  n166 --> n290
  n289 -.-> n290
  n209 -.-> n291
  n228 -.-> n291
  n290 -.-> n291
  n283 -.-> n292
  n291 -.-> n292
  n165 -.-> n293
  n197 -.-> n293
  n292 -.-> n293
  n293 -.-> n294
  n110 -.-> n295
  n196 -.-> n295
  n294 -.-> n295
  n209 -.-> n296
  n291 -.-> n296
  n295 -.-> n296
  n296 --> n297
  n296 --> n298
  n297 -.-> n298
  n121 -.-> n299
  n192 -.-> n299
  n298 -.-> n299
  n81 -.-> n300
  n254 -.-> n300
  n299 -.-> n300
  n273 -.-> n301
  n300 -.-> n301
  n202 -.-> n302
  n294 -.-> n302
  n301 -.-> n302
  n55 -.-> n303
  n205 -.-> n303
  n302 -.-> n303
  n296 -.-> n304
  n303 -.-> n304
  n278 -.-> n305
  n282 -.-> n305
  n304 -.-> n305
  n138 -.-> n306
  n305 -.-> n306
  n77 -.-> n307
  n306 -.-> n307
  n307 --> n308
  n74 -.-> n308
  n54 -.-> n309
  n138 -.-> n309
  n308 -.-> n309
  n113 -.-> n310
  n309 -.-> n310
  n185 -.-> n311
  n310 -.-> n311
  n48 -.-> n312
  n53 -.-> n312
  n311 -.-> n312
  n113 -.-> n313
  n310 -.-> n313
  n312 -.-> n313
  n299 -.-> n314
  n313 -.-> n314
  n229 -.-> n315
  n314 -.-> n315
  n231 --> n316
  n315 -.-> n316
  n112 -.-> n317
  n313 -.-> n317
  n316 -.-> n317
  n189 -.-> n318
  n317 -.-> n318
  n237 -.-> n319
  n318 -.-> n319
  n210 -.-> n320
  n319 -.-> n320
  n202 -.-> n321
  n259 -.-> n321
  n320 -.-> n321
  n212 -.-> n322
  n255 -.-> n322
  n321 -.-> n322
  n138 -.-> n323
  n151 -.-> n323
  n225 -.-> n323
  n322 -.-> n323
  n130 -.-> n324
  n234 -.-> n324
  n266 -.-> n324
  n315 -.-> n324
  n323 -.-> n324
  n195 -.-> n325
  n269 -.-> n325
  n274 -.-> n325
  n324 -.-> n325
  n215 -.-> n326
  n250 -.-> n326
  n320 -.-> n326
  n325 -.-> n326
  n173 -.-> n327
  n194 -.-> n327
  n321 -.-> n327
  n326 -.-> n327
  n130 -.-> n328
  n327 -.-> n328
  n195 -.-> n329
  n262 -.-> n329
  n325 -.-> n329
  n78 -.-> n330
  n80 -.-> n330
  n184 -.-> n330
  n329 -.-> n330
  n60 -.-> n331
  n80 -.-> n331
  n188 -.-> n331
  n330 -.-> n331
  n130 -.-> n332
  n200 -.-> n332
  n204 -.-> n332
  n331 -.-> n332
  n61 -.-> n333
  n97 -.-> n333
  n332 -.-> n333
  n81 -.-> n334
  n180 -.-> n334
  n333 -.-> n334
  n108 -.-> n335
  n270 -.-> n335
  n334 -.-> n335
  n58 -.-> n336
  n180 -.-> n336
  n203 -.-> n336
  n335 -.-> n336
  n198 -.-> n337
  n199 -.-> n337
  n226 -.-> n337
  n336 -.-> n337
  n198 -.-> n338
  n199 -.-> n338
  n337 -.-> n338
  n198 -.-> n339
  n199 -.-> n339
  n338 -.-> n339
  n195 -.-> n340
  n235 -.-> n340
  n339 -.-> n340
  n166 -.-> n341
  n340 -.-> n341
  n81 -.-> n342
  n113 -.-> n342
  n341 -.-> n342
  n200 -.-> n343
  n201 -.-> n343
  n321 -.-> n343
  n342 -.-> n343
  n223 -.-> n344
  n279 -.-> n344
  n343 -.-> n344
  n81 -.-> n345
  n166 -.-> n345
  n344 -.-> n345
  n213 -.-> n346
  n345 -.-> n346
  n117 -.-> n347
  n245 -.-> n347
  n346 -.-> n347
  n317 -.-> n348
  n347 -.-> n348
  n102 -.-> n349
  n138 -.-> n349
  n173 -.-> n349
  n348 -.-> n349
  n292 -.-> n350
  n299 -.-> n350
  n349 -.-> n350
  n77 -.-> n351
  n260 -.-> n351
  n350 -.-> n351
  n230 --> n352
  n351 -.-> n352
  n232 --> n353
  n352 -.-> n353
  n229 -.-> n354
  n353 -.-> n354
  n231 --> n355
  n354 -.-> n355
  n233 -.-> n356
  n355 -.-> n356
  n202 -.-> n357
  n356 -.-> n357
  n202 -.-> n358
  n242 -.-> n358
  n357 -.-> n358
  n203 -.-> n359
  n358 -.-> n359
  n177 -.-> n360
  n270 -.-> n360
  n359 -.-> n360
  n113 -.-> n361
  n360 -.-> n361
  n256 -.-> n362
  n361 -.-> n362
  n283 -.-> n363
  n362 -.-> n363
  n198 -.-> n364
  n319 -.-> n364
  n363 -.-> n364
  n51 --> n365
  n138 --> n365
  n207 -.-> n365
  n364 -.-> n365
  n77 -.-> n366
  n365 -.-> n366
  n138 -.-> n367
  n366 -.-> n367
  n51 --> n368
  n281 -.-> n368
  n282 -.-> n368
  n367 -.-> n368
  n281 -.-> n369
  n368 -.-> n369
  n278 --> n370
  n368 -.-> n370
  n369 -.-> n370
  n283 -.-> n371
  n370 -.-> n371
  n202 -.-> n372
  n371 -.-> n372
  n202 -.-> n373
  n372 -.-> n373
  n198 -.-> n374
  n373 -.-> n374
  n244 -.-> n375
  n374 -.-> n375
  n216 -.-> n376
  n375 -.-> n376
  n198 -.-> n377
  n376 -.-> n377
  n377 -.-> n378
  n202 -.-> n379
  n250 -.-> n379
  n378 -.-> n379
  n196 -.-> n380
  n254 -.-> n380
  n379 -.-> n380
  n239 -.-> n381
  n380 -.-> n381
  n125 -.-> n382
  n172 -.-> n382
  n381 -.-> n382
  n206 -.-> n383
  n211 -.-> n383
  n382 -.-> n383
  n289 -.-> n384
  n383 -.-> n384
  n131 -.-> n385
  n132 -.-> n385
  n384 -.-> n385
  n116 -.-> n386
  n385 -.-> n386
  n114 -.-> n387
  n386 -.-> n387
  n283 -.-> n388
  n371 -.-> n388
  n387 -.-> n388
  n283 -.-> n389
  n388 -.-> n389
  n165 -.-> n390
  n264 -.-> n390
  n389 -.-> n390
  n121 -.-> n391
  n390 -.-> n391
  n251 -.-> n392
  n387 -.-> n392
  n391 -.-> n392
  n251 -.-> n393
  n392 -.-> n393
  n249 -.-> n394
  n393 -.-> n394
  n275 -.-> n395
  n394 -.-> n395
  n275 -.-> n396
  n276 -.-> n396
  n395 -.-> n396
  n44 -.-> n397
  n341 -.-> n397
  n396 -.-> n397
  n276 -.-> n398
  n397 -.-> n398
  n121 -.-> n399
  n301 -.-> n399
  n398 -.-> n399
  n276 -.-> n400
  n399 -.-> n400
  n382 -.-> n401
  n400 -.-> n401
  n278 -.-> n402
  n401 -.-> n402
  n342 -.-> n403
  n402 -.-> n403
  n226 -.-> n404
  n402 -.-> n404
  n403 -.-> n404
  n121 -.-> n405
  n401 -.-> n405
  n404 -.-> n405
  n252 --> n406
  n405 -.-> n406
  n383 -.-> n407
  n406 -.-> n407
  n407 --> n408
  n226 -.-> n408
  n334 -.-> n409
  n408 -.-> n409
  n236 -.-> n410
  n198 -.-> n410
  n409 -.-> n410
  n283 -.-> n411
  n121 -.-> n411
  n410 -.-> n411
  n408 --> n412
  n411 -.-> n412
  n402 -.-> n413
  n412 -.-> n413
  n407 --> n414
  n413 -.-> n414
  n407 --> n415
  n408 -.-> n415
  n412 -.-> n415
  n414 -.-> n415
  n407 --> n416
  n415 -.-> n416
  n407 --> n417
  n408 -.-> n417
  n415 -.-> n417
  n395 --> n418
  n417 -.-> n418
  n407 --> n419
  n418 -.-> n419
  n407 --> n420
  n100 -.-> n420
  n398 -.-> n420
  n419 -.-> n420
  n277 -.-> n421
  n420 -.-> n421
  n394 -.-> n422
  n421 -.-> n422
  n228 --> n423
  n422 -.-> n423
  n408 -.-> n424
  n417 -.-> n424
  n423 -.-> n424
  n407 --> n425
  n402 -.-> n425
  n424 -.-> n425
  n245 --> n426
  n425 -.-> n426
  n53 -.-> n427
  n426 -.-> n427
  n407 -.-> n428
  n427 -.-> n428
  n224 -.-> n429
  n428 -.-> n429
  n57 -.-> n430
  n118 -.-> n430
  n206 -.-> n430
  n429 -.-> n430
  n395 -.-> n431
  n396 -.-> n431
  n430 -.-> n431
  n407 --> n432
  n419 -.-> n432
  n431 -.-> n432
  n174 -.-> n433
  n268 -.-> n433
  n432 -.-> n433
  n165 -.-> n434
  n433 -.-> n434
  n141 -.-> n435
  n80 -.-> n435
  n185 -.-> n435
  n186 -.-> n435
  n434 -.-> n435
  n39 -.-> n436
  n262 -.-> n436
  n435 -.-> n436
  n407 --> n437
  n436 -.-> n437
  n407 --> n438
  n408 -.-> n438
  n432 -.-> n438
  n437 -.-> n438
  n407 --> n439
  n116 -.-> n439
  n438 -.-> n439
  n167 -.-> n440
  n268 -.-> n440
  n439 -.-> n440
  n396 -.-> n441
  n439 -.-> n441
  n440 -.-> n441
  n430 -.-> n442
  n441 -.-> n442
  n38 -.-> n443
  n54 -.-> n443
  n442 -.-> n443
  n104 -.-> n444
  n54 -.-> n444
  n443 -.-> n444
  n66 -.-> n445
  n201 -.-> n445
  n212 -.-> n445
  n444 -.-> n445
  n407 --> n446
  n66 -.-> n446
  n285 -.-> n446
  n445 -.-> n446
  n220 -.-> n447
  n346 -.-> n447
  n446 -.-> n447
  n95 -.-> n448
  n171 -.-> n448
  n270 -.-> n448
  n447 -.-> n448
  n52 -.-> n449
  n53 -.-> n449
  n65 -.-> n449
  n86 -.-> n449
  n171 -.-> n449
  n448 -.-> n449
  n64 -.-> n450
  n186 -.-> n450
  n449 -.-> n450
  n138 -.-> n451
  n254 -.-> n451
  n450 -.-> n451
  n103 -.-> n452
  n165 -.-> n452
  n227 -.-> n452
  n444 -.-> n452
  n451 -.-> n452
  n79 -.-> n453
  n127 -.-> n453
  n200 -.-> n453
  n208 -.-> n453
  n452 -.-> n453
  n44 -.-> n454
  n53 -.-> n454
  n69 -.-> n454
  n70 -.-> n454
  n453 -.-> n454
  n44 -.-> n455
  n130 -.-> n455
  n328 -.-> n455
  n454 -.-> n455
  n117 -.-> n456
  n183 -.-> n456
  n207 -.-> n456
  n455 -.-> n456
  n203 -.-> n457
  n234 -.-> n457
  n256 -.-> n457
  n274 -.-> n457
  n456 -.-> n457
  n171 -.-> n458
  n203 -.-> n458
  n448 -.-> n458
  n457 -.-> n458
  n62 -.-> n459
  n70 -.-> n459
  n109 -.-> n459
  n286 -.-> n459
  n336 -.-> n459
  n458 -.-> n459
  n66 -.-> n460
  n173 -.-> n460
  n219 -.-> n460
  n349 -.-> n460
  n459 -.-> n460
  n125 -.-> n461
  n151 -.-> n461
  n459 -.-> n461
  n460 -.-> n461
  n51 -.-> n462
  n132 -.-> n462
  n461 -.-> n462
  n312 -.-> n463
  n462 -.-> n463
  n95 -.-> n464
  n119 -.-> n464
  n121 -.-> n464
  n463 -.-> n464
  n119 -.-> n465
  n464 -.-> n465
  n66 -.-> n466
  n119 -.-> n466
  n465 -.-> n466
  n117 -.-> n467
  n400 -.-> n467
  n465 -.-> n467
  n44 --> n468
  n57 --> n468
  n45 --> n468
  n101 --> n468
  n102 --> n468
  n103 --> n468
  n78 --> n468
  n77 --> n468
  n80 --> n468
  n60 -.-> n468
  n93 --> n471
  n55 --> n471
  n94 --> n471
  n81 --> n471
  n91 --> n471
  n84 --> n471
  n58 --> n471
  n87 --> n471
  n97 --> n471
  n470 --> n471
  n44 --> n471
  n73 --> n471
  n56 --> n471
  n100 --> n471
  n92 --> n471
  n85 --> n471
  n53 --> n471
  n45 --> n471
  n89 --> n471
  n90 --> n471
  n469 --> n471
  n82 --> n471
  n74 --> n471
  n83 --> n471
  n76 --> n471
  n75 --> n471
  n88 -.-> n471
  n55 --> n472
  n471 --> n472
  n81 --> n472
  n91 --> n472
  n84 --> n472
  n58 --> n472
  n87 --> n472
  n73 --> n472
  n45 --> n472
  n100 --> n472
  n44 -.-> n473
  n50 -.-> n473
  n11 -.-> n474
  n1 -.-> n475
  n5 -.-> n475
  n6 -.-> n475
  n8 -.-> n475
  n37 -.-> n475
  n474 -.-> n475
  n38 -.-> n475
  n30 -.-> n476
  n32 -.-> n477
  n34 -.-> n477
  n39 -.-> n477
  n42 -.-> n477
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

## The definition, paragraph by paragraph

### P0. Opening words: a loss

**Status:** encoded · **Citation:** ITA 54 "superficial loss"; 40(1)(b)

“superficial loss of a taxpayer means the taxpayer’s loss from the disposition of a particular property where”. The loss is the amount by which the adjusted cost base plus outlays and expenses exceeds the proceeds (paragraph 40(1)(b)).

**Lean:** [`Canteen.ITA.SuperficialLoss.isLoss`](../../Canteen/ITA/S54/SuperficialLoss.lean#L167), [`Canteen.ITA.SuperficialLoss.lossAmount`](../../Canteen/ITA/S54/SuperficialLoss.lean#L172)

### Pa. (a) acquisition in the 61-day period

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (a)

“(a) during the period that begins 30 days before and ends 30 days after the disposition, the taxpayer or a person affiliated with the taxpayer acquires a property (in this definition referred to as the “substituted property”) that is, or is identical to, the particular property, and”

**Lean:** [`Canteen.ITA.SuperficialLoss.inPeriod`](../../Canteen/ITA/S54/SuperficialLoss.lean#L176), [`Canteen.ITA.SuperficialLoss.Acquirer.isTaxpayerOrAffiliated`](../../Canteen/ITA/S54/SuperficialLoss.lean#L181), [`Canteen.ITA.SuperficialLoss.Acquirer`](../../Canteen/ITA/S54/SuperficialLoss.lean#L116)

### Pb. (b) held at the end of the period

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (b)

“(b) at the end of that period, the taxpayer or a person affiliated with the taxpayer owns or had a right to acquire the substituted property,”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraB`](../../Canteen/ITA/S54/SuperficialLoss.lean#L211)

### Pc. (c) listed deemed dispositions

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (c)

“except where the disposition was (c) a disposition deemed to have been made by subsection 45(1), section 48 as it read in its application before 1993, section 50 or 70, subsection 104(4), section 128.1, paragraph 132.2(3)(a) or (c), subsection 138(11.3) or 138.2(4) or 142.5(2), section 142.6 or any of subsections 144(4.1) and (4.2) and 149(10),”

**Lean:** [`Canteen.ITA.SuperficialLoss.DeemingProvision`](../../Canteen/ITA/S54/SuperficialLoss.lean#L40), [`Canteen.ITA.SuperficialLoss.DeemingProvision.listedInC`](../../Canteen/ITA/S54/SuperficialLoss.lean#L83), [`Canteen.ITA.SuperficialLoss.paraC`](../../Canteen/ITA/S54/SuperficialLoss.lean#L219)

### Pd. (d) expiry of an option

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (d)

“(d) the expiry of an option,”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraD`](../../Canteen/ITA/S54/SuperficialLoss.lean#L225)

### Pe. (e) paragraph 40(2)(e.1) applies

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (e)

“(e) a disposition to which paragraph 40(2)(e.1) applies,”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraE`](../../Canteen/ITA/S54/SuperficialLoss.lean#L229)

### Pf. (f) loss restriction event

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (f)

“(f) a disposition by a taxpayer that was subject to a loss restriction event within 30 days after the disposition,”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraF`](../../Canteen/ITA/S54/SuperficialLoss.lean#L233)

### Pg. (g) change in exempt status

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (g)

“(g) a disposition by a person that, within 30 days after the disposition, became or ceased to be exempt from tax under this Part on its taxable income, or”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraG`](../../Canteen/ITA/S54/SuperficialLoss.lean#L240)

### Ph. (h) 40(3.4) or 69(5) applies

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (h)

“(h) a disposition to which subsection 40(3.4) or 69(5) applies,”

**Lean:** [`Canteen.ITA.SuperficialLoss.paraH`](../../Canteen/ITA/S54/SuperficialLoss.lean#L247)

### Pi. (i) rights to acquire are identical

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (i)

“and, for the purpose of this definition, (i) a right to acquire a property (other than a right, as security only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property that is identical to the property, and”

**Lean:** [`Canteen.ITA.SuperficialLoss.Identity`](../../Canteen/ITA/S54/SuperficialLoss.lean#L129)

### Pj. (j) SIFT wind-up shares before 2013

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (j)

“(j) a share of the capital stock of a SIFT wind-up corporation in respect of a SIFT wind-up entity is, if the share was acquired before 2013, deemed to be a property that is identical to equity in the SIFT wind-up entity.”

**Lean:** [`Canteen.ITA.SuperficialLoss.acquiredBefore2013`](../../Canteen/ITA/S54/SuperficialLoss.lean#L193)

### Pa+. (a) with the deeming rules

**Status:** encoded · **Citation:** ITA 54 "superficial loss" (a), (i), (j) · **Uses:** Pa, Pi, Pj

Whether an acquired property “is, or is identical to, the particular property”, with paragraphs (i) and (j) applied, and paragraph (a) as a whole.

**Lean:** [`Canteen.ITA.SuperficialLoss.isOrIsIdentical`](../../Canteen/ITA/S54/SuperficialLoss.lean#L197), [`Canteen.ITA.SuperficialLoss.paraA`](../../Canteen/ITA/S54/SuperficialLoss.lean#L207)

### D. The definition as a whole

**Status:** encoded · **Citation:** ITA 54 "superficial loss"  · **Uses:** P0, Pa, Pb, Pc, Pd, Pe, Pf, Pg, Ph, Pi, Pj, Pa+

A loss is a superficial loss if there is a loss, some acquired property meets both (a) and (b), and none of (c) to (h) applies.

**Lean:** [`Canteen.ITA.SuperficialLoss.superficialLoss`](../../Canteen/ITA/S54/SuperficialLoss.lean#L255), [`Canteen.ITA.SuperficialLoss.qualifies`](../../Canteen/ITA/S54/SuperficialLoss.lean#L215), [`Canteen.ITA.SuperficialLoss.excepted`](../../Canteen/ITA/S54/SuperficialLoss.lean#L251)

### E. The English explanation agrees

**Status:** proven · **Citation:** ITA 54 "superficial loss"  · **Uses:** D

For every set of facts, the English explanation reaches the same conclusion as the definition. It gives factual reasons before reasons that rest on a judgment call.

**Lean:** [`Canteen.ITA.SuperficialLoss.explain_sound`](../../Canteen/ITA/S54/SuperficialLoss.lean#L440), [`Canteen.ITA.SuperficialLoss.rule`](../../Canteen/ITA/S54/SuperficialLoss.lean#L475)

### S. The definition in statute form

**Status:** proven · **Citation:** ITA 54 "superficial loss"  · **Uses:** D

The definition written with the `statute` command, in the Act's own shape: a loss where (a) and (b), except where (c) to (h). Proven to be the same rule as the paragraph-by-paragraph encoding.

**Lean:** [`Canteen.ITA.SuperficialLoss.superficialLossStatute`](../../Canteen/ITA/S54/SuperficialLossStatute.lean#L22), [`Canteen.ITA.SuperficialLoss.superficialLossStatute_eq`](../../Canteen/ITA/S54/SuperficialLossStatute.lean#L52)

## Truths proven about the definition

Proven once, for every set of facts, and reusable in any transaction (Layer 2).

### L1. Restatement

**Status:** proven · **Uses:** D

A loss is superficial exactly when there is a loss, some acquisition meets (a) and (b), and the disposition is not excepted.

**Lean:** [`Canteen.ITA.SuperficialLoss.superficialLoss_iff`](../../Canteen/Lemmas/SuperficialLoss.lean#L11)

### L2. No loss, no superficial loss

**Status:** proven · **Uses:** P0, D

Without a loss there is never a superficial loss.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_no_loss`](../../Canteen/Lemmas/SuperficialLoss.lean#L21)

### L3. Exceptions always win

**Status:** proven · **Uses:** Pc, Pd, Pe, Pf, Pg, Ph, D

If any of (c) to (h) applies, the loss is not superficial, whatever was acquired and however the identity judgment calls are answered.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_excepted`](../../Canteen/Lemmas/SuperficialLoss.lean#L26)

### L4. Option expiry

**Status:** proven · **Uses:** L3

The expiry of an option never gives a superficial loss.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_option_expiry`](../../Canteen/Lemmas/SuperficialLoss.lean#L32)

### L5. Death

**Status:** proven · **Uses:** L3

A disposition deemed by section 70 never gives a superficial loss.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_death`](../../Canteen/Lemmas/SuperficialLoss.lean#L37)

### L6. Nothing acquired

**Status:** proven · **Uses:** D

If nothing was acquired, there is no superficial loss.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_no_acquisitions`](../../Canteen/Lemmas/SuperficialLoss.lean#L42)

### L7. Outside the period never matters

**Status:** proven · **Uses:** Pa+, D

An acquisition outside the 61-day period never affects the result.

**Lean:** [`Canteen.ITA.SuperficialLoss.outside_period_irrelevant`](../../Canteen/Lemmas/SuperficialLoss.lean#L47)

### L8. Not held at the end never matters

**Status:** proven · **Uses:** Pb, D

An acquisition not held at the end of the period never affects the result, so its identity judgment call makes no difference.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_held_irrelevant`](../../Canteen/Lemmas/SuperficialLoss.lean#L54)

### L9. Unaffiliated buyers never matter

**Status:** proven · **Uses:** Pa+, D

An acquisition by a person not affiliated with the taxpayer never affects the result.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_affiliated_irrelevant`](../../Canteen/Lemmas/SuperficialLoss.lean#L61)

### L10. More acquisitions only add

**Status:** proven · **Uses:** D

Adding acquisitions can make a loss superficial, never the reverse.

**Lean:** [`Canteen.ITA.SuperficialLoss.mono_acquisitions`](../../Canteen/Lemmas/SuperficialLoss.lean#L67)

### L11. Rights to acquire

**Status:** proven · **Uses:** Pa+

A right to acquire the particular property, other than a security-only right, counts as identical to it.

**Lean:** [`Canteen.ITA.SuperficialLoss.right_to_acquire_identical`](../../Canteen/Lemmas/SuperficialLoss.lean#L74)

### L12. SIFT shares from 2013

**Status:** proven · **Uses:** Pa+

Paragraph (j) does not apply to a SIFT wind-up share acquired in 2013 or later.

**Lean:** [`Canteen.ITA.SuperficialLoss.sift_share_after_2012`](../../Canteen/Lemmas/SuperficialLoss.lean#L80)

### L13. When nothing qualifies

**Status:** proven · **Uses:** Pa+, Pb, D

If every acquisition is outside the period, by someone not affiliated with the taxpayer, or not held at the end of the period, the loss is not superficial, however any judgment calls are answered.

**Lean:** [`Canteen.ITA.SuperficialLoss.not_of_all_fail`](../../Canteen/Lemmas/SuperficialLoss.lean#L87)

### L14. The 31-day safe harbour

**Status:** proven · **Uses:** L13

If every acquisition, by anyone, is more than 30 days after the disposition, the loss is not superficial.

**Lean:** [`Canteen.ITA.SuperficialLoss.safe_harbour`](../../Canteen/Lemmas/SuperficialLoss.lean#L100)

## Subparagraph 40(2)(g)(i)

### G0. Opening words: the foreign affiliate carve-out

**Status:** encoded · **Citation:** ITA 40(2)(g)

Paragraph 40(2)(g) does not reach a property that, for the purposes of computing the exempt, hybrid or taxable surplus or deficit of the taxpayer in respect of another taxpayer of which it is a foreign affiliate, is excluded property (subsection 95(1)).

**Lean:** [`Canteen.ITA.LossDenial.notCarvedOut`](../../Canteen/ITA/S40/LossDenial.lean#L44), [`Canteen.ITA.LossDenial.openingWords`](../../Canteen/ITA/S40/LossDenial.lean#L56)

### G1. The loss is nil

**Status:** encoded · **Citation:** ITA 40(2)(g)(i) · **Uses:** G0, E

“a taxpayer’s loss, if any, from the disposition of a property …, to the extent that it is (i) a superficial loss, … is nil”. Built from the definition and the carve-out with `Rule.and`, so its explanation is sound by construction.

**Lean:** [`Canteen.ITA.LossDenial.rule`](../../Canteen/ITA/S40/LossDenial.lean#L78), [`Canteen.ITA.LossDenial.deniedLoss`](../../Canteen/ITA/S40/LossDenial.lean#L93)

### GS. 40(2)(g)(i) in statute form

**Status:** proven · **Citation:** ITA 40(2)(g)(i) · **Uses:** G1, S

Subparagraph 40(2)(g)(i) written with the `statute` command, with the statute-form definition as subparagraph (i) and the carve-out as the exception. Proven to be the same rule as `LossDenial.rule`.

**Lean:** [`Canteen.ITA.LossDenial.lossDenialStatute`](../../Canteen/ITA/S40/LossDenialStatute.lean#L16), [`Canteen.ITA.LossDenial.lossDenialStatute_eq`](../../Canteen/ITA/S40/LossDenialStatute.lean#L26)

## Subparagraphs 40(2)(g)(ii) to (iv), and the paragraph as a whole

### G2. (ii) losses on debts

**Status:** proven · **Citation:** ITA 40(2)(g)(ii) · **Uses:** P0

“a loss from the disposition of a debt or other right to receive an amount, unless the debt or right, as the case may be, was acquired by the taxpayer for the purpose of gaining or producing income from a business or property (other than exempt income) or as consideration for the disposition of capital property to a person with whom the taxpayer was dealing at arm’s length,”

**Lean:** [`Canteen.ITA.Paragraph40_2_g.debtLoss`](../../Canteen/ITA/S40/DebtLoss.lean#L24), [`Canteen.ITA.Paragraph40_2_g.debtLoss_holds`](../../Canteen/ITA/S40/DebtLoss.lean#L42)

### PUP. Personal-use and listed personal property

**Status:** encoded · **Citation:** ITA 54

Personal-use property includes (a) property used primarily for the personal use or enjoyment of the taxpayer or related individuals, (b) a debt owing in respect of the disposition of personal-use property, and (c) an option to acquire personal-use property. Listed personal property is personal-use property that is, or is a portion of or an interest in or right to, a work of art, jewellery, a rare folio, manuscript or book, a stamp, or a coin.

**Lean:** [`Canteen.ITA.Paragraph40_2_g.personalUseProperty`](../../Canteen/ITA/S40/PersonalUseLoss.lean#L22), [`Canteen.ITA.Paragraph40_2_g.isListed`](../../Canteen/ITA/S40/PersonalUseLoss.lean#L31)

### G3. (iii) losses on personal-use property

**Status:** proven · **Citation:** ITA 40(2)(g)(iii) · **Uses:** P0, PUP

“a loss from the disposition of any personal-use property of the taxpayer (other than listed personal property or a debt referred to in subsection 50(2)),”

**Lean:** [`Canteen.ITA.Paragraph40_2_g.personalUseLoss`](../../Canteen/ITA/S40/PersonalUseLoss.lean#L35), [`Canteen.ITA.Paragraph40_2_g.personalUseLoss_holds`](../../Canteen/ITA/S40/PersonalUseLoss.lean#L50)

### G4. (iv) transfers to registered plans

**Status:** proven · **Citation:** ITA 40(2)(g)(iv) · **Uses:** P0

A loss from the disposition of property to (A) a trust governed by a DPSP, EPSP, FHSA, RDSP, RRIF or TFSA under which the taxpayer is, or immediately after becomes, a beneficiary, or (B) a trust governed by an RRSP under which the taxpayer or the taxpayer's spouse or common-law partner is, or within 60 days after the end of the year becomes, an annuitant.

**Lean:** [`Canteen.ITA.Paragraph40_2_g.planTransferLoss`](../../Canteen/ITA/S40/PlanTransferLoss.lean#L45), [`Canteen.ITA.Paragraph40_2_g.planTransferA`](../../Canteen/ITA/S40/PlanTransferLoss.lean#L25), [`Canteen.ITA.Paragraph40_2_g.planTransferB`](../../Canteen/ITA/S40/PlanTransferLoss.lean#L35), [`Canteen.ITA.Paragraph40_2_g.planTransferLoss_holds`](../../Canteen/ITA/S40/PlanTransferLoss.lean#L53)

### G5. Paragraph 40(2)(g) as a whole

**Status:** proven · **Citation:** ITA 40(2)(g) · **Uses:** G0, G1, E, G2, G3, G4

The loss is nil if it is within any of subparagraphs (i) to (iv), unless the carve-out in the opening words applies. Proven to deny exactly what subparagraph (i) denies when (ii) to (iv) don't apply.

**Lean:** [`Canteen.ITA.Paragraph40_2_g.paragraph`](../../Canteen/ITA/S40/Paragraph40_2_g.lean#L32), [`Canteen.ITA.Paragraph40_2_g.paragraph_holds`](../../Canteen/ITA/S40/Paragraph40_2_g.lean#L45), [`Canteen.ITA.Paragraph40_2_g.paragraph_eq_lossDenial`](../../Canteen/ITA/S40/Paragraph40_2_g.lean#L52), [`Canteen.ITA.Paragraph40_2_g.paragraph_of_lossDenial`](../../Canteen/ITA/S40/Paragraph40_2_g.lean#L60), [`Canteen.ITA.Paragraph40_2_g.deniedLoss`](../../Canteen/ITA/S40/Paragraph40_2_g.lean#L41)

## Related provisions

### R1. Spouses are affiliated

**Status:** proven · **Citation:** ITA 251.1(1)(a)

“an individual and a spouse or common-law partner of the individual” are affiliated persons. Used to decide who is "a person affiliated with the taxpayer" in paragraphs (a) and (b).

**Lean:** [`Canteen.ITA.Affiliation.paragraphA`](../../Canteen/ITA/S251_1/Affiliation.lean#L33), [`Canteen.ITA.Affiliation.affiliated`](../../Canteen/ITA/S251_1/Affiliation.lean#L50), [`Canteen.ITA.Affiliation.spouses_affiliated`](../../Canteen/ITA/S251_1/Affiliation.lean#L58)

### R3. Affiliated persons, paragraphs (a) to (h)

**Status:** proven · **Citation:** ITA 251.1(1)–(4) · **Uses:** R1, Pa

Corporations and their controllers (b), two corporations (c), a corporation and a partnership (d), a partnership and a majority-interest partner (e), two partnerships (f), a person and a trust (g), and two trusts (h), with the definitions in 251.1(3), the rules in 251.1(4), and "majority-interest partner" in 248(1). Computed for a whole world of persons as the smallest relation closed under the paragraphs; reflexive and symmetric (proven).

**Lean:** [`Canteen.ITA.AffiliatedPersons.rule`](../../Canteen/ITA/S251_1/AffiliatedPersons.lean#L606), [`Canteen.ITA.AffiliatedPersons.affiliated_self`](../../Canteen/ITA/S251_1/AffiliatedPersons.lean#L616), [`Canteen.ITA.AffiliatedPersons.affiliated_symm`](../../Canteen/ITA/S251_1/AffiliatedPersons.lean#L620), [`Canteen.ITA.AffiliatedPersons.acquirer_isTaxpayerOrAffiliated`](../../Canteen/ITA/S251_1/AffiliatedPersons.lean#L641)

### R4. Related persons and arm's length

**Status:** proven · **Citation:** ITA 251(1)–(6)

Related persons (251(2), (3), with 251(6) for blood relationship, marriage, common-law partnership and adoption) are deemed not to deal at arm's length (251(1)(a)); otherwise it is a question of fact (c). Used for the arm's length exception in subparagraph 40(2)(g)(ii), and 251(6) also decides who is connected for 251.1(4)(d)(iv).

**Lean:** [`Canteen.ITA.RelatedPersons.rule`](../../Canteen/ITA/S251/RelatedPersons.lean#L205), [`Canteen.ITA.RelatedPersons.armsLengthRule`](../../Canteen/ITA/S251/RelatedPersons.lean#L252), [`Canteen.ITA.RelatedPersons.armsLengthAnswer`](../../Canteen/ITA/S251/RelatedPersons.lean#L265), [`Canteen.ITA.RelatedPersons.not_armsLength_of_related`](../../Canteen/ITA/S251/RelatedPersons.lean#L260), [`Canteen.ITA.RelatedPersons.related_symm`](../../Canteen/ITA/S251/RelatedPersons.lean#L213)

### R7. Amalgamations

**Status:** proven · **Citation:** ITA 251.1(2), 251(3.1), (3.2) · **Uses:** R3, R4

The new corporation and a predecessor are deemed affiliated (251.1(2)) or related (251(3.1)) if they would have been, had the new corporation existed immediately before with the shareholders it had immediately after; and related if the predecessors were each related to each other, otherwise than because of a 251(5)(b) right (251(3.2)). The counterfactual is a hypothetical world given to the affiliation and related-persons rules.

**Lean:** [`Canteen.ITA.Amalgamation.hypothetical`](../../Canteen/ITA/S251/Amalgamation.lean#L54), [`Canteen.ITA.Amalgamation.affiliatedRule`](../../Canteen/ITA/S251/Amalgamation.lean#L102), [`Canteen.ITA.Amalgamation.relatedRule`](../../Canteen/ITA/S251/Amalgamation.lean#L158), [`Canteen.ITA.Amalgamation.related_of_predecessorsRelated`](../../Canteen/ITA/S251/Amalgamation.lean#L173)

### R10. Shares to an affiliated corporation; debts within a related group

**Status:** proven · **Citation:** ITA 40(3.6), (2)(e.1); 53(1)(f.1), (f.2) · **Uses:** Pe, D, R3, R4

A loss on a share disposed of to the issuing corporation, affiliated immediately after, is nil and spread over the taxpayer's remaining shares of it (40(3.6), 53(1)(f.2)). A loss on an obligation disposed of within a group of three related persons is nil (40(2)(e.1)), and paragraph (e) of the superficial loss definition then excludes it.

**Lean:** [`Canteen.ITA.ShareToAffiliate.rule`](../../Canteen/ITA/S40/ShareToAffiliate.lean#L85), [`Canteen.ITA.ShareToAffiliate.addition_le_loss`](../../Canteen/ITA/S40/ShareToAffiliate.lean#L107), [`Canteen.ITA.ShareToAffiliate.not_of_not_affiliated`](../../Canteen/ITA/S40/ShareToAffiliate.lean#L122), [`Canteen.ITA.RelatedDebt.applies`](../../Canteen/ITA/S40/RelatedDebt.lean#L52), [`Canteen.ITA.RelatedDebt.denied`](../../Canteen/ITA/S40/RelatedDebt.lean#L64), [`Canteen.ITA.RelatedDebt.not_superficial`](../../Canteen/ITA/S40/RelatedDebt.lean#L76), [`Canteen.ITA.RelatedDebt.not_of_unrelated_transferee`](../../Canteen/ITA/S40/RelatedDebt.lean#L81)

### R5. A personal-use debt that goes bad

**Status:** proven · **Citation:** ITA 50(2)

A debt that is personal-use property, owing by an arm's length person and established to be bad, is deemed disposed of for its cost less the gain on the sale that gave rise to it; so the loss never exceeds that gain. Subparagraph 40(2)(g)(iii) excludes such a debt.

**Lean:** [`Canteen.ITA.BadDebtPersonalUse.rule`](../../Canteen/ITA/S50/BadDebtPersonalUse.lean#L45), [`Canteen.ITA.BadDebtPersonalUse.deemedProceeds`](../../Canteen/ITA/S50/BadDebtPersonalUse.lean#L58), [`Canteen.ITA.BadDebtPersonalUse.loss_eq_min`](../../Canteen/ITA/S50/BadDebtPersonalUse.lean#L67), [`Canteen.ITA.BadDebtPersonalUse.loss_le_gain`](../../Canteen/ITA/S50/BadDebtPersonalUse.lean#L75)

### R6. Suspended losses of corporations, trusts and partnerships

**Status:** proven · **Citation:** ITA 40(3.3)–(3.5) · **Uses:** Pc, Pd, Pe, Pf, Pg, Ph, D, R3

The counterpart of the superficial loss rule for corporations, trusts and partnerships: the loss is nil but suspended until the first of the times in 40(3.4)(b). Paragraph (h) of the superficial loss definition defers to it, and it uses that definition's period and exceptions (c) to (g). After a merger, an 88(1) winding-up or a redemption, 40(3.5)(c) and (d) deem the share still owned while the new owner is affiliated.

**Lean:** [`Canteen.ITA.SuspendedLoss.applies`](../../Canteen/ITA/S40/SuspendedLoss.lean#L151), [`Canteen.ITA.SuspendedLoss.rule`](../../Canteen/ITA/S40/SuspendedLoss.lean#L231), [`Canteen.ITA.SuspendedLoss.releaseDate`](../../Canteen/ITA/S40/SuspendedLoss.lean#L194), [`Canteen.ITA.SuspendedLoss.deemed_owner_no_release`](../../Canteen/ITA/S40/SuspendedLoss.lean#L290), [`Canteen.ITA.SuspendedLoss.not_superficial_of_applies`](../../Canteen/ITA/S40/SuspendedLoss.lean#L304), [`Canteen.ITA.SuspendedLoss.not_individual`](../../Canteen/ITA/S40/SuspendedLoss.lean#L241), [`Canteen.ITA.SuspendedLoss.not_of_excepted`](../../Canteen/ITA/S40/SuspendedLoss.lean#L246), [`Canteen.ITA.SuspendedLoss.not_of_all_fail`](../../Canteen/Lemmas/SuspendedLoss.lean#L11), [`Canteen.ITA.SuspendedLoss.safe_harbour`](../../Canteen/Lemmas/SuspendedLoss.lean#L23)

### R8. The tax result: capital gains and income

**Status:** proven · **Citation:** ITA 3, 38–41 · **Uses:** G5, R6

A loss made nil by 40(2)(g) or 40(3.4) is no capital loss (39(1)(b)), so no allowable capital loss (38(b)) reduces the year's taxable capital gains in 3(b). Capital losses reduce only capital gains; an allowable business investment loss reduces any income (3(d)). Amounts are exact, in half-cents.

**Lean:** [`Canteen.ITA.CapitalGains.ofParagraph40_2_g`](../../Canteen/ITA/S38/CapitalGains.lean#L215), [`Canteen.ITA.CapitalGains.ofSuspendedLoss`](../../Canteen/ITA/S38/CapitalGains.lean#L221), [`Canteen.ITA.CapitalGains.capitalLoss_of_lossNil`](../../Canteen/ITA/S38/CapitalGains.lean#L245), [`Canteen.ITA.Income.income`](../../Canteen/ITA/S3/Income.lean#L52), [`Canteen.ITA.Income.capital_losses_only_offset_gains`](../../Canteen/ITA/S3/Income.lean#L105), [`Canteen.ITA.Income.abil_reduces_income`](../../Canteen/ITA/S3/Income.lean#L114)

### R9. Net capital losses and taxable income

**Status:** proven · **Citation:** ITA 111(8), (1)(b), (1.1); 2(2) · **Uses:** R8

Allowable capital losses that 3(b) cannot use are a net capital loss (111(8)), deductible against taxable capital gains of preceding years and the three following years (111(1)(b)), adjusted for the loss year's inclusion rate (111(1.1)(a)); an individual may also deduct up to $2,000 of pre-1986 losses claimed beyond that against other income (111(1.1)(b)). A loss denied as superficial never becomes one.

**Lean:** [`Canteen.ITA.NetCapitalLoss.netCapitalLoss`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L48), [`Canteen.ITA.NetCapitalLoss.deduction`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L71), [`Canteen.ITA.NetCapitalLoss.taxableIncome`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L107), [`Canteen.ITA.NetCapitalLoss.deduction_le_para3b`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L131), [`Canteen.ITA.NetCapitalLoss.not_allowed_far_future`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L169), [`Canteen.ITA.NetCapitalLoss.required`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L76), [`Canteen.ITA.NetCapitalLoss.claimed`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L83), [`Canteen.ITA.NetCapitalLoss.pre1986`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L86), [`Canteen.ITA.NetCapitalLoss.total`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L90), [`Canteen.ITA.NetCapitalLoss.pre1986_le`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L138), [`Canteen.ITA.NetCapitalLoss.pre1986_le_balance`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L142), [`Canteen.ITA.NetCapitalLoss.total_not_individual`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L146), [`Canteen.ITA.NetCapitalLoss.total_le`](../../Canteen/ITA/S111/NetCapitalLoss.lean#L150)

### R12. Transfers not at arm's length, and gifts

**Status:** proven · **Citation:** ITA 69(1) · **Uses:** R4, R8

A sale below fair market value to a person not at arm's length, a gift, or a transfer to a trust without a change in beneficial ownership is at fair market value for the seller (b); an overpayment to such a person, or a gift received, is at fair market value for the buyer (a), (c). Proven: an undervalue sale is taxed twice.

**Lean:** [`Canteen.ITA.NonArmsLength.sellerAtFairMarketValue`](../../Canteen/ITA/S69/NonArmsLength.lean#L46), [`Canteen.ITA.NonArmsLength.buyerAtFairMarketValue`](../../Canteen/ITA/S69/NonArmsLength.lean#L54), [`Canteen.ITA.NonArmsLength.undervalue_sale_double_counted`](../../Canteen/ITA/S69/NonArmsLength.lean#L76), [`Canteen.ITA.NonArmsLength.gift_at_fair_market_value`](../../Canteen/ITA/S69/NonArmsLength.lean#L90), [`Canteen.ITA.NonArmsLength.sellerDisposition`](../../Canteen/ITA/S69/NonArmsLength.lean#L70)

### R13. The spousal rollover

**Status:** proven · **Citation:** ITA 73(1)-(1.02) · **Uses:** R12

Capital property of an individual transferred to a spouse or common-law partner, a former one in settlement, or a qualifying spousal, alter ego or joint trust, both resident, passes at its adjusted cost base unless the individual elects out; then 69(1) governs. An alter ego or joint trust must be created after 1999 by an individual 65 or older (or take the property with no change in beneficial ownership and no other beneficiary), and an alter ego trust must not elect under 104(4)(a)(ii.1). Proven: no gain, the cost carries over, and the trust conditions.

**Lean:** [`Canteen.ITA.SpousalRollover.rollover`](../../Canteen/ITA/S73/SpousalRollover.lean#L97), [`Canteen.ITA.SpousalRollover.proceeds`](../../Canteen/ITA/S73/SpousalRollover.lean#L117), [`Canteen.ITA.SpousalRollover.transfereeCost`](../../Canteen/ITA/S73/SpousalRollover.lean#L121), [`Canteen.ITA.SpousalRollover.no_gain_on_rollover`](../../Canteen/ITA/S73/SpousalRollover.lean#L131), [`Canteen.ITA.SpousalRollover.elect_out`](../../Canteen/ITA/S73/SpousalRollover.lean#L138), [`Canteen.ITA.SpousalRollover.TrustFacts.qualifies`](../../Canteen/ITA/S73/SpousalRollover.lean#L68), [`Canteen.ITA.SpousalRollover.Transferee.in1_01`](../../Canteen/ITA/S73/SpousalRollover.lean#L72), [`Canteen.ITA.SpousalRollover.spouse_unaffected`](../../Canteen/ITA/S73/SpousalRollover.lean#L143), [`Canteen.ITA.SpousalRollover.old_trust`](../../Canteen/ITA/S73/SpousalRollover.lean#L147), [`Canteen.ITA.SpousalRollover.elected_out`](../../Canteen/ITA/S73/SpousalRollover.lean#L152)

### R14. Death

**Status:** proven · **Citation:** ITA 70(5)(a) to (d), (6), (6.2) · **Uses:** R8, Pc

On death, each capital property is deemed disposed of at fair market value (70(5)); property passing to a resident spouse or a qualifying spousal trust, vested within 36 months, rolls over at its adjusted cost base (70(6)), unless the representative elects out (70(6.2)). Depreciable property keeps the deceased's capital cost, the difference deemed allowance already taken (70(5)(c), (6)(e)); proceeds redetermined under 13(21.1) set the cost (70(5)(d)); a partnership interest rolled to the spouse is not disposed of (70(6)(d.1)). The deemed disposition is excepted from the superficial loss definition by its paragraph (c).

**Lean:** [`Canteen.ITA.Death.rollover`](../../Canteen/ITA/S70/Death.lean#L83), [`Canteen.ITA.Death.proceeds`](../../Canteen/ITA/S70/Death.lean#L100), [`Canteen.ITA.Death.terminalDispositions`](../../Canteen/ITA/S70/Death.lean#L120), [`Canteen.ITA.Death.rollover_no_gain`](../../Canteen/ITA/S70/Death.lean#L158), [`Canteen.ITA.Death.to_child_at_fair_market_value`](../../Canteen/ITA/S70/Death.lean#L152), [`Canteen.ITA.Death.slDisposition`](../../Canteen/ITA/S70/Death.lean#L124), [`Canteen.ITA.Death.recipientCapitalCost`](../../Canteen/ITA/S70/Death.lean#L108), [`Canteen.ITA.Death.disposedOf`](../../Canteen/ITA/S70/Death.lean#L113), [`Canteen.ITA.Death.capital_cost_kept`](../../Canteen/ITA/S70/Death.lean#L170), [`Canteen.ITA.Death.partnership_not_disposed`](../../Canteen/ITA/S70/Death.lean#L180)

### R15. Attribution of capital gains to the transferor

**Status:** proven · **Citation:** ITA 74.2(1); 74.5(1), (3) · **Uses:** R8, R13

After property is lent or transferred to a spouse or common-law partner, the net taxable capital gains (or allowable capital losses) on the spouse's dispositions of it in the attribution period are the transferor's, and not the spouse's; unless the transfer was for fair market value with the 74.5(1) conditions, or the two are separated and jointly elect.

**Lean:** [`Canteen.ITA.Attribution.toIndividual`](../../Canteen/ITA/S74/Attribution.lean#L81), [`Canteen.ITA.Attribution.recipientYear`](../../Canteen/ITA/S74/Attribution.lean#L93), [`Canteen.ITA.Attribution.fairMarketValueException`](../../Canteen/ITA/S74/Attribution.lean#L54), [`Canteen.ITA.Attribution.net_one_way`](../../Canteen/ITA/S74/Attribution.lean#L104), [`Canteen.ITA.Attribution.nothing_on_fair_market_value`](../../Canteen/ITA/S74/Attribution.lean#L109)

### R16. Change in use

**Status:** proven · **Citation:** ITA 45(1)–(4) · **Uses:** R8, D

A change in the use regularly made of a property between gaining or producing income and other purposes is a deemed disposition, at fair market value, of the proportion that changed, and a reacquisition at that amount; unless the taxpayer elects under 45(2) (toward income) or 45(3) (back to a principal residence, with no capital cost allowance claimed: 45(4)). Proven: the gains add up, and the deemed disposition is never a superficial loss (paragraph (c)).

**Lean:** [`Canteen.ITA.ChangeInUse.deemedDisposition`](../../Canteen/ITA/S45/ChangeInUse.lean#L129), [`Canteen.ITA.ChangeInUse.proceeds`](../../Canteen/ITA/S45/ChangeInUse.lean#L147), [`Canteen.ITA.ChangeInUse.costAfter`](../../Canteen/ITA/S45/ChangeInUse.lean#L162), [`Canteen.ITA.ChangeInUse.elect_45_2`](../../Canteen/ITA/S45/ChangeInUse.lean#L239), [`Canteen.ITA.ChangeInUse.cca_defeats_45_3`](../../Canteen/ITA/S45/ChangeInUse.lean#L245), [`Canteen.ITA.ChangeInUse.gains_add_up`](../../Canteen/ITA/S45/ChangeInUse.lean#L251), [`Canteen.ITA.ChangeInUse.not_superficial`](../../Canteen/ITA/S45/ChangeInUse.lean#L262)

### R17. Transfer of property to a corporation

**Status:** proven · **Citation:** ITA 85(1), (2.1) · **Uses:** R8

Eligible property transferred to a taxable Canadian corporation for consideration including its shares, with a joint election, is disposed of at the elected amount: the amount agreed, but at least the boot and the lesser of cost and value (or, for depreciable property, the least of UCC, cost and value), and at most fair market value; plus any benefit conferred on a related person (e.2). The boot, preferred and common shares take their costs in that order, and the shares' paid-up capital is ground down to the cost less the boot.

**Lean:** [`Canteen.ITA.TransferToCorporation.rollover`](../../Canteen/ITA/S85/TransferToCorporation.lean#L173), [`Canteen.ITA.TransferToCorporation.electedAmount`](../../Canteen/ITA/S85/TransferToCorporation.lean#L239), [`Canteen.ITA.TransferToCorporation.commonCost`](../../Canteen/ITA/S85/TransferToCorporation.lean#L265), [`Canteen.ITA.TransferToCorporation.at_cost_no_gain`](../../Canteen/ITA/S85/TransferToCorporation.lean#L359), [`Canteen.ITA.TransferToCorporation.boot_le_elected`](../../Canteen/ITA/S85/TransferToCorporation.lean#L348), [`Canteen.ITA.TransferToCorporation.vehicleRule`](../../Canteen/ITA/S85/TransferToCorporation.lean#L228), [`Canteen.ITA.TransferToCorporation.vehicle_at_ucc`](../../Canteen/ITA/S85/TransferToCorporation.lean#L393), [`Canteen.ITA.TransferToCorporation.pucAddBack`](../../Canteen/ITA/S85/TransferToCorporation.lean#L286), [`Canteen.ITA.TransferToCorporation.paidUpCapitalAfter`](../../Canteen/ITA/S85/TransferToCorporation.lean#L291), [`Canteen.ITA.TransferToCorporation.paidUpCapitalAfter_le`](../../Canteen/ITA/S85/TransferToCorporation.lean#L399), [`Canteen.ITA.TransferToCorporation.sharesTCP`](../../Canteen/ITA/S85/TransferToCorporation.lean#L294), [`Canteen.ITA.TransferToCorporation.Facts.eligibleProperty`](../../Canteen/ITA/S85/TransferToCorporation.lean#L169), [`Canteen.ITA.TransferToCorporation.derivative_ineligible`](../../Canteen/ITA/S85/TransferToCorporation.lean#L408), [`Canteen.ITA.TransferToCorporation.puc_single_class`](../../Canteen/ITA/S85/TransferToCorporation.lean#L384), [`Canteen.ITA.TransferToCorporation.zevRule`](../../Canteen/ITA/S85/TransferToCorporation.lean#L232), [`Canteen.ITA.TransferToCorporation.costFor6_2`](../../Canteen/ITA/S85/TransferToCorporation.lean#L244), [`Canteen.ITA.TransferToCorporation.zev_at_cost_amount`](../../Canteen/ITA/S85/TransferToCorporation.lean#L412), [`Canteen.ITA.TransferToCorporation.cashFarmAmount`](../../Canteen/ITA/S85/TransferToCorporation.lean#L198), [`Canteen.ITA.TransferToCorporation.cash_farm`](../../Canteen/ITA/S85/TransferToCorporation.lean#L417), [`Canteen.ITA.TransferToCorporation.Facts.realPropertyConditions`](../../Canteen/ITA/S85/TransferToCorporation.lean#L165), [`Canteen.ITA.TransferToCorporation.real_property_control`](../../Canteen/ITA/S85/TransferToCorporation.lean#L423)

### R18. Shares sold to a non-arm's length corporation

**Status:** proven · **Citation:** ITA 84.1(1), (2); 54 "proceeds of disposition" (k) · **Uses:** R8, R17

An individual resident in Canada who disposes of shares to a corporation not at arm's length, connected with the subject corporation after, has the new shares' paid-up capital ground down, and is deemed to receive a dividend for what comes out above the greater of the shares' paid-up capital and their hard adjusted cost base; the dividend is not proceeds. Proven: boot above that amount is a dividend, dollar for dollar.

**Lean:** [`Canteen.ITA.SurplusStripping.applies`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L103), [`Canteen.ITA.SurplusStripping.dividend`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L143), [`Canteen.ITA.SurplusStripping.proceeds`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L146), [`Canteen.ITA.SurplusStripping.boot_over_e_is_dividend`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L200), [`Canteen.ITA.SurplusStripping.no_dividend_within_e`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L188), [`Canteen.ITA.SurplusStripping.ofTransfer`](../../Canteen/ITA/S84_1/SurplusStripping.lean#L154)

### R19. The capital gains deduction

**Status:** proven · **Citation:** ITA 110.6(1), (1.3), (2), (2.1) · **Uses:** R8

A resident individual who disposes of qualified small business corporation shares (a small business corporation share, held only by related persons for 24 months, in a CCPC with more than half its assets' value in active business assets) may deduct the least of what is left of the lifetime limit, the cumulative gains limit, the annual gains limit, and the 3(b) amount from those shares. Proven: never past the lifetime limit or the annual gains limit, and a cumulative net investment loss never helps.

**Lean:** [`Canteen.ITA.CapitalGainsDeduction.qualifiedShare`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L97), [`Canteen.ITA.CapitalGainsDeduction.deduction`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L226), [`Canteen.ITA.CapitalGainsDeduction.annualGainsLimit`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L206), [`Canteen.ITA.CapitalGainsDeduction.cumulativeGainsLimit`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L208), [`Canteen.ITA.CapitalGainsDeduction.lifetime_limit`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L273), [`Canteen.ITA.CapitalGainsDeduction.deduction_le_annual`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L288), [`Canteen.ITA.CapitalGainsDeduction.cnil_never_helps`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L312), [`Canteen.ITA.CapitalGainsDeduction.qualifiedFarmProperty`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L152), [`Canteen.ITA.CapitalGainsDeduction.farmFishingDeduction`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L220), [`Canteen.ITA.CapitalGainsDeduction.total_le_annual`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L297)

### R20. Loss restriction events

**Status:** proven · **Citation:** ITA 251.2(2)(a); 256(7)(a) · **Uses:** R4, Pf

A corporation is subject to a loss restriction event when a person or group acquires control of it (de jure); but not solely because shares are acquired from a related person, by a person related to the corporation, by or from an estate on a death, on a redemption leaving only related persons in control, or by a related group each related to the corporation. The event's date feeds paragraph (f) of the definition.

**Lean:** [`Canteen.ITA.LossRestrictionEvent.lossRestrictionEvent`](../../Canteen/ITA/S251_2/LossRestrictionEvent.lean#L138), [`Canteen.ITA.LossRestrictionEvent.eventDate`](../../Canteen/ITA/S251_2/LossRestrictionEvent.lean#L168), [`Canteen.ITA.LossRestrictionEvent.related_sale`](../../Canteen/ITA/S251_2/LossRestrictionEvent.lean#L179), [`Canteen.ITA.LossRestrictionEvent.no_new_controller`](../../Canteen/ITA/S251_2/LossRestrictionEvent.lean#L175), [`Canteen.ITA.LossRestrictionEvent.to_estate`](../../Canteen/ITA/S251_2/LossRestrictionEvent.lean#L184)

### R21. Attribution of income to the transferor or lender

**Status:** proven · **Citation:** ITA 74.1(1)–(3); 74.5(2), (3)(a) · **Uses:** R15

Income or loss from property transferred or lent to a spouse or common-law partner (in the period of residence and marriage), or to a minor not at arm's length or a niece or nephew (until the year the minor turns 18), is the individual's and not the recipient's; including a share of the income of other property whose debt the property paid down. Not for a transfer at fair market value (74.5(1)), a loan at the prescribed rate with interest paid on time (74.5(2)), or a period of separation (74.5(3)(a)).

**Lean:** [`Canteen.ITA.IncomeAttribution.applies`](../../Canteen/ITA/S74/IncomeAttribution.lean#L114), [`Canteen.ITA.IncomeAttribution.attributedIncome`](../../Canteen/ITA/S74/IncomeAttribution.lean#L140), [`Canteen.ITA.IncomeAttribution.prescribed_rate_loan`](../../Canteen/ITA/S74/IncomeAttribution.lean#L175), [`Canteen.ITA.IncomeAttribution.adult_by_year_end`](../../Canteen/ITA/S74/IncomeAttribution.lean#L179), [`Canteen.ITA.IncomeAttribution.income_split`](../../Canteen/ITA/S74/IncomeAttribution.lean#L203), [`Canteen.ITA.IncomeAttribution.repayment_share_le`](../../Canteen/ITA/S74/IncomeAttribution.lean#L187)

### R22. Taxable dividends: the gross-up and credit

**Status:** proven · **Citation:** ITA 82(1); 121

Taxable dividends from corporations resident in Canada are included in income; an individual adds a gross-up (15% for non-eligible dividends after 2018, 38% for eligible dividends after 2011) and deducts a credit from tax (9/13 and 6/11 of the gross-up). Proven: the credit never exceeds the gross-up.

**Lean:** [`Canteen.ITA.Dividends.inclusion`](../../Canteen/ITA/S82/Dividends.lean#L92), [`Canteen.ITA.Dividends.credit`](../../Canteen/ITA/S82/Dividends.lean#L99), [`Canteen.ITA.Dividends.credit_le_grossUp`](../../Canteen/ITA/S82/Dividends.lean#L133), [`Canteen.ITA.Dividends.non_eligible_2025`](../../Canteen/ITA/S82/Dividends.lean#L155)

### R23. Intercorporate dividends, and when they are gains

**Status:** proven · **Citation:** ITA 112(1); 55(1) "safe-income determination time", (2) to (2.5), (3)(a), (3.01), (4), (5)(f)

A corporation deducts taxable dividends from taxable Canadian corporations (112(1)); but the part of a dividend over safe income, paid with a purpose of reducing a capital gain (or a share's value, or increasing cost), is a capital gain or proceeds of disposition instead (55(2)), unless it is a redemption in a series with no unrelated person (55(3)(a), with the (3.01) exemptions and 55(4)) or a butterfly. Unrefunded Part IV tax stays out (55(2)); a stock dividend counts at the greater of its paid-up capital and its value (55(2.2) to (2.4)). Proven: nothing within safe income is caught, never more than the excess, nothing where Part IV tax covers the excess, an exempt event does not count, and what is caught moves from the deduction to proceeds or a gain.

**Lean:** [`Canteen.ITA.IntercorporateDividends.subsection55_2`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L217), [`Canteen.ITA.IntercorporateDividends.caught`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L241), [`Canteen.ITA.IntercorporateDividends.deduction`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L259), [`Canteen.ITA.IntercorporateDividends.within_safe_income`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L286), [`Canteen.ITA.IntercorporateDividends.related_redemption`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L298), [`Canteen.ITA.IntercorporateDividends.conserved`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L313), [`Canteen.ITA.IntercorporateDividends.amount55`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L193), [`Canteen.ITA.IntercorporateDividends.safeIncomeAfter`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L208), [`Canteen.ITA.IntercorporateDividends.countedEvents`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L211), [`Canteen.ITA.IntercorporateDividends.safeIncomeDeterminationTime`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L245), [`Canteen.ITA.IntercorporateDividends.caught_le_excess`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L292), [`Canteen.ITA.IntercorporateDividends.part_iv_kept`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L303), [`Canteen.ITA.IntercorporateDividends.exempt_event`](../../Canteen/ITA/S55/IntercorporateDividends.lean#L309)

### R24. Depreciable property: recapture and terminal losses

**Status:** proven · **Citation:** ITA 13(1), (21); 20(16) · **Uses:** R8

A class's undepreciated capital cost is its capital cost (plus earlier recapture) less the capital cost allowance claimed and, for each disposition, the lesser of net proceeds and capital cost. If negative at year end it is recaptured into income; if positive with no property left, it is a terminal loss. Proven: recapture and UCC are never both positive, and recapture never exceeds the allowance claimed.

**Lean:** [`Canteen.ITA.Depreciable.ClassFacts.ucc`](../../Canteen/ITA/S13/Depreciable.lean#L75), [`Canteen.ITA.Depreciable.ClassFacts.recapture`](../../Canteen/ITA/S13/Depreciable.lean#L78), [`Canteen.ITA.Depreciable.ClassFacts.terminalLoss`](../../Canteen/ITA/S13/Depreciable.lean#L81), [`Canteen.ITA.Depreciable.recapture_or_ucc`](../../Canteen/ITA/S13/Depreciable.lean#L123), [`Canteen.ITA.Depreciable.recapture_le_depreciation`](../../Canteen/ITA/S13/Depreciable.lean#L134), [`Canteen.ITA.Depreciable.sold_above_cost`](../../Canteen/ITA/S13/Depreciable.lean#L156)

### R25. Redemptions of shares

**Status:** proven · **Citation:** ITA 84(3), (5)(b), (d), (6) to (9); 54 "proceeds of disposition" (j) · **Uses:** R8, R22, R23

A resident corporation that redeems its shares is deemed to pay a dividend of the amount paid over their paid-up capital, shared among the holders by number of shares; the dividend is not proceeds, except to the extent 55(2)(b) makes it so. Shares paid count at their paid-up capital increase (84(5)); no dividend where 84(1) applies or on an open-market purchase (84(6)), or for an arm's length individual on prescribed shares (84(8)). Proven: a sole holder's dividend and proceeds add up to the amount paid, the proceeds being the paid-up capital; no dividend on an open-market purchase; and on prescribed shares the proceeds are all that was received.

**Lean:** [`Canteen.ITA.Redemption.dividend`](../../Canteen/ITA/S84/Redemption.lean#L79), [`Canteen.ITA.Redemption.proceeds`](../../Canteen/ITA/S84/Redemption.lean#L85), [`Canteen.ITA.Redemption.sole_holder`](../../Canteen/ITA/S84/Redemption.lean#L132), [`Canteen.ITA.Redemption.no_dividend_within_puc`](../../Canteen/ITA/S84/Redemption.lean#L122), [`Canteen.ITA.Redemption.corporateDisposition`](../../Canteen/ITA/S84/Redemption.lean#L103), [`Canteen.ITA.Redemption.amountPaid`](../../Canteen/ITA/S84/Redemption.lean#L69), [`Canteen.ITA.Redemption.open_market`](../../Canteen/ITA/S84/Redemption.lean#L154), [`Canteen.ITA.Redemption.prescribed_proceeds`](../../Canteen/ITA/S84/Redemption.lean#L158)

### R26. The capital dividend account

**Status:** proven · **Citation:** ITA 83(2); 89(1) "capital dividend account" · **Uses:** R8

A private corporation's untaxed half of its capital gains (less the unallowed half of its losses), capital dividends received and life insurance proceeds, less capital dividends paid, can be paid out as capital dividends, which no shareholder includes in income. Proven: a capital dividend never exceeds the account, and one ordinary gain puts exactly its untaxed half in it.

**Lean:** [`Canteen.ITA.CapitalDividendAccount.account`](../../Canteen/ITA/S89/CapitalDividendAccount.lean#L62), [`Canteen.ITA.CapitalDividendAccount.capitalDividend`](../../Canteen/ITA/S89/CapitalDividendAccount.lean#L66), [`Canteen.ITA.CapitalDividendAccount.capitalDividend_le_account`](../../Canteen/ITA/S89/CapitalDividendAccount.lean#L90), [`Canteen.ITA.CapitalDividendAccount.untaxed_half`](../../Canteen/ITA/S89/CapitalDividendAccount.lean#L98)

### R27. Share exchanges in a reorganization of capital

**Status:** proven · **Citation:** ITA 86(1)–(4) · **Uses:** R8, R17

All of a taxpayer's shares of a class exchanged in a reorganization of capital for other shares (and boot) are disposed of for the cost of what is received: the boot at its value, the new shares at the old cost less the boot. If the old shares are worth more than what is received and the excess benefits a related person, the proceeds include it and no loss is allowed (86(2)). The new shares' paid-up capital is ground down, and added back as later deemed dividends make up the grind. Proven: an estate freeze has no gain, the paid-up capital never exceeds the increase, and the 86(4) deduction and addition cancel.

**Lean:** [`Canteen.ITA.ShareExchange.applies`](../../Canteen/ITA/S86/ShareExchange.lean#L84), [`Canteen.ITA.ShareExchange.proceeds`](../../Canteen/ITA/S86/ShareExchange.lean#L121), [`Canteen.ITA.ShareExchange.newCost`](../../Canteen/ITA/S86/ShareExchange.lean#L115), [`Canteen.ITA.ShareExchange.freeze_no_gain`](../../Canteen/ITA/S86/ShareExchange.lean#L184), [`Canteen.ITA.ShareExchange.benefit_taxed`](../../Canteen/ITA/S86/ShareExchange.lean#L198), [`Canteen.ITA.ShareExchange.not_with_85`](../../Canteen/ITA/S86/ShareExchange.lean#L205), [`Canteen.ITA.ShareExchange.pucAddBack`](../../Canteen/ITA/S86/ShareExchange.lean#L137), [`Canteen.ITA.ShareExchange.paidUpCapitalAfter`](../../Canteen/ITA/S86/ShareExchange.lean#L142), [`Canteen.ITA.ShareExchange.g1Excess`](../../Canteen/ITA/S86/ShareExchange.lean#L146), [`Canteen.ITA.ShareExchange.g1Deduction`](../../Canteen/ITA/S86/ShareExchange.lean#L149), [`Canteen.ITA.ShareExchange.afterG1`](../../Canteen/ITA/S86/ShareExchange.lean#L152), [`Canteen.ITA.ShareExchange.pucReduction_le`](../../Canteen/ITA/S86/ShareExchange.lean#L209), [`Canteen.ITA.ShareExchange.paidUpCapitalAfter_le`](../../Canteen/ITA/S86/ShareExchange.lean#L217), [`Canteen.ITA.ShareExchange.g1_cancel`](../../Canteen/ITA/S86/ShareExchange.lean#L222)

### R28. Replacement property

**Status:** proven · **Citation:** ITA 44(1), (1.1), (7) · **Uses:** R8

Where property (not a share) is expropriated, destroyed or stolen, or a former business property is sold, and a replacement is acquired within two (or one) taxation years after, the taxpayer may elect to recognize only the proceeds not reinvested; the rest of the gain reduces the replacement's cost; a reserve for proceeds payable later spreads the gain over up to five years (ten for real property to a child, 44(1.1)), but not on a sale to a controlled corporation or majority-owned partnership, or for a non-resident (44(7)). Proven: the gain recognized and deferred add up to the gain otherwise, full reinvestment defers all of it, the reserve is never more than claimed, and none from the fifth year.

**Lean:** [`Canteen.ITA.ReplacementProperty.applies`](../../Canteen/ITA/S44/ReplacementProperty.lean#L86), [`Canteen.ITA.ReplacementProperty.gain`](../../Canteen/ITA/S44/ReplacementProperty.lean#L105), [`Canteen.ITA.ReplacementProperty.replacementCostAfter`](../../Canteen/ITA/S44/ReplacementProperty.lean#L111), [`Canteen.ITA.ReplacementProperty.gain_add_deferred`](../../Canteen/ITA/S44/ReplacementProperty.lean#L173), [`Canteen.ITA.ReplacementProperty.fully_reinvested`](../../Canteen/ITA/S44/ReplacementProperty.lean#L179), [`Canteen.ITA.ReplacementProperty.Reserve.allowed`](../../Canteen/ITA/S44/ReplacementProperty.lean#L162), [`Canteen.ITA.ReplacementProperty.Reserve.yearGain`](../../Canteen/ITA/S44/ReplacementProperty.lean#L166), [`Canteen.ITA.ReplacementProperty.reserve_ends`](../../Canteen/ITA/S44/ReplacementProperty.lean#L189), [`Canteen.ITA.ReplacementProperty.reserve_le`](../../Canteen/ITA/S44/ReplacementProperty.lean#L196), [`Canteen.ITA.ReplacementProperty.related_no_reserve`](../../Canteen/ITA/S44/ReplacementProperty.lean#L202)

### R29. Identical properties: the average cost

**Status:** proven · **Citation:** ITA 47(1)-(3) · **Uses:** R8

Identical properties (such as shares of one class) form a pool, each at the average cost; a sale takes its share of the pool's total cost, and additions to cost (such as a 53(1)(f) superficial loss) are averaged in. Debt obligations share the cost by principal amount, and securities from deferred employee options stay out. Proven: the costs of everything sold plus what is left equal everything that went in, to the cent; the 53(2)(g.1) deduction and addition cancel; and a deferred option security is not pooled.

**Lean:** [`Canteen.ITA.IdenticalProperties.run`](../../Canteen/ITA/S47/IdenticalProperties.lean#L61), [`Canteen.ITA.IdenticalProperties.Pool.average`](../../Canteen/ITA/S47/IdenticalProperties.lean#L55), [`Canteen.ITA.IdenticalProperties.conserved`](../../Canteen/ITA/S47/IdenticalProperties.lean#L111), [`Canteen.ITA.IdenticalProperties.sell_all`](../../Canteen/ITA/S47/IdenticalProperties.lean#L130), [`Canteen.ITA.IdenticalProperties.Pool.obligationCost`](../../Canteen/ITA/S47/IdenticalProperties.lean#L79), [`Canteen.ITA.IdenticalProperties.g1Share`](../../Canteen/ITA/S47/IdenticalProperties.lean#L82), [`Canteen.ITA.IdenticalProperties.afterCD`](../../Canteen/ITA/S47/IdenticalProperties.lean#L85), [`Canteen.ITA.IdenticalProperties.Security.pooled`](../../Canteen/ITA/S47/IdenticalProperties.lean#L98), [`Canteen.ITA.IdenticalProperties.cd_cancel`](../../Canteen/ITA/S47/IdenticalProperties.lean#L134), [`Canteen.ITA.IdenticalProperties.obligations_all`](../../Canteen/ITA/S47/IdenticalProperties.lean#L137), [`Canteen.ITA.IdenticalProperties.option_unpooled`](../../Canteen/ITA/S47/IdenticalProperties.lean#L140)

### R30. Connected corporations

**Status:** proven · **Citation:** ITA 186(2), (4), (7) · **Uses:** R4

A payer corporation is connected with a particular corporation if controlled by it (de jure, or by 186(2): more than half the voting shares held by it and persons not at arm's length with it), or if it owns more than 10% of both the voting shares and the value of the payer's shares. Used by 84.1 and the qualified small business corporation share definition.

**Lean:** [`Canteen.ITA.Connected.connected`](../../Canteen/ITA/S186/Connected.lean#L77), [`Canteen.ITA.Connected.controlled186_2`](../../Canteen/ITA/S186/Connected.lean#L62), [`Canteen.ITA.Connected.wholly_owned`](../../Canteen/ITA/S186/Connected.lean#L88), [`Canteen.ITA.Connected.not_of_ten_percent`](../../Canteen/ITA/S186/Connected.lean#L99)

### R31. Returns of capital, and negative adjusted cost base

**Status:** proven · **Citation:** ITA 84(4), (4.1); 53(2)(a)(ii); 40(3); 53(1)(a) · **Uses:** R8

A reduction of paid-up capital paid out by a private corporation is a dividend only to the extent it exceeds the reduction; the rest reduces the shareholder's adjusted cost base, and any excess below nil is a gain (40(3)), added back to bring it to nil. A public corporation's is all dividend unless it distributes recent extraordinary proceeds. Proven: the adjusted cost base never goes below nil.

**Lean:** [`Canteen.ITA.ReturnOfCapital.dividend`](../../Canteen/ITA/S84/ReturnOfCapital.lean#L66), [`Canteen.ITA.ReturnOfCapital.returnOfCapital`](../../Canteen/ITA/S84/ReturnOfCapital.lean#L72), [`Canteen.ITA.ReturnOfCapital.deemedGain`](../../Canteen/ITA/S84/ReturnOfCapital.lean#L75), [`Canteen.ITA.ReturnOfCapital.acb_after`](../../Canteen/ITA/S84/ReturnOfCapital.lean#L117), [`Canteen.ITA.ReturnOfCapital.no_dividend_at_puc`](../../Canteen/ITA/S84/ReturnOfCapital.lean#L106)

### R32. Winding up a subsidiary, and the bump

**Status:** proven · **Citation:** ITA 88(1)(a)–(d) · **Uses:** R8

When a 90%-owned taxable Canadian subsidiary is wound up into its parent, its property passes at cost amount; the parent's shares are disposed of for at least their cost; and the excess of that cost over the subsidiary's net tax cost (and dividends received) may be added to the cost of eligible capital property, each up to its value when control was acquired. Proven: no gain to the subsidiary, no loss on the shares, and the bump never exceeds the room.

**Lean:** [`Canteen.ITA.WindingUp.applies`](../../Canteen/ITA/S88/WindingUp.lean#L83), [`Canteen.ITA.WindingUp.shareProceeds`](../../Canteen/ITA/S88/WindingUp.lean#L99), [`Canteen.ITA.WindingUp.bumpOf`](../../Canteen/ITA/S88/WindingUp.lean#L113), [`Canteen.ITA.WindingUp.bump_le_room`](../../Canteen/ITA/S88/WindingUp.lean#L162), [`Canteen.ITA.WindingUp.no_share_loss`](../../Canteen/ITA/S88/WindingUp.lean#L171), [`Canteen.ITA.WindingUp.no_subsidiary_gain`](../../Canteen/ITA/S88/WindingUp.lean#L176)

### R33. Amalgamations

**Status:** proven · **Citation:** ITA 87(1), (2)(a), (e), (4) · **Uses:** R8, R17

In an amalgamation of taxable Canadian corporations, the new corporation takes the predecessors' capital property at their adjusted cost base (87(2)(e)); a shareholder receiving only new shares disposes of the old shares at their cost and takes the new shares at that cost, unless a benefit is conferred on a related person (87(4)). Proven: the shareholder rolls over with no gain or loss, and a gift portion never makes a loss.

**Lean:** [`Canteen.ITA.Amalgamation87.amalgamation`](../../Canteen/ITA/S87/Amalgamation.lean#L51), [`Canteen.ITA.Amalgamation87.newCorporationCost`](../../Canteen/ITA/S87/Amalgamation.lean#L70), [`Canteen.ITA.Amalgamation87.Shareholder.proceeds`](../../Canteen/ITA/S87/Amalgamation.lean#L95), [`Canteen.ITA.Amalgamation87.shareholder_rollover`](../../Canteen/ITA/S87/Amalgamation.lean#L117), [`Canteen.ITA.Amalgamation87.no_loss_on_gift`](../../Canteen/ITA/S87/Amalgamation.lean#L125)

### R34. Convertible property

**Status:** proven · **Citation:** ITA 51 · **Uses:** R8, R17

Shares or convertible debt of a corporation exchanged for its shares, with nothing else received, are not disposed of; the new shares take over the cost. If a benefit is conferred on a related person, the gift portion is taxed and any loss is nil. Not where 85 or 86 applies. The new shares are taxable Canadian property for 60 months if the old were, and their paid-up capital is ground to the old shares' (added back as deemed dividends make it up). Proven: a plain conversion is no disposition, the deeming ends after 60 months, the paid-up capital never exceeds the increase, and the 53(2)(g.1) deduction and addition cancel.

**Lean:** [`Canteen.ITA.ConvertibleProperty.disposition`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L68), [`Canteen.ITA.ConvertibleProperty.costTotal`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L77), [`Canteen.ITA.ConvertibleProperty.no_disposition`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L114), [`Canteen.ITA.ConvertibleProperty.not_with_rollover`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L121), [`Canteen.ITA.ConvertibleProperty.g1Deduction`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L86), [`Canteen.ITA.ConvertibleProperty.afterG1`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L89), [`Canteen.ITA.ConvertibleProperty.transferFor74_4`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L92), [`Canteen.ITA.ConvertibleProperty.deemedTCP`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L95), [`Canteen.ITA.ConvertibleProperty.pucReduction`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L101), [`Canteen.ITA.ConvertibleProperty.pucAddBack`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L104), [`Canteen.ITA.ConvertibleProperty.paidUpCapitalOf`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L108), [`Canteen.ITA.ConvertibleProperty.g1_cancel`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L125), [`Canteen.ITA.ConvertibleProperty.tcp_expires`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L129), [`Canteen.ITA.ConvertibleProperty.pucReduction_le`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L133), [`Canteen.ITA.ConvertibleProperty.paidUpCapitalOf_le`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L141), [`Canteen.ITA.ConvertibleProperty.debt_no_grind`](../../Canteen/ITA/S51/ConvertibleProperty.lean#L145)

### R36. The election for Canadian securities

**Status:** proven · **Citation:** ITA 39(4)–(6) · **Uses:** R8

A taxpayer who elects has every Canadian security (shares of resident corporations, mutual fund trust units, and debt of residents) treated as capital property in the election year and after, unless a trader or dealer, financial institution, money-lender or non-resident. The election turns a capital-account judgment call into a fact (proven).

**Lean:** [`Canteen.ITA.CanadianSecurities.deemedCapital`](../../Canteen/ITA/S39/CanadianSecurities.lean#L67), [`Canteen.ITA.CanadianSecurities.withElection`](../../Canteen/ITA/S39/CanadianSecurities.lean#L82), [`Canteen.ITA.CanadianSecurities.settles_capital_account`](../../Canteen/ITA/S39/CanadianSecurities.lean#L88), [`Canteen.ITA.CanadianSecurities.not_for_non_resident`](../../Canteen/ITA/S39/CanadianSecurities.lean#L93)

### R37. Bad debts and worthless shares

**Status:** proven · **Citation:** ITA 50(1) · **Uses:** R8, D

A debt established to have become bad, or a share of a corporation that became bankrupt, was wound up insolvent, or is insolvent and dormant with its dissolution expected, is on election deemed disposed of at year end for nil and reacquired at nil: the whole cost is a capital loss (or business investment loss), never a superficial loss (paragraph (c)).

**Lean:** [`Canteen.ITA.BadDebtOrShare.applies`](../../Canteen/ITA/S50/BadDebtOrShare.lean#L70), [`Canteen.ITA.BadDebtOrShare.disposition`](../../Canteen/ITA/S50/BadDebtOrShare.lean#L86), [`Canteen.ITA.BadDebtOrShare.loss_is_cost`](../../Canteen/ITA/S50/BadDebtOrShare.lean#L104), [`Canteen.ITA.BadDebtOrShare.not_superficial`](../../Canteen/ITA/S50/BadDebtOrShare.lean#L109)

### R38. Disposing of part of a property

**Status:** proven · **Citation:** ITA 43(1) · **Uses:** R8

The cost of a part disposed of is the portion of the whole's adjusted cost base reasonably attributable to it (usually by value, which can be a judgment call); the rest stays with the part kept. Proven: the two add up.

**Lean:** [`Canteen.ITA.PartialDisposition.partCost`](../../Canteen/ITA/S43/PartialDisposition.lean#L37), [`Canteen.ITA.PartialDisposition.costs_add_up`](../../Canteen/ITA/S43/PartialDisposition.lean#L61)

### R39. Corporate attribution

**Status:** proven · **Citation:** ITA 74.4; 74.5(4), (5) · **Uses:** R21, R22

An individual who transfers or lends property to a corporation, with a main purpose of reducing their income and benefiting a spouse or minor child, niece or nephew who is a specified shareholder, is deemed to receive interest at the prescribed rate on the amount outstanding, less interest received and dividends included on the shares taken back; not while the corporation is a small business corporation. Proven: dividends on the freeze shares at least equal to the prescribed interest leave nothing deemed.

**Lean:** [`Canteen.ITA.CorporateAttribution.applies`](../../Canteen/ITA/S74/CorporateAttribution.lean#L96), [`Canteen.ITA.CorporateAttribution.deemedInterest`](../../Canteen/ITA/S74/CorporateAttribution.lean#L126), [`Canteen.ITA.CorporateAttribution.dividends_cover`](../../Canteen/ITA/S74/CorporateAttribution.lean#L154), [`Canteen.ITA.CorporateAttribution.not_for_small_business`](../../Canteen/ITA/S74/CorporateAttribution.lean#L150), [`Canteen.ITA.CorporateAttribution.Advance.outstanding`](../../Canteen/ITA/S74/CorporateAttribution.lean#L60), [`Canteen.ITA.CorporateAttribution.outstandingAmount`](../../Canteen/ITA/S74/CorporateAttribution.lean#L116), [`Canteen.ITA.CorporateAttribution.all_excluded`](../../Canteen/ITA/S74/CorporateAttribution.lean#L161), [`Canteen.ITA.CorporateAttribution.shielded`](../../Canteen/ITA/S74/CorporateAttribution.lean#L164), [`Canteen.ITA.CorporateAttribution.living_apart`](../../Canteen/ITA/S74/CorporateAttribution.lean#L168)

### R40. Tax on split income

**Status:** proven · **Citation:** ITA 120.4(1)–(3); 20(1)(ww) · **Uses:** R22

A specified individual's private-company dividends and related-business income, other than excluded amounts (by age: inherited property, exempt gains, no related business or an excluded business, a reasonable return, excluded shares), are split income: deducted from income and taxed at the highest rate, less dividend credits. Proven: excluded shares exclude an adult's dividends; a minor has no age-based exclusion.

**Lean:** [`Canteen.ITA.SplitIncome.splitIncome`](../../Canteen/ITA/S120_4/SplitIncome.lean#L119), [`Canteen.ITA.SplitIncome.excluded`](../../Canteen/ITA/S120_4/SplitIncome.lean#L108), [`Canteen.ITA.SplitIncome.tax`](../../Canteen/ITA/S120_4/SplitIncome.lean#L123), [`Canteen.ITA.SplitIncome.minimumTax`](../../Canteen/ITA/S120_4/SplitIncome.lean#L136), [`Canteen.ITA.SplitIncome.excluded_shares`](../../Canteen/ITA/S120_4/SplitIncome.lean#L165), [`Canteen.ITA.SplitIncome.minor_no_reasonable_return`](../../Canteen/ITA/S120_4/SplitIncome.lean#L169)

### R41. The federal rates

**Status:** proven · **Citation:** ITA 117(2)

An individual's tax is 14% to $57,375, 20.5% to $114,750, 26% to $177,882, 29% to $253,414, and 33% above (2025 amounts, indexed after). Proven: more income never means less tax.

**Lean:** [`Canteen.ITA.Rates.tax`](../../Canteen/ITA/S117/Rates.lean#L43), [`Canteen.ITA.Rates.tax_mono`](../../Canteen/ITA/S117/Rates.lean#L71)

### R42. The basic personal, spouse, eligible dependant and caregiver amounts

**Status:** proven · **Citation:** ITA 118(1)(a), (b), (b.1), (c), (d), (e), (1.1) · **Uses:** R41

An individual deducts 14% of the basic personal amount ($12,298 plus an enhancement up to $15,000, phased out between the 117(2)(d) and (e) thresholds), plus, if supporting a spouse, the basic personal amount less the spouse's income, or else, for a single individual supporting a related, wholly dependent person at home, the same less that person's income; plus the infirmity amount for each infirm child, and the caregiver amount for each infirm adult dependant (less income over a threshold, with a top-up where the spouse or dependant is one). Proven: the basic personal amount is always between the base and the enhanced amount, the dependant amount never more than twice it plus the infirmity amount, and the caregiver amount never more than its maximum.

**Lean:** [`Canteen.ITA.PersonalCredits.basicPersonalAmount`](../../Canteen/ITA/S118/PersonalCredits.lean#L119), [`Canteen.ITA.PersonalCredits.eligibleDependant`](../../Canteen/ITA/S118/PersonalCredits.lean#L70), [`Canteen.ITA.PersonalCredits.credit`](../../Canteen/ITA/S118/PersonalCredits.lean#L155), [`Canteen.ITA.PersonalCredits.bpa_between`](../../Canteen/ITA/S118/PersonalCredits.lean#L183), [`Canteen.ITA.PersonalCredits.full_below`](../../Canteen/ITA/S118/PersonalCredits.lean#L188), [`Canteen.ITA.PersonalCredits.dependant_le`](../../Canteen/ITA/S118/PersonalCredits.lean#L196), [`Canteen.ITA.PersonalCredits.caregiverAmounts`](../../Canteen/ITA/S118/PersonalCredits.lean#L148), [`Canteen.ITA.PersonalCredits.caregiver_le`](../../Canteen/ITA/S118/PersonalCredits.lean#L207)

### R43. The charitable donation credit

**Status:** proven · **Citation:** ITA 118.1(1) "total gifts" (a), (c), (d), (3) · **Uses:** R41

Gifts to qualified donees (of the year and five before) count up to 75% of income plus 25% of the gains on gifted property (all of income in the year of death); the credit is 14% of the first $200, 33% of gifts matched by income in the top bracket, and 29% of the rest; certified cultural and ecological gifts count beyond the income limit. Proven: the charitable gifts counted never exceed income, nor total gifts without cultural or ecological gifts, which count in full.

**Lean:** [`Canteen.ITA.Donations.totalGifts`](../../Canteen/ITA/S118_1/Donations.lean#L54), [`Canteen.ITA.Donations.credit`](../../Canteen/ITA/S118_1/Donations.lean#L62), [`Canteen.ITA.Donations.totalGifts_le_income`](../../Canteen/ITA/S118_1/Donations.lean#L90), [`Canteen.ITA.Donations.death_year`](../../Canteen/ITA/S118_1/Donations.lean#L86), [`Canteen.ITA.Donations.limitedGifts`](../../Canteen/ITA/S118_1/Donations.lean#L49), [`Canteen.ITA.Donations.limitedGifts_le_income`](../../Canteen/ITA/S118_1/Donations.lean#L80), [`Canteen.ITA.Donations.cultural_ecological_uncapped`](../../Canteen/ITA/S118_1/Donations.lean#L97)

### R44. Corporate rates

**Status:** proven · **Citation:** ITA 123(1); 124(1); 123.4(2); 125(1)

A corporation pays 38%, less the 10% provincial abatement, less 13% of its full rate taxable income, less (for a CCPC) 19% of the least of its active business income, taxable income and business limit. Proven: a CCPC's active business income within the limit is taxed at 9%, and a corporation that is not a CCPC pays 15%.

**Lean:** [`Canteen.ITA.CorporateRates.tax`](../../Canteen/ITA/S123/CorporateRates.lean#L58), [`Canteen.ITA.CorporateRates.smallBusinessAmount`](../../Canteen/ITA/S123/CorporateRates.lean#L49), [`Canteen.ITA.CorporateRates.fullRateTaxableIncome`](../../Canteen/ITA/S123/CorporateRates.lean#L53), [`Canteen.ITA.CorporateRates.small_business_rate`](../../Canteen/ITA/S123/CorporateRates.lean#L80), [`Canteen.ITA.CorporateRates.general_rate`](../../Canteen/ITA/S123/CorporateRates.lean#L93)

### R45. Refundable taxes and the dividend refund

**Status:** proven · **Citation:** ITA 123.3; 129(1), (4); 186(1)(a) to (d) · **Uses:** R44

A CCPC pays an extra 10⅔% on investment income and Part IV tax of 38⅓% on portfolio dividends; 30⅔% of the investment income and the Part IV tax go into two refundable accounts, refunded at 38⅓% of dividends paid (eligible dividends only from the eligible account); non-capital losses claimed take 38⅓% of themselves off Part IV tax. Proven: the refund never exceeds the accounts, a portfolio dividend paid straight out gets all its Part IV tax back, and losses claimed never raise Part IV tax.

**Lean:** [`Canteen.ITA.RefundableTax.additionalTax`](../../Canteen/ITA/S129/RefundableTax.lean#L56), [`Canteen.ITA.RefundableTax.partIV`](../../Canteen/ITA/S129/RefundableTax.lean#L68), [`Canteen.ITA.RefundableTax.lossReduction`](../../Canteen/ITA/S129/RefundableTax.lean#L66), [`Canteen.ITA.RefundableTax.nonEligibleAccount`](../../Canteen/ITA/S129/RefundableTax.lean#L75), [`Canteen.ITA.RefundableTax.dividendRefund`](../../Canteen/ITA/S129/RefundableTax.lean#L90), [`Canteen.ITA.RefundableTax.refund_le_accounts`](../../Canteen/ITA/S129/RefundableTax.lean#L108), [`Canteen.ITA.RefundableTax.flow_through`](../../Canteen/ITA/S129/RefundableTax.lean#L119), [`Canteen.ITA.RefundableTax.partIV_le_gross`](../../Canteen/ITA/S129/RefundableTax.lean#L127)

### R46. Shareholder loans

**Status:** proven · **Citation:** ITA 15(2), (2.6); 80.4(2), (3); 20(1)(j)

A loan from a corporation to a shareholder (or a person connected with one) is income, unless repaid within a year after the corporation's year end, not as part of a series; if it is not income, interest at the prescribed rate (less interest paid) is a benefit; a loan taxed under 15(2) is deducted when repaid. Proven: never both, and a repayment restores what was included.

**Lean:** [`Canteen.ITA.ShareholderLoans.included`](../../Canteen/ITA/S15/ShareholderLoans.lean#L63), [`Canteen.ITA.ShareholderLoans.inclusion`](../../Canteen/ITA/S15/ShareholderLoans.lean#L78), [`Canteen.ITA.ShareholderLoans.deemedInterest`](../../Canteen/ITA/S15/ShareholderLoans.lean#L81), [`Canteen.ITA.ShareholderLoans.not_both`](../../Canteen/ITA/S15/ShareholderLoans.lean#L102), [`Canteen.ITA.ShareholderLoans.repaid_in_time`](../../Canteen/ITA/S15/ShareholderLoans.lean#L107), [`Canteen.ITA.ShareholderLoans.repayment_restores`](../../Canteen/ITA/S15/ShareholderLoans.lean#L111)

### R47. The general rate income pool

**Status:** proven · **Citation:** ITA 89(1); 185.1(1), (2) · **Uses:** R44

A CCPC's pool grows by 72% of its income taxed at the general rate (taxable income less the small business amount and investment income) and by eligible dividends received, and shrinks by last year's eligible dividends; eligible dividends beyond it are excessive and bear Part III.1 tax of 20% (30%, and the whole dividend, where the pool was artificially increased), unless the excess is elected to be a separate non-eligible dividend. Proven: dividends within the pool are never excessive, and electing the whole excess leaves no Part III.1 tax.

**Lean:** [`Canteen.ITA.GeneralRateIncomePool.adjustedTaxableIncome`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L49), [`Canteen.ITA.GeneralRateIncomePool.pool`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L54), [`Canteen.ITA.GeneralRateIncomePool.excessive`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L59), [`Canteen.ITA.GeneralRateIncomePool.partIII1`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L63), [`Canteen.ITA.GeneralRateIncomePool.partIII1After`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L82), [`Canteen.ITA.GeneralRateIncomePool.within_pool`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L98), [`Canteen.ITA.GeneralRateIncomePool.excessive_le`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L105), [`Canteen.ITA.GeneralRateIncomePool.full_election`](../../Canteen/ITA/S89/GeneralRateIncomePool.lean#L111)

### R49. Interest on borrowed money

**Status:** proven · **Citation:** ITA 20(1)(c), (d); 20(2) to (2.2), (3)

Interest under a legal obligation on money borrowed and used for the purpose of earning income from a business or property is deductible, apportioned to the part traced to that use and capped at a reasonable amount; not for property with exempt income or life insurance; money borrowed to repay a borrowing takes its use; compound interest paid is deductible too (20(1)(d)); a larger amount promised is the amount borrowed (20(2)); policies under registered plans are not life insurance (20(2.2)). Interest on money borrowed for a 12.2 annuity is deductible, capped at the annuity income once payments begin (20(1)(c)(iv)); 10/8 policy amounts and unverified policy loan interest are not interest (20(2.01), (2.1)). Proven: never more than the interest and compound interest, nil for a personal use, a refinancing inherits the original use, a registered policy is not barred, and the annuity cap.

**Lean:** [`Canteen.ITA.InterestDeductibility.deductible`](../../Canteen/ITA/S20/InterestDeductibility.lean#L98), [`Canteen.ITA.InterestDeductibility.deduction`](../../Canteen/ITA/S20/InterestDeductibility.lean#L135), [`Canteen.ITA.InterestDeductibility.deduction_le`](../../Canteen/ITA/S20/InterestDeductibility.lean#L172), [`Canteen.ITA.InterestDeductibility.personal_nil`](../../Canteen/ITA/S20/InterestDeductibility.lean#L186), [`Canteen.ITA.InterestDeductibility.refinancing_inherits`](../../Canteen/ITA/S20/InterestDeductibility.lean#L178), [`Canteen.ITA.InterestDeductibility.lifeInsurancePolicy`](../../Canteen/ITA/S20/InterestDeductibility.lean#L95), [`Canteen.ITA.InterestDeductibility.deemedBorrowed`](../../Canteen/ITA/S20/InterestDeductibility.lean#L128), [`Canteen.ITA.InterestDeductibility.deemedUsed`](../../Canteen/ITA/S20/InterestDeductibility.lean#L130), [`Canteen.ITA.InterestDeductibility.registered_policy`](../../Canteen/ITA/S20/InterestDeductibility.lean#L190), [`Canteen.ITA.InterestDeductibility.counted`](../../Canteen/ITA/S20/InterestDeductibility.lean#L115), [`Canteen.ITA.InterestDeductibility.annuityCap`](../../Canteen/ITA/S20/InterestDeductibility.lean#L124), [`Canteen.ITA.InterestDeductibility.annuityCap_le`](../../Canteen/ITA/S20/InterestDeductibility.lean#L154), [`Canteen.ITA.InterestDeductibility.apportioned_le`](../../Canteen/ITA/S20/InterestDeductibility.lean#L162), [`Canteen.ITA.InterestDeductibility.annuity_le`](../../Canteen/ITA/S20/InterestDeductibility.lean#L197)

### R50. The medical expense credit

**Status:** proven · **Citation:** ITA 118.2(1)

14% of medical expenses for the individual, spouse and minor children over the lesser of $2,834 (2025) and 3% of income, plus each other dependant's over the lesser of $2,834 and 3% of the dependant's income; only receipted expenses, paid in a 12-month period ending in the year, not claimed elsewhere. Proven: nothing below the floor.

**Lean:** [`Canteen.ITA.MedicalExpenses.amount`](../../Canteen/ITA/S118_2/MedicalExpenses.lean#L80), [`Canteen.ITA.MedicalExpenses.credit`](../../Canteen/ITA/S118_2/MedicalExpenses.lean#L83), [`Canteen.ITA.MedicalExpenses.reduction_le`](../../Canteen/ITA/S118_2/MedicalExpenses.lean#L97), [`Canteen.ITA.MedicalExpenses.below_floor`](../../Canteen/ITA/S118_2/MedicalExpenses.lean#L100)

### R51. The disability tax credit

**Status:** proven · **Citation:** ITA 118.3(1) to (3)

14% of $10,138 (2025), plus for a minor $5,914 less care expenses over $3,464, for a severe and prolonged impairment markedly restricting a basic activity of daily living, certified and filed, where no attendant or nursing home care for the individual is claimed as a medical expense; what the person cannot use transfers to a supporting relative. Proven: the supplement never exceeds its amount, claiming attendant care rules the credit out, and the person and supporter never use more than the credit between them.

**Lean:** [`Canteen.ITA.Disability.eligible`](../../Canteen/ITA/S118_3/Disability.lean#L60), [`Canteen.ITA.Disability.amount`](../../Canteen/ITA/S118_3/Disability.lean#L81), [`Canteen.ITA.Disability.credit`](../../Canteen/ITA/S118_3/Disability.lean#L84), [`Canteen.ITA.Disability.supplement_le`](../../Canteen/ITA/S118_3/Disability.lean#L119), [`Canteen.ITA.Disability.not_with_attendant_care`](../../Canteen/ITA/S118_3/Disability.lean#L125), [`Canteen.ITA.Disability.transfer`](../../Canteen/ITA/S118_3/Disability.lean#L104), [`Canteen.ITA.Disability.transfer_le`](../../Canteen/ITA/S118_3/Disability.lean#L133), [`Canteen.ITA.Disability.shares`](../../Canteen/ITA/S118_3/Disability.lean#L109), [`Canteen.ITA.Disability.shares_le`](../../Canteen/ITA/S118_3/Disability.lean#L157)

### R52. Pension income, the age and pension credits, and pension splitting

**Status:** proven · **Citation:** ITA 118(2), (3), (7), (8); 60.03; 60(c); 56(1)(a.2)

Eligible pension income (pension income at 65, qualified pension income before; never OAS or CPP); the age credit, 14% of $9,028 less 15% of income over $45,522; the pension credit, 14% of up to $2,000; and the joint election to move up to half of eligible pension income to a spouse. Proven: government benefits are never eligible, the split is at most half, and the pension credit at most $280.

**Lean:** [`Canteen.ITA.PensionSplitting.eligiblePensionIncome`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L57), [`Canteen.ITA.PensionSplitting.splitLimit`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L61), [`Canteen.ITA.PensionSplitting.ageCredit`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L73), [`Canteen.ITA.PensionSplitting.pensionCredit`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L76), [`Canteen.ITA.PensionSplitting.government_not_eligible`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L81), [`Canteen.ITA.PensionSplitting.split_le_half`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L88), [`Canteen.ITA.PensionSplitting.pension_credit_le`](../../Canteen/ITA/S60_03/PensionSplitting.lean#L97)

### R53. The OAS recovery tax

**Status:** proven · **Citation:** ITA 180.2(1), (2); 60(w)

Part I.2 tax of 15% of adjusted income (income before the 60(w) deduction) over $93,454 (2025), up to the Old Age Security received, and deducted in computing income. Proven: never more than the benefits, and nothing at or below the threshold.

**Lean:** [`Canteen.ITA.OasRecovery.tax`](../../Canteen/ITA/S180_2/OasRecovery.lean#L21), [`Canteen.ITA.OasRecovery.tax_le_oas`](../../Canteen/ITA/S180_2/OasRecovery.lean#L25), [`Canteen.ITA.OasRecovery.below_threshold`](../../Canteen/ITA/S180_2/OasRecovery.lean#L28)

### R54. An increase in paid-up capital

**Status:** proven · **Citation:** ITA 84(1); 53(1)(b)

A corporation resident in Canada that increases the paid-up capital of a class, other than by a stock dividend or for net assets, a reduction of other classes or qualifying surplus, is deemed to pay a dividend of the rest, shared by the holders, who add it to their cost. Proven: never more than the increase, nil when paid for in full, and a sole holder's cost rises by the whole dividend.

**Lean:** [`Canteen.ITA.PaidUpCapitalIncrease.dividendPaid`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L44), [`Canteen.ITA.PaidUpCapitalIncrease.dividend`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L50), [`Canteen.ITA.PaidUpCapitalIncrease.costAddition`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L54), [`Canteen.ITA.PaidUpCapitalIncrease.dividendPaid_le`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L75), [`Canteen.ITA.PaidUpCapitalIncrease.paid_for`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L81), [`Canteen.ITA.PaidUpCapitalIncrease.sole_holder`](../../Canteen/ITA/S84/PaidUpCapitalIncrease.lean#L87)

### R55. The employment, CPP and EI credits

**Status:** proven · **Citation:** ITA 118(10); 118.7; 60(e), (e.1)

14% of the lesser of $1,471 (2025) and employment income; 14% of EI premiums and base CPP contributions, each up to its maximum; the enhanced CPP contributions deducted from income. On self-employed earnings, half the base contributions and all the enhanced ones are deducted, and the other half credited. Proven: the employment credit is at most 14% of the indexed amount, nil without employment income, the self-employed base contributions split in half, and the deduction never more than the contributions.

**Lean:** [`Canteen.ITA.EmploymentCredits.employmentCredit`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L60), [`Canteen.ITA.EmploymentCredits.contributionCredit`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L71), [`Canteen.ITA.EmploymentCredits.enhancedDeduction`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L75), [`Canteen.ITA.EmploymentCredits.employmentCredit_le`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L82), [`Canteen.ITA.EmploymentCredits.no_employment`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L86), [`Canteen.ITA.EmploymentCredits.selfDeduction`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L63), [`Canteen.ITA.EmploymentCredits.selfCreditBase`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L67), [`Canteen.ITA.EmploymentCredits.self_split`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L94), [`Canteen.ITA.EmploymentCredits.selfDeduction_le`](../../Canteen/ITA/S118_7/EmploymentCredits.lean#L100)

### R56. Indexing the dollar amounts

**Status:** proven · **Citation:** ITA 117.1(1) to (4)

Each specified amount is last year's (unrounded) amount increased by the change in the 12-month average CPI to September 30, rounded to a thousandth, and rounded to the dollar for use. The factors are computed from Statistics Canada's monthly CPI. Proven: every factor from 1999 to 2027 is the one the formula gives from the data; the Act's figures reproduce the 2025 amounts the CRA published; and each year's table row is the computation.

**Lean:** [`Canteen.ITA.Indexation.computedFactor`](../../Canteen/ITA/S117_1/Indexation.lean#L49), [`Canteen.ITA.Indexation.factorTable_correct`](../../Canteen/ITA/S117_1/Indexation.lean#L65), [`Canteen.ITA.Indexation.Specified.forYear`](../../Canteen/ITA/S117_1/Indexation.lean#L77), [`Canteen.ITA.Indexation.published_2025`](../../Canteen/ITA/S117_1/Indexation.lean#L120), [`Canteen.ITA.YearAmounts.computed`](../../Canteen/ITA/S117_1/YearAmounts.lean#L51), [`Canteen.ITA.YearAmounts.table_correct`](../../Canteen/ITA/S117_1/YearAmounts.lean#L77)

### R57. The adoption, home accessibility, home buyers' and volunteer credits

**Status:** proven · **Citation:** ITA 118.01(2), (3); 118.041(3); 118.05(3), (4); 118.06(2); 118.07(2)

14% of: adoption expenses less assistance, up to the indexed limit ($19,580 for 2025); home accessibility expenditures up to $20,000; $10,000 in the year a first home is bought; and $6,000 for 200 hours of volunteer firefighting or search and rescue, once. Shared credits take the agreed share. Proven: the adoption amount never exceeds the limit, and the volunteer amount never exceeds $6,000.

**Lean:** [`Canteen.ITA.SmallCredits.adoptionAmount`](../../Canteen/ITA/S118_01/SmallCredits.lean#L47), [`Canteen.ITA.SmallCredits.accessibilityAmount`](../../Canteen/ITA/S118_01/SmallCredits.lean#L57), [`Canteen.ITA.SmallCredits.homeBuyerAmount`](../../Canteen/ITA/S118_01/SmallCredits.lean#L60), [`Canteen.ITA.SmallCredits.volunteerAmount`](../../Canteen/ITA/S118_01/SmallCredits.lean#L64), [`Canteen.ITA.SmallCredits.adoption_le`](../../Canteen/ITA/S118_01/SmallCredits.lean#L75), [`Canteen.ITA.SmallCredits.volunteer_le`](../../Canteen/ITA/S118_01/SmallCredits.lean#L83)

### R58. The tuition credit, its carryforward and its transfer

**Status:** proven · **Citation:** ITA 118.5(1)(a); 118.61; 118.81; 118.9

14% of qualifying tuition fees; unused credits carried forward and used first in later years; up to $700 (14% of $5,000) of the year's credit not needed against the student's own tax transferred, as designated, to a parent or grandparent. Proven: the transfer never exceeds $700, and what is carried in plus the year's credit always equals what is used, transferred and carried out.

**Lean:** [`Canteen.ITA.Tuition.credit`](../../Canteen/ITA/S118_5/Tuition.lean#L27), [`Canteen.ITA.Tuition.carryforwardUsed`](../../Canteen/ITA/S118_5/Tuition.lean#L30), [`Canteen.ITA.Tuition.transferred`](../../Canteen/ITA/S118_5/Tuition.lean#L36), [`Canteen.ITA.Tuition.unused`](../../Canteen/ITA/S118_5/Tuition.lean#L41), [`Canteen.ITA.Tuition.transferred_le`](../../Canteen/ITA/S118_5/Tuition.lean#L50), [`Canteen.ITA.Tuition.conservation`](../../Canteen/ITA/S118_5/Tuition.lean#L58)

### R59. Support payments

**Status:** proven · **Citation:** ITA 56(1)(b); 56.1(4); 60(b)

A periodic allowance for maintenance, at the recipient's discretion, to a spouse living apart under an order or written agreement (or by a legal parent under a provincial order) is deducted by the payer and included by the recipient, less child support payable since the commencement day and amounts deducted before. The commencement day is the day an order is made after April 1997, or for an older one the earliest later day elected, varied, replaced or specified. Proven: nothing until child support payable is paid, never more than what was paid, a new order commences when made, and an untouched old one never does.

**Lean:** [`Canteen.ITA.Support.supportAmount`](../../Canteen/ITA/S56/Support.lean#L104), [`Canteen.ITA.Support.amount`](../../Canteen/ITA/S56/Support.lean#L117), [`Canteen.ITA.Support.child_support_first`](../../Canteen/ITA/S56/Support.lean#L132), [`Canteen.ITA.Support.amount_le`](../../Canteen/ITA/S56/Support.lean#L138), [`Canteen.ITA.Support.Order.commencementDay`](../../Canteen/ITA/S56/Support.lean#L63), [`Canteen.ITA.Support.childSupportFrom`](../../Canteen/ITA/S56/Support.lean#L75), [`Canteen.ITA.Support.b`](../../Canteen/ITA/S56/Support.lean#L101), [`Canteen.ITA.Support.made_after`](../../Canteen/ITA/S56/Support.lean#L144), [`Canteen.ITA.Support.old_untouched`](../../Canteen/ITA/S56/Support.lean#L148)

### R60. Child care expenses

**Status:** proven · **Citation:** ITA 63

Child care expenses paid for eligible children are deducted, up to $8,000 for each child under 7, $5,000 for older children and $11,000 for a child eligible for the disability credit, and up to two-thirds of earned income; the higher-income supporting person deducts only 1/40 of those amounts a week while the other is a student, incapacitated, in prison or separated. A parent who is a student and has the higher income (or no supporting person) deducts more, by the weeks and months of study. Camps and boarding schools count up to the weekly amount; medical, clothing, transport, education and board do not count. Proven: never more than paid or two-thirds of earned income, nothing for the higher-income spouse while the other is at home, the student deduction never more than what is left, and the camp cap.

**Lean:** [`Canteen.ITA.ChildCare.Child.annual`](../../Canteen/ITA/S63/ChildCare.lean#L56), [`Canteen.ITA.ChildCare.deduction`](../../Canteen/ITA/S63/ChildCare.lean#L117), [`Canteen.ITA.ChildCare.deduction_le`](../../Canteen/ITA/S63/ChildCare.lean#L152), [`Canteen.ITA.ChildCare.higher_income_nil`](../../Canteen/ITA/S63/ChildCare.lean#L162), [`Canteen.ITA.ChildCare.Expense.qualifying`](../../Canteen/ITA/S63/ChildCare.lean#L72), [`Canteen.ITA.ChildCare.paidTotal`](../../Canteen/ITA/S63/ChildCare.lean#L108), [`Canteen.ITA.ChildCare.studentAmount`](../../Canteen/ITA/S63/ChildCare.lean#L122), [`Canteen.ITA.ChildCare.studentDeduction`](../../Canteen/ITA/S63/ChildCare.lean#L131), [`Canteen.ITA.ChildCare.total`](../../Canteen/ITA/S63/ChildCare.lean#L135), [`Canteen.ITA.ChildCare.studentDeduction_le`](../../Canteen/ITA/S63/ChildCare.lean#L168), [`Canteen.ITA.ChildCare.total_le`](../../Canteen/ITA/S63/ChildCare.lean#L174), [`Canteen.ITA.ChildCare.camp_le`](../../Canteen/ITA/S63/ChildCare.lean#L178)

### R61. Moving expenses

**Status:** proven · **Citation:** ITA 62(1)-(3); 248(1) "eligible relocation"

Moving expenses for a relocation to work (or study full time) in Canada that brings the taxpayer at least 40 km closer to the new work location are deducted, up to the year's income from the new location (or scholarships), the rest in later years, if reimbursements are included in income; a student may also move from or to a residence outside Canada. Moving expenses include travel, moving and storing belongings, 15 days of temporary lodging, breaking the lease or selling the old home, legal fees and transfer taxes on the new home where the old one was sold, up to $5,000 of carrying costs on the vacant old home, and changing documents, but no other cost of buying the new home. Proven: never more than that income or the expenses, what is deducted plus what is carried is what was paid, the student rule only adds, and the 15-day, $5,000 and acquisition limits.

**Lean:** [`Canteen.ITA.MovingExpenses.eligible`](../../Canteen/ITA/S62/MovingExpenses.lean#L63), [`Canteen.ITA.MovingExpenses.deduction`](../../Canteen/ITA/S62/MovingExpenses.lean#L76), [`Canteen.ITA.MovingExpenses.unused`](../../Canteen/ITA/S62/MovingExpenses.lean#L80), [`Canteen.ITA.MovingExpenses.deduction_le`](../../Canteen/ITA/S62/MovingExpenses.lean#L152), [`Canteen.ITA.MovingExpenses.deducted_plus_unused`](../../Canteen/ITA/S62/MovingExpenses.lean#L161), [`Canteen.ITA.MovingExpenses.studentEligible`](../../Canteen/ITA/S62/MovingExpenses.lean#L83), [`Canteen.ITA.MovingExpenses.qualifies`](../../Canteen/ITA/S62/MovingExpenses.lean#L87), [`Canteen.ITA.MovingExpenses.allowed`](../../Canteen/ITA/S62/MovingExpenses.lean#L90), [`Canteen.ITA.MovingExpenses.allowedUnused`](../../Canteen/ITA/S62/MovingExpenses.lean#L93), [`Canteen.ITA.MovingExpenses.Costs.total`](../../Canteen/ITA/S62/MovingExpenses.lean#L131), [`Canteen.ITA.MovingExpenses.Costs.lodging`](../../Canteen/ITA/S62/MovingExpenses.lean#L122), [`Canteen.ITA.MovingExpenses.Costs.purchase`](../../Canteen/ITA/S62/MovingExpenses.lean#L125), [`Canteen.ITA.MovingExpenses.Costs.carrying`](../../Canteen/ITA/S62/MovingExpenses.lean#L128), [`Canteen.ITA.MovingExpenses.deduction_le_allowed`](../../Canteen/ITA/S62/MovingExpenses.lean#L165), [`Canteen.ITA.MovingExpenses.worker_allowed`](../../Canteen/ITA/S62/MovingExpenses.lean#L170), [`Canteen.ITA.MovingExpenses.allowed_le`](../../Canteen/ITA/S62/MovingExpenses.lean#L174), [`Canteen.ITA.MovingExpenses.allowed_plus_unused`](../../Canteen/ITA/S62/MovingExpenses.lean#L180), [`Canteen.ITA.MovingExpenses.lodging_take`](../../Canteen/ITA/S62/MovingExpenses.lean#L183), [`Canteen.ITA.MovingExpenses.carrying_le`](../../Canteen/ITA/S62/MovingExpenses.lean#L186), [`Canteen.ITA.MovingExpenses.purchase_unsold`](../../Canteen/ITA/S62/MovingExpenses.lean#L189), [`Canteen.ITA.MovingExpenses.acquisition_excluded`](../../Canteen/ITA/S62/MovingExpenses.lean#L192)

### R62. The automobile standby charge

**Status:** proven · **Citation:** ITA 6(1)(e), (k); 6(2), (2.1); Reg. 7305.1

An employee includes 2% a month of the cost of an employer's car (or 2/3 of the lease cost, less insurance), reduced in proportion to personal kilometres under 1,667 a month where the car must be used and is used primarily for work, less what the employee pays for its use; a car salesperson's employer may use 1½% of an average cost. Personal operating costs the employer pays, not repaid within 45 days after the year, add a benefit of 34 cents a personal kilometre (31 for car salespersons), or half the standby charge on election. Proven: an owned car available all year gives 24% of its cost, repaid operating costs give no benefit, and the election caps it at half the charge.

**Lean:** [`Canteen.ITA.StandbyCharge.months`](../../Canteen/ITA/S6/StandbyCharge.lean#L69), [`Canteen.ITA.StandbyCharge.charge`](../../Canteen/ITA/S6/StandbyCharge.lean#L90), [`Canteen.ITA.StandbyCharge.benefit`](../../Canteen/ITA/S6/StandbyCharge.lean#L99), [`Canteen.ITA.StandbyCharge.full_year`](../../Canteen/ITA/S6/StandbyCharge.lean#L133), [`Canteen.ITA.StandbyCharge.salespersonRule`](../../Canteen/ITA/S6/StandbyCharge.lean#L83), [`Canteen.ITA.StandbyCharge.salespersonCost`](../../Canteen/ITA/S6/StandbyCharge.lean#L86), [`Canteen.ITA.StandbyCharge.rate`](../../Canteen/ITA/S6/StandbyCharge.lean#L102), [`Canteen.ITA.StandbyCharge.operatingApplies`](../../Canteen/ITA/S6/StandbyCharge.lean#L105), [`Canteen.ITA.StandbyCharge.operatingA`](../../Canteen/ITA/S6/StandbyCharge.lean#L108), [`Canteen.ITA.StandbyCharge.operatingBenefit`](../../Canteen/ITA/S6/StandbyCharge.lean#L112), [`Canteen.ITA.StandbyCharge.repaid_nil`](../../Canteen/ITA/S6/StandbyCharge.lean#L138), [`Canteen.ITA.StandbyCharge.half_le`](../../Canteen/ITA/S6/StandbyCharge.lean#L143)

### R63. The stop-loss on shares

**Status:** proven · **Citation:** ITA 112(3) to (4.22), (5.5), (5.6), (6.1)

A loss on a share is reduced: for an individual, by the capital dividends received on it, but only down to the loss less the taxable dividends; for a corporation, by the taxable dividends it deducted under section 112, the capital dividends and the life insurance capital dividends; except qualified dividends on a holding of 5% or less owned 365 days. The same for a partner's share of a partnership's loss on a share (112(3.1), without the small-holding exception, and for a trust partner by the dividends it designated to corporations, partnerships or trusts); and a loss on a share that is not capital property by all dividends (112(4)). A trust's loss is reduced by its capital dividends (down to the loss less taxable dividends), less an estate's relief for the deceased's gain, plus the dividends it designated to corporations, partnerships or trusts (112(3.2) to (3.32)). Proven: never more than the loss, an individual with no capital dividends keeps it all, the small-holding exception never reaches a partner, an individual's inventory share loss falls by all its dividends, and an estate's relief never increases the reduction. Inventory shares are valued for section 10 with the dividends added back, a trust's inventory share loss falls by its dividends (112(4.2)), small holdings owned a year are left out, and none of it applies to a financial institution's mark-to-market shares. Proven also: the section 10 value is never below the share's value, and the mark-to-market exception.

**Lean:** [`Canteen.ITA.StopLoss.qualified`](../../Canteen/ITA/S112/StopLoss.lean#L130), [`Canteen.ITA.StopLoss.reduction`](../../Canteen/ITA/S112/StopLoss.lean#L200), [`Canteen.ITA.StopLoss.apply`](../../Canteen/ITA/S112/StopLoss.lean#L209), [`Canteen.ITA.StopLoss.reduction_le`](../../Canteen/ITA/S112/StopLoss.lean#L215), [`Canteen.ITA.StopLoss.individual_taxable_only`](../../Canteen/ITA/S112/StopLoss.lean#L240), [`Canteen.ITA.StopLoss.counted4`](../../Canteen/ITA/S112/StopLoss.lean#L149), [`Canteen.ITA.StopLoss.partner_not_excluded`](../../Canteen/ITA/S112/StopLoss.lean#L255), [`Canteen.ITA.StopLoss.inventory_individual`](../../Canteen/ITA/S112/StopLoss.lean#L259), [`Canteen.ITA.StopLoss.trustReduction`](../../Canteen/ITA/S112/StopLoss.lean#L194), [`Canteen.ITA.StopLoss.relief_helps`](../../Canteen/ITA/S112/StopLoss.lean#L229), [`Canteen.ITA.StopLoss.held`](../../Canteen/ITA/S112/StopLoss.lean#L127), [`Canteen.ITA.StopLoss.counted4Raw`](../../Canteen/ITA/S112/StopLoss.lean#L138), [`Canteen.ITA.StopLoss.excluded401`](../../Canteen/ITA/S112/StopLoss.lean#L146), [`Canteen.ITA.StopLoss.inventoryValue`](../../Canteen/ITA/S112/StopLoss.lean#L152), [`Canteen.ITA.StopLoss.trustInventory`](../../Canteen/ITA/S112/StopLoss.lean#L175), [`Canteen.ITA.StopLoss.stop_loss_off`](../../Canteen/ITA/S112/StopLoss.lean#L269), [`Canteen.ITA.StopLoss.inventoryValue_ge`](../../Canteen/ITA/S112/StopLoss.lean#L273), [`Canteen.ITA.StopLoss.small_inventory`](../../Canteen/ITA/S112/StopLoss.lean#L276)

### R64. A distribution on winding-up

**Status:** proven · **Citation:** ITA 84(2), (5)(a), (c), (6)(a); 54 "proceeds of disposition" (j)

Funds or property a Canadian corporation distributes to shareholders on the winding-up, discontinuance or reorganization of its business are a dividend to the extent they exceed the paid-up capital reduction; the holders' proceeds exclude it; the corporation's own shares distributed count at their paid-up capital (84(5)), and 84(2) gives way to 84(1) (84(6)(a)). Proven: never more than what was distributed, a sole shareholder's proceeds are the paid-up capital returned, and none where 84(1) applies.

**Lean:** [`Canteen.ITA.WindingUpDividend.applies`](../../Canteen/ITA/S84/WindingUpDividend.lean#L49), [`Canteen.ITA.WindingUpDividend.dividendPaid`](../../Canteen/ITA/S84/WindingUpDividend.lean#L66), [`Canteen.ITA.WindingUpDividend.proceeds`](../../Canteen/ITA/S84/WindingUpDividend.lean#L75), [`Canteen.ITA.WindingUpDividend.dividendPaid_le`](../../Canteen/ITA/S84/WindingUpDividend.lean#L106), [`Canteen.ITA.WindingUpDividend.sole_proceeds`](../../Canteen/ITA/S84/WindingUpDividend.lean#L97), [`Canteen.ITA.WindingUpDividend.distributedAmount`](../../Canteen/ITA/S84/WindingUpDividend.lean#L63), [`Canteen.ITA.WindingUpDividend.with_84_1`](../../Canteen/ITA/S84/WindingUpDividend.lean#L112)

### R65. Shareholder benefits

**Status:** proven · **Citation:** ITA 15(1)

The value of a benefit a corporation confers on a shareholder as shareholder, less what was paid for it and any part section 84 deems a dividend, is income, unless conferred by a return of capital, a redemption, a winding-up, a dividend, a rights offering to all common shareholders and the like. Proven: nothing when paid for in full, and a dividend is never also a 15(1) benefit.

**Lean:** [`Canteen.ITA.ShareholderBenefit.applies`](../../Canteen/ITA/S15/ShareholderBenefit.lean#L73), [`Canteen.ITA.ShareholderBenefit.inclusion`](../../Canteen/ITA/S15/ShareholderBenefit.lean#L87), [`Canteen.ITA.ShareholderBenefit.paid_in_full`](../../Canteen/ITA/S15/ShareholderBenefit.lean#L100), [`Canteen.ITA.ShareholderBenefit.not_dividend`](../../Canteen/ITA/S15/ShareholderBenefit.lean#L106)

### R66. The small business investment rollover

**Status:** proven · **Citation:** ITA 44.1

An individual's gain on eligible small business corporation shares, of an active business corporation throughout and held 185 days, is deferred in the proportion of the proceeds reinvested in replacement shares in the year or the next, whose cost is reduced by the deferral. A holding carries over on a spouse's or parent's death, a relationship breakdown, or a share exchange; the business must be primarily in Canada; professional, financial and real property corporations are excluded; and a series to multiply deferrals gets none. Proven: never more than the gain, all of it when all the proceeds are reinvested, nothing under the anti-avoidance rule or for an excluded corporation, and the 60-month deeming ends.

**Lean:** [`Canteen.ITA.SmallBusinessRollover.qualifying`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L132), [`Canteen.ITA.SmallBusinessRollover.permittedDeferral`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L157), [`Canteen.ITA.SmallBusinessRollover.acbReduction`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L169), [`Canteen.ITA.SmallBusinessRollover.deferral_le`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L186), [`Canteen.ITA.SmallBusinessRollover.full_reinvestment`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L192), [`Canteen.ITA.SmallBusinessRollover.acquiredAt`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L114), [`Canteen.ITA.SmallBusinessRollover.deemedActive`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L117), [`Canteen.ITA.SmallBusinessRollover.ownedDays`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L123), [`Canteen.ITA.SmallBusinessRollover.primarilyInCanada`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L126), [`Canteen.ITA.SmallBusinessRollover.replacementTCP`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L162), [`Canteen.ITA.SmallBusinessRollover.anti_avoidance`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L197), [`Canteen.ITA.SmallBusinessRollover.excluded_corp`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L201), [`Canteen.ITA.SmallBusinessRollover.tcp_expires`](../../Canteen/ITA/S44_1/SmallBusinessRollover.lean#L205)

### R67. Personal-use property: the $1,000 rule

**Status:** proven · **Citation:** ITA 46(1)-(5)

On a disposition of personal-use property, its cost and the proceeds are each at least $1,000 (a part takes its share of the $1,000), and properties ordinarily sold as a set, sold piecemeal to one buyer or group, are one property; not for excluded property given to a charity. A gain or loss on a share or interest is what it would have been but for a fall in value of the entity's personal-use property. Proven: no gain or loss below the floor, the floor never lowers the cost or the proceeds, and such a fall never enlarges a loss or shrinks a gain.

**Lean:** [`Canteen.ITA.PersonalUse.apply`](../../Canteen/ITA/S46/PersonalUse.lean#L31), [`Canteen.ITA.PersonalUse.applyPart`](../../Canteen/ITA/S46/PersonalUse.lean#L38), [`Canteen.ITA.PersonalUse.set`](../../Canteen/ITA/S46/PersonalUse.lean#L53), [`Canteen.ITA.PersonalUse.applyPiece`](../../Canteen/ITA/S46/PersonalUse.lean#L66), [`Canteen.ITA.PersonalUse.below_floor`](../../Canteen/ITA/S46/PersonalUse.lean#L84), [`Canteen.ITA.PersonalUse.never_lower`](../../Canteen/ITA/S46/PersonalUse.lean#L89), [`Canteen.ITA.PersonalUse.withoutDecrease`](../../Canteen/ITA/S46/PersonalUse.lean#L78), [`Canteen.ITA.PersonalUse.decrease_loss_le`](../../Canteen/ITA/S46/PersonalUse.lean#L99), [`Canteen.ITA.PersonalUse.decrease_excess_ge`](../../Canteen/ITA/S46/PersonalUse.lean#L107)

### R68. Employee stock options

**Status:** proven · **Citation:** ITA 7(1)(a), (1.1); 110(1)(d), (d.1); 53(1)(j)

Securities acquired under an employee option are a benefit of their value less what was paid, in the year acquired (or, for an arm's length employee of a CCPC, the year sold); half is deducted if the share is a prescribed, qualified share priced at no less than its value at grant, or (for a CCPC share) kept two years; the benefit is added to the share's cost. Proven: never more than half deducted, and the share costs its value.

**Lean:** [`Canteen.ITA.StockOptions.benefit`](../../Canteen/ITA/S7/StockOptions.lean#L47), [`Canteen.ITA.StockOptions.inclusionYear`](../../Canteen/ITA/S7/StockOptions.lean#L50), [`Canteen.ITA.StockOptions.deduction`](../../Canteen/ITA/S7/StockOptions.lean#L62), [`Canteen.ITA.StockOptions.adjustedCostBase`](../../Canteen/ITA/S7/StockOptions.lean#L65), [`Canteen.ITA.StockOptions.deduction_le`](../../Canteen/ITA/S7/StockOptions.lean#L82), [`Canteen.ITA.StockOptions.cost_is_value`](../../Canteen/ITA/S7/StockOptions.lean#L88)

### R69. A corporation's charitable gifts

**Status:** proven · **Citation:** ITA 110.1(1)(a), (c), (d), (1.1), (1.2)

A corporation deducts its gifts of the year and the five before, up to the lesser of its income and 75% of it plus 25% of the gains on gifts (and recapture on gifted property); the rest carries forward. Proven: never more than income, no more than 75% of it without gains on gifts, and deducted plus carried is what was available.

**Lean:** [`Canteen.ITA.CorporateDonations.limit`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L77), [`Canteen.ITA.CorporateDonations.deduction`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L84), [`Canteen.ITA.CorporateDonations.carriedForward`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L87), [`Canteen.ITA.CorporateDonations.deduction_le_income`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L103), [`Canteen.ITA.CorporateDonations.three_quarters`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L110), [`Canteen.ITA.CorporateDonations.uncapped`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L72), [`Canteen.ITA.CorporateDonations.uncapped_le`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L107), [`Canteen.ITA.CorporateDonations.charitable_le_income`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L99), [`Canteen.ITA.CorporateDonations.afterControl`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L58), [`Canteen.ITA.CorporateDonations.control_cuts_off`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L122), [`Canteen.ITA.CorporateDonations.deducted_plus_carried`](../../Canteen/ITA/S110_1/CorporateDonations.lean#L118)

### R71. Non-capital losses

**Status:** proven · **Citation:** ITA 111(1)(a), (3), (8)

A year's non-capital loss is its losses from business and property, the 112(1) and other listed deductions and (until the eleventh year after) its allowable business investment loss, over its 3(c) amount. It is deducted in the 20 following years or the 3 before, oldest losses first. Proven: a claim takes the lesser of itself and the losses available, a later loss is used only once an earlier one is used up, and a loss of the same year or more than 20 years old cannot be deducted.

**Lean:** [`Canteen.ITA.NonCapitalLoss.amount`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L56), [`Canteen.ITA.NonCapitalLoss.amountAt`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L53), [`Canteen.ITA.NonCapitalLoss.queue`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L78), [`Canteen.ITA.NonCapitalLoss.deduction`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L88), [`Canteen.ITA.NonCapitalLoss.remaining`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L91), [`Canteen.ITA.NonCapitalLoss.deduction_eq`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L114), [`Canteen.ITA.NonCapitalLoss.deduction_le_claim`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L117), [`Canteen.ITA.NonCapitalLoss.deduction_le_available`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L121), [`Canteen.ITA.NonCapitalLoss.earlier_first`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L130), [`Canteen.ITA.NonCapitalLoss.not_same_year`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L139), [`Canteen.ITA.NonCapitalLoss.expired`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L143), [`Canteen.ITA.NonCapitalLoss.no_losses`](../../Canteen/ITA/S111/NonCapitalLoss.lean#L149)

### R72. The business limit

**Status:** proven · **Citation:** ITA 125(2), (3), (5)(b), (5.1)

The business limit is $500,000, shared by agreement among associated CCPCs (nil without one, or if the shares exceed 100%, or for a third corporation electing under 256(2)), prorated for a year under 51 weeks, and reduced by the greater of the grind for taxable capital over $10 million and 5 times the group's adjusted aggregate investment income over $50,000. Proven: never more than the shared limit, nil from $150,000 of investment income or $50 million of capital, and no reduction below both thresholds.

**Lean:** [`Canteen.ITA.BusinessLimit.shared`](../../Canteen/ITA/S125/BusinessLimit.lean#L58), [`Canteen.ITA.BusinessLimit.prorated`](../../Canteen/ITA/S125/BusinessLimit.lean#L66), [`Canteen.ITA.BusinessLimit.capitalReduction`](../../Canteen/ITA/S125/BusinessLimit.lean#L69), [`Canteen.ITA.BusinessLimit.investmentReduction`](../../Canteen/ITA/S125/BusinessLimit.lean#L72), [`Canteen.ITA.BusinessLimit.limit`](../../Canteen/ITA/S125/BusinessLimit.lean#L75), [`Canteen.ITA.BusinessLimit.shared_le`](../../Canteen/ITA/S125/BusinessLimit.lean#L92), [`Canteen.ITA.BusinessLimit.limit_le`](../../Canteen/ITA/S125/BusinessLimit.lean#L107), [`Canteen.ITA.BusinessLimit.investment_grind_full`](../../Canteen/ITA/S125/BusinessLimit.lean#L124), [`Canteen.ITA.BusinessLimit.capital_grind_full`](../../Canteen/ITA/S125/BusinessLimit.lean#L132), [`Canteen.ITA.BusinessLimit.no_grind`](../../Canteen/ITA/S125/BusinessLimit.lean#L141)

### R73. Associated corporations

**Status:** proven · **Citation:** ITA 256(1), (1.1), (1.2), (1.3), (1.4), (1.5), (2), (2.1), (5.1) · **Uses:** R4

Two corporations are associated if one controls the other, the same person or group controls both (a group including any group of shareholders of both whose members control them), or they are controlled by related persons or related groups one of whom owns at least 25% of a class (not a specified class) of the other or of each, counting shares held through corporations, partnerships and trusts, rights to acquire shares (and to have others' redeemed), and a minor child's shares; or if kept separate mainly to reduce tax. De facto control counts. Two corporations each associated with a third are associated (for section 125, only through a CCPC that has not elected; an electing third has no business limit). Proven: a corporation that controls another is associated with it, two corporations with the same controller are associated, and uncontrolled corporations are not (but for 256(2.1)).

**Lean:** [`Canteen.ITA.Associated.paraA`](../../Canteen/ITA/S256/Associated.lean#L200), [`Canteen.ITA.Associated.paraB`](../../Canteen/ITA/S256/Associated.lean#L204), [`Canteen.ITA.Associated.paraC`](../../Canteen/ITA/S256/Associated.lean#L211), [`Canteen.ITA.Associated.paraD`](../../Canteen/ITA/S256/Associated.lean#L226), [`Canteen.ITA.Associated.paraE`](../../Canteen/ITA/S256/Associated.lean#L228), [`Canteen.ITA.Associated.associated`](../../Canteen/ITA/S256/Associated.lean#L238), [`Canteen.ITA.Associated.associatedWithAny`](../../Canteen/ITA/S256/Associated.lean#L283), [`Canteen.ITA.Associated.controls_other`](../../Canteen/ITA/S256/Associated.lean#L310), [`Canteen.ITA.Associated.same_controller`](../../Canteen/ITA/S256/Associated.lean#L321), [`Canteen.ITA.Associated.uncontrolled`](../../Canteen/ITA/S256/Associated.lean#L334), [`Canteen.ITA.Associated.shareOf`](../../Canteen/ITA/S256/Associated.lean#L147), [`Canteen.ITA.Associated.classBp`](../../Canteen/ITA/S256/Associated.lean#L159), [`Canteen.ITA.Associated.ownedBp`](../../Canteen/ITA/S256/Associated.lean#L172), [`Canteen.ITA.Associated.minorsOf`](../../Canteen/ITA/S256/Associated.lean#L179), [`Canteen.ITA.Associated.Group.associatedWith`](../../Canteen/ITA/S256/Associated.lean#L270), [`Canteen.ITA.Associated.Group.electedNil`](../../Canteen/ITA/S256/Associated.lean#L274), [`Canteen.ITA.Associated.Group.direct_associated`](../../Canteen/ITA/S256/Associated.lean#L277)

### R74. Meals and entertainment

**Status:** proven · **Citation:** ITA 67.1

An amount for food, beverages or entertainment is deemed to be 50% of the lesser of what was paid and a reasonable amount (a long-haul truck driver's road meals, 80%), except where the business sells them, for a charity fundraiser, when billed to a client, as a taxable benefit, at a remote site or camp, or for up to six staff events a year; a conference fee that does not identify its food part includes $50 of food a day. Proven: never more than was paid, half without an exception, and a seventh staff event loses the exception.

**Lean:** [`Canteen.ITA.MealsEntertainment.specifiedPercentage`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L79), [`Canteen.ITA.MealsEntertainment.Expense.deemed`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L96), [`Canteen.ITA.MealsEntertainment.Conference.deemed`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L113), [`Canteen.ITA.MealsEntertainment.deductible`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L125), [`Canteen.ITA.MealsEntertainment.Expense.deemed_le`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L153), [`Canteen.ITA.MealsEntertainment.Expense.half`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L163), [`Canteen.ITA.MealsEntertainment.Expense.seventh_event`](../../Canteen/ITA/S67_1/MealsEntertainment.lean#L168)

### R75. Financing expenses

**Status:** proven · **Citation:** ITA 20(1)(e), (e.1), (f)

The costs of issuing shares or of borrowing for a business or property are deducted at 20% a year (prorated for a short year), up to what is left; when the debt is repaid at arm's length, the rest. Annual standby and similar fees are deducted in their year. Principal, interest and profit-based amounts are excluded. A partnership that ceases passes what is left to its members by value. A discount on the taxpayer's own debt is deducted as the principal is paid: in full if issued at 97% or more at a yield within 4/3 of the stipulated interest, otherwise half. Proven: never more than what is left, a fifth in a full year, a discount deduction never more than what was paid or the discount, and a member's share never more than the whole.

**Lean:** [`Canteen.ITA.FinancingExpenses.Expense.deduction`](../../Canteen/ITA/S20/FinancingExpenses.lean#L75), [`Canteen.ITA.FinancingExpenses.Expense.schedule`](../../Canteen/ITA/S20/FinancingExpenses.lean#L79), [`Canteen.ITA.FinancingExpenses.Fee.deduction`](../../Canteen/ITA/S20/FinancingExpenses.lean#L94), [`Canteen.ITA.FinancingExpenses.deduction`](../../Canteen/ITA/S20/FinancingExpenses.lean#L141), [`Canteen.ITA.FinancingExpenses.Expense.deduction_le_remaining`](../../Canteen/ITA/S20/FinancingExpenses.lean#L168), [`Canteen.ITA.FinancingExpenses.Expense.full_year`](../../Canteen/ITA/S20/FinancingExpenses.lean#L177), [`Canteen.ITA.FinancingExpenses.Obligation.shallow`](../../Canteen/ITA/S20/FinancingExpenses.lean#L115), [`Canteen.ITA.FinancingExpenses.Obligation.discountPaid`](../../Canteen/ITA/S20/FinancingExpenses.lean#L118), [`Canteen.ITA.FinancingExpenses.Obligation.deduction`](../../Canteen/ITA/S20/FinancingExpenses.lean#L121), [`Canteen.ITA.FinancingExpenses.expenseDeduction`](../../Canteen/ITA/S20/FinancingExpenses.lean#L138), [`Canteen.ITA.FinancingExpenses.memberShare`](../../Canteen/ITA/S20/FinancingExpenses.lean#L144), [`Canteen.ITA.FinancingExpenses.Obligation.deduction_le_paid`](../../Canteen/ITA/S20/FinancingExpenses.lean#L182), [`Canteen.ITA.FinancingExpenses.Obligation.deduction_le_discount`](../../Canteen/ITA/S20/FinancingExpenses.lean#L190), [`Canteen.ITA.FinancingExpenses.ceased_nil`](../../Canteen/ITA/S20/FinancingExpenses.lean#L199), [`Canteen.ITA.FinancingExpenses.memberShare_le`](../../Canteen/ITA/S20/FinancingExpenses.lean#L202)

### R76. Work space in the home

**Status:** proven · **Citation:** ITA 18(12); 8(13)

A home work space is deductible only if it is the principal place of business (or where an employee principally works), or used exclusively and regularly for meeting clients; then at most the income from the business or employment, the rest carried forward. Proven: it never creates a loss, nothing is lost while the space qualifies, and an unqualified space gives nothing.

**Lean:** [`Canteen.ITA.WorkSpace.eligible`](../../Canteen/ITA/S18/WorkSpace.lean#L48), [`Canteen.ITA.WorkSpace.deduction`](../../Canteen/ITA/S18/WorkSpace.lean#L52), [`Canteen.ITA.WorkSpace.carriedForward`](../../Canteen/ITA/S18/WorkSpace.lean#L54), [`Canteen.ITA.WorkSpace.deduction_le_income`](../../Canteen/ITA/S18/WorkSpace.lean#L77), [`Canteen.ITA.WorkSpace.nothing_lost`](../../Canteen/ITA/S18/WorkSpace.lean#L83), [`Canteen.ITA.WorkSpace.not_eligible`](../../Canteen/ITA/S18/WorkSpace.lean#L88)

### R77. Doubtful and bad debts

**Status:** proven · **Citation:** ITA 12(1)(d), (i); 20(1)(l)(i), (p)(i)

A business deducts a reasonable reserve for doubtful debts it has included in income, and adds it back the next year; debts established to be bad are deducted, and amounts later recovered on them included. Proven: a reserve never exceeds the debt, no debt is both reserved and written off, a debt never included in income gives neither, and the reserve reverses the next year.

**Lean:** [`Canteen.ITA.DoubtfulDebts.reserve`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L52), [`Canteen.ITA.DoubtfulDebts.badDebts`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L53), [`Canteen.ITA.DoubtfulDebts.inclusions`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L55), [`Canteen.ITA.DoubtfulDebts.net`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L57), [`Canteen.ITA.DoubtfulDebts.Receivable.reserve_le`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L77), [`Canteen.ITA.DoubtfulDebts.Receivable.not_both`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L82), [`Canteen.ITA.DoubtfulDebts.Receivable.not_included`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L87), [`Canteen.ITA.DoubtfulDebts.reverses`](../../Canteen/ITA/S20/DoubtfulDebts.lean#L91)

### R78. Amounts received in advance

**Status:** proven · **Citation:** ITA 12(1)(a), (e)(i); 20(1)(m)

Amounts received for goods or services not yet delivered are income when received, less a reasonable reserve for what remains after the year, which comes back into income the next year. Proven: the reserve never exceeds the advances, and over the two years an advance is income exactly once.

**Lean:** [`Canteen.ITA.AdvancePayments.included`](../../Canteen/ITA/S20/AdvancePayments.lean#L53), [`Canteen.ITA.AdvancePayments.reserve`](../../Canteen/ITA/S20/AdvancePayments.lean#L55), [`Canteen.ITA.AdvancePayments.net`](../../Canteen/ITA/S20/AdvancePayments.lean#L57), [`Canteen.ITA.AdvancePayments.Advance.reserve_le`](../../Canteen/ITA/S20/AdvancePayments.lean#L70), [`Canteen.ITA.AdvancePayments.reserve_le`](../../Canteen/ITA/S20/AdvancePayments.lean#L75), [`Canteen.ITA.AdvancePayments.two_years`](../../Canteen/ITA/S20/AdvancePayments.lean#L82)

### R79. The reserve for unpaid amounts on property sold

**Status:** proven · **Citation:** ITA 20(1)(n); 20(8); 12(1)(e)(ii)

When property sold in the course of a business is paid for over two years or more, a reasonable reserve for the profit in the unpaid part is deducted, and added back the next year; never for a sale more than 36 months before the year end, to a related corporation or partnership, or by an exempt or non-resident taxpayer. Proven: never more than the profit, and none after 36 months.

**Lean:** [`Canteen.ITA.InstalmentSales.Sale.longTerm`](../../Canteen/ITA/S20/InstalmentSales.lean#L54), [`Canteen.ITA.InstalmentSales.Sale.tooOld`](../../Canteen/ITA/S20/InstalmentSales.lean#L57), [`Canteen.ITA.InstalmentSales.Sale.reserve`](../../Canteen/ITA/S20/InstalmentSales.lean#L66), [`Canteen.ITA.InstalmentSales.reserve`](../../Canteen/ITA/S20/InstalmentSales.lean#L69), [`Canteen.ITA.InstalmentSales.net`](../../Canteen/ITA/S20/InstalmentSales.lean#L71), [`Canteen.ITA.InstalmentSales.Sale.reserve_le_profit`](../../Canteen/ITA/S20/InstalmentSales.lean#L87), [`Canteen.ITA.InstalmentSales.Sale.none_after_three_years`](../../Canteen/ITA/S20/InstalmentSales.lean#L92)

### R80. Prepaid expenses

**Status:** proven · **Citation:** ITA 18(9)(a), (b)

An amount paid for services, interest, taxes, rent, royalties or insurance for a period after the year is deducted day by day in the years it relates to (prepaid interest of a corporation, partnership or trust excepted). Proven: no year's share exceeds the amount, and a period within the year is deducted in full.

**Lean:** [`Canteen.ITA.PrepaidExpenses.Outlay.share`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L56), [`Canteen.ITA.PrepaidExpenses.Outlay.upTo`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L59), [`Canteen.ITA.PrepaidExpenses.Outlay.deduction`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L63), [`Canteen.ITA.PrepaidExpenses.deduction`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L80), [`Canteen.ITA.PrepaidExpenses.Outlay.share_le`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L91), [`Canteen.ITA.PrepaidExpenses.Outlay.within`](../../Canteen/ITA/S18/PrepaidExpenses.lean#L99)

### R81. Thin capitalization

**Status:** proven · **Citation:** ITA 18(4); 18(5) "equity amount"; 212(2); 214(16)(a), (17)(a)

A Canadian corporation cannot deduct the part of its interest on debts to specified non-residents that corresponds to the average debt over 1.5 times its equity (retained earnings at the start of the year, and the average contributed surplus and paid-up capital from specified non-resident shareholders); the interest denied is a dividend to the non-resident, for Part XIII withholding. Proven: never more than the interest, nothing within the 1.5 to 1 ratio, and a treaty rate under 25% withholds less.

**Lean:** [`Canteen.ITA.ThinCapitalization.averageDebt`](../../Canteen/ITA/S18/ThinCapitalization.lean#L59), [`Canteen.ITA.ThinCapitalization.equityAmount`](../../Canteen/ITA/S18/ThinCapitalization.lean#L62), [`Canteen.ITA.ThinCapitalization.excessDebt`](../../Canteen/ITA/S18/ThinCapitalization.lean#L65), [`Canteen.ITA.ThinCapitalization.denied`](../../Canteen/ITA/S18/ThinCapitalization.lean#L68), [`Canteen.ITA.ThinCapitalization.deemedDividend`](../../Canteen/ITA/S18/ThinCapitalization.lean#L73), [`Canteen.ITA.ThinCapitalization.partXIII`](../../Canteen/ITA/S18/ThinCapitalization.lean#L77), [`Canteen.ITA.ThinCapitalization.denied_le`](../../Canteen/ITA/S18/ThinCapitalization.lean#L99), [`Canteen.ITA.ThinCapitalization.within_ratio`](../../Canteen/ITA/S18/ThinCapitalization.lean#L105), [`Canteen.ITA.ThinCapitalization.treaty_le`](../../Canteen/ITA/S18/ThinCapitalization.lean#L110)

### R82. Part XIII tax on management fees, interest and dividends

**Status:** proven · **Citation:** ITA 212(1)(a), (b), (2), (3), (4)

A non-resident pays 25% (or a lower treaty rate) on dividends from a Canadian corporation, and on interest that is paid to a non-arm's length person and not fully exempt, or is participating debt interest, and on management fees other than reasonable amounts for arm's length services in the ordinary course of the non-resident's business or reimbursing specific expenses. Proven: never more than 25%, arm's length interest that is not participating bears none, and neither does a reasonable ordinary-course fee.

**Lean:** [`Canteen.ITA.Withholding.Payment.taxable`](../../Canteen/ITA/S212/Withholding.lean#L61), [`Canteen.ITA.Withholding.Payment.rate`](../../Canteen/ITA/S212/Withholding.lean#L68), [`Canteen.ITA.Withholding.Payment.tax`](../../Canteen/ITA/S212/Withholding.lean#L80), [`Canteen.ITA.Withholding.tax`](../../Canteen/ITA/S212/Withholding.lean#L82), [`Canteen.ITA.Withholding.Payment.excluded`](../../Canteen/ITA/S212/Withholding.lean#L70), [`Canteen.ITA.Withholding.Payment.base`](../../Canteen/ITA/S212/Withholding.lean#L74), [`Canteen.ITA.Withholding.Payment.base_le`](../../Canteen/ITA/S212/Withholding.lean#L101), [`Canteen.ITA.Withholding.Payment.tax_le`](../../Canteen/ITA/S212/Withholding.lean#L108), [`Canteen.ITA.Withholding.arms_length_interest`](../../Canteen/ITA/S212/Withholding.lean#L111), [`Canteen.ITA.Withholding.ordinary_course_fee`](../../Canteen/ITA/S212/Withholding.lean#L116)

### R83. A non-resident's rent: Part XIII or the 216 election

**Status:** proven · **Citation:** ITA 212(1)(d); 216(1); 120(1); 118.94 · **Uses:** R41, R56

A non-resident individual's rent from Canadian real property bears 25% of the gross under Part XIII, or, on electing, Part I tax on the net income at the year's rates, plus 48% for income not earned in a province, without personal credits unless substantially all income is earned in Canada. Proven: no net income, no tax on electing.

**Lean:** [`Canteen.ITA.RentalElection.partXIII`](../../Canteen/ITA/S216/RentalElection.lean#L39), [`Canteen.ITA.RentalElection.credits`](../../Canteen/ITA/S216/RentalElection.lean#L42), [`Canteen.ITA.RentalElection.basicTax`](../../Canteen/ITA/S216/RentalElection.lean#L45), [`Canteen.ITA.RentalElection.surtax`](../../Canteen/ITA/S216/RentalElection.lean#L48), [`Canteen.ITA.RentalElection.electedTax`](../../Canteen/ITA/S216/RentalElection.lean#L51), [`Canteen.ITA.RentalElection.saving`](../../Canteen/ITA/S216/RentalElection.lean#L54), [`Canteen.ITA.RentalElection.no_net_income`](../../Canteen/ITA/S216/RentalElection.lean#L68)

### R85. Taxable Canadian property

**Status:** proven · **Citation:** ITA 248(1) "taxable Canadian property" (a) to (f)

Canadian real property and Canadian business property are taxable Canadian property; so is an unlisted share or a partnership or trust interest that drew more than half its value from Canadian real, resource or timber property at any time in the last 60 months, and a listed share if at the same time the taxpayer's non-arm's length group also held 25% of the class; and options on any of them. Proven: an unlisted share at 50% or less throughout is not, a listed share held under 25% throughout is not, and an option follows what it is over.

**Lean:** [`Canteen.ITA.TaxableCanadianProperty.Property.isTCP`](../../Canteen/ITA/S248/TaxableCanadianProperty.lean#L55), [`Canteen.ITA.TaxableCanadianProperty.unlisted_below_half`](../../Canteen/ITA/S248/TaxableCanadianProperty.lean#L85), [`Canteen.ITA.TaxableCanadianProperty.listed_small_holding`](../../Canteen/ITA/S248/TaxableCanadianProperty.lean#L90), [`Canteen.ITA.TaxableCanadianProperty.option_iff`](../../Canteen/ITA/S248/TaxableCanadianProperty.lean#L95)

### R84. Buying from a non-resident

**Status:** proven · **Citation:** ITA 116(5), (5.01), (5.3) · **Uses:** R85

A purchaser of taxable Canadian property from a non-resident must remit 25% of the cost over any certificate limit (50% for depreciable, resource and similar property), unless it had no reason after reasonable inquiry to think the vendor non-resident, the property is treaty-protected with notice given, or a 116(4) certificate was issued. Proven: never more than half the cost, and nothing when the certificate covers it.

**Lean:** [`Canteen.ITA.Purchaser.Purchase.rate`](../../Canteen/ITA/S116/Purchaser.lean#L61), [`Canteen.ITA.Purchaser.Purchase.notTCP`](../../Canteen/ITA/S116/Purchaser.lean#L63), [`Canteen.ITA.Purchaser.Purchase.excepted`](../../Canteen/ITA/S116/Purchaser.lean#L66), [`Canteen.ITA.Purchaser.Purchase.liability`](../../Canteen/ITA/S116/Purchaser.lean#L69), [`Canteen.ITA.Purchaser.Purchase.liability_le`](../../Canteen/ITA/S116/Purchaser.lean#L88), [`Canteen.ITA.Purchaser.Purchase.full_certificate`](../../Canteen/ITA/S116/Purchaser.lean#L95)

### R86. Becoming and ceasing to be resident

**Status:** proven · **Citation:** ITA 128.1(1)(b), (c); 128.1(4)(b), (c) · **Uses:** R8, R85

An individual who leaves Canada is deemed to have sold each property at its value and bought it back, except Canadian real and resource property, property of a business in Canada, excluded rights such as pensions and RRSPs, property brought to Canada by a short-term resident, and property elected on returning; the gains and losses are capital gains and losses of the year. An individual who arrives takes each property (other than taxable Canadian property, Canadian business property and excluded rights) at its value. Proven: excepted property keeps its cost, property deemed disposed of costs its value, Canadian real property is never deemed disposed of on leaving, and on arriving foreign property is stepped up while taxable Canadian property is not.

**Lean:** [`Canteen.ITA.Emigration.Holding.deemed`](../../Canteen/ITA/S128_1/Emigration.lean#L61), [`Canteen.ITA.Emigration.dispositions`](../../Canteen/ITA/S128_1/Emigration.lean#L65), [`Canteen.ITA.Emigration.Holding.costAfter`](../../Canteen/ITA/S128_1/Emigration.lean#L70), [`Canteen.ITA.Emigration.netTaxableGains`](../../Canteen/ITA/S128_1/Emigration.lean#L73), [`Canteen.ITA.Emigration.Holding.excepted_keeps_cost`](../../Canteen/ITA/S128_1/Emigration.lean#L89), [`Canteen.ITA.Emigration.Holding.deemed_cost`](../../Canteen/ITA/S128_1/Emigration.lean#L93), [`Canteen.ITA.Emigration.Holding.real_property`](../../Canteen/ITA/S128_1/Emigration.lean#L97), [`Canteen.ITA.Emigration.Arriving.deemed`](../../Canteen/ITA/S128_1/Emigration.lean#L118), [`Canteen.ITA.Emigration.Arriving.costOnArrival`](../../Canteen/ITA/S128_1/Emigration.lean#L121), [`Canteen.ITA.Emigration.Arriving.step_up`](../../Canteen/ITA/S128_1/Emigration.lean#L124), [`Canteen.ITA.Emigration.Arriving.tcp_keeps_cost`](../../Canteen/ITA/S128_1/Emigration.lean#L129)

### R88. Reversionary trusts

**Status:** proven · **Citation:** ITA 75(2), (3)

Where a resident trust holds property that may revert to the person who contributed it, pass as that person later decides, or not be sold without that person's consent, the income, losses and taxable gains from it are that person's while alive and resident, unless the trust is a registered plan or another 75(3) trust. Proven: each amount is either the contributor's or the trust's, and an excluded trust is never caught.

**Lean:** [`Canteen.ITA.ReversionaryTrust.applies`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L54), [`Canteen.ITA.ReversionaryTrust.toContributor`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L57), [`Canteen.ITA.ReversionaryTrust.toTrust`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L59), [`Canteen.ITA.ReversionaryTrust.split`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L78), [`Canteen.ITA.ReversionaryTrust.excluded_trust`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L82)

### R89. Distributions of trust property

**Status:** proven · **Citation:** ITA 107(2), (2.1), (4.1) · **Uses:** R88

A personal trust that distributes property to a beneficiary for a capital interest does so at its cost, the beneficiary taking that cost (bumped for a capital interest bought for more than its cost amount); but where 75(2) applied to the trust's property and the beneficiary is not the contributor or the contributor's spouse, the distribution is at value. Proven: no gain on a rollover, value both ways when 107(4.1) applies, and a distribution back to the contributor is never caught.

**Lean:** [`Canteen.ITA.TrustDistribution.Distribution.tainted`](../../Canteen/ITA/S107/TrustDistribution.lean#L51), [`Canteen.ITA.TrustDistribution.Distribution.rollover`](../../Canteen/ITA/S107/TrustDistribution.lean#L54), [`Canteen.ITA.TrustDistribution.Distribution.trustGain`](../../Canteen/ITA/S107/TrustDistribution.lean#L62), [`Canteen.ITA.TrustDistribution.Distribution.beneficiaryCost`](../../Canteen/ITA/S107/TrustDistribution.lean#L65), [`Canteen.ITA.TrustDistribution.Distribution.interestProceeds`](../../Canteen/ITA/S107/TrustDistribution.lean#L69), [`Canteen.ITA.TrustDistribution.Distribution.no_gain_on_rollover`](../../Canteen/ITA/S107/TrustDistribution.lean#L85), [`Canteen.ITA.TrustDistribution.Distribution.tainted_at_value`](../../Canteen/ITA/S107/TrustDistribution.lean#L88), [`Canteen.ITA.TrustDistribution.Distribution.to_contributor`](../../Canteen/ITA/S107/TrustDistribution.lean#L92)

### R90. The 21-year rule

**Status:** proven · **Citation:** ITA 104(4)(a) to (c) · **Uses:** R8

A trust is deemed to sell its capital property (other than depreciable property) and land inventory at value, and buy it back, on its 21st anniversary and every 21 years after; a spousal, alter ego or joint trust on the life beneficiary's death and every 21 years after. Proven: an ordinary trust's first day is 21 years after its creation, there is no day before the first, and a spousal trust has none while the spouse lives.

**Lean:** [`Canteen.ITA.TwentyOneYear.firstDay`](../../Canteen/ITA/S104/TwentyOneYear.lean#L36), [`Canteen.ITA.TwentyOneYear.dayIn`](../../Canteen/ITA/S104/TwentyOneYear.lean#L41), [`Canteen.ITA.TwentyOneYear.dispositions`](../../Canteen/ITA/S104/TwentyOneYear.lean#L57), [`Canteen.ITA.TwentyOneYear.netTaxableGains`](../../Canteen/ITA/S104/TwentyOneYear.lean#L64), [`Canteen.ITA.TwentyOneYear.ordinary_first`](../../Canteen/ITA/S104/TwentyOneYear.lean#L74), [`Canteen.ITA.TwentyOneYear.none_before`](../../Canteen/ITA/S104/TwentyOneYear.lean#L79), [`Canteen.ITA.TwentyOneYear.life_interest_alive`](../../Canteen/ITA/S104/TwentyOneYear.lean#L82)

### R91. A trust's income paid to beneficiaries, and its tax

**Status:** proven · **Citation:** ITA 104(6)(b), (13)(a), (19), (21), (24); 122(1)(a), (1.1); 82(1); 121; 118.1(3); 120.2(1) · **Uses:** R22, R41, R43, R56

A trust deducts the income that became payable to beneficiaries (paid, or enforceable, in the year), and they include it; dividends and capital gains designated for a beneficiary keep their character, within the trust's totals and each beneficiary's share. What the trust keeps is taxed at 33%, or at the graduated rates for a graduated rate estate or qualified disability trust, with the gross-up and dividend tax credit on the dividends it keeps, the donation credit (every dollar over $200 at 33% for a flat-rate trust) and the recovery of earlier minimum tax. Proven: the deduction never exceeds the trust's income, the dividends designated never exceed what the trust received, and a trust that pays it all out pays no tax.

**Lean:** [`Canteen.ITA.TrustIncome.income`](../../Canteen/ITA/S104/TrustIncome.lean#L77), [`Canteen.ITA.TrustIncome.deduction`](../../Canteen/ITA/S104/TrustIncome.lean#L81), [`Canteen.ITA.TrustIncome.retained`](../../Canteen/ITA/S104/TrustIncome.lean#L84), [`Canteen.ITA.TrustIncome.dividendsTo`](../../Canteen/ITA/S104/TrustIncome.lean#L101), [`Canteen.ITA.TrustIncome.gainsTo`](../../Canteen/ITA/S104/TrustIncome.lean#L102), [`Canteen.ITA.TrustIncome.shares`](../../Canteen/ITA/S104/TrustIncome.lean#L154), [`Canteen.ITA.TrustIncome.keptDividends`](../../Canteen/ITA/S104/TrustIncome.lean#L105), [`Canteen.ITA.TrustIncome.grossUp`](../../Canteen/ITA/S104/TrustIncome.lean#L112), [`Canteen.ITA.TrustIncome.amountTaxable`](../../Canteen/ITA/S104/TrustIncome.lean#L115), [`Canteen.ITA.TrustIncome.donationCredit`](../../Canteen/ITA/S104/TrustIncome.lean#L126), [`Canteen.ITA.TrustIncome.minimumTaxRecovery`](../../Canteen/ITA/S104/TrustIncome.lean#L137), [`Canteen.ITA.TrustIncome.tax`](../../Canteen/ITA/S104/TrustIncome.lean#L142), [`Canteen.ITA.TrustIncome.deduction_le_income`](../../Canteen/ITA/S104/TrustIncome.lean#L169), [`Canteen.ITA.TrustIncome.allowDividends_le`](../../Canteen/ITA/S104/TrustIncome.lean#L173), [`Canteen.ITA.TrustIncome.all_out`](../../Canteen/ITA/S104/TrustIncome.lean#L181)

### R92. The Home Buyers' Plan

**Status:** proven · **Citation:** ITA 146.01(1), (3) to (6)

A first-time buyer may withdraw up to $60,000 a year from an RRSP for a home, starting from a nil balance, and repays it over 15 years: each year's requirement is the balance over the years left, and what is not repaid is income; the balance is income on emigration (less what is repaid within 60 days) or death. Proven: repaying what is required includes nothing, and in the fifteenth year the whole balance is required.

**Lean:** [`Canteen.ITA.HomeBuyersPlan.withinLimit`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L36), [`Canteen.ITA.HomeBuyersPlan.required`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L44), [`Canteen.ITA.HomeBuyersPlan.inclusion`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L39), [`Canteen.ITA.HomeBuyersPlan.schedule`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L47), [`Canteen.ITA.HomeBuyersPlan.onEmigration`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L61), [`Canteen.ITA.HomeBuyersPlan.onDeath`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L64), [`Canteen.ITA.HomeBuyersPlan.repaid`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L69), [`Canteen.ITA.HomeBuyersPlan.last_year`](../../Canteen/ITA/S146_01/HomeBuyersPlan.lean#L73)

### R93. The First Home Savings Account deduction

**Status:** proven · **Citation:** ITA 146.6(1), (5)

Each year's FHSA limit is the lesser of the year's contributions (with last year's excess) and $8,000 plus up to $8,000 of unused room carried forward; contributions within the limits are deducted, when the holder chooses, up to $40,000 in all. Proven: a year's limit is at most $16,000, and the deductions in all at most $40,000.

**Lean:** [`Canteen.ITA.FirstHomeSavings.carryforward`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L43), [`Canteen.ITA.FirstHomeSavings.available`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L46), [`Canteen.ITA.FirstHomeSavings.step`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L49), [`Canteen.ITA.FirstHomeSavings.limits`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L63), [`Canteen.ITA.FirstHomeSavings.deductions`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L64), [`Canteen.ITA.FirstHomeSavings.carryforward_le`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L75), [`Canteen.ITA.FirstHomeSavings.limit_le`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L81), [`Canteen.ITA.FirstHomeSavings.deducted_le`](../../Canteen/ITA/S146_6/FirstHomeSavings.lean#L86)

### R95. The RRIF minimum amount

**Status:** proven · **Citation:** ITA 146.3(1) "minimum amount"; ITR 7308(3), (4)

A RRIF must pay out at least its value at the start of the year times a factor: 1/(90 - age) before 71, then the Regulation 7308 table, from 5.28% at 71 to 20% at 95 and after; nothing in the year it is set up. Proven: never more than a fifth of the fund.

**Lean:** [`Canteen.ITA.RRIFMinimum.tableFactor`](../../Canteen/ITA/S146_3/RRIFMinimum.lean#L23), [`Canteen.ITA.RRIFMinimum.minimum`](../../Canteen/ITA/S146_3/RRIFMinimum.lean#L45), [`Canteen.ITA.RRIFMinimum.tableFactor_le`](../../Canteen/ITA/S146_3/RRIFMinimum.lean#L62), [`Canteen.ITA.RRIFMinimum.minimum_le`](../../Canteen/ITA/S146_3/RRIFMinimum.lean#L68)

### R96. Capital cost allowance

**Status:** proven · **Citation:** ITR 1100(1)(a), (2)

The most a taxpayer may claim for a class is its rate of the undepreciated capital cost, adjusted by the half-year rule (half the year's net additions off) and, for accelerated investment incentive property of the general classes available before 2024, half of it added (after 2023, neither). Proven: the half-year rule halves a new addition's claim, and the claim never exceeds the adjusted UCC.

**Lean:** [`Canteen.ITA.CapitalCostAllowance.rate`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L26), [`Canteen.ITA.CapitalCostAllowance.ClassYear.a`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L63), [`Canteen.ITA.CapitalCostAllowance.ClassYear.adjusted`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L70), [`Canteen.ITA.CapitalCostAllowance.ClassYear.maximum`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L73), [`Canteen.ITA.CapitalCostAllowance.ClassYear.closing`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L80), [`Canteen.ITA.CapitalCostAllowance.half_year`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L93), [`Canteen.ITA.CapitalCostAllowance.maximum_le`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L98), [`Canteen.ITA.CapitalCostAllowance.short_le`](../../Canteen/ITA/S13/CapitalCostAllowance.lean#L107)

### R97. Passenger vehicle limits

**Status:** proven · **Citation:** ITA 13(7)(g), (i); 67.2; 67.3; ITR 7307

A passenger vehicle's capital cost is capped at the prescribed amount for its year ($38,000 after 2024, $61,000 for a zero-emission vehicle, each plus sales taxes); interest on the loan at $300 or $350 per 30 days; lease charges at the lesser of the monthly limit and the charges scaled by the cost limit over 85% of the list price. Proven: never more than the cost or the charges, and a vehicle under the limit keeps its cost.

**Lean:** [`Canteen.ITA.PassengerVehicles.costA`](../../Canteen/ITA/S13/PassengerVehicles.lean#L32), [`Canteen.ITA.PassengerVehicles.capitalCost`](../../Canteen/ITA/S13/PassengerVehicles.lean#L51), [`Canteen.ITA.PassengerVehicles.interest`](../../Canteen/ITA/S13/PassengerVehicles.lean#L55), [`Canteen.ITA.PassengerVehicles.Lease.paraC`](../../Canteen/ITA/S13/PassengerVehicles.lean#L78), [`Canteen.ITA.PassengerVehicles.Lease.paraD`](../../Canteen/ITA/S13/PassengerVehicles.lean#L82), [`Canteen.ITA.PassengerVehicles.Lease.deductible`](../../Canteen/ITA/S13/PassengerVehicles.lean#L88), [`Canteen.ITA.PassengerVehicles.capitalCost_le`](../../Canteen/ITA/S13/PassengerVehicles.lean#L99), [`Canteen.ITA.PassengerVehicles.Lease.deductible_le`](../../Canteen/ITA/S13/PassengerVehicles.lean#L101), [`Canteen.ITA.PassengerVehicles.under_limit`](../../Canteen/ITA/S13/PassengerVehicles.lean#L103)

### R98. The prescribed rate of interest

**Status:** proven · **Citation:** ITR 4301

The prescribed rate for a quarter is the mean of the three-month Treasury Bill auction yields in the first month of the quarter before, rounded up to a whole percent; 4% more on amounts owed to the Receiver General, and 2% more (nil for a corporation) on refunds. Proven: the rate is always a whole percent, and the rate on amounts owed is always 4% above it.

**Lean:** [`Canteen.ITA.PrescribedRate.base`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L23), [`Canteen.ITA.PrescribedRate.general`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L31), [`Canteen.ITA.PrescribedRate.owing`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L34), [`Canteen.ITA.PrescribedRate.refund`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L37), [`Canteen.ITA.PrescribedRate.whole`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L46), [`Canteen.ITA.PrescribedRate.owing_spread`](../../Canteen/ITA/Reg4301/PrescribedRate.lean#L52)

### R99. The Canada workers benefit

**Status:** proven · **Citation:** ITA 122.7(2), (3); 117.1(1)(q), (r) · **Uses:** R56

A low-income worker is credited 27% of working income over $3,000, up to a maximum ($1,633 single, $2,813 family in 2025), less 15% of adjusted net income over a threshold; with the disability credit, a supplement too. The Act's 2021 amounts are indexed from the CPI. Proven: never more than the maximum, and nothing without working income over $3,000.

**Lean:** [`Canteen.ITA.WorkersBenefit.amount`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L38), [`Canteen.ITA.WorkersBenefit.paraA`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L56), [`Canteen.ITA.WorkersBenefit.paraB`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L61), [`Canteen.ITA.WorkersBenefit.benefit`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L66), [`Canteen.ITA.WorkersBenefit.supplement`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L69), [`Canteen.ITA.WorkersBenefit.benefit_le_max`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L92), [`Canteen.ITA.WorkersBenefit.low_working_income`](../../Canteen/ITA/S122_7/WorkersBenefit.lean#L95)

### R100. The GST/HST credit

**Status:** proven · **Citation:** ITA 122.5(3), (4); 117.1(1)(m) · **Uses:** R56

A lower-income individual is paid, quarterly from July of the next year, a credit for the individual, a spouse and each dependant (with a single supplement phased in over a low income), less 5% of the family's adjusted income over a threshold; the amounts are indexed. Proven: never more than A.

**Lean:** [`Canteen.ITA.GstCredit.amount`](../../Canteen/ITA/S122_5/GstCredit.lean#L34), [`Canteen.ITA.GstCredit.paraA`](../../Canteen/ITA/S122_5/GstCredit.lean#L52), [`Canteen.ITA.GstCredit.paraB`](../../Canteen/ITA/S122_5/GstCredit.lean#L63), [`Canteen.ITA.GstCredit.annual`](../../Canteen/ITA/S122_5/GstCredit.lean#L66), [`Canteen.ITA.GstCredit.quarterly`](../../Canteen/ITA/S122_5/GstCredit.lean#L69), [`Canteen.ITA.GstCredit.annual_le`](../../Canteen/ITA/S122_5/GstCredit.lean#L79)

### R101. Partnerships, the at-risk rules and a limited partner's negative cost

**Status:** proven · **Citation:** ITA 96(1), (2.1), (2.2); 111(1)(e); 53(1)(e); 53(2)(c); 40(3.1), (3.11), (3.12), (3.2); 98(1); 98.1(1)(c)

A partner includes its share of each of the partnership's incomes, losses and capital gains and losses; the interest's cost goes up by income (with whole capital gains) and contributions and down by losses and drawings (the period's own income and losses only after its end); a limited partner deducts losses only up to its at-risk amount, the rest a limited partnership loss; its negative cost at a period's end is a gain, later reversible as a loss; while the partnership winds up, any partner's negative cost is a gain (98(1)(c)), in place of 40(3.1), and so for a former member's residual interest (98.1(1)(c)). Proven: a limited partner's cost is never negative after 40(3.1), nor any partner's in a wind-up outside a professional partnership, a general partner outside a wind-up has no such gain, and deductible plus limited partnership loss is the share of losses.

**Lean:** [`Canteen.ITA.Partnership.Member.income`](../../Canteen/ITA/S96/Partnership.lean#L84), [`Canteen.ITA.Partnership.Member.taxableCapitalGains`](../../Canteen/ITA/S96/Partnership.lean#L87), [`Canteen.ITA.Partnership.Member.acbBefore`](../../Canteen/ITA/S96/Partnership.lean#L90), [`Canteen.ITA.Partnership.Member.deemedGain`](../../Canteen/ITA/S96/Partnership.lean#L100), [`Canteen.ITA.Partnership.Member.acbAfter`](../../Canteen/ITA/S96/Partnership.lean#L104), [`Canteen.ITA.Partnership.Member.electableLoss`](../../Canteen/ITA/S96/Partnership.lean#L129), [`Canteen.ITA.Partnership.Member.atRisk`](../../Canteen/ITA/S96/Partnership.lean#L107), [`Canteen.ITA.Partnership.Member.deductibleLoss`](../../Canteen/ITA/S96/Partnership.lean#L112), [`Canteen.ITA.Partnership.Member.limitedPartnershipLoss`](../../Canteen/ITA/S96/Partnership.lean#L115), [`Canteen.ITA.Partnership.Member.nextOpening`](../../Canteen/ITA/S96/Partnership.lean#L122), [`Canteen.ITA.Partnership.Member.lplDeduction`](../../Canteen/ITA/S96/Partnership.lean#L118), [`Canteen.ITA.Partnership.Member.lplDeduction_le`](../../Canteen/ITA/S96/Partnership.lean#L172), [`Canteen.ITA.Partnership.Member.limited_nonneg`](../../Canteen/ITA/S96/Partnership.lean#L145), [`Canteen.ITA.Partnership.Member.general_no_gain`](../../Canteen/ITA/S96/Partnership.lean#L162), [`Canteen.ITA.Partnership.Member.at_risk_limit`](../../Canteen/ITA/S96/Partnership.lean#L167), [`Canteen.ITA.Partnership.Member.windingUpGain`](../../Canteen/ITA/S96/Partnership.lean#L97), [`Canteen.ITA.Partnership.Member.winding_up_nonneg`](../../Canteen/ITA/S96/Partnership.lean#L150), [`Canteen.ITA.Partnership.Member.residual_nonneg`](../../Canteen/ITA/S96/Partnership.lean#L156)

### R102. Transferring property to a partnership

**Status:** proven · **Citation:** ITA 97(2) · **Uses:** R17

By joint election, a member transfers capital property, resource property or inventory to a Canadian partnership at an agreed amount, as under section 85: at least the non-interest consideration and the lesser of value and cost, at most value; the interest's cost goes up by the proceeds over that consideration. Proven: never above value, and no gain at cost without other consideration.

**Lean:** [`Canteen.ITA.TransferToPartnership.applies`](../../Canteen/ITA/S96/TransferToPartnership.lean#L44), [`Canteen.ITA.TransferToPartnership.proceeds`](../../Canteen/ITA/S96/TransferToPartnership.lean#L52), [`Canteen.ITA.TransferToPartnership.gain`](../../Canteen/ITA/S96/TransferToPartnership.lean#L56), [`Canteen.ITA.TransferToPartnership.interestCostChange`](../../Canteen/ITA/S96/TransferToPartnership.lean#L59), [`Canteen.ITA.TransferToPartnership.interestTCP`](../../Canteen/ITA/S96/TransferToPartnership.lean#L62), [`Canteen.ITA.TransferToPartnership.proceeds_le_value`](../../Canteen/ITA/S96/TransferToPartnership.lean#L75), [`Canteen.ITA.TransferToPartnership.rollover`](../../Canteen/ITA/S96/TransferToPartnership.lean#L80)

### R103. Selling a partnership interest to an exempt or non-resident person

**Status:** proven · **Citation:** ITA 100(1), (1.1)

When a partnership interest goes to a tax-exempt person or a non-resident, only the part of the gain from the partnership's non-depreciable capital property is half taxable; the rest is fully taxable. Proven: never less than the ordinary half, never more than the whole gain, unchanged when all the gain is from capital property.

**Lean:** [`Canteen.ITA.PartnershipInterestSale.applies`](../../Canteen/ITA/S100/PartnershipInterestSale.lean#L34), [`Canteen.ITA.PartnershipInterestSale.taxableGain`](../../Canteen/ITA/S100/PartnershipInterestSale.lean#L39), [`Canteen.ITA.PartnershipInterestSale.half_le`](../../Canteen/ITA/S100/PartnershipInterestSale.lean#L54), [`Canteen.ITA.PartnershipInterestSale.le_gain`](../../Canteen/ITA/S100/PartnershipInterestSale.lean#L60), [`Canteen.ITA.PartnershipInterestSale.all_capital`](../../Canteen/ITA/S100/PartnershipInterestSale.lean#L65)

### R104. Safe income, and who is related for section 55

**Status:** proven · **Citation:** ITA 55(5)(a) to (e); 55(2.1)(c) · **Uses:** R23

Safe income is the income earned or realized after 1971 and before the safe-income determination time that could reasonably be considered to contribute to the gain on the share: income plus untaxed capital gains while public (55(5)(b)), income without 113 deductions in the capital dividend account while private ((c)), and the lesser of tax-free surplus and value for a foreign affiliate ((d)); expected income is not income ((a)). For section 55, siblings, trusts and 251(3) are read differently ((e)). Proven: nothing after the determination time or before 1972, a foreign affiliate never above its shares' value, a private corporation's untaxed gains left out, a share's portion never above what was earned, and the relationships of (e).

**Lean:** [`Canteen.ITA.SafeIncome.Period.earned`](../../Canteen/ITA/S55/SafeIncome.lean#L121), [`Canteen.ITA.SafeIncome.Period.safeIncome`](../../Canteen/ITA/S55/SafeIncome.lean#L133), [`Canteen.ITA.SafeIncome.total`](../../Canteen/ITA/S55/SafeIncome.lean#L145), [`Canteen.ITA.SafeIncome.withSafeIncome`](../../Canteen/ITA/S55/SafeIncome.lean#L149), [`Canteen.ITA.SafeIncome.Relationship.related`](../../Canteen/ITA/S55/SafeIncome.lean#L204), [`Canteen.ITA.SafeIncome.after_determination_time`](../../Canteen/ITA/S55/SafeIncome.lean#L212), [`Canteen.ITA.SafeIncome.before_1972`](../../Canteen/ITA/S55/SafeIncome.lean#L216), [`Canteen.ITA.SafeIncome.foreign_le_value`](../../Canteen/ITA/S55/SafeIncome.lean#L220), [`Canteen.ITA.SafeIncome.private_untaxed_gains`](../../Canteen/ITA/S55/SafeIncome.lean#L224), [`Canteen.ITA.SafeIncome.private_le`](../../Canteen/ITA/S55/SafeIncome.lean#L229), [`Canteen.ITA.SafeIncome.safeIncome_le`](../../Canteen/ITA/S55/SafeIncome.lean#L239), [`Canteen.ITA.SafeIncome.siblings_not_related`](../../Canteen/ITA/S55/SafeIncome.lean#L245), [`Canteen.ITA.SafeIncome.trust_not_related`](../../Canteen/ITA/S55/SafeIncome.lean#L251), [`Canteen.ITA.SafeIncome.withSafeIncome_safeIncome`](../../Canteen/ITA/S55/SafeIncome.lean#L257)

### R105. Butterfly reorganizations

**Status:** proven · **Citation:** ITA 55(1); 55(3)(b), (3.02), (3.1) to (3.5), (6) · **Uses:** R23

A dividend on a permitted redemption or winding-up in a reorganization where the distributing corporation transfers to each transferee its pro-rata share of each type of property (55(1) "distribution") escapes 55(2) (55(3)(b)), unless property came in beforehand in contemplation, a specified shareholder's interest or control went to an unrelated person, shares were bought in contemplation, or more than 10% of the property went to unrelated persons afterwards (55(3.1)). Proven: an exact pro-rata split is a distribution, a qualified person's sale and specified-class shares never take it away, 10% exactly is not more than 10%, related corporations are not tested, (3.1)(a) does not reach a specified corporation, and a qualifying butterfly dividend is never caught by 55(2).

**Lean:** [`Canteen.ITA.Butterfly.Distribution.holds`](../../Canteen/ITA/S55/Butterfly.lean#L139), [`Canteen.ITA.Butterfly.Exchange.permitted`](../../Canteen/ITA/S55/Butterfly.lean#L188), [`Canteen.ITA.Butterfly.Redemption.permitted`](../../Canteen/ITA/S55/Butterfly.lean#L204), [`Canteen.ITA.Butterfly.ShareClass.specified`](../../Canteen/ITA/S55/Butterfly.lean#L225), [`Canteen.ITA.Butterfly.QualifiedPersonFacts.qualified`](../../Canteen/ITA/S55/Butterfly.lean#L249), [`Canteen.ITA.Butterfly.SpecifiedCorporationFacts.specified`](../../Canteen/ITA/S55/Butterfly.lean#L270), [`Canteen.ITA.Butterfly.specifiedShareholder`](../../Canteen/ITA/S55/Butterfly.lean#L286), [`Canteen.ITA.Butterfly.paragraph55_3_b`](../../Canteen/ITA/S55/Butterfly.lean#L474), [`Canteen.ITA.Butterfly.qualifies`](../../Canteen/ITA/S55/Butterfly.lean#L503), [`Canteen.ITA.Butterfly.withButterfly`](../../Canteen/ITA/S55/Butterfly.lean#L506), [`Canteen.ITA.Butterfly.ReorganizationShare.deemedListed`](../../Canteen/ITA/S55/Butterfly.lean#L529), [`Canteen.ITA.Butterfly.exact_pro_rata`](../../Canteen/ITA/S55/Butterfly.lean#L536), [`Canteen.ITA.Butterfly.qualified_vendor`](../../Canteen/ITA/S55/Butterfly.lean#L544), [`Canteen.ITA.Butterfly.specified_class_only`](../../Canteen/ITA/S55/Butterfly.lean#L548), [`Canteen.ITA.Butterfly.related_after`](../../Canteen/ITA/S55/Butterfly.lean#L555), [`Canteen.ITA.Butterfly.ten_percent`](../../Canteen/ITA/S55/Butterfly.lean#L559), [`Canteen.ITA.Butterfly.specified_corporation_prior`](../../Canteen/ITA/S55/Butterfly.lean#L563), [`Canteen.ITA.Butterfly.butterfly_not_caught`](../../Canteen/ITA/S55/Butterfly.lean#L567)

### R106. A partnership that ceases to exist

**Status:** proven · **Citation:** ITA 98(2) to (7) · **Uses:** R101

When a Canadian partnership winds up, distributing undivided interests in the same percentage of every property by joint election (98(3)), or leaving one member to carry on the business alone within 3 months (98(5)), each member's proceeds for its interest are the greater of its adjusted cost base and its money plus its share of cost amount; it takes the property at its share of cost amount, any excess of adjusted cost base designated onto capital properties within their unrealized gain; a depreciable property keeps its capital cost. Proven: no loss on the interest, the bumps never exceed the excess, no bump without capital property, no excess where money and cost amount cover the adjusted cost base, no gain to the partnership, no bump for a leasehold interest or option on depreciable property (98(7)), and no 98(3) where 85(3) applies; otherwise property goes to a partner at value (98(2)). A new partnership of only the old members, holding all the old property, continues it (98(6)); a newcomer breaks it.

**Lean:** [`Canteen.ITA.PartnershipWindUp.applies`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L130), [`Canteen.ITA.PartnershipWindUp.Member.proceeds`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L137), [`Canteen.ITA.PartnershipWindUp.Member.bumps`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L155), [`Canteen.ITA.PartnershipWindUp.Member.costs`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L157), [`Canteen.ITA.PartnershipWindUp.Member.capitalCost`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L164), [`Canteen.ITA.PartnershipWindUp.threeMonthsAfter`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L115), [`Canteen.ITA.PartnershipWindUp.acb_le_proceeds`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L222), [`Canteen.ITA.PartnershipWindUp.bumps_le_excess`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L238), [`Canteen.ITA.PartnershipWindUp.no_capital_no_bump`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L249), [`Canteen.ITA.PartnershipWindUp.no_excess`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L253), [`Canteen.ITA.PartnershipWindUp.partnership_no_gain`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L257), [`Canteen.ITA.PartnershipWindUp.not_with_85_3`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L277), [`Canteen.ITA.PartnershipWindUp.Member.costs98_2`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L171), [`Canteen.ITA.PartnershipWindUp.gain98_2`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L175), [`Canteen.ITA.PartnershipWindUp.leasehold_no_bump`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L260), [`Canteen.ITA.PartnershipWindUp.at_value`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L265), [`Canteen.ITA.PartnershipWindUp.Continuation.continues`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L216), [`Canteen.ITA.PartnershipWindUp.newcomer`](../../Canteen/ITA/S98/PartnershipWindUp.lean#L269)

### R107. A residual interest in a partnership

**Status:** proven · **Citation:** ITA 98.1(1), (2) · **Uses:** R101

A former partner keeps its interest, as a residual interest, until its rights to be paid out are satisfied in full, and in any case to the end of the fiscal period in which it left, unless death, emigration or 110.6 deem a disposition sooner; meanwhile it is not a member, except for 85(3) (or, after being paid, for gifts). Proven: never disposed of before that period's end otherwise, the interest continues while rights remain, and not a member for other purposes.

**Lean:** [`Canteen.ITA.ResidualInterest.disposedOn`](../../Canteen/ITA/S98/ResidualInterest.lean#L43), [`Canteen.ITA.ResidualInterest.hasResidualInterest`](../../Canteen/ITA/S98/ResidualInterest.lean#L52), [`Canteen.ITA.ResidualInterest.member`](../../Canteen/ITA/S98/ResidualInterest.lean#L72), [`Canteen.ITA.ResidualInterest.continuation`](../../Canteen/ITA/S98/ResidualInterest.lean#L77), [`Canteen.ITA.ResidualInterest.not_before_period_end`](../../Canteen/ITA/S98/ResidualInterest.lean#L85), [`Canteen.ITA.ResidualInterest.continues`](../../Canteen/ITA/S98/ResidualInterest.lean#L97), [`Canteen.ITA.ResidualInterest.not_member`](../../Canteen/ITA/S98/ResidualInterest.lean#L102)

### R108. A partnership's property to a corporation, and the wind-up after

**Status:** proven · **Citation:** ITA 85(2), (3) · **Uses:** R17

A partnership may roll eligible property into a taxable Canadian corporation for shares, as under 85(1), if the corporation and all the partners elect (85(2)). Wound up within 60 days holding only money and the consideration, each partner takes other property at value and the shares at its interest's adjusted cost base less that property, preferred first (capped at value where it also takes common), and its proceeds are their total cost plus money (85(3)). Proven: no rollover of a foreign partnership's real property, preferred shares within value where common are taken too, no gain or loss where common shares absorb the cost, and shares at nil where money and property exceed it.

**Lean:** [`Canteen.ITA.PartnershipToCorporation.eligible`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L57), [`Canteen.ITA.PartnershipToCorporation.applies`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L68), [`Canteen.ITA.PartnershipToCorporation.proceeds`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L70), [`Canteen.ITA.PartnershipToCorporation.WindUp.applies`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L127), [`Canteen.ITA.PartnershipToCorporation.Member.preferredCost`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L101), [`Canteen.ITA.PartnershipToCorporation.Member.commonCost`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L108), [`Canteen.ITA.PartnershipToCorporation.Member.proceeds`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L113), [`Canteen.ITA.PartnershipToCorporation.foreign_real_property`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L149), [`Canteen.ITA.PartnershipToCorporation.preferred_le_value`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L158), [`Canteen.ITA.PartnershipToCorporation.no_gain`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L162), [`Canteen.ITA.PartnershipToCorporation.shares_nil`](../../Canteen/ITA/S85/PartnershipToCorporation.lean#L176)

### R109. Losses after a loss restriction event

**Status:** proven · **Citation:** ITA 111(4) to (5.5) · **Uses:** R20, R71

On a loss restriction event, net capital losses cannot cross it (111(4)(a), (b)); accrued losses on capital property are realized in the year ending then ((c), (d)); gains may be elected on other capital property to use expiring losses ((e)); undepreciated capital cost over value is deducted (5.1); doubtful debts become bad debts (5.3); and earlier business losses are deductible only against the same or a similar business's income, while it is carried on for profit (5)(a), all subject to (5.5). Proven: elected proceeds within value and not below cost, the deduction within the business's income, none without the profit test or for property losses, no write-downs on becoming or ceasing to be exempt, and no (4)(c) write-down of depreciable property.

**Lean:** [`Canteen.ITA.LossRestriction.netCapitalLossesLost`](../../Canteen/ITA/S111/LossRestriction.lean#L144), [`Canteen.ITA.LossRestriction.capitalLossDeemed`](../../Canteen/ITA/S111/LossRestriction.lean#L147), [`Canteen.ITA.LossRestriction.designatedGains`](../../Canteen/ITA/S111/LossRestriction.lean#L150), [`Canteen.ITA.LossRestriction.CapitalProperty.deemedProceeds`](../../Canteen/ITA/S111/LossRestriction.lean#L66), [`Canteen.ITA.LossRestriction.CapitalProperty.deemedAllowed`](../../Canteen/ITA/S111/LossRestriction.lean#L77), [`Canteen.ITA.LossRestriction.uccWriteDown`](../../Canteen/ITA/S111/LossRestriction.lean#L153), [`Canteen.ITA.LossRestriction.badDebts`](../../Canteen/ITA/S111/LossRestriction.lean#L156), [`Canteen.ITA.LossRestriction.nonCapitalDeductible`](../../Canteen/ITA/S111/LossRestriction.lean#L166), [`Canteen.ITA.LossRestriction.deemed_proceeds_bounds`](../../Canteen/ITA/S111/LossRestriction.lean#L190), [`Canteen.ITA.LossRestriction.deduction_le_income`](../../Canteen/ITA/S111/LossRestriction.lean#L202), [`Canteen.ITA.LossRestriction.not_for_profit`](../../Canteen/ITA/S111/LossRestriction.lean#L208), [`Canteen.ITA.LossRestriction.property_loss_lost`](../../Canteen/ITA/S111/LossRestriction.lean#L212), [`Canteen.ITA.LossRestriction.exempt_change`](../../Canteen/ITA/S111/LossRestriction.lean#L220), [`Canteen.ITA.LossRestriction.depreciable_no_writeDown`](../../Canteen/ITA/S111/LossRestriction.lean#L225)

### R110. Disposing of a partnership interest

**Status:** proven · **Citation:** ITA 100(2) to (5) · **Uses:** R101

On disposing of a partnership interest, the gain includes any excess of the cost deductions over the cost and additions (100(2)); the capital loss is reduced by what 112(3.1) would deny on the partnership's shares (100(4)); an heir who is not a member holds a right to the partnership's property at the deceased's proceeds (100(3)); a later payment restoring capital is a capital loss (100(5)). Proven: a negative cost is taxed in full, a positive cost leaves the ordinary gain, the stop-loss never increases a loss, and a negative cost leaves no loss.

**Lean:** [`Canteen.ITA.InterestDisposition.acb`](../../Canteen/ITA/S100/InterestDisposition.lean#L48), [`Canteen.ITA.InterestDisposition.negative`](../../Canteen/ITA/S100/InterestDisposition.lean#L51), [`Canteen.ITA.InterestDisposition.gain`](../../Canteen/ITA/S100/InterestDisposition.lean#L57), [`Canteen.ITA.InterestDisposition.loss`](../../Canteen/ITA/S100/InterestDisposition.lean#L60), [`Canteen.ITA.InterestDisposition.Inherited.cost`](../../Canteen/ITA/S100/InterestDisposition.lean#L76), [`Canteen.ITA.InterestDisposition.Payment.capitalLoss`](../../Canteen/ITA/S100/InterestDisposition.lean#L90), [`Canteen.ITA.InterestDisposition.amalgamationProceeds`](../../Canteen/ITA/S100/InterestDisposition.lean#L93), [`Canteen.ITA.InterestDisposition.negative_taxed`](../../Canteen/ITA/S100/InterestDisposition.lean#L110), [`Canteen.ITA.InterestDisposition.positive_cost`](../../Canteen/ITA/S100/InterestDisposition.lean#L117), [`Canteen.ITA.InterestDisposition.loss_le`](../../Canteen/ITA/S100/InterestDisposition.lean#L122), [`Canteen.ITA.InterestDisposition.no_loss_with_negative`](../../Canteen/ITA/S100/InterestDisposition.lean#L131)

### R111. What an amalgamated corporation inherits

**Status:** proven · **Citation:** ITA 87(2)(b), (d), (g), (z.1), (aa); 87(2.1), (2.11), (11) · **Uses:** R32, R33

The new corporation takes inventory at the predecessors' values, each class of depreciable property at their capital cost and undepreciated capital cost, their reserves back into income, their capital dividend accounts (unless 83(2.1) would reach one), their refundable dividend tax on hand if private, and their losses; on a vertical amalgamation it continues the parent for losses, and the parent's shares and the subsidiary's property are treated as on an 88(1) winding-up. Proven: each class continues at its undepreciated capital cost, a tainted account is left out, a public corporation inherits no refundable tax, and the parent has no loss on the shares.

**Lean:** [`Canteen.ITA.AmalgamationContinuity.inventoryCost`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L77), [`Canteen.ITA.AmalgamationContinuity.capitalCost`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L82), [`Canteen.ITA.AmalgamationContinuity.ucc`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L88), [`Canteen.ITA.AmalgamationContinuity.reservesIncluded`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L94), [`Canteen.ITA.AmalgamationContinuity.cda`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L97), [`Canteen.ITA.AmalgamationContinuity.eligibleRDTOH`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L100), [`Canteen.ITA.AmalgamationContinuity.nonEligibleRDTOH`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L103), [`Canteen.ITA.AmalgamationContinuity.nonCapitalLosses`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L106), [`Canteen.ITA.AmalgamationContinuity.verticalShareProceeds`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L113), [`Canteen.ITA.AmalgamationContinuity.verticalCosts`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L116), [`Canteen.ITA.AmalgamationContinuity.ucc_continues`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L134), [`Canteen.ITA.AmalgamationContinuity.tainted_excluded`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L138), [`Canteen.ITA.AmalgamationContinuity.public_no_rdtoh`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L143), [`Canteen.ITA.AmalgamationContinuity.vertical_no_loss`](../../Canteen/ITA/S87/AmalgamationContinuity.lean#L147)

### R112. Part III tax on an excessive capital dividend election

**Status:** proven · **Citation:** ITA 184(2) to (5) · **Uses:** R26

A capital dividend elected beyond the capital dividend account bears Part III tax of 3/5 of the excess (184(2)), unless the corporation elects, with its shareholders' concurrence and within 30 months (or all concurring), to treat the excess as a separate taxable dividend, part of which it may elect on again (184(3) to (5)). Proven: a valid election removes the tax, there is none within the account, the separate dividends make up the excess, and for exempt shareholders only the time limit matters.

**Lean:** [`Canteen.ITA.ExcessiveElection.Election.valid`](../../Canteen/ITA/S184/ExcessiveElection.lean#L50), [`Canteen.ITA.ExcessiveElection.tax`](../../Canteen/ITA/S184/ExcessiveElection.lean#L66), [`Canteen.ITA.ExcessiveElection.identifiedPart`](../../Canteen/ITA/S184/ExcessiveElection.lean#L69), [`Canteen.ITA.ExcessiveElection.identifiedCapital`](../../Canteen/ITA/S184/ExcessiveElection.lean#L74), [`Canteen.ITA.ExcessiveElection.taxablePart`](../../Canteen/ITA/S184/ExcessiveElection.lean#L80), [`Canteen.ITA.ExcessiveElection.portion`](../../Canteen/ITA/S184/ExcessiveElection.lean#L83), [`Canteen.ITA.ExcessiveElection.elected_no_tax`](../../Canteen/ITA/S184/ExcessiveElection.lean#L98), [`Canteen.ITA.ExcessiveElection.within_account`](../../Canteen/ITA/S184/ExcessiveElection.lean#L101), [`Canteen.ITA.ExcessiveElection.parts_sum`](../../Canteen/ITA/S184/ExcessiveElection.lean#L111), [`Canteen.ITA.ExcessiveElection.exempt_only_time`](../../Canteen/ITA/S184/ExcessiveElection.lean#L129)

### R113. Capital dividends on shares bought for them, and late elections

**Status:** proven · **Citation:** ITA 83(2.1) to (4) · **Uses:** R26

A capital dividend on a share acquired with a main purpose of receiving it is a taxable dividend (83(2.1)), unless it distributes life insurance proceeds (2.3), or goes to an individual (2.2) or a related corporation (2.4) from an account substantially all of which is untainted; a late election is deemed in time on paying the lesser of 1% a year of the dividend and $500 a year, by months or parts (83(3), (4)). Proven: never taxable without the purpose or on a life insurance distribution, always so for other recipients, and the penalty never more than $500 a year.

**Lean:** [`Canteen.ITA.CapitalDividendRules.taxable`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L65), [`Canteen.ITA.CapitalDividendRules.excepted`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L57), [`Canteen.ITA.CapitalDividendRules.monthsOrParts`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L80), [`Canteen.ITA.CapitalDividendRules.LateElection.penalty`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L100), [`Canteen.ITA.CapitalDividendRules.LateElection.valid`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L105), [`Canteen.ITA.CapitalDividendRules.no_purpose`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L110), [`Canteen.ITA.CapitalDividendRules.life_insurance`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L113), [`Canteen.ITA.CapitalDividendRules.other_recipient`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L117), [`Canteen.ITA.CapitalDividendRules.penalty_le`](../../Canteen/ITA/S83/CapitalDividendRules.lean#L122)

### R114. Winding up a Canadian corporation

**Status:** proven · **Citation:** ITA 88(2), (2.1) · **Uses:** R26, R64

When a Canadian corporation (not under 88(1)) distributes all or substantially all its property on winding up, the property is deemed sold at value for its capital dividend account, and the 84(2) dividend splits into a capital dividend up to that account (if elected), a part not a dividend up to its pre-1972 capital surplus, and a taxable dividend, shared by shares held. Proven: the parts make up the dividend, the capital dividend never exceeds the account, and without an election none of it is a capital dividend.

**Lean:** [`Canteen.ITA.WindingUpCanadian.applies`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L48), [`Canteen.ITA.WindingUpCanadian.accountBefore`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L50), [`Canteen.ITA.WindingUpCanadian.capitalPart`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L53), [`Canteen.ITA.WindingUpCanadian.notDividend`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L57), [`Canteen.ITA.WindingUpCanadian.taxablePart`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L60), [`Canteen.ITA.WindingUpCanadian.portion`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L63), [`Canteen.ITA.WindingUpCanadian.parts_sum`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L83), [`Canteen.ITA.WindingUpCanadian.capital_le_account`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L95), [`Canteen.ITA.WindingUpCanadian.no_election`](../../Canteen/ITA/S88/WindingUpCanadian.lean#L101)

### R115. Shares sold by a non-resident to a non-arm's length Canadian corporation

**Status:** proven · **Citation:** ITA 212.1(1), (1.1), (1.2), (3)(a), (4); 212(2) · **Uses:** R18, R82

When a non-resident sells shares of a Canadian corporation to a non-arm's length Canadian corporation connected with it, consideration other than the purchaser's shares above the shares' paid-up capital is a dividend (from the purchaser, or from the subject corporation where the purchaser controlled the vendor), with Part XIII tax; the paid-up capital of the purchaser's new shares is ground down; with no consideration, the value not reflected in the purchaser's shares is deemed received; not where the purchaser buys from a non-resident corporation it controls. Proven: no dividend within paid-up capital, a small controlling group is never at arm's length, the (4) exception, and no class ground down by more than its increase.

**Lean:** [`Canteen.ITA.NonResidentSurplusStripping.applies`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L86), [`Canteen.ITA.NonResidentSurplusStripping.consideration`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L89), [`Canteen.ITA.NonResidentSurplusStripping.dividend`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L92), [`Canteen.ITA.NonResidentSurplusStripping.payer`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L95), [`Canteen.ITA.NonResidentSurplusStripping.pucReduction`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L100), [`Canteen.ITA.NonResidentSurplusStripping.partXIII`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L105), [`Canteen.ITA.NonResidentSurplusStripping.within_puc`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L125), [`Canteen.ITA.NonResidentSurplusStripping.small_group`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L131), [`Canteen.ITA.NonResidentSurplusStripping.controlled_vendor`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L134), [`Canteen.ITA.NonResidentSurplusStripping.reduction_le`](../../Canteen/ITA/S212/NonResidentSurplusStripping.lean#L139)

### R116. Borrowed money after the source of income is lost

**Status:** proven · **Citation:** ITA 20.1(1) to (4), (6) · **Uses:** R49

Borrowed money used for capital property (not real or depreciable property) that is sold or stops earning income is deemed still used to earn income to the extent it exceeds what the consideration (or value) accounts for (20.1(1)); when a business ceases, its borrowing is deemed used for each property later disposed of, up to its value, and the rest still used in the business (20.1(2), (3)); the interest on what is deemed used stays deductible. Proven: never more than was borrowed, a kept property's lost value stays deductible, real and depreciable property get nothing, and never more allocated than was outstanding.

**Lean:** [`Canteen.ITA.LostSource.Property.accountedFor`](../../Canteen/ITA/S20/LostSource.lean#L53), [`Canteen.ITA.LostSource.Property.continuing`](../../Canteen/ITA/S20/LostSource.lean#L59), [`Canteen.ITA.LostSource.allocate`](../../Canteen/ITA/S20/LostSource.lean#L75), [`Canteen.ITA.LostSource.remaining`](../../Canteen/ITA/S20/LostSource.lean#L80), [`Canteen.ITA.LostSource.deductibleInterest`](../../Canteen/ITA/S20/LostSource.lean#L83), [`Canteen.ITA.LostSource.continuing_le`](../../Canteen/ITA/S20/LostSource.lean#L96), [`Canteen.ITA.LostSource.decline`](../../Canteen/ITA/S20/LostSource.lean#L102), [`Canteen.ITA.LostSource.ineligible`](../../Canteen/ITA/S20/LostSource.lean#L108), [`Canteen.ITA.LostSource.allocated_le`](../../Canteen/ITA/S20/LostSource.lean#L119), [`Canteen.ITA.LostSource.nothing_disposed`](../../Canteen/ITA/S20/LostSource.lean#L122)

### R117. Stock dividends, forgiven debts, sales tax and relatives of shareholders

**Status:** proven · **Citation:** ITA 15(1.1) to (1.4), (7), (9) · **Uses:** R65

A stock dividend paid to shift value from a specified shareholder is income at its value beyond what 82(1) includes (15(1.1)); a forgiven shareholder debt is a benefit of the forgiven amount (15(1.2), (1.21)); costs include sales tax (15(1.3)); and a benefit to an individual not at arm's length with, or affiliated with, a shareholder is the shareholder's, unless included in someone's income or the individual is an excluded trust (15(1.4)); an 80.4 deemed interest benefit is a 15(1) benefit, unless 6(9) or 12(1)(w) applies (15(9)), whatever the corporation's residence (15(7)). Proven: never more than the stock dividend's value, nothing without the purpose, nothing forgiven when paid in full, and no attribution to the shareholder for an excluded trust or an arm's length person.

**Lean:** [`Canteen.ITA.BenefitRules.StockDividend.inclusion`](../../Canteen/ITA/S15/BenefitRules.lean#L47), [`Canteen.ITA.BenefitRules.Forgiveness.forgiven`](../../Canteen/ITA/S15/BenefitRules.lean#L59), [`Canteen.ITA.BenefitRules.costWithTax`](../../Canteen/ITA/S15/BenefitRules.lean#L64), [`Canteen.ITA.BenefitRules.Relative.attributed`](../../Canteen/ITA/S15/BenefitRules.lean#L77), [`Canteen.ITA.BenefitRules.Relative.forShareholder`](../../Canteen/ITA/S15/BenefitRules.lean#L80), [`Canteen.ITA.BenefitRules.stock_le`](../../Canteen/ITA/S15/BenefitRules.lean#L93), [`Canteen.ITA.BenefitRules.no_purpose`](../../Canteen/ITA/S15/BenefitRules.lean#L99), [`Canteen.ITA.BenefitRules.paid_in_full`](../../Canteen/ITA/S15/BenefitRules.lean#L103), [`Canteen.ITA.BenefitRules.excluded_trust`](../../Canteen/ITA/S15/BenefitRules.lean#L107), [`Canteen.ITA.BenefitRules.arms_length`](../../Canteen/ITA/S15/BenefitRules.lean#L111), [`Canteen.ITA.BenefitRules.from80_4`](../../Canteen/ITA/S15/BenefitRules.lean#L86), [`Canteen.ITA.BenefitRules.benefit_80_4`](../../Canteen/ITA/S15/BenefitRules.lean#L116), [`Canteen.ITA.BenefitRules.employment_80_4`](../../Canteen/ITA/S15/BenefitRules.lean#L120)

### R118. Indirect payments and conferred benefits

**Status:** proven · **Citation:** ITA 56(2); 246(1), (2)

A payment made at a taxpayer's direction to someone else, for the taxpayer's benefit or as a benefit it wished to confer, is the taxpayer's income to the extent it would be if paid to the taxpayer (56(2)); a benefit conferred by any means is income (or, for a non-resident, a Part XIII payment) to the extent not otherwise included and that it would be as a direct payment, except in a bona fide arm's length bargain (246). Proven: never more than would be income if paid directly, nothing that would not be, no benefit at arm's length, and no double counting.

**Lean:** [`Canteen.ITA.IndirectBenefits.Payment.applies`](../../Canteen/ITA/S56/IndirectBenefits.lean#L44), [`Canteen.ITA.IndirectBenefits.Payment.inclusion`](../../Canteen/ITA/S56/IndirectBenefits.lean#L46), [`Canteen.ITA.IndirectBenefits.Benefit.amount246`](../../Canteen/ITA/S56/IndirectBenefits.lean#L64), [`Canteen.ITA.IndirectBenefits.Benefit.inclusion`](../../Canteen/ITA/S56/IndirectBenefits.lean#L68), [`Canteen.ITA.IndirectBenefits.Benefit.partXIIIPayment`](../../Canteen/ITA/S56/IndirectBenefits.lean#L69), [`Canteen.ITA.IndirectBenefits.payment_le`](../../Canteen/ITA/S56/IndirectBenefits.lean#L84), [`Canteen.ITA.IndirectBenefits.not_income`](../../Canteen/ITA/S56/IndirectBenefits.lean#L90), [`Canteen.ITA.IndirectBenefits.arms_length`](../../Canteen/ITA/S56/IndirectBenefits.lean#L94), [`Canteen.ITA.IndirectBenefits.no_double`](../../Canteen/ITA/S56/IndirectBenefits.lean#L98)

### R119. Support paid to others, and before the order

**Status:** proven · **Citation:** ITA 56.1(1) to (3); 60.1(1) to (3) · **Uses:** R59

Support paid to a third party for the recipient or the recipient's children is paid to the recipient (56.1(1), 60.1(1)); where the order or agreement says so, expenses paid for their maintenance (not the payer's home or other tangible property), less home costs over a fifth of the home loans, are a periodic allowance at the recipient's discretion (56.1(2), 60.1(2)); amounts paid in the year or the year before that the order or agreement covers are paid under it, and it is deemed made when the first was (56.1(3), 60.1(3)). Proven: never more than the qualifying expenses, nothing without the clause, the payer's home and other property excluded, and never deemed made later than it was.

**Lean:** [`Canteen.ITA.ThirdPartySupport.Expense.inA`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L61), [`Canteen.ITA.ThirdPartySupport.paraA`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L63), [`Canteen.ITA.ThirdPartySupport.paraB`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L67), [`Canteen.ITA.ThirdPartySupport.deemedAllowance`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L70), [`Canteen.ITA.ThirdPartySupport.Prior.deemedPaid`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L87), [`Canteen.ITA.ThirdPartySupport.Prior.deemedMade`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L90), [`Canteen.ITA.ThirdPartySupport.allowance_le`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L105), [`Canteen.ITA.ThirdPartySupport.needs_provision`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L111), [`Canteen.ITA.ThirdPartySupport.excluded_kinds`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L114), [`Canteen.ITA.ThirdPartySupport.deemed_not_later`](../../Canteen/ITA/S56/ThirdPartySupport.lean#L118)

### R120. A building sold with its land

**Status:** proven · **Citation:** ITA 13(21.1) · **Uses:** R24

A building sold for less than the lesser of its undepreciated cost and capital cost, with its land, has its proceeds raised (to at most the greater of its value and that tax value) by the land's gain, and the land's proceeds lowered to match, so a terminal loss on the building is set against the gain on the land (13(21.1)(a)); if the land was owned before but not sold with it, half the shortfall is added to the building's proceeds (b). Proven: nothing changes when not triggered, the building's proceeds within the cap, the total proceeds only reallocated, and half denied under (b).

**Lean:** [`Canteen.ITA.BuildingAndLand.taxValue`](../../Canteen/ITA/S13/BuildingAndLand.lean#L47), [`Canteen.ITA.BuildingAndLand.applies`](../../Canteen/ITA/S13/BuildingAndLand.lean#L50), [`Canteen.ITA.BuildingAndLand.buildingProceeds`](../../Canteen/ITA/S13/BuildingAndLand.lean#L59), [`Canteen.ITA.BuildingAndLand.landProceeds`](../../Canteen/ITA/S13/BuildingAndLand.lean#L66), [`Canteen.ITA.BuildingAndLand.not_applies`](../../Canteen/ITA/S13/BuildingAndLand.lean#L82), [`Canteen.ITA.BuildingAndLand.building_le`](../../Canteen/ITA/S13/BuildingAndLand.lean#L86), [`Canteen.ITA.BuildingAndLand.total_kept`](../../Canteen/ITA/S13/BuildingAndLand.lean#L93), [`Canteen.ITA.BuildingAndLand.half_denied`](../../Canteen/ITA/S13/BuildingAndLand.lean#L100)

### R121. Change of use, mixed use and non-arm's length transfers of depreciable property

**Status:** proven · **Citation:** ITA 13(7)(a) to (e) · **Uses:** R24

Depreciable property put to personal use is disposed of and reacquired at value (13(7)(a)); put to income use, it is acquired at the lesser of value and cost plus half the gain (b); mixed use is pro rata (c); a change in the proportion is a further acquisition or a disposition (d); bought from a non-arm's length person at more than its cost, its capital cost is that cost plus half the gain (e), so capital cost allowance is not claimed on the untaxed half. Proven: never more than the value under (b), the value where it is below cost, the income part never exceeds the whole, unchanged at the transferor's cost, and only half the gain added under (e).

**Lean:** [`Canteen.ITA.ChangeOfUse.toPersonal`](../../Canteen/ITA/S13/ChangeOfUse.lean#L29), [`Canteen.ITA.ChangeOfUse.toIncome`](../../Canteen/ITA/S13/ChangeOfUse.lean#L32), [`Canteen.ITA.ChangeOfUse.mixedUse`](../../Canteen/ITA/S13/ChangeOfUse.lean#L44), [`Canteen.ITA.ChangeOfUse.increase`](../../Canteen/ITA/S13/ChangeOfUse.lean#L47), [`Canteen.ITA.ChangeOfUse.decrease`](../../Canteen/ITA/S13/ChangeOfUse.lean#L51), [`Canteen.ITA.ChangeOfUse.Transfer.capitalCost`](../../Canteen/ITA/S13/ChangeOfUse.lean#L68), [`Canteen.ITA.ChangeOfUse.toIncome_le`](../../Canteen/ITA/S13/ChangeOfUse.lean#L83), [`Canteen.ITA.ChangeOfUse.toIncome_loss`](../../Canteen/ITA/S13/ChangeOfUse.lean#L86), [`Canteen.ITA.ChangeOfUse.mixed_le`](../../Canteen/ITA/S13/ChangeOfUse.lean#L90), [`Canteen.ITA.ChangeOfUse.transfer_at_cost`](../../Canteen/ITA/S13/ChangeOfUse.lean#L98), [`Canteen.ITA.ChangeOfUse.transfer_half`](../../Canteen/ITA/S13/ChangeOfUse.lean#L102)

### R122. Replacing depreciable property, and when an involuntary disposition happens

**Status:** proven · **Citation:** ITA 13(4), (4.1); 44(2), (4) to (6) · **Uses:** R24, R28

Depreciable property expropriated, destroyed or stolen, or a former business property, that is replaced in time defers its recapture, up to what was spent on the replacement, by moving that amount to the replacement's class (13(4)); an involuntary disposition happens at the earliest of agreeing to compensation, its final determination, two years after the loss without proceedings, death or emigration, and a winding-up (44(2)); the 13(4) and 44(1) elections go together (44(4)); a building's gain may be moved to its land (44(6)). Proven: never more deferred than the recapture or the amount spent, the total credited unchanged, and the parts' total unchanged.

**Lean:** [`Canteen.ITA.ReplacementDepreciable.Replacement.qualifies`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L53), [`Canteen.ITA.ReplacementDepreciable.applies`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L67), [`Canteen.ITA.ReplacementDepreciable.reduction`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L72), [`Canteen.ITA.ReplacementDepreciable.creditedProceeds`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L75), [`Canteen.ITA.ReplacementDepreciable.replacementCredit`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L78), [`Canteen.ITA.ReplacementDepreciable.Timing.disposedOn`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L100), [`Canteen.ITA.ReplacementDepreciable.reallocate`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L107), [`Canteen.ITA.ReplacementDepreciable.reduction_le_recapture`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L123), [`Canteen.ITA.ReplacementDepreciable.reduction_le_spent`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L129), [`Canteen.ITA.ReplacementDepreciable.conserved`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L139), [`Canteen.ITA.ReplacementDepreciable.reallocate_total`](../../Canteen/ITA/S13/ReplacementDepreciable.lean#L143)

### R123. The eligible amount of a gift, and split receipting

**Status:** proven · **Citation:** ITA 248(30) to (33) · **Uses:** R43

A gift's eligible amount is the value given less the advantage: the benefits the donor (or a non-arm's length person) receives related to it, and any limited-recourse debt (248(31), (32)); an advantage of up to 80% of the value, or more with an established intention to give, does not disqualify it (248(30)); a benefit received costs its value (248(33)). Proven: never more than the value given, never disqualified within 80%, and the whole value with no advantage.

**Lean:** [`Canteen.ITA.EligibleAmount.Gift.advantage`](../../Canteen/ITA/S248/EligibleAmount.lean#L41), [`Canteen.ITA.EligibleAmount.Gift.qualifies`](../../Canteen/ITA/S248/EligibleAmount.lean#L44), [`Canteen.ITA.EligibleAmount.Gift.eligibleAmount`](../../Canteen/ITA/S248/EligibleAmount.lean#L47), [`Canteen.ITA.EligibleAmount.Benefit.cost`](../../Canteen/ITA/S248/EligibleAmount.lean#L50), [`Canteen.ITA.EligibleAmount.eligible_le`](../../Canteen/ITA/S248/EligibleAmount.lean#L62), [`Canteen.ITA.EligibleAmount.within_80`](../../Canteen/ITA/S248/EligibleAmount.lean#L68), [`Canteen.ITA.EligibleAmount.no_advantage`](../../Canteen/ITA/S248/EligibleAmount.lean#L72)

### R124. Designating the proceeds of a gift of capital property, and gifts of art

**Status:** proven · **Citation:** ITA 118.1(5.4), (6), (7), (7.1) · **Uses:** R43, R123

A donor of capital property worth more than its tax cost designates its proceeds, which are also the gift's value, anywhere from the greater of the advantage and the tax cost up to the value (118.1(5.4), (6)); an artist's cultural gift of a work from inventory is at its cost amount (or the advantage), and a charitable gift of one at a designated amount within the same kind of bounds (118.1(7), (7.1)). Proven: never above the value, never below the tax cost (no designated loss), designating the tax cost gives no gain, and the artist's cultural gift is at cost while the gift keeps its value.

**Lean:** [`Canteen.ITA.GiftDesignation.Gift.taxCost`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L41), [`Canteen.ITA.GiftDesignation.Gift.applies`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L46), [`Canteen.ITA.GiftDesignation.Gift.proceeds`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L52), [`Canteen.ITA.GiftDesignation.Gift.eligibleAmount`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L55), [`Canteen.ITA.GiftDesignation.Art.proceeds`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L73), [`Canteen.ITA.GiftDesignation.Art.giftValue`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L81), [`Canteen.ITA.GiftDesignation.proceeds_le`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L95), [`Canteen.ITA.GiftDesignation.no_loss`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L101), [`Canteen.ITA.GiftDesignation.at_cost`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L107), [`Canteen.ITA.GiftDesignation.cultural_art`](../../Canteen/ITA/S118_1/GiftDesignation.lean#L113)

### R125. Gifts on death, and when a gift can be claimed

**Status:** proven · **Citation:** ITA 118.1(1) "total charitable gifts" (c); 118.1(4.1) to (5.2) · **Uses:** R43

A gift by will, a designated-beneficiary payment of insurance or a registered plan to a charity, and a gift by the estate are made by the estate when transferred (118.1(4.1), (5), (5.2)); within 60 months, of property from the death, they are graduated rate estate gifts, claimable on the deceased's last two returns or by the estate (118.1(5.1)); a living gift is claimable in its year and the next five, and in the year of death also the year before. Proven: a bequest can be claimed in the year of death, designated payments are graduated rate estate gifts, none after 60 months on the deceased's return, and none before the year given.

**Lean:** [`Canteen.ITA.GiftsOnDeath.Gift.byEstate`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L52), [`Canteen.ITA.GiftsOnDeath.Gift.greGift`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L55), [`Canteen.ITA.GiftsOnDeath.Gift.individualMayClaim`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L58), [`Canteen.ITA.GiftsOnDeath.Gift.estateMayClaim`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L63), [`Canteen.ITA.GiftsOnDeath.will_in_death_year`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L79), [`Canteen.ITA.GiftsOnDeath.designated_gre`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L84), [`Canteen.ITA.GiftsOnDeath.after_60_months`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L88), [`Canteen.ITA.GiftsOnDeath.not_before`](../../Canteen/ITA/S118_1/GiftsOnDeath.lean#L93)

### R126. Gifts of non-qualifying securities, and loanbacks

**Status:** proven · **Citation:** ITA 118.1(13) to (16), (18) · **Uses:** R43, R123

A gift of the donor's own unlisted shares or debt (or a non-arm's length person's), unless an excepted gift, is not made until, within 60 months, the security stops being non-qualifying (then of the lesser of its value then and when given) or the donee disposes of it (the lesser of the consideration and the value when given); after the donor's death, in the year of death; a gift is reduced by any loanback. Proven: never more than the value when given, nothing if never released, and a loanback never increases the gift.

**Lean:** [`Canteen.ITA.NonQualifyingSecurities.Gift.release`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L47), [`Canteen.ITA.NonQualifyingSecurities.Gift.deemedGift`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L57), [`Canteen.ITA.NonQualifyingSecurities.Gift.effectiveMonth`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L62), [`Canteen.ITA.NonQualifyingSecurities.Gift.amount`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L66), [`Canteen.ITA.NonQualifyingSecurities.Loanback.giftValue`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L79), [`Canteen.ITA.NonQualifyingSecurities.deemed_le`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L92), [`Canteen.ITA.NonQualifyingSecurities.amount_le`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L103), [`Canteen.ITA.NonQualifyingSecurities.never_made`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L109), [`Canteen.ITA.NonQualifyingSecurities.loanback_le`](../../Canteen/ITA/S118_1/NonQualifyingSecurities.lean#L114)

### R127. Excepted gifts, and options granted to a qualified donee

**Status:** proven · **Citation:** ITA 118.1(19), (21) to (24) · **Uses:** R43

A gift of shares at arm's length to a donee other than a private foundation is an excepted gift (118.1(19)). Granting an option to a donee is not a gift (118.1(21)); if it is exercised for no more than 80 percent of the value (or with an intention to give), the proceeds are the value and the rest a gift (118.1(22), (23)); if the donee sells it, the individual disposes of a deemed property for the lesser of the value and what the donee received, and the excess over what the donee paid is a gift (118.1(24)). Proven: the gift and the consideration make up the value, an exercise within 80 percent is a gift, a sold option's gift is its gain and never above the value, and no gift to a private foundation is excepted.

**Lean:** [`Canteen.ITA.OptionsToDonees.Excepted.holds`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L40), [`Canteen.ITA.OptionsToDonees.Exercised.applies`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L56), [`Canteen.ITA.OptionsToDonees.Exercised.proceeds`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L59), [`Canteen.ITA.OptionsToDonees.Exercised.gift`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L62), [`Canteen.ITA.OptionsToDonees.Sold.proceeds`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L76), [`Canteen.ITA.OptionsToDonees.Sold.gift`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L82), [`Canteen.ITA.OptionsToDonees.exercised_split`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L96), [`Canteen.ITA.OptionsToDonees.within_80`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L101), [`Canteen.ITA.OptionsToDonees.sold_gift_le`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L105), [`Canteen.ITA.OptionsToDonees.private_foundation`](../../Canteen/ITA/S118_1/OptionsToDonees.lean#L109)

### R128. Property returned to a donor

**Status:** proven · **Citation:** ITA 118.1(25) to (27) · **Uses:** R43

When a qualified donee returns receipted property, or compensation or a substitute for it, the original transfer was neither a disposition nor a gift; for other property, the donor disposes of the original then for the greater of the returned property's value and the original's, and the gift is cut to the excess of the original value over the returned value (118.1(25), (26)); above $50, the donee files an information return (118.1(27)). Proven: the property itself returned leaves no gift or disposition, and the surviving gift never exceeds the original value and, with the returned value, covers it.

**Lean:** [`Canteen.ITA.ReturnedProperty.proceeds`](../../Canteen/ITA/S118_1/ReturnedProperty.lean#L41), [`Canteen.ITA.ReturnedProperty.gift`](../../Canteen/ITA/S118_1/ReturnedProperty.lean#L46), [`Canteen.ITA.ReturnedProperty.informationReturn`](../../Canteen/ITA/S118_1/ReturnedProperty.lean#L51), [`Canteen.ITA.ReturnedProperty.same_returned`](../../Canteen/ITA/S118_1/ReturnedProperty.lean#L66), [`Canteen.ITA.ReturnedProperty.gift_le`](../../Canteen/ITA/S118_1/ReturnedProperty.lean#L71)

### R129. Partnership gifts, commuters, certified values, ecological servitudes

**Status:** proven · **Citation:** ITA 118.1(8) to (12), (17) · **Uses:** R43

A partner is deemed to give its share of a partnership's gift (118.1(8)); a border commuter's gifts to US charities count (118.1(9)); a value certified by the Cultural Property Export Review Board or the Minister of the Environment within two years governs (118.1(10), (10.1), (11)); a conservation servitude is valued at no less than the fall in the land's value (118.1(12)); a loanback reduces only one gift (118.1(17)). Proven: a partner's share never exceeds the gift, a servitude never below the land's loss, and a loanback not counted twice.

**Lean:** [`Canteen.ITA.GiftRules.partnerShare`](../../Canteen/ITA/S118_1/GiftRules.lean#L32), [`Canteen.ITA.GiftRules.Commuter.qualifies`](../../Canteen/ITA/S118_1/GiftRules.lean#L44), [`Canteen.ITA.GiftRules.certifiedValue`](../../Canteen/ITA/S118_1/GiftRules.lean#L46), [`Canteen.ITA.GiftRules.Ecological.value`](../../Canteen/ITA/S118_1/GiftRules.lean#L56), [`Canteen.ITA.GiftRules.remainingLoanback`](../../Canteen/ITA/S118_1/GiftRules.lean#L60), [`Canteen.ITA.GiftRules.share_le`](../../Canteen/ITA/S118_1/GiftRules.lean#L68), [`Canteen.ITA.GiftRules.servitude_ge`](../../Canteen/ITA/S118_1/GiftRules.lean#L76), [`Canteen.ITA.GiftRules.no_double`](../../Canteen/ITA/S118_1/GiftRules.lean#L79)

### R130. Medical expenses: attendant care, travel and reimbursements

**Status:** proven · **Citation:** ITA 118.2(2)(b.1), (g), (h); 118.2(3), (4) · **Uses:** R50

Attendant care for a patient eligible for the disability credit counts up to $10,000 ($20,000 in the year of death); fares for medical travel of 40 km or more, and other reasonable travel costs from 80 km, where the services are not available locally (with a reasonable amount for a vehicle where no transport is available); employer-paid amounts included in income count, and amounts anyone named may be reimbursed for do not, unless the reimbursement is taxed. Proven: attendant care never over $20,000, nothing for a trip under 40 km, and nothing for a fully reimbursed untaxed expense.

**Lean:** [`Canteen.ITA.MedicalExpenseRules.attendantCare`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L31), [`Canteen.ITA.MedicalExpenseRules.Trip.expense`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L45), [`Canteen.ITA.MedicalExpenseRules.net`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L50), [`Canteen.ITA.MedicalExpenseRules.withEmployerPaid`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L53), [`Canteen.ITA.MedicalExpenseRules.attendant_le`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L63), [`Canteen.ITA.MedicalExpenseRules.short_trip`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L69), [`Canteen.ITA.MedicalExpenseRules.reimbursed`](../../Canteen/ITA/S118_2/MedicalExpenseRules.lean#L77)

### R131. The refundable medical expense supplement

**Status:** proven · **Citation:** ITA 122.51(1), (2) · **Uses:** R50, R56

A resident individual 18 or over with enough earned income is paid the lesser of the maximum and a quarter of the medical expenses claimed (and of the section 64 deduction), less 5 percent of family adjusted income over the threshold; the three amounts are indexed. Proven: the 2024 and 2025 indexed amounts, never more than the maximum, and the full amount at or below the threshold.

**Lean:** [`Canteen.ITA.MedicalSupplement.maximum`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L28), [`Canteen.ITA.MedicalSupplement.threshold`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L29), [`Canteen.ITA.MedicalSupplement.minimumIncome`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L30), [`Canteen.ITA.MedicalSupplement.eligible`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L46), [`Canteen.ITA.MedicalSupplement.paraA`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L51), [`Canteen.ITA.MedicalSupplement.paraB`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L55), [`Canteen.ITA.MedicalSupplement.supplement`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L58), [`Canteen.ITA.MedicalSupplement.amounts`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L71), [`Canteen.ITA.MedicalSupplement.supplement_le`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L76), [`Canteen.ITA.MedicalSupplement.below_threshold`](../../Canteen/ITA/S122_51/MedicalSupplement.lean#L82)

### R132. The disability supports deduction

**Status:** proven · **Citation:** ITA 64

A taxpayer deducts the disability supports paid to work, run a business, study or do research (less assistance), up to earned income plus, for a student, the least of $15,000, $375 a week of attendance and the rest of income. Proven: never more than the supports net of assistance, nor (not a student) than earned income, and the student allowance never over $15,000.

**Lean:** [`Canteen.ITA.DisabilitySupports.studentAmount`](../../Canteen/ITA/S64/DisabilitySupports.lean#L37), [`Canteen.ITA.DisabilitySupports.cap`](../../Canteen/ITA/S64/DisabilitySupports.lean#L41), [`Canteen.ITA.DisabilitySupports.deduction`](../../Canteen/ITA/S64/DisabilitySupports.lean#L44), [`Canteen.ITA.DisabilitySupports.deduction_le_net`](../../Canteen/ITA/S64/DisabilitySupports.lean#L54), [`Canteen.ITA.DisabilitySupports.not_student`](../../Canteen/ITA/S64/DisabilitySupports.lean#L57), [`Canteen.ITA.DisabilitySupports.student_le`](../../Canteen/ITA/S64/DisabilitySupports.lean#L62)

### R133. What a medical expense is

**Status:** proven · **Citation:** ITA 118.2(2)(a)-(v) · **Uses:** R50

A medical expense is an amount paid for one of the purposes the paragraphs list, where that paragraph's conditions are met: practitioners and hospitals, attendants and nursing homes, devices, drugs, travel, renovations, therapy and the rest. Most count in full; a move counts up to $2,000 for all claimants, an adapted van up to the lesser of $5,000 and 20 percent of its price, a prescribed device up to the prescribed amount, health plan premiums net of any business deduction, and gluten-free food only for its extra cost; attendant care under (b.1) is capped for the year. Proven: never more than was paid, a move within $2,000 less what others claim, a van within $5,000, attendant care within $20,000, and nothing when the conditions are not met.

**Lean:** [`Canteen.ITA.MedicalExpenseList.Kind`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L24), [`Canteen.ITA.MedicalExpenseList.Expense.amount`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L190), [`Canteen.ITA.MedicalExpenseList.attendantCareTotal`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L201), [`Canteen.ITA.MedicalExpenseList.total`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L205), [`Canteen.ITA.MedicalExpenseList.excludesDisabilityCredit`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L209), [`Canteen.ITA.MedicalExpenseList.amount_le`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L225), [`Canteen.ITA.MedicalExpenseList.moving_le`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L238), [`Canteen.ITA.MedicalExpenseList.van_le`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L245), [`Canteen.ITA.MedicalExpenseList.attendant_le`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L252), [`Canteen.ITA.MedicalExpenseList.not_met`](../../Canteen/ITA/S118_2/MedicalExpenseList.lean#L258)

### R134. Property lent or transferred to a trust

**Status:** proven · **Citation:** ITA 74.3

Where an individual lends or transfers property to a trust in which a spouse, or a minor child, niece or nephew, is beneficially interested, the income that person receives from the trust is attributed back up to their share of the trust's income from the property, and the capital gains the trust designates to them up to its net gains from the property. Proven: never more than the person received or was designated, never more than the trust's net gain, and, where all are designated persons throughout, never more in total than the trust's income from the property.

**Lean:** [`Canteen.ITA.TrustAttribution.denominator`](../../Canteen/ITA/S74/TrustAttribution.lean#L49), [`Canteen.ITA.TrustAttribution.income`](../../Canteen/ITA/S74/TrustAttribution.lean#L53), [`Canteen.ITA.TrustAttribution.gain`](../../Canteen/ITA/S74/TrustAttribution.lean#L58), [`Canteen.ITA.TrustAttribution.income_le`](../../Canteen/ITA/S74/TrustAttribution.lean#L70), [`Canteen.ITA.TrustAttribution.gain_le`](../../Canteen/ITA/S74/TrustAttribution.lean#L73), [`Canteen.ITA.TrustAttribution.total_le`](../../Canteen/ITA/S74/TrustAttribution.lean#L102)

### R135. Interest-free and low-interest loans

**Status:** proven · **Citation:** ITA 56(4.1)-(4.3)

Income from property lent, or bought with a loan, by a non-arm's length individual (or a trust one funded) is the lender's, where one of the main reasons for the loan was to shift income to reduce tax, unless interest was charged at the prescribed or an arm's length rate and paid within 30 days after each year; income 74.1 or 75(2) already attributes is left to them. Proven: never more than the income, nothing on a commercial loan, nothing twice with 74.1, and a repayment's share never more than the other property's income.

**Lean:** [`Canteen.ITA.LoanAttribution.applies`](../../Canteen/ITA/S56/LoanAttribution.lean#L67), [`Canteen.ITA.LoanAttribution.attributed`](../../Canteen/ITA/S56/LoanAttribution.lean#L81), [`Canteen.ITA.LoanAttribution.repaymentShare`](../../Canteen/ITA/S56/LoanAttribution.lean#L84), [`Canteen.ITA.LoanAttribution.attributed_le`](../../Canteen/ITA/S56/LoanAttribution.lean#L98), [`Canteen.ITA.LoanAttribution.commercial_loan`](../../Canteen/ITA/S56/LoanAttribution.lean#L104), [`Canteen.ITA.LoanAttribution.no_double`](../../Canteen/ITA/S56/LoanAttribution.lean#L108), [`Canteen.ITA.LoanAttribution.repaymentShare_le`](../../Canteen/ITA/S56/LoanAttribution.lean#L114)

### R136. The small business deduction

**Status:** proven · **Citation:** ITA 125(1), (1.1), (3.2), (6)-(10); 125(7)

A CCPC deducts 19% (by days, 17.5% before 2018 and 18% in 2018) of the least of its active business income from Canada, its taxable income (less foreign tax credit amounts) and its business limit. Income through a partnership counts only up to the corporation's share of a $500,000 limit (or what a partner assigns to a designated member), and income from serving a related private corporation only up to the business limit that corporation assigns; losses absorb partnership income above the limit first; partnerships kept apart, controlled by public or non-resident owners, or serving related corporations give nothing; and a personal services business is not an active business. Proven: the partnership limit is at most $500,000, a partnership's eligible income is within its net income and limit, a publicly controlled partnership gives nothing, the deduction is at most 19% of the least amount, and exactly that after 2018.

**Lean:** [`Canteen.ITA.SmallBusinessDeduction.Partnership.businessLimit`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L108), [`Canteen.ITA.SmallBusinessDeduction.Partnership.a`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L119), [`Canteen.ITA.SmallBusinessDeduction.Partnership.excess`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L123), [`Canteen.ITA.SmallBusinessDeduction.Partnership.loss`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L126), [`Canteen.ITA.SmallBusinessDeduction.Partnership.foreignOrPublic`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L105), [`Canteen.ITA.SmallBusinessDeduction.counted`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L167), [`Canteen.ITA.SmallBusinessDeduction.specifiedPartnershipIncome`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L179), [`Canteen.ITA.SmallBusinessDeduction.specifiedPartnershipLoss`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L176), [`Canteen.ITA.SmallBusinessDeduction.specifiedCorporateIncome`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L184), [`Canteen.ITA.SmallBusinessDeduction.paraA`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L189), [`Canteen.ITA.SmallBusinessDeduction.paraB`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L194), [`Canteen.ITA.SmallBusinessDeduction.paraC`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L198), [`Canteen.ITA.SmallBusinessDeduction.least`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L201), [`Canteen.ITA.SmallBusinessDeduction.deduction`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L206), [`Canteen.ITA.SmallBusinessDeduction.assignable`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L211), [`Canteen.ITA.SmallBusinessDeduction.personalServicesBusiness`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L227), [`Canteen.ITA.SmallBusinessDeduction.Partnership.businessLimit_le`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L255), [`Canteen.ITA.SmallBusinessDeduction.Partnership.a_le`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L265), [`Canteen.ITA.SmallBusinessDeduction.Partnership.public_nil`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L271), [`Canteen.ITA.SmallBusinessDeduction.deduction_le`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L282), [`Canteen.ITA.SmallBusinessDeduction.after_2018`](../../Canteen/ITA/S125/SmallBusinessDeduction.lean#L294)

### R137. Debt forgiveness

**Status:** proven · **Citation:** ITA 80

When a commercial debt is settled for less than its principal (or issue price), the forgiven amount reduces, in order, the debtor's non-capital, farm and restricted farm losses; then (at the inclusion rate) business investment losses and net capital losses; then, as designated, depreciable property and resource pools; then, each only once the earlier ones are used to the maximum, the cost of capital property, of shares and debts of other corporations, and of related shares and partnership interests; it may give a capital gain against the year's capital losses; and half of what remains (all of it for a partnership) is income, with related-share designations brought back in up to the residual balance. Proven: the steps and what remains add up to the forgiven amount, a debt forgiven within ordinary losses gives no income, a corporation includes at most half, and a bankrupt has nothing forgiven.

**Lean:** [`Canteen.ITA.DebtForgiveness.forgiven`](../../Canteen/ITA/S80/DebtForgiveness.lean#L105), [`Canteen.ITA.DebtForgiveness.reduceOldest`](../../Canteen/ITA/S80/DebtForgiveness.lean#L109), [`Canteen.ITA.DebtForgiveness.stage`](../../Canteen/ITA/S80/DebtForgiveness.lean#L114), [`Canteen.ITA.DebtForgiveness.run`](../../Canteen/ITA/S80/DebtForgiveness.lean#L138), [`Canteen.ITA.DebtForgiveness.nonCapitalLeft`](../../Canteen/ITA/S80/DebtForgiveness.lean#L161), [`Canteen.ITA.DebtForgiveness.inclusion`](../../Canteen/ITA/S80/DebtForgiveness.lean#L164), [`Canteen.ITA.DebtForgiveness.conserved`](../../Canteen/ITA/S80/DebtForgiveness.lean#L204), [`Canteen.ITA.DebtForgiveness.within_losses`](../../Canteen/ITA/S80/DebtForgiveness.lean#L220), [`Canteen.ITA.DebtForgiveness.inclusion_le`](../../Canteen/ITA/S80/DebtForgiveness.lean#L227), [`Canteen.ITA.DebtForgiveness.bankrupt_nil`](../../Canteen/ITA/S80/DebtForgiveness.lean#L233)

### R138. Relief from the debt forgiveness inclusion

**Status:** proven · **Citation:** ITA 61.2-61.4 · **Uses:** R137

An individual may deduct the 80(13) inclusion except 20% of income over $40,000; an insolvent corporation deducts all of it except twice its net worth (assets, taxes paid and recent distributions to insiders, less liabilities, distress preferred shares and half its other income), unless it manufactured the insolvency; and a corporation or trust may spread the rest over five years by a reserve of 4/5, 3/5, 2/5 and 1/5. Proven: an individual with $40,000 or less of other income deducts it all, the corporate deduction never exceeds the inclusion and is all of it when insolvent and none of it when worth half, and the first year's reserve is at most 4/5.

**Lean:** [`Canteen.ITA.DebtForgivenessRelief.Individual.limit`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L51), [`Canteen.ITA.DebtForgivenessRelief.Corporation.e`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L76), [`Canteen.ITA.DebtForgivenessRelief.Corporation.netWorth`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L79), [`Canteen.ITA.DebtForgivenessRelief.Corporation.deduction`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L83), [`Canteen.ITA.DebtForgivenessRelief.Reserve.paraA`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L102), [`Canteen.ITA.DebtForgivenessRelief.Reserve.paraB`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L105), [`Canteen.ITA.DebtForgivenessRelief.Reserve.limit`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L108), [`Canteen.ITA.DebtForgivenessRelief.individual_low_income`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L119), [`Canteen.ITA.DebtForgivenessRelief.deduction_le`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L124), [`Canteen.ITA.DebtForgivenessRelief.insolvent`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L130), [`Canteen.ITA.DebtForgivenessRelief.solvent`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L137), [`Canteen.ITA.DebtForgivenessRelief.reserve_first_year`](../../Canteen/ITA/S61/DebtForgivenessRelief.lean#L143)

### R139. The deferred gain on surrender, and transferring a forgiven amount

**Status:** proven · **Citation:** ITA 80.03; 80.04 · **Uses:** R137

Where shares or an interest whose cost was reduced by forgiven amounts are surrendered on a winding-up, amalgamation or trust or partnership distribution, the reductions beyond the gain are a capital gain, unless designated as forgiven debt; and a debtor that has used its own pools to the maximum may, by a filed agreement, transfer a forgiven amount to a related corporation or partnership, which is treated as forgiven it, the debtor staying liable for 30% of it in the transferee's taxes. Proven: the designation and the gain add up to the excess, no gain where the reductions are covered, the transferee is forgiven what the debtor takes out, and the liability limit.

**Lean:** [`Canteen.ITA.ForgivenAmountTransfers.Surrender.excess`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L55), [`Canteen.ITA.ForgivenAmountTransfers.Surrender.deemedGain`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L58), [`Canteen.ITA.ForgivenAmountTransfers.Surrender.forgiven`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L61), [`Canteen.ITA.ForgivenAmountTransfers.Surrender.settlement`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L64), [`Canteen.ITA.ForgivenAmountTransfers.Surrender.deemedQualified`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L68), [`Canteen.ITA.ForgivenAmountTransfers.Agreement.effective`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L86), [`Canteen.ITA.ForgivenAmountTransfers.Agreement.c`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L89), [`Canteen.ITA.ForgivenAmountTransfers.Agreement.transferee`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L92), [`Canteen.ITA.ForgivenAmountTransfers.Agreement.liabilityCap`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L97), [`Canteen.ITA.ForgivenAmountTransfers.designate_split`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L102), [`Canteen.ITA.ForgivenAmountTransfers.covered`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L109), [`Canteen.ITA.ForgivenAmountTransfers.transferred_forgiven`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L115), [`Canteen.ITA.ForgivenAmountTransfers.liability_le`](../../Canteen/ITA/S80/ForgivenAmountTransfers.lean#L121)

### R140. Deemed settlements of debts

**Status:** proven · **Citation:** ITA 80.01 · **Uses:** R137

A debt between corporations that amalgamate, or between a parent and a subsidiary wound into it (on election), is settled at the holder's cost; a debt bought by a non-arm's length person (or one with a 25% interest) for less than 80% of its principal is settled at that price; a debt to an unrelated creditor that becomes statute-barred is settled for nothing; and half of a later payment beyond what was left unforgiven is deducted. Proven: a debt bought at 80% or more, or never held at arm's length, is not settled by parking; the forgiven amount on parking is the principal less the price; and the later deduction is at most half the payment.

**Lean:** [`Canteen.ITA.DeemedSettlements.significantInterest`](../../Canteen/ITA/S80/DeemedSettlements.lean#L35), [`Canteen.ITA.DeemedSettlements.deemedPayment`](../../Canteen/ITA/S80/DeemedSettlements.lean#L39), [`Canteen.ITA.DeemedSettlements.onAmalgamation`](../../Canteen/ITA/S80/DeemedSettlements.lean#L43), [`Canteen.ITA.DeemedSettlements.onWindingUp`](../../Canteen/ITA/S80/DeemedSettlements.lean#L47), [`Canteen.ITA.DeemedSettlements.preferredOnWindingUp`](../../Canteen/ITA/S80/DeemedSettlements.lean#L52), [`Canteen.ITA.DeemedSettlements.Holding.specified`](../../Canteen/ITA/S80/DeemedSettlements.lean#L72), [`Canteen.ITA.DeemedSettlements.Holding.parked`](../../Canteen/ITA/S80/DeemedSettlements.lean#L75), [`Canteen.ITA.DeemedSettlements.Holding.settles`](../../Canteen/ITA/S80/DeemedSettlements.lean#L78), [`Canteen.ITA.DeemedSettlements.Holding.settlement`](../../Canteen/ITA/S80/DeemedSettlements.lean#L81), [`Canteen.ITA.DeemedSettlements.statuteBarred`](../../Canteen/ITA/S80/DeemedSettlements.lean#L85), [`Canteen.ITA.DeemedSettlements.LaterPayment.b`](../../Canteen/ITA/S80/DeemedSettlements.lean#L103), [`Canteen.ITA.DeemedSettlements.LaterPayment.deduction`](../../Canteen/ITA/S80/DeemedSettlements.lean#L106), [`Canteen.ITA.DeemedSettlements.eighty_percent`](../../Canteen/ITA/S80/DeemedSettlements.lean#L111), [`Canteen.ITA.DeemedSettlements.never_specified`](../../Canteen/ITA/S80/DeemedSettlements.lean#L115), [`Canteen.ITA.DeemedSettlements.parking_forgiven`](../../Canteen/ITA/S80/DeemedSettlements.lean#L120), [`Canteen.ITA.DeemedSettlements.later_le`](../../Canteen/ITA/S80/DeemedSettlements.lean#L126)

### R141. The bump denial

**Status:** proven · **Citation:** ITA 88(1)(c)(iii)-(vi), (c.2)-(c.9) · **Uses:** R32

On a winding-up after an acquisition of control, the subsidiary's property cannot be bumped if it is depreciable, distributed in a butterfly, acquired from non-arm's length persons in the series, or if, as part of the series, any distributed property (or property more than 10% of whose value comes from it, or whose value is primarily determined by it, other than money and specified consideration) goes to a former 10% shareholder of the subsidiary (alone, as a group, or through a corporation) who is not related to the parent. Proven: depreciable property is never bumped, no denial without an acquisition of control in the series, property going only to related persons is not denied, money is never substituted property, and voting shares are never a specified class.

**Lean:** [`Canteen.ITA.BumpDenial.ShareClass.specified`](../../Canteen/ITA/S88/BumpDenial.lean#L57), [`Canteen.ITA.BumpDenial.specifiedShareholder`](../../Canteen/ITA/S88/BumpDenial.lean#L67), [`Canteen.ITA.BumpDenial.Person.specified`](../../Canteen/ITA/S88/BumpDenial.lean#L83), [`Canteen.ITA.BumpDenial.Acquirer.taints`](../../Canteen/ITA/S88/BumpDenial.lean#L97), [`Canteen.ITA.BumpDenial.SpecifiedKind.qualifies`](../../Canteen/ITA/S88/BumpDenial.lean#L123), [`Canteen.ITA.BumpDenial.specifiedSubsidiary`](../../Canteen/ITA/S88/BumpDenial.lean#L128), [`Canteen.ITA.BumpDenial.Acquisition.isSpecifiedProperty`](../../Canteen/ITA/S88/BumpDenial.lean#L153), [`Canteen.ITA.BumpDenial.Acquisition.substituted`](../../Canteen/ITA/S88/BumpDenial.lean#L155), [`Canteen.ITA.BumpDenial.denied`](../../Canteen/ITA/S88/BumpDenial.lean#L181), [`Canteen.ITA.BumpDenial.ineligible`](../../Canteen/ITA/S88/BumpDenial.lean#L184), [`Canteen.ITA.BumpDenial.eligible`](../../Canteen/ITA/S88/BumpDenial.lean#L187), [`Canteen.ITA.BumpDenial.toWindingUp`](../../Canteen/ITA/S88/BumpDenial.lean#L190), [`Canteen.ITA.BumpDenial.depreciable_ineligible`](../../Canteen/ITA/S88/BumpDenial.lean#L195), [`Canteen.ITA.BumpDenial.no_control_no_denial`](../../Canteen/ITA/S88/BumpDenial.lean#L199), [`Canteen.ITA.BumpDenial.specified_persons_ok`](../../Canteen/ITA/S88/BumpDenial.lean#L202), [`Canteen.ITA.BumpDenial.money_not_substituted`](../../Canteen/ITA/S88/BumpDenial.lean#L213), [`Canteen.ITA.BumpDenial.voting_not_specified`](../../Canteen/ITA/S88/BumpDenial.lean#L217)

### R142. The dividend deduction from non-residents, and its denials

**Status:** proven · **Citation:** ITA 112(2)-(2.9)

A dividend from a non-resident corporation with a long-standing Canadian branch is deductible in the proportion of its taxable income earned in Canada. No intercorporate dividend deduction for a financial institution's term preferred shares, shares guaranteed by a financial institution (with exceptions for distress, grandfathered, listed issuer-guaranteed and intra-group shares), shares under a dividend rental arrangement, or collateralized shares in a series reducing tax on investment income. Proven: never more than the dividend, nothing under a dividend rental arrangement, distress shares outside the guarantee rule, no collateral denial without the tax reduction, and a full deduction from a payer earning all its income in Canada.

**Lean:** [`Canteen.ITA.DividendDeductionDenial.NonResidentPayer.deduction`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L52), [`Canteen.ITA.DividendDeductionDenial.Guarantee.excepted`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L77), [`Canteen.ITA.DividendDeductionDenial.Guarantee.denies`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L81), [`Canteen.ITA.DividendDeductionDenial.Collateral.denies`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L101), [`Canteen.ITA.DividendDeductionDenial.gross`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L123), [`Canteen.ITA.DividendDeductionDenial.denied`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L129), [`Canteen.ITA.DividendDeductionDenial.deduction`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L134), [`Canteen.ITA.DividendDeductionDenial.deduction_le`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L152), [`Canteen.ITA.DividendDeductionDenial.rental_nil`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L170), [`Canteen.ITA.DividendDeductionDenial.distress_excepted`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L174), [`Canteen.ITA.DividendDeductionDenial.no_reduction`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L178), [`Canteen.ITA.DividendDeductionDenial.all_in_canada`](../../Canteen/ITA/S112/DividendDeductionDenial.lean#L182)

### R143. A proprietor's off-calendar fiscal period

**Status:** proven · **Citation:** ITA 34.1; 249.1(1)-(7)

An individual's business must end its fiscal period by December 31 unless the individual (alone, or in a partnership of individuals) elects the alternative method; then each year includes, besides the income of the period ending in it, that income (less qualifying gains sheltered by 110.6) prorated for the days of the next period falling in the year, and deducts last year's such amount; a new business may designate up to the first period's prorated income; nothing is added in the year the business ends; and on death a short period may be added the same way. Proven: the addition is at most the prorated income, the additions cancel when income is steady, the ending year only deducts, and without the election the period ends in its calendar year.

**Lean:** [`Canteen.ITA.OffCalendarFiscalPeriod.Taxpayer.alternative`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L50), [`Canteen.ITA.OffCalendarFiscalPeriod.Taxpayer.mayEndIn`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L53), [`Canteen.ITA.OffCalendarFiscalPeriod.Year.b`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L73), [`Canteen.ITA.OffCalendarFiscalPeriod.Year.addition`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L76), [`Canteen.ITA.OffCalendarFiscalPeriod.Year.businessIncome`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L80), [`Canteen.ITA.OffCalendarFiscalPeriod.FirstYear.addition`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L97), [`Canteen.ITA.OffCalendarFiscalPeriod.DeathYear.addition`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L115), [`Canteen.ITA.OffCalendarFiscalPeriod.addition_le`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L125), [`Canteen.ITA.OffCalendarFiscalPeriod.steady`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L131), [`Canteen.ITA.OffCalendarFiscalPeriod.ending_year`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L136), [`Canteen.ITA.OffCalendarFiscalPeriod.calendar`](../../Canteen/ITA/S34_1/OffCalendarFiscalPeriod.lean#L140)

### R144. The excessive interest and financing expenses limitation

**Status:** proven · **Citation:** ITA 18.2(1), (2), (4); 111(1)(a.1), (8); 257

A corporation that is not an excluded entity (a small CCPC, a group with $1 million or less of net interest expense, or a domestic group) deducts interest and financing expenses only up to 30% of its adjusted taxable income (EBITDA for tax purposes) plus its interest and financing revenues, capacity received from its group, and excess capacity of the three preceding years; the rest is carried forward and deducted in a later year with excess capacity. Proven: never more denied than the expenses, what is allowed and denied add up, an excluded entity is not limited, nothing is denied within capacity, and a small CCPC is excluded.

**Lean:** [`Canteen.ITA.InterestLimitation.excluded`](../../Canteen/ITA/S18/InterestLimitation.lean#L76), [`Canteen.ITA.InterestLimitation.atiRaw`](../../Canteen/ITA/S18/InterestLimitation.lean#L80), [`Canteen.ITA.InterestLimitation.ati`](../../Canteen/ITA/S18/InterestLimitation.lean#L83), [`Canteen.ITA.InterestLimitation.permitted`](../../Canteen/ITA/S18/InterestLimitation.lean#L86), [`Canteen.ITA.InterestLimitation.absorbed`](../../Canteen/ITA/S18/InterestLimitation.lean#L91), [`Canteen.ITA.InterestLimitation.negativeAti`](../../Canteen/ITA/S18/InterestLimitation.lean#L94), [`Canteen.ITA.InterestLimitation.fTerm`](../../Canteen/ITA/S18/InterestLimitation.lean#L97), [`Canteen.ITA.InterestLimitation.carriedDeduction`](../../Canteen/ITA/S18/InterestLimitation.lean#L100), [`Canteen.ITA.InterestLimitation.denied`](../../Canteen/ITA/S18/InterestLimitation.lean#L105), [`Canteen.ITA.InterestLimitation.excessCapacity`](../../Canteen/ITA/S18/InterestLimitation.lean#L109), [`Canteen.ITA.InterestLimitation.cumulativeCapacity`](../../Canteen/ITA/S18/InterestLimitation.lean#L113), [`Canteen.ITA.InterestLimitation.allowed`](../../Canteen/ITA/S18/InterestLimitation.lean#L116), [`Canteen.ITA.InterestLimitation.denied_le`](../../Canteen/ITA/S18/InterestLimitation.lean#L131), [`Canteen.ITA.InterestLimitation.allowed_add`](../../Canteen/ITA/S18/InterestLimitation.lean#L137), [`Canteen.ITA.InterestLimitation.excluded_nil`](../../Canteen/ITA/S18/InterestLimitation.lean#L139), [`Canteen.ITA.InterestLimitation.within_capacity`](../../Canteen/ITA/S18/InterestLimitation.lean#L142), [`Canteen.ITA.InterestLimitation.small_ccpc`](../../Canteen/ITA/S18/InterestLimitation.lean#L152)

### R145. Restricted farm losses

**Status:** proven · **Citation:** ITA 31; 111(1)(c), (8) "farm loss"

A taxpayer whose chief source of income is not farming (alone or with a subordinate source) deducts only $2,500 of a farming loss plus half of the next $30,000, $17,500 at most (research deductions apart); the rest is a restricted farm loss, deductible only against farming income of the 20 preceding or 3 following years. Farming combined with processing its output is outside the rule. Proven: the cap never exceeds $17,500, allowed and restricted cover the loss, a farmer deducts it all, and a loss of $32,500 or more is allowed at $17,500.

**Lean:** [`Canteen.ITA.RestrictedFarmLoss.applies`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L41), [`Canteen.ITA.RestrictedFarmLoss.cap`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L52), [`Canteen.ITA.RestrictedFarmLoss.allowed`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L55), [`Canteen.ITA.RestrictedFarmLoss.restricted`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L59), [`Canteen.ITA.RestrictedFarmLoss.carryDeduction`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L62), [`Canteen.ITA.RestrictedFarmLoss.inWindow`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L65), [`Canteen.ITA.RestrictedFarmLoss.cap_le`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L81), [`Canteen.ITA.RestrictedFarmLoss.covers`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L86), [`Canteen.ITA.RestrictedFarmLoss.full_farmer`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L92), [`Canteen.ITA.RestrictedFarmLoss.large_loss`](../../Canteen/ITA/S31/RestrictedFarmLoss.lean#L100)

### R146. A corporation's stub period accrual

**Status:** proven · **Citation:** ITA 34.2(1)-(10)

A corporation (not a professional corporation) with more than a 10% interest in a partnership whose fiscal period runs past the corporation's year end accrues the partnership income for the days of that period falling in its year, prorated from the periods ending in the year, less resource and other designations, and deducts it the next year, as income and capital gains in the same proportions; a new member may elect to accrue its first period the same way. Proven: never more than the prorated net income, the reversal gives back what was included, 10% is not significant, and a professional corporation includes nothing.

**Lean:** [`Canteen.ITA.StubPeriodAccrual.significant`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L35), [`Canteen.ITA.StubPeriodAccrual.Facts.a`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L65), [`Canteen.ITA.StubPeriodAccrual.Facts.b`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L67), [`Canteen.ITA.StubPeriodAccrual.accrual`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L70), [`Canteen.ITA.StubPeriodAccrual.applies`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L74), [`Canteen.ITA.StubPeriodAccrual.inclusion`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L78), [`Canteen.ITA.StubPeriodAccrual.gainPart`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L81), [`Canteen.ITA.StubPeriodAccrual.incomePart`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L84), [`Canteen.ITA.StubPeriodAccrual.NewMember.inclusion`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L100), [`Canteen.ITA.StubPeriodAccrual.reversal`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L104), [`Canteen.ITA.StubPeriodAccrual.inclusion_le`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L115), [`Canteen.ITA.StubPeriodAccrual.reversal_total`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L123), [`Canteen.ITA.StubPeriodAccrual.ten_percent`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L132), [`Canteen.ITA.StubPeriodAccrual.professional_nil`](../../Canteen/ITA/S34_2/StubPeriodAccrual.lean#L135)

### R147. Amalgamations: paid-up capital, options, obligations and triangular mergers

**Status:** proven · **Citation:** ITA 87(3), (3.1), (5)-(7), (9)

The new corporation's paid-up capital is ground to the predecessors' (added back as later deemed dividends make it up), unless identical classes are continued on election; options and bonds of a predecessor exchanged for the new corporation's roll over at cost (bonds only at the same maturity amount), and its debts continue as if issued by it; in a triangular merger the parent's shares count as the new corporation's, the parent's paid-up capital is ground the same way, and a parent owning all the new corporation's shares may bump their cost up to the new corporation's net tax cost beyond the predecessor shares' cost. Proven: the grind never exceeds a class's paid-up capital nor raises it, the exchanges give no gain, and the bump never exceeds the room.

**Lean:** [`Canteen.ITA.AmalgamationShares.reduction`](../../Canteen/ITA/S87/AmalgamationShares.lean#L48), [`Canteen.ITA.AmalgamationShares.addBack`](../../Canteen/ITA/S87/AmalgamationShares.lean#L53), [`Canteen.ITA.AmalgamationShares.paidUpCapital`](../../Canteen/ITA/S87/AmalgamationShares.lean#L56), [`Canteen.ITA.AmalgamationShares.Exchange.rolls`](../../Canteen/ITA/S87/AmalgamationShares.lean#L75), [`Canteen.ITA.AmalgamationShares.Exchange.proceeds`](../../Canteen/ITA/S87/AmalgamationShares.lean#L77), [`Canteen.ITA.AmalgamationShares.Exchange.newCost`](../../Canteen/ITA/S87/AmalgamationShares.lean#L80), [`Canteen.ITA.AmalgamationShares.optionTCP`](../../Canteen/ITA/S87/AmalgamationShares.lean#L83), [`Canteen.ITA.AmalgamationShares.afterG1`](../../Canteen/ITA/S87/AmalgamationShares.lean#L86), [`Canteen.ITA.AmalgamationShares.Triangular.room`](../../Canteen/ITA/S87/AmalgamationShares.lean#L102), [`Canteen.ITA.AmalgamationShares.bumps`](../../Canteen/ITA/S87/AmalgamationShares.lean#L105), [`Canteen.ITA.AmalgamationShares.Triangular.costs`](../../Canteen/ITA/S87/AmalgamationShares.lean#L112), [`Canteen.ITA.AmalgamationShares.reduction_le`](../../Canteen/ITA/S87/AmalgamationShares.lean#L118), [`Canteen.ITA.AmalgamationShares.paidUpCapital_le`](../../Canteen/ITA/S87/AmalgamationShares.lean#L126), [`Canteen.ITA.AmalgamationShares.no_gain`](../../Canteen/ITA/S87/AmalgamationShares.lean#L133), [`Canteen.ITA.AmalgamationShares.bumps_le`](../../Canteen/ITA/S87/AmalgamationShares.lean#L139), [`Canteen.ITA.AmalgamationShares.bump_total`](../../Canteen/ITA/S87/AmalgamationShares.lean#L145)

### R148. Valuing inventory

**Status:** proven · **Citation:** ITA 10

A business values its inventory at the end of the year at the lower of cost and fair market value (a professional's work in progress at what it is expected to bring in, supplies at replacement cost); an adventure in the nature of trade at cost, written down only before a loss restriction event; an artist may elect nil; derivatives are not inventory; and the opening inventory is last year's closing value. Proven: never above cost, a business never above value, an adventure at cost, derivatives nil, and a write-down raises the cost of sales.

**Lean:** [`Canteen.ITA.Inventory.Item.fairMarketValue`](../../Canteen/ITA/S10/Inventory.lean#L56), [`Canteen.ITA.Inventory.Item.valuation`](../../Canteen/ITA/S10/Inventory.lean#L75), [`Canteen.ITA.Inventory.closing`](../../Canteen/ITA/S10/Inventory.lean#L83), [`Canteen.ITA.Inventory.Item.costAfter`](../../Canteen/ITA/S10/Inventory.lean#L86), [`Canteen.ITA.Inventory.costOfSales`](../../Canteen/ITA/S10/Inventory.lean#L89), [`Canteen.ITA.Inventory.valuation_le_cost`](../../Canteen/ITA/S10/Inventory.lean#L108), [`Canteen.ITA.Inventory.business_le_value`](../../Canteen/ITA/S10/Inventory.lean#L118), [`Canteen.ITA.Inventory.adventure_at_cost`](../../Canteen/ITA/S10/Inventory.lean#L124), [`Canteen.ITA.Inventory.derivative_nil`](../../Canteen/ITA/S10/Inventory.lean#L128), [`Canteen.ITA.Inventory.writedown_deducted`](../../Canteen/ITA/S10/Inventory.lean#L132)

### R149. The low rate income pool

**Status:** proven · **Citation:** ITA 89(1) "low rate income pool", "excessive eligible dividend designation" (b), (c); 89(8)

A corporation that is not a CCPC keeps a pool of income taxed at low rates (its net tax cost when it ceased to be a CCPC, beyond paid-up capital, the capital dividend account and its general rate pool; non-eligible dividends received; and prior-year small business and investment income), reduced by non-eligible dividends paid; eligible dividends paid while the pool is positive are excessive to that extent. Proven: never more excessive than the dividend, nothing excessive with an empty pool, and all of it within a full pool.

**Lean:** [`Canteen.ITA.LowRateIncomePool.Facts.d`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L54), [`Canteen.ITA.LowRateIncomePool.Facts.e`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L57), [`Canteen.ITA.LowRateIncomePool.pool`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L60), [`Canteen.ITA.LowRateIncomePool.excessive`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L64), [`Canteen.ITA.LowRateIncomePool.Ceasing.addition`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L88), [`Canteen.ITA.LowRateIncomePool.excessive_le`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L101), [`Canteen.ITA.LowRateIncomePool.empty_pool`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L109), [`Canteen.ITA.LowRateIncomePool.full_pool`](../../Canteen/ITA/S89/LowRateIncomePool.lean#L113)

### R150. Restrictive covenants

**Status:** proven · **Citation:** ITA 56.4

An amount received for a non-compete or similar restrictive covenant is income, unless no consideration is for it because it is integral to a sale (an employee's, or the vendor's for no separate proceeds), or, for an arm's length purchaser, it is employment income, an elected goodwill amount, or an elected addition to the proceeds of an eligible interest sold (unless it would otherwise be ordinary income); the purchaser treats it the same way. Proven: income is all or nothing of the amount, nothing when integral to the sale, no exception for a non-arm's length purchaser, and the (9) anti-avoidance rule.

**Lean:** [`Canteen.ITA.RestrictiveCovenants.treatment`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L81), [`Canteen.ITA.RestrictiveCovenants.inclusion`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L90), [`Canteen.ITA.RestrictiveCovenants.purchaserTreatment`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L93), [`Canteen.ITA.RestrictiveCovenants.inclusion_cases`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L124), [`Canteen.ITA.RestrictiveCovenants.integral_nil`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L130), [`Canteen.ITA.RestrictiveCovenants.related_purchaser`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L134), [`Canteen.ITA.RestrictiveCovenants.anti_avoidance`](../../Canteen/ITA/S56/RestrictiveCovenants.lean#L139)

### R151. Inducements and assistance

**Status:** proven · **Citation:** ITA 12(1)(x), (2.2); 13(7.4); 53(2)(s), (2.1)

An inducement, reimbursement or assistance received in the course of a business (from a government, or a payer acting in its own business or interest) is income, unless the taxpayer elects to reduce the expense, the capital cost of depreciable property, or the adjusted cost base of other property it relates to (up to the amount, the cost, and not for property already disposed of; repayments add back). Proven: income, the reduction and the exclusions make up the amount, the reduction never exceeds the amount, without an election all is income, and nothing may be elected for property disposed of.

**Lean:** [`Canteen.ITA.Inducements.maxElection`](../../Canteen/ITA/S12/Inducements.lean#L56), [`Canteen.ITA.Inducements.reduction`](../../Canteen/ITA/S12/Inducements.lean#L64), [`Canteen.ITA.Inducements.inclusion`](../../Canteen/ITA/S12/Inducements.lean#L67), [`Canteen.ITA.Inducements.reducedCost`](../../Canteen/ITA/S12/Inducements.lean#L70), [`Canteen.ITA.Inducements.split`](../../Canteen/ITA/S12/Inducements.lean#L87), [`Canteen.ITA.Inducements.reduction_le`](../../Canteen/ITA/S12/Inducements.lean#L93), [`Canteen.ITA.Inducements.no_election`](../../Canteen/ITA/S12/Inducements.lean#L110), [`Canteen.ITA.Inducements.disposed_nil`](../../Canteen/ITA/S12/Inducements.lean#L114)

### R152. Terminal losses on transfers to affiliates

**Status:** proven · **Citation:** ITA 13(21.2)

Where depreciable property is transferred at a loss (below the lesser of its cost and its share of the class's UCC) and the transferor or an affiliated person owns it 30 days later, the transferor's proceeds are that lesser amount and the loss is kept as a deemed property of the class, still depreciated, until the property leaves the group (or another listed event); the transferee takes over the transferor's capital cost with the difference as allowance already taken; 85 and 97 do not apply. Proven: the proceeds and the suspended amount add up, a stranger's purchase suspends nothing, and the transferee's undepreciated amount is the value.

**Lean:** [`Canteen.ITA.DepreciableLossTransfer.Facts.uccShare`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L44), [`Canteen.ITA.DepreciableLossTransfer.Facts.b`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L47), [`Canteen.ITA.DepreciableLossTransfer.applies`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L50), [`Canteen.ITA.DepreciableLossTransfer.transferorProceeds`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L53), [`Canteen.ITA.DepreciableLossTransfer.suspended`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L56), [`Canteen.ITA.DepreciableLossTransfer.ownerCapitalCost`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L59), [`Canteen.ITA.DepreciableLossTransfer.ownerDeemedAllowance`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L61), [`Canteen.ITA.DepreciableLossTransfer.Release.happened`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L74), [`Canteen.ITA.DepreciableLossTransfer.released`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L76), [`Canteen.ITA.DepreciableLossTransfer.nothing_lost`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L88), [`Canteen.ITA.DepreciableLossTransfer.stranger`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L96), [`Canteen.ITA.DepreciableLossTransfer.owner_value`](../../Canteen/ITA/S13/DepreciableLossTransfer.lean#L100)

### R153. The expenses of a personal services business

**Status:** proven · **Citation:** ITA 18(1)(p) · **Uses:** R136

A corporation carrying on a personal services business deducts only the incorporated employee's pay and benefits, selling costs an employee could deduct, and legal costs of collecting fees. Proven: it loses exactly its other expenses, and an ordinary business loses nothing.

**Lean:** [`Canteen.ITA.PersonalServicesExpenses.Expenses.total`](../../Canteen/ITA/S18/PersonalServicesExpenses.lean#L37), [`Canteen.ITA.PersonalServicesExpenses.deduction`](../../Canteen/ITA/S18/PersonalServicesExpenses.lean#L39), [`Canteen.ITA.PersonalServicesExpenses.denied`](../../Canteen/ITA/S18/PersonalServicesExpenses.lean#L43), [`Canteen.ITA.PersonalServicesExpenses.psb_denied`](../../Canteen/ITA/S18/PersonalServicesExpenses.lean#L57), [`Canteen.ITA.PersonalServicesExpenses.ordinary_nil`](../../Canteen/ITA/S18/PersonalServicesExpenses.lean#L60)

### R154. Dispositions below value to use another's deductions

**Status:** proven · **Citation:** ITA 69(11)-(13)

Property disposed of below value in a series one of whose main purposes is to use an unaffiliated person's deductions or exemption on a later disposition within three years is deemed disposed of at value; on an amalgamation, property is tested at its cost amount. Proven: the rule only raises proceeds, and without a later disposition within three years the proceeds stand.

**Lean:** [`Canteen.ITA.ShelteredDisposition.withinThreeYears`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L36), [`Canteen.ITA.ShelteredDisposition.applies`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L39), [`Canteen.ITA.ShelteredDisposition.deemedProceeds`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L42), [`Canteen.ITA.ShelteredDisposition.amalgamationProceeds`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L45), [`Canteen.ITA.ShelteredDisposition.deemed_ge`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L55), [`Canteen.ITA.ShelteredDisposition.late`](../../Canteen/ITA/S69/ShelteredDisposition.lean#L63)

### R155. Conditions on the dividend refund, and associated corporations' payments

**Status:** proven · **Citation:** ITA 129(1)-(1.2), (4.1), (4.2), (6) · **Uses:** R45

The dividend refund is made only on a return filed within three years, for dividends paid while private, not counting dividends to a bankrupt controlling corporation or on shares acquired mainly to get a refund; losses claimed against Part IV tax come off the non-eligible part first; and interest or rent an associated corporation deducts against its active business income is the recipient's active business income, not investment income. Proven: no refund on a late return, a refund-purpose dividend does not count, losses within the non-eligible tax leave the eligible part whole, and the associated payment splits exactly.

**Lean:** [`Canteen.ITA.DividendRefundRules.Paid.counts`](../../Canteen/ITA/S129/DividendRefundRules.lean#L43), [`Canteen.ITA.DividendRefundRules.counted`](../../Canteen/ITA/S129/DividendRefundRules.lean#L46), [`Canteen.ITA.DividendRefundRules.refund`](../../Canteen/ITA/S129/DividendRefundRules.lean#L50), [`Canteen.ITA.DividendRefundRules.eligiblePartIV`](../../Canteen/ITA/S129/DividendRefundRules.lean#L53), [`Canteen.ITA.DividendRefundRules.AssociatedPayment.activeIncome`](../../Canteen/ITA/S129/DividendRefundRules.lean#L65), [`Canteen.ITA.DividendRefundRules.AssociatedPayment.propertyIncome`](../../Canteen/ITA/S129/DividendRefundRules.lean#L68), [`Canteen.ITA.DividendRefundRules.late_nil`](../../Canteen/ITA/S129/DividendRefundRules.lean#L78), [`Canteen.ITA.DividendRefundRules.purpose_excluded`](../../Canteen/ITA/S129/DividendRefundRules.lean#L81), [`Canteen.ITA.DividendRefundRules.losses_absorbed`](../../Canteen/ITA/S129/DividendRefundRules.lean#L84), [`Canteen.ITA.DividendRefundRules.split`](../../Canteen/ITA/S129/DividendRefundRules.lean#L88)

### R156. The tax on taxable preferred share dividends

**Status:** proven · **Citation:** ITA 191.1; 191.2; 110(1)(k)

A taxable Canadian corporation paying dividends on taxable preferred shares beyond a $500,000 allowance (ground by last year's such dividends over $1 million, shared among associated corporations) pays 40% on short-term preferred shares and elected classes, and 25% on others, and deducts 3.5 times that tax in computing taxable income. Proven: the allowance is at most $500,000, dividends within it bear no tax, and the deduction after 2011 is 3.5 times the tax.

**Lean:** [`Canteen.ITA.PreferredShareTax.baseAllowance`](../../Canteen/ITA/S191/PreferredShareTax.lean#L48), [`Canteen.ITA.PreferredShareTax.allowance`](../../Canteen/ITA/S191/PreferredShareTax.lean#L51), [`Canteen.ITA.PreferredShareTax.shortTermRate`](../../Canteen/ITA/S191/PreferredShareTax.lean#L58), [`Canteen.ITA.PreferredShareTax.tax`](../../Canteen/ITA/S191/PreferredShareTax.lean#L61), [`Canteen.ITA.PreferredShareTax.multiplierTenths`](../../Canteen/ITA/S191/PreferredShareTax.lean#L71), [`Canteen.ITA.PreferredShareTax.deduction`](../../Canteen/ITA/S191/PreferredShareTax.lean#L74), [`Canteen.ITA.PreferredShareTax.base_le`](../../Canteen/ITA/S191/PreferredShareTax.lean#L84), [`Canteen.ITA.PreferredShareTax.within_allowance`](../../Canteen/ITA/S191/PreferredShareTax.lean#L89), [`Canteen.ITA.PreferredShareTax.deduction_after_2011`](../../Canteen/ITA/S191/PreferredShareTax.lean#L94)

### R157. Part IV.1, and the tax on personal services business income

**Status:** proven · **Citation:** ITA 187.2; 187.3(1); 123.5 · **Uses:** R156

A corporation receiving deductible dividends on taxable preferred shares (unless the payer elected, or the dividend is excepted) pays 10% of them, as does a restricted financial institution on taxable RFI shares; a corporation's personal services business income bears 5% more Part I tax. Proven: never more than 10% of the dividend, and nothing on an elected class.

**Lean:** [`Canteen.ITA.PartIV1.Received.tax`](../../Canteen/ITA/S187/PartIV1.lean#L33), [`Canteen.ITA.PartIV1.tax`](../../Canteen/ITA/S187/PartIV1.lean#L36), [`Canteen.ITA.PartIV1.rfiTax`](../../Canteen/ITA/S187/PartIV1.lean#L38), [`Canteen.ITA.PartIV1.psbTax`](../../Canteen/ITA/S187/PartIV1.lean#L41), [`Canteen.ITA.PartIV1.tax_le`](../../Canteen/ITA/S187/PartIV1.lean#L49), [`Canteen.ITA.PartIV1.elected_nil`](../../Canteen/ITA/S187/PartIV1.lean#L55)

### R158. When the parent last acquired control, for the bump

**Status:** proven · **Citation:** ITA 88(1)(d.1)-(d.3) · **Uses:** R32

Control acquired from a non-arm's length vendor is deemed acquired when the vendor (or its own related vendor) last acquired it; control acquired on a death is acquired afresh just after the death; and an 88(1) winding-up gives no 84(2) dividend. Proven: an arm's length acquisition is its own time, a death starts afresh, and the deemed time is never later than the actual one.

**Lean:** [`Canteen.ITA.ControlTime.deemedTime`](../../Canteen/ITA/S88/ControlTime.lean#L32), [`Canteen.ITA.ControlTime.lastAcquired`](../../Canteen/ITA/S88/ControlTime.lean#L37), [`Canteen.ITA.ControlTime.windingUpDividend`](../../Canteen/ITA/S88/ControlTime.lean#L41), [`Canteen.ITA.ControlTime.arms_length`](../../Canteen/ITA/S88/ControlTime.lean#L46), [`Canteen.ITA.ControlTime.death`](../../Canteen/ITA/S88/ControlTime.lean#L50), [`Canteen.ITA.ControlTime.not_later`](../../Canteen/ITA/S88/ControlTime.lean#L54)

### R159. Additions to the general rate income pool

**Status:** proven · **Citation:** ITA 89(4)-(6) · **Uses:** R47

A corporation becoming a CCPC adds its net tax cost beyond paid-up capital, reserves, the capital dividend account and its low rate income pool; a CCPC formed on an amalgamation, or a CCPC parent on a winding-up, adds each predecessor's pool (less last year's eligible dividends not designated excessive) or, for a non-CCPC, the same net amount. Proven: a non-CCPC's addition is never negative nor more than its assets and unused losses, and a CCPC predecessor without eligible dividends brings its pool whole.

**Lean:** [`Canteen.ITA.GripAdditions.NetWorth.addition`](../../Canteen/ITA/S89/GripAdditions.lean#L36), [`Canteen.ITA.GripAdditions.Predecessor.addition`](../../Canteen/ITA/S89/GripAdditions.lean#L48), [`Canteen.ITA.GripAdditions.total`](../../Canteen/ITA/S89/GripAdditions.lean#L52), [`Canteen.ITA.GripAdditions.other_le`](../../Canteen/ITA/S89/GripAdditions.lean#L60), [`Canteen.ITA.GripAdditions.ccpc_whole`](../../Canteen/ITA/S89/GripAdditions.lean#L64)

### R160. Qualified small business corporation shares

**Status:** proven · **Citation:** ITA 110.6(1) "qualified small business corporation share"; 248(1) "small business corporation"

A share qualifies for the capital gains deduction if, when sold, its corporation is a small business corporation (90% of its value in active business assets in Canada or connected small business corporations), it was held only by the individual or related persons for 24 months, and throughout that time more than 50% of the corporation's value was in active business assets or in shares and debt of connected CCPCs that meet the same test (and were held by related persons), those connected corporations having to meet 90% wherever a corporation in the chain is below 90%. Proven: a share of a corporation that is not now a small business corporation, or held by a stranger within the 24 months, never qualifies.

**Lean:** [`Canteen.ITA.QualifiedShares.Corp.total`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L53), [`Canteen.ITA.QualifiedShares.sbc`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L55), [`Canteen.ITA.QualifiedShares.qualifying`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L66), [`Canteen.ITA.QualifiedShares.meets`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L74), [`Canteen.ITA.QualifiedShares.assetTest`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L87), [`Canteen.ITA.QualifiedShares.qualifies`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L100), [`Canteen.ITA.QualifiedShares.needs_sbc`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L114), [`Canteen.ITA.QualifiedShares.needs_related`](../../Canteen/ITA/S110_6/QualifiedShares.lean#L119)

### R161. When the capital gains deduction is denied

**Status:** proven · **Citation:** ITA 110.6(6)-(9), (11)

The capital gains deduction is denied for a gain not reported (knowingly or by gross negligence), from a series including a butterfly dividend or an undervalue transfer into a corporation or partnership, attributable to withheld dividends (below 90% of the expected return), or allocated disproportionately by a partnership, trust or investment corporation. Proven: never more than computed, and the computed amount when no denial applies.

**Lean:** [`Canteen.ITA.DeductionDenials.denial`](../../Canteen/ITA/S110_6/DeductionDenials.lean#L41), [`Canteen.ITA.DeductionDenials.allowed`](../../Canteen/ITA/S110_6/DeductionDenials.lean#L50), [`Canteen.ITA.DeductionDenials.belowNinety`](../../Canteen/ITA/S110_6/DeductionDenials.lean#L53), [`Canteen.ITA.DeductionDenials.allowed_le`](../../Canteen/ITA/S110_6/DeductionDenials.lean#L66), [`Canteen.ITA.DeductionDenials.none_applies`](../../Canteen/ITA/S110_6/DeductionDenials.lean#L71)

### R162. The additional capital gains deduction for 2024

**Status:** proven · **Citation:** ITA 110.6(2.2), (2.3)

In 2024, an individual resident all year who, after June 24, disposed of qualified small business shares or farm or fishing property, and claimed the regular deduction in full, may deduct up to $116,582 more, within what is left of the cumulative and annual gains limits and the qualifying gains after June 24. Proven: never more than $116,582, and nothing without the regular deduction claimed in full.

**Lean:** [`Canteen.ITA.Additional2024.cap`](../../Canteen/ITA/S110_6/Additional2024.lean#L34), [`Canteen.ITA.Additional2024.limit`](../../Canteen/ITA/S110_6/Additional2024.lean#L37), [`Canteen.ITA.Additional2024.limit_le_cap`](../../Canteen/ITA/S110_6/Additional2024.lean#L47), [`Canteen.ITA.Additional2024.needs_maximum`](../../Canteen/ITA/S110_6/Additional2024.lean#L52)

### R163. Partnership allocations, retired partners and limited partners

**Status:** proven · **Citation:** ITA 103; 96(1.1), (2.4), (2.5)

A partnership's agreed sharing is replaced by a reasonable one where its principal reason is to reduce tax, or where non-arm's length members' shares are unreasonable for their capital and work; a retired partner allocated income is taxed as a member; and a member is a limited partner where its liability is limited, it is protected against loss, or it exists or arranges to avoid the rule, unless its interest is exempt. Proven: the agreement stands without either test, a tax-motivated agreement gives reasonable shares, arm's length members are outside 103(1.1), and an exempt interest is never a limited partner's.

**Lean:** [`Canteen.ITA.PartnershipAllocations.allocated`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L52), [`Canteen.ITA.PartnershipAllocations.retiredInclusion`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L56), [`Canteen.ITA.PartnershipAllocations.MemberFacts.limitedPartner`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L75), [`Canteen.ITA.PartnershipAllocations.agreement_stands`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L86), [`Canteen.ITA.PartnershipAllocations.tax_motivated`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L90), [`Canteen.ITA.PartnershipAllocations.arms_length_member`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L94), [`Canteen.ITA.PartnershipAllocations.exempt_not_limited`](../../Canteen/ITA/S96/PartnershipAllocations.lean#L98)

### R164. Intergenerational business transfers

**Status:** proven · **Citation:** ITA 84.1(2)(e), (2.3)-(2.32); 40(1.1), (1.2); 152(4)(b.9); 160(1.5) · **Uses:** R8, R18

A sale of qualified small business or family farm or fishing corporation shares to a corporation controlled by adult children is at arm's length, outside 84.1(1), where the parent gives up control (for an immediate transfer, in any manner whatever), majority and then common ownership, the children keep control, engagement and the active business for 36 months (or, for a gradual transfer, until the later of 60 months and a final sale within 10 years that leaves at most 50% or 30% of the value), management passes, and all elect. Proven: other shares and minor children never qualify, common shares kept beyond 36 months defeat it, a gradual transfer tests only de jure control, a qualifying transfer leaves no 84.1 dividend and takes the ten-year reserve, which ends after nine years, and the joint liability is at most the tax.

**Lean:** [`Canteen.ITA.IntergenerationalTransfer.qualifies`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L260), [`Canteen.ITA.IntergenerationalTransfer.conditions`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L249), [`Canteen.ITA.IntergenerationalTransfer.deemedShares`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L170), [`Canteen.ITA.IntergenerationalTransfer.toChild`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L280), [`Canteen.ITA.IntergenerationalTransfer.extraReassessmentYears`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L291), [`Canteen.ITA.IntergenerationalTransfer.jointLiability`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L297), [`Canteen.ITA.IntergenerationalTransfer.gradual_de_jure`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L319), [`Canteen.ITA.IntergenerationalTransfer.other_shares`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L323), [`Canteen.ITA.IntergenerationalTransfer.minor_child`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L328), [`Canteen.ITA.IntergenerationalTransfer.kept_common`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L337), [`Canteen.ITA.IntergenerationalTransfer.outside_84_1`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L342), [`Canteen.ITA.IntergenerationalTransfer.ten_year`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L347), [`Canteen.ITA.IntergenerationalTransfer.jointLiability_le`](../../Canteen/ITA/S84_1/IntergenerationalTransfer.lean#L351), [`Canteen.ITA.CapitalGains.reserveLimit_after_nine`](../../Canteen/ITA/S38/CapitalGains.lean#L259)

### R165. The group ratio

**Status:** proven · **Citation:** ITA 18.21; 18.2(1) "excess capacity" (a), 18.2(2) B · **Uses:** R144

A consolidated group's ratio is 1.1 times its net interest expense (less that with specified non-members) over its adjusted net book income (net income, tax, interest and depreciation added back); its Canadian members may jointly elect to allocate, in all, up to the least of the ratio times their adjusted taxable incomes, the group net interest expense, and their adjusted taxable incomes before section 257; each allocation then replaces the fixed-ratio amount, and the member has no excess capacity. Proven: a nil book income gives a nil ratio, an effective election allocates no more than the net interest expense or the incomes, unaudited statements give no election, and interest to a specified non-member is left out.

**Lean:** [`Canteen.ITA.GroupRatio.Statements.netInterestExpense`](../../Canteen/ITA/S18/GroupRatio.lean#L87), [`Canteen.ITA.GroupRatio.Statements.adjustedNetBookIncome`](../../Canteen/ITA/S18/GroupRatio.lean#L102), [`Canteen.ITA.GroupRatio.Statements.times`](../../Canteen/ITA/S18/GroupRatio.lean#L109), [`Canteen.ITA.GroupRatio.Election.limit`](../../Canteen/ITA/S18/GroupRatio.lean#L148), [`Canteen.ITA.GroupRatio.Election.valid`](../../Canteen/ITA/S18/GroupRatio.lean#L153), [`Canteen.ITA.GroupRatio.Election.apply`](../../Canteen/ITA/S18/GroupRatio.lean#L161), [`Canteen.ITA.GroupRatio.nil_book`](../../Canteen/ITA/S18/GroupRatio.lean#L180), [`Canteen.ITA.GroupRatio.total_le_net`](../../Canteen/ITA/S18/GroupRatio.lean#L184), [`Canteen.ITA.GroupRatio.total_le_ati`](../../Canteen/ITA/S18/GroupRatio.lean#L189), [`Canteen.ITA.GroupRatio.unaudited`](../../Canteen/ITA/S18/GroupRatio.lean#L194), [`Canteen.ITA.GroupRatio.non_member`](../../Canteen/ITA/S18/GroupRatio.lean#L198), [`Canteen.ITA.GroupRatio.applied`](../../Canteen/ITA/S18/GroupRatio.lean#L204), [`Canteen.ITA.InterestLimitation.group_no_capacity`](../../Canteen/ITA/S18/InterestLimitation.lean#L148)

### R166. Scientific research and experimental development

**Status:** proven · **Citation:** ITA 37(1); 127(5), (9), (10.1)-(10.32), (10.6); 127.1

SR&ED expenditures form a pool, less assistance and credits used, deductible as claimed and carried forward; the pool earns a 15% credit, and a CCPC or eligible Canadian public corporation 20% more on up to its expenditure limit ($6 million, phased out between $15 and $75 million of taxable capital or revenue, nil for an associated CCPC without an agreement); the credit reduces tax, and is refunded: for a qualifying corporation, the enhanced credit on current expenditures in full and 40% of the rest; for other CCPCs and eligible public corporations, the enhanced credit on current expenditures in full and 40% of it on capital ones. Proven: the deduction is within the pool and the claim, the limit is full to $15 million and gone at $75 million, an associated CCPC without an allocation has none, the extra 20% never exceeds 20% of the limit, other corporations earn only 15%, the refund is within the designation, and the deduction within the tax.

**Lean:** [`Canteen.ITA.ScientificResearch.Pool.balance`](../../Canteen/ITA/S127/ScientificResearch.lean#L78), [`Canteen.ITA.ScientificResearch.Pool.deduction`](../../Canteen/ITA/S127/ScientificResearch.lean#L83), [`Canteen.ITA.ScientificResearch.Corporation.expenditureLimit`](../../Canteen/ITA/S127/ScientificResearch.lean#L136), [`Canteen.ITA.ScientificResearch.Corporation.qualifying`](../../Canteen/ITA/S127/ScientificResearch.lean#L151), [`Canteen.ITA.ScientificResearch.credit`](../../Canteen/ITA/S127/ScientificResearch.lean#L191), [`Canteen.ITA.ScientificResearch.refundable`](../../Canteen/ITA/S127/ScientificResearch.lean#L206), [`Canteen.ITA.ScientificResearch.refund`](../../Canteen/ITA/S127/ScientificResearch.lean#L219), [`Canteen.ITA.ScientificResearch.deductible`](../../Canteen/ITA/S127/ScientificResearch.lean#L222), [`Canteen.ITA.ScientificResearch.deduction_le`](../../Canteen/ITA/S127/ScientificResearch.lean#L235), [`Canteen.ITA.ScientificResearch.full_limit`](../../Canteen/ITA/S127/ScientificResearch.lean#L239), [`Canteen.ITA.ScientificResearch.no_limit`](../../Canteen/ITA/S127/ScientificResearch.lean#L246), [`Canteen.ITA.ScientificResearch.associated_nil`](../../Canteen/ITA/S127/ScientificResearch.lean#L250), [`Canteen.ITA.ScientificResearch.enhanced_le`](../../Canteen/ITA/S127/ScientificResearch.lean#L255), [`Canteen.ITA.ScientificResearch.other_basic`](../../Canteen/ITA/S127/ScientificResearch.lean#L262), [`Canteen.ITA.ScientificResearch.refund_le`](../../Canteen/ITA/S127/ScientificResearch.lean#L266), [`Canteen.ITA.ScientificResearch.deductible_le`](../../Canteen/ITA/S127/ScientificResearch.lean#L270)

### R167. The cash method for farming and fishing

**Status:** proven · **Citation:** ITA 28

A farming or fishing business may be taxed on what it receives less what it pays, with capital cost allowance; a farmer must add back the lesser of its loss and the value of its purchased inventory, and may add up to the rest of its inventory's value, both deducted the next year; purchased inventory is valued at the lesser of cash cost and value, and a specified animal as designated between 70% (more in a short year) and its cash cost. Proven: enough purchased inventory wipes out the loss, the mandatory adjustment never creates income, the optional one stays within its limits, there are no adjustments in the year of death or for fishing, and inventory is never valued over cost.

**Lean:** [`Canteen.ITA.CashMethod.Year.income`](../../Canteen/ITA/S28/CashMethod.lean#L105), [`Canteen.ITA.CashMethod.Year.mandatory`](../../Canteen/ITA/S28/CashMethod.lean#L99), [`Canteen.ITA.CashMethod.Year.optional`](../../Canteen/ITA/S28/CashMethod.lean#L102), [`Canteen.ITA.CashMethod.Item.value`](../../Canteen/ITA/S28/CashMethod.lean#L56), [`Canteen.ITA.CashMethod.pct365`](../../Canteen/ITA/S28/CashMethod.lean#L37), [`Canteen.ITA.CashMethod.jointMayUse`](../../Canteen/ITA/S28/CashMethod.lean#L111), [`Canteen.ITA.CashMethod.no_loss`](../../Canteen/ITA/S28/CashMethod.lean#L131), [`Canteen.ITA.CashMethod.mandatory_le_loss`](../../Canteen/ITA/S28/CashMethod.lean#L136), [`Canteen.ITA.CashMethod.optional_le`](../../Canteen/ITA/S28/CashMethod.lean#L142), [`Canteen.ITA.CashMethod.death`](../../Canteen/ITA/S28/CashMethod.lean#L148), [`Canteen.ITA.CashMethod.fishing`](../../Canteen/ITA/S28/CashMethod.lean#L152), [`Canteen.ITA.CashMethod.animal_le_cost`](../../Canteen/ITA/S28/CashMethod.lean#L156), [`Canteen.ITA.CashMethod.ordinary_le`](../../Canteen/ITA/S28/CashMethod.lean#L160)

### R168. The manufacturing and processing profits deduction

**Status:** proven · **Citation:** ITA 125.1; 123.4(1) "full rate taxable income" (a)(i), (ii); ITR 5200-5202 · **Uses:** R44

A corporation's Canadian manufacturing and processing profits are its adjusted business income times its grossed-up manufacturing capital and labour costs over its total capital and labour costs (all of it for a small manufacturer, none where under 10% of revenue is from manufacturing); it deducts 13% of the lesser of those profits and its taxable income, each less what the small business deduction covers (and the foreign credits and investment income), and that base comes out of full rate taxable income. Proven: the profits never exceed adjusted business income, nothing qualifies under 10%, profits within the small business deduction get none, the deduction is at most 13% of taxable income, and the tax is unchanged: the profits stay at 15%.

**Lean:** [`Canteen.ITA.ManufacturingProcessing.costOfCapital`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L75), [`Canteen.ITA.ManufacturingProcessing.mpCapital`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L78), [`Canteen.ITA.ManufacturingProcessing.mpLabour`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L81), [`Canteen.ITA.ManufacturingProcessing.profits`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L90), [`Canteen.ITA.ManufacturingProcessing.base`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L105), [`Canteen.ITA.ManufacturingProcessing.deduction`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L108), [`Canteen.ITA.ManufacturingProcessing.profits_le`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L125), [`Canteen.ITA.ManufacturingProcessing.under_ten`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L137), [`Canteen.ITA.ManufacturingProcessing.within_sbd`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L140), [`Canteen.ITA.ManufacturingProcessing.deduction_le`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L145), [`Canteen.ITA.ManufacturingProcessing.same_tax`](../../Canteen/ITA/S125_1/ManufacturingProcessing.lean#L156)

### R169. The Canadian resource expense pools

**Status:** proven · **Citation:** ITA 66.1(1)-(3), (6); 66.2(1), (2), (5); 66.4(1), (2), (5)

Exploration, development and oil and gas property expenses are pooled, less assistance, proceeds and amounts deducted; the exploration pool is deductible in full (for a principal-business corporation, up to its income less intercorporate dividends), the development pool at 30% and the oil and gas property pool at 10%, each after share inventory income and with a bonus for accelerated expenses of the year; a negative oil and gas pool reduces the development pool, and a negative exploration or development pool is income. Proven: a pool is never both positive and negative, the exploration deduction never exceeds the pool and is all of it for others, the plain rates are 10% and 30%, and the cascade.

**Lean:** [`Canteen.ITA.ResourcePools.Pool.balance`](../../Canteen/ITA/S66/ResourcePools.lean#L51), [`Canteen.ITA.ResourcePools.Pool.negative`](../../Canteen/ITA/S66/ResourcePools.lean#L54), [`Canteen.ITA.ResourcePools.Pool.bonus`](../../Canteen/ITA/S66/ResourcePools.lean#L57), [`Canteen.ITA.ResourcePools.ceeLimit`](../../Canteen/ITA/S66/ResourcePools.lean#L114), [`Canteen.ITA.ResourcePools.cdeLimit`](../../Canteen/ITA/S66/ResourcePools.lean#L101), [`Canteen.ITA.ResourcePools.cogpeLimit`](../../Canteen/ITA/S66/ResourcePools.lean#L84), [`Canteen.ITA.ResourcePools.inclusion`](../../Canteen/ITA/S66/ResourcePools.lean#L120), [`Canteen.ITA.ResourcePools.not_both`](../../Canteen/ITA/S66/ResourcePools.lean#L134), [`Canteen.ITA.ResourcePools.cee_whole`](../../Canteen/ITA/S66/ResourcePools.lean#L138), [`Canteen.ITA.ResourcePools.cee_le`](../../Canteen/ITA/S66/ResourcePools.lean#L141), [`Canteen.ITA.ResourcePools.cogpe_ten`](../../Canteen/ITA/S66/ResourcePools.lean#L147), [`Canteen.ITA.ResourcePools.cascade`](../../Canteen/ITA/S66/ResourcePools.lean#L152), [`Canteen.ITA.ResourcePools.cde_thirty`](../../Canteen/ITA/S66/ResourcePools.lean#L155)

### R170. Flow-through shares

**Status:** proven · **Citation:** ITA 66(12.6)-(12.62), (12.66), (12.67), (12.71), (12.73); 211.91 · **Uses:** R169

A corporation may renounce to a flow-through share investor its exploration (or development) expenses of the 24 months after the agreement, less assistance and excluded expenses, up to the consideration for the share and its pool; the investor incurs them and the corporation never did; an excess is reduced. Under the look-back, expenses of the next year are deemed incurred at the end of this one, and Part XII.6 charges monthly interest (and 10% in December) on what is not yet spent. Proven: never more than the consideration, the pool moves from the corporation to the investor, the reduced and excess amounts add up, and once spent there is no tax.

**Lean:** [`Canteen.ITA.FlowThroughShares.Renunciation.cap`](../../Canteen/ITA/S66/FlowThroughShares.lean#L62), [`Canteen.ITA.FlowThroughShares.Renunciation.renounced`](../../Canteen/ITA/S66/FlowThroughShares.lean#L67), [`Canteen.ITA.FlowThroughShares.Renunciation.excess`](../../Canteen/ITA/S66/FlowThroughShares.lean#L70), [`Canteen.ITA.FlowThroughShares.Renunciation.poolAfter`](../../Canteen/ITA/S66/FlowThroughShares.lean#L76), [`Canteen.ITA.FlowThroughShares.LookBack.applies`](../../Canteen/ITA/S66/FlowThroughShares.lean#L94), [`Canteen.ITA.FlowThroughShares.monthTax`](../../Canteen/ITA/S66/FlowThroughShares.lean#L109), [`Canteen.ITA.FlowThroughShares.tax`](../../Canteen/ITA/S66/FlowThroughShares.lean#L114), [`Canteen.ITA.FlowThroughShares.renounced_le_consideration`](../../Canteen/ITA/S66/FlowThroughShares.lean#L127), [`Canteen.ITA.FlowThroughShares.conserved`](../../Canteen/ITA/S66/FlowThroughShares.lean#L135), [`Canteen.ITA.FlowThroughShares.excess_add`](../../Canteen/ITA/S66/FlowThroughShares.lean#L145), [`Canteen.ITA.FlowThroughShares.spent_no_tax`](../../Canteen/ITA/S66/FlowThroughShares.lean#L152)

### R171. Amounts owed by non-residents

**Status:** proven · **Citation:** ITA 17(1)-(9), (15)

A Canadian corporation owed an amount by a non-resident for more than a year, without interest at a reasonable rate in income, includes interest at the prescribed rate less what it did include; a debt to someone else is deemed owed to it where reasonably attributable to its loan or transfer (not an exempt one, nor between controlled foreign affiliates or at arm's length); not on what bore Part XIII tax, a controlled foreign affiliate's active business debt, or an arm's length trade debt. Proven: reasonable interest leaves nothing, the inclusion never exceeds the prescribed-rate interest, trade debts and debts of a year or less are outside, an active business debt is outside, and debts between controlled foreign affiliates are not deemed owed.

**Lean:** [`Canteen.ITA.NonResidentDebt.interest`](../../Canteen/ITA/S17/NonResidentDebt.lean#L47), [`Canteen.ITA.NonResidentDebt.applies`](../../Canteen/ITA/S17/NonResidentDebt.lean#L92), [`Canteen.ITA.NonResidentDebt.inclusion`](../../Canteen/ITA/S17/NonResidentDebt.lean#L102), [`Canteen.ITA.NonResidentDebt.Indirect.deemed`](../../Canteen/ITA/S17/NonResidentDebt.lean#L63), [`Canteen.ITA.NonResidentDebt.share`](../../Canteen/ITA/S17/NonResidentDebt.lean#L105), [`Canteen.ITA.NonResidentDebt.reasonable_none`](../../Canteen/ITA/S17/NonResidentDebt.lean#L121), [`Canteen.ITA.NonResidentDebt.inclusion_le`](../../Canteen/ITA/S17/NonResidentDebt.lean#L126), [`Canteen.ITA.NonResidentDebt.trade_debt`](../../Canteen/ITA/S17/NonResidentDebt.lean#L132), [`Canteen.ITA.NonResidentDebt.within_a_year`](../../Canteen/ITA/S17/NonResidentDebt.lean#L135), [`Canteen.ITA.NonResidentDebt.active_business`](../../Canteen/ITA/S17/NonResidentDebt.lean#L138), [`Canteen.ITA.NonResidentDebt.between_cfas`](../../Canteen/ITA/S17/NonResidentDebt.lean#L142)

### R172. Foreign affiliate dumping

**Status:** proven · **Citation:** ITA 212.3(1)-(3), (7), (16), (18); 212(2)

A Canadian corporation controlled by a non-resident that invests in a foreign affiliate is deemed to pay its parents a dividend of the investment, shared by their shareholdings and subject to Part XIII tax, and its paid-up capital from the investment is ground; the dividend is reduced by paid-up capital funded at arm's length and then by the parents' (cross-border) paid-up capital, which is ground instead, unless the form is late; not where the business is more closely connected to Canada, nor on listed reorganizations. Proven: the dividend never exceeds the investment, dividend and reductions add up to it, enough cross-border paid-up capital leaves none, the closely connected exception, and a minority owner without risk transfer is not caught.

**Lean:** [`Canteen.ITA.ForeignAffiliateDumping.applies`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L74), [`Canteen.ITA.ForeignAffiliateDumping.base`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L83), [`Canteen.ITA.ForeignAffiliateDumping.totalDividend`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L89), [`Canteen.ITA.ForeignAffiliateDumping.dividendTo`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L93), [`Canteen.ITA.ForeignAffiliateDumping.withholding`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L98), [`Canteen.ITA.ForeignAffiliateDumping.pucGrind`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L101), [`Canteen.ITA.ForeignAffiliateDumping.total_le`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L121), [`Canteen.ITA.ForeignAffiliateDumping.base_add_reductions`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L129), [`Canteen.ITA.ForeignAffiliateDumping.covered`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L133), [`Canteen.ITA.ForeignAffiliateDumping.connected`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L140), [`Canteen.ITA.ForeignAffiliateDumping.minority`](../../Canteen/ITA/S212_3/ForeignAffiliateDumping.lean#L144)

### R173. Foreign accrual property income and foreign affiliate dividends

**Status:** proven · **Citation:** ITA 95(1) "foreign accrual property income", "relevant tax factor"; 91(1), (4), (5); 92(1); 113(1)

A controlled foreign affiliate's passive income and gains, less its losses (capital losses only against gains, with carried losses and the 80(13) carryover), are included in its Canadian shareholder's income by participating percentage, less the foreign tax grossed up by the relevant tax factor (4, or 1.9), and adjust the share's cost; a dividend is deductible from exempt and pre-acquisition surplus in full, from hybrid surplus half plus the grossed-up tax, and from taxable surplus as far as the grossed-up foreign and withholding taxes go. Proven: the 91(4) deduction never exceeds the inclusion, capital losses only offset gains, 25% foreign tax leaves nothing for a general corporation, exempt surplus is wholly deductible, and the taxable surplus deductions never exceed that part.

**Lean:** [`Canteen.ITA.ForeignAccrualPropertyIncome.Affiliate.fapi`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L80), [`Canteen.ITA.ForeignAccrualPropertyIncome.Affiliate.g`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L77), [`Canteen.ITA.ForeignAccrualPropertyIncome.inclusion`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L102), [`Canteen.ITA.ForeignAccrualPropertyIncome.foreignTaxDeduction`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L105), [`Canteen.ITA.ForeignAccrualPropertyIncome.adjustedCostBase`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L112), [`Canteen.ITA.ForeignAccrualPropertyIncome.Dividend.deduction`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L147), [`Canteen.ITA.ForeignAccrualPropertyIncome.Dividend.previouslyTaxed`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L150), [`Canteen.ITA.ForeignAccrualPropertyIncome.deduction_le`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L166), [`Canteen.ITA.ForeignAccrualPropertyIncome.e_le`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L170), [`Canteen.ITA.ForeignAccrualPropertyIncome.quarter_taxed`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L173), [`Canteen.ITA.ForeignAccrualPropertyIncome.exempt_whole`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L181), [`Canteen.ITA.ForeignAccrualPropertyIncome.taxable_le`](../../Canteen/ITA/S91/ForeignAccrualPropertyIncome.lean#L186)

### R174. Foreign tax credits

**Status:** proven · **Citation:** ITA 126(1), (2), (2.1), (2.3), (7)

Foreign non-business-income tax is credited up to the Canadian tax on the income from that country; foreign business-income tax, with unused credits of the 10 preceding and 3 following years, up to the Canadian tax on the business income there and the tax left after the non-business credit, this year's tax first, then the oldest; the rest is carried. Proven: the non-business credit is within the tax paid and the limit, the limit within the tax, the business credit within the tax left, this year's tax is split between used and carried, and claiming nothing leaves the carried credits.

**Lean:** [`Canteen.ITA.ForeignTaxCredit.nonBusinessLimit`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L57), [`Canteen.ITA.ForeignTaxCredit.nonBusinessCredit`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L61), [`Canteen.ITA.ForeignTaxCredit.businessLimit`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L64), [`Canteen.ITA.ForeignTaxCredit.businessCredit`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L70), [`Canteen.ITA.ForeignTaxCredit.unusedThisYear`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L78), [`Canteen.ITA.ForeignTaxCredit.unusedAfter`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L86), [`Canteen.ITA.ForeignTaxCredit.nonBusiness_le`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L98), [`Canteen.ITA.ForeignTaxCredit.limit_le_tax`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L102), [`Canteen.ITA.ForeignTaxCredit.business_le`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L108), [`Canteen.ITA.ForeignTaxCredit.current_split`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L112), [`Canteen.ITA.ForeignTaxCredit.consume_zero`](../../Canteen/ITA/S126/ForeignTaxCredit.lean#L116)

### R175. Transfer pricing

**Status:** proven · **Citation:** ITA 247(1), (2)-(2.02), (3), (4), (10), (12), (13)

Transactions with non-arm's length non-residents are adjusted to arm's length conditions; the capital (half for non-depreciable property) and income adjustments, less those (and their setoffs) on transactions with documented reasonable efforts, bear a 10% penalty where they exceed the lesser of 10% of gross revenue and $10 million; downward adjustments need the Minister's approval; and the adjustments are a deemed dividend to the non-resident for Part XIII, less amounts repatriated. Proven: within the threshold no penalty, the penalty is at most 10% of the adjustments, undocumented efforts protect nothing, and the threshold is at most $10 million.

**Lean:** [`Canteen.ITA.TransferPricing.adjustments`](../../Canteen/ITA/S247/TransferPricing.lean#L85), [`Canteen.ITA.TransferPricing.setoffs`](../../Canteen/ITA/S247/TransferPricing.lean#L88), [`Canteen.ITA.TransferPricing.netAdjustment`](../../Canteen/ITA/S247/TransferPricing.lean#L96), [`Canteen.ITA.TransferPricing.threshold`](../../Canteen/ITA/S247/TransferPricing.lean#L99), [`Canteen.ITA.TransferPricing.penalty`](../../Canteen/ITA/S247/TransferPricing.lean#L102), [`Canteen.ITA.TransferPricing.deemedDividend`](../../Canteen/ITA/S247/TransferPricing.lean#L105), [`Canteen.ITA.TransferPricing.withholding`](../../Canteen/ITA/S247/TransferPricing.lean#L114), [`Canteen.ITA.TransferPricing.within_threshold`](../../Canteen/ITA/S247/TransferPricing.lean#L129), [`Canteen.ITA.TransferPricing.penalty_le`](../../Canteen/ITA/S247/TransferPricing.lean#L133), [`Canteen.ITA.TransferPricing.undocumented`](../../Canteen/ITA/S247/TransferPricing.lean#L139), [`Canteen.ITA.TransferPricing.threshold_le`](../../Canteen/ITA/S247/TransferPricing.lean#L143)

### R176. Inadequate consideration

**Status:** proven · **Citation:** ITA 69(1), (1.1), (1.2), (4), (5)

Between persons not at arm's length, a sale below value gives the vendor proceeds at value while the purchaser keeps its lower cost, and a purchase above value gives the purchaser a cost at value while the vendor keeps its higher proceeds; gifts and inheritances are at value both ways (a 70(3) right or thing at the deceased's undeducted cost); a sale subject to an underpriced lease to a related person is at the value without the lease; and a corporation's property appropriated to a shareholder is disposed of at value. Proven: the one-sided results below and above value, the price stands at arm's length, gifts match, and on a winding-up the corporation's proceeds equal the shareholder's cost.

**Lean:** [`Canteen.ITA.InadequateConsideration.proceeds`](../../Canteen/ITA/S69/InadequateConsideration.lean#L57), [`Canteen.ITA.InadequateConsideration.cost`](../../Canteen/ITA/S69/InadequateConsideration.lean#L64), [`Canteen.ITA.InadequateConsideration.mismatch`](../../Canteen/ITA/S69/InadequateConsideration.lean#L71), [`Canteen.ITA.InadequateConsideration.appropriation`](../../Canteen/ITA/S69/InadequateConsideration.lean#L78), [`Canteen.ITA.InadequateConsideration.below_value`](../../Canteen/ITA/S69/InadequateConsideration.lean#L94), [`Canteen.ITA.InadequateConsideration.above_value`](../../Canteen/ITA/S69/InadequateConsideration.lean#L101), [`Canteen.ITA.InadequateConsideration.arms_length`](../../Canteen/ITA/S69/InadequateConsideration.lean#L107), [`Canteen.ITA.InadequateConsideration.gift`](../../Canteen/ITA/S69/InadequateConsideration.lean#L112), [`Canteen.ITA.InadequateConsideration.winding_up`](../../Canteen/ITA/S69/InadequateConsideration.lean#L117)

### R177. The general anti-avoidance rule

**Status:** proven · **Citation:** ITA 245(1)-(5.2)

A transaction yielding a tax benefit is an avoidance transaction unless obtaining it was not a main purpose; if it may reasonably be considered a misuse of the provisions or an abuse having regard to them as a whole (significant lack of economic substance tending to show it), the benefit is denied; and an undisclosed one bears a penalty of 25% of the extra tax, less any gross negligence penalty, unless reliance on guidance or decisions made it reasonable to think the rule would not apply. Proven: no benefit, no avoidance transaction; no misuse or abuse, nothing denied; disclosure, no penalty; and the penalty is at most 25%.

**Lean:** [`Canteen.ITA.GeneralAntiAvoidance.avoidance`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L56), [`Canteen.ITA.GeneralAntiAvoidance.applies`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L59), [`Canteen.ITA.GeneralAntiAvoidance.denied`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L62), [`Canteen.ITA.GeneralAntiAvoidance.substanceFactors`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L65), [`Canteen.ITA.GeneralAntiAvoidance.penalty`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L69), [`Canteen.ITA.GeneralAntiAvoidance.no_benefit`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L91), [`Canteen.ITA.GeneralAntiAvoidance.no_abuse`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L94), [`Canteen.ITA.GeneralAntiAvoidance.disclosed_none`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L98), [`Canteen.ITA.GeneralAntiAvoidance.penalty_le`](../../Canteen/ITA/S245/GeneralAntiAvoidance.lean#L101)

### R178. The branch tax

**Status:** proven · **Citation:** ITA 219(1)-(3)

A non-resident corporation pays 25% (or a treaty rate, after any treaty exemption) of its taxable income earned in Canada, with its intercorporate dividends, net gains on Canadian real and resource property and last year's investment allowance added back, less its Canadian taxes, non-deductible interest and penalties, this year's investment allowance and transfers to related Canadian corporations for shares; transportation, communications and iron ore companies are exempt. Proven: exemption, the allowance within the prescribed amount and added back the next year, and at most a quarter of the additions.

**Lean:** [`Canteen.ITA.BranchTax.allowance`](../../Canteen/ITA/S219/BranchTax.lean#L65), [`Canteen.ITA.BranchTax.taxesDeducted`](../../Canteen/ITA/S219/BranchTax.lean#L68), [`Canteen.ITA.BranchTax.transferDeduction`](../../Canteen/ITA/S219/BranchTax.lean#L72), [`Canteen.ITA.BranchTax.additions`](../../Canteen/ITA/S219/BranchTax.lean#L76), [`Canteen.ITA.BranchTax.deductions`](../../Canteen/ITA/S219/BranchTax.lean#L81), [`Canteen.ITA.BranchTax.base`](../../Canteen/ITA/S219/BranchTax.lean#L84), [`Canteen.ITA.BranchTax.tax`](../../Canteen/ITA/S219/BranchTax.lean#L87), [`Canteen.ITA.BranchTax.exempt_none`](../../Canteen/ITA/S219/BranchTax.lean#L99), [`Canteen.ITA.BranchTax.allowance_le`](../../Canteen/ITA/S219/BranchTax.lean#L102), [`Canteen.ITA.BranchTax.allowance_returns`](../../Canteen/ITA/S219/BranchTax.lean#L108), [`Canteen.ITA.BranchTax.tax_le`](../../Canteen/ITA/S219/BranchTax.lean#L113)

### R179. Back-to-back shareholder loans, and the 15(2) exceptions

**Status:** proven · **Citation:** ITA 15(2.16)-(2.192), (2.2)-(2.4) · **Uses:** R46

A shareholder debt funded through an intermediary by an ultimate funder (one whose own loan would be caught) is deemed a loan from it, in proportion to its funding of the lesser of the debt and the total funding, less what was already deemed; when the debt or funding falls, the excess is deemed repaid. 15(2) does not apply between non-residents, to ordinary-course debts and loans of a genuine lending business, or to employee loans made because of employment, with bona fide repayment terms. Proven: the share is within the debt, a funder never has a deemed loan and repayment at once, the net deemed loans cover its share, and the non-resident exception.

**Lean:** [`Canteen.ITA.BackToBackLoans.applies`](../../Canteen/ITA/S15/BackToBackLoans.lean#L88), [`Canteen.ITA.BackToBackLoans.position`](../../Canteen/ITA/S15/BackToBackLoans.lean#L97), [`Canteen.ITA.BackToBackLoans.deemedLoan`](../../Canteen/ITA/S15/BackToBackLoans.lean#L103), [`Canteen.ITA.BackToBackLoans.deemedRepayment`](../../Canteen/ITA/S15/BackToBackLoans.lean#L106), [`Canteen.ITA.BackToBackLoans.Exception.applies`](../../Canteen/ITA/S15/BackToBackLoans.lean#L60), [`Canteen.ITA.BackToBackLoans.a_le`](../../Canteen/ITA/S15/BackToBackLoans.lean#L118), [`Canteen.ITA.BackToBackLoans.position_le`](../../Canteen/ITA/S15/BackToBackLoans.lean#L121), [`Canteen.ITA.BackToBackLoans.not_both`](../../Canteen/ITA/S15/BackToBackLoans.lean#L130), [`Canteen.ITA.BackToBackLoans.covered`](../../Canteen/ITA/S15/BackToBackLoans.lean#L136), [`Canteen.ITA.BackToBackLoans.non_residents`](../../Canteen/ITA/S15/BackToBackLoans.lean#L140)

### R180. Assistance and investment tax credits on depreciable property

**Status:** proven · **Citation:** ITA 13(7.1), (7.2); 12(1)(t) · **Uses:** R96, R166

Government assistance and section 80 reductions reduce a depreciable property's capital cost (repayments restore it); an investment tax credit claimed on it does so only from the following year, and a credit that reduces no cost, pool or balance is income instead. Proven: the cost never exceeds cost plus repayments, the credit waits a year, repaying all the assistance restores the cost, and a credit that reduced a cost is never also income.

**Lean:** [`Canteen.ITA.GovernmentAssistance.Property.cost`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L43), [`Canteen.ITA.GovernmentAssistance.partnershipShare`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L47), [`Canteen.ITA.GovernmentAssistance.creditInclusion`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L51), [`Canteen.ITA.GovernmentAssistance.cost_le`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L65), [`Canteen.ITA.GovernmentAssistance.credit_waits`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L68), [`Canteen.ITA.GovernmentAssistance.repaid_restores`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L73), [`Canteen.ITA.GovernmentAssistance.no_double`](../../Canteen/ITA/S13/GovernmentAssistance.lean#L78)

### R181. Disposing of foreign affiliate shares

**Status:** proven · **Citation:** ITA 93(1), (2), (2.01) · **Uses:** R173

A Canadian corporation may elect to treat part of its gain on a foreign affiliate's shares, up to the gain, as a dividend instead of proceeds, deductible under 113(1) by the surplus it comes from; a loss on such shares is reduced by the exempt dividends received on them, unless matched by currency hedge gains. Proven: the elected amount and the gain left add up to the gain, electing it all from exempt surplus leaves nothing taxable, and the loss is never increased.

**Lean:** [`Canteen.ITA.AffiliateShareDisposition.Election.elected`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L42), [`Canteen.ITA.AffiliateShareDisposition.Election.gainAfter`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L48), [`Canteen.ITA.AffiliateShareDisposition.Election.deduction`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L51), [`Canteen.ITA.AffiliateShareDisposition.Election.taxableDividend`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L54), [`Canteen.ITA.AffiliateShareDisposition.lossAfter`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L57), [`Canteen.ITA.AffiliateShareDisposition.split`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L72), [`Canteen.ITA.AffiliateShareDisposition.exempt_surplus`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L76), [`Canteen.ITA.AffiliateShareDisposition.loss_le`](../../Canteen/ITA/S93/AffiliateShareDisposition.lean#L85)

### R182. Mandatory disclosure

**Status:** proven · **Citation:** ITA 237.3; 237.4(12)-(14); 237.5 · **Uses:** R177

An avoidance transaction with a contingent fee, confidential protection or contractual protection is reportable, and a designated one notifiable; failing to report costs a taxpayer $2,000 a week (a large corporation) or $500, up to the greater of $100,000 or $25,000 and a quarter of the benefit, and an advisor its fees, $10,000 and $1,000 a day up to $100,000; unreported and unpaid, GAAR applies without the misuse or abuse test. A large corporation must report uncertain tax treatments, at $2,000 a week up to $100,000 each. Proven: the large corporation cap, due diligence, the advisor's daily cap, GAAR without abuse, and the uncertain treatment cap.

**Lean:** [`Canteen.ITA.MandatoryDisclosure.Hallmarks.reportable`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L47), [`Canteen.ITA.MandatoryDisclosure.taxpayerPenalty`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L73), [`Canteen.ITA.MandatoryDisclosure.advisorPenalty`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L78), [`Canteen.ITA.MandatoryDisclosure.penalty`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L81), [`Canteen.ITA.MandatoryDisclosure.withoutAbuseTest`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L89), [`Canteen.ITA.MandatoryDisclosure.reportingCorporation`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L93), [`Canteen.ITA.MandatoryDisclosure.uncertainPenalty`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L97), [`Canteen.ITA.MandatoryDisclosure.large_cap`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L107), [`Canteen.ITA.MandatoryDisclosure.diligent`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L111), [`Canteen.ITA.MandatoryDisclosure.advisor_le`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L114), [`Canteen.ITA.MandatoryDisclosure.no_abuse_test`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L118), [`Canteen.ITA.MandatoryDisclosure.uncertain_le`](../../Canteen/ITA/S237_3/MandatoryDisclosure.lean#L125)

### R183. A foreign affiliate's active and passive income

**Status:** proven · **Citation:** ITA 95(1) "active business", "investment business"; 95(2)(a) · **Uses:** R173

A foreign affiliate's business whose principal purpose is income from property is an investment business, and its income passive, unless it is a regulated financial business or a listed activity carried on by the affiliate with more than five full-time employees; and income from property that is directly related to, or paid out of the deductible expenses of, a related affiliate's active business is active. Proven: each item splits into active and passive parts, six employees make it active and five do not, and interest wholly deductible against a sister affiliate's active earnings is active.

**Lean:** [`Canteen.ITA.AffiliateIncomeCharacter.Item.investmentBusiness`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L43), [`Canteen.ITA.AffiliateIncomeCharacter.Item.active`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L48), [`Canteen.ITA.AffiliateIncomeCharacter.Item.passive`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L53), [`Canteen.ITA.AffiliateIncomeCharacter.active`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L66), [`Canteen.ITA.AffiliateIncomeCharacter.passive`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L68), [`Canteen.ITA.AffiliateIncomeCharacter.split`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L96), [`Canteen.ITA.AffiliateIncomeCharacter.six_employees`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L100), [`Canteen.ITA.AffiliateIncomeCharacter.five_employees`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L104), [`Canteen.ITA.AffiliateIncomeCharacter.recharacterized`](../../Canteen/ITA/S95/AffiliateIncomeCharacter.lean#L108)

### R184. Share-for-share exchanges

**Status:** proven · **Citation:** ITA 85.1(1)-(4)

A vendor exchanging shares of a taxable Canadian corporation solely for treasury shares of a Canadian corporation it deals with at arm's length, and does not control after, rolls over at its adjusted cost base unless it reports the gain; the purchaser's cost is the lesser of value and paid-up capital, and its new paid-up capital is ground to the exchanged shares'. Foreign affiliate shares transferred to another affiliate roll over at cost less any boot. Proven: the rollover leaves no gain and carries the cost, the purchaser's cost is within the paid-up capital, the paid-up capital after the grind is within the exchanged shares', and control excludes it.

**Lean:** [`Canteen.ITA.ShareForShare.Exchange.applies`](../../Canteen/ITA/S85_1/ShareForShare.lean#L51), [`Canteen.ITA.ShareForShare.Exchange.proceeds`](../../Canteen/ITA/S85_1/ShareForShare.lean#L59), [`Canteen.ITA.ShareForShare.Exchange.purchaserCost`](../../Canteen/ITA/S85_1/ShareForShare.lean#L68), [`Canteen.ITA.ShareForShare.Exchange.pucGrind`](../../Canteen/ITA/S85_1/ShareForShare.lean#L72), [`Canteen.ITA.ShareForShare.Exchange.classGrind`](../../Canteen/ITA/S85_1/ShareForShare.lean#L75), [`Canteen.ITA.ShareForShare.AffiliateTransfer.shareCost`](../../Canteen/ITA/S85_1/ShareForShare.lean#L94), [`Canteen.ITA.ShareForShare.AffiliateTransfer.proceeds`](../../Canteen/ITA/S85_1/ShareForShare.lean#L99), [`Canteen.ITA.ShareForShare.no_gain`](../../Canteen/ITA/S85_1/ShareForShare.lean#L112), [`Canteen.ITA.ShareForShare.purchaser_le_puc`](../../Canteen/ITA/S85_1/ShareForShare.lean#L116), [`Canteen.ITA.ShareForShare.puc_after`](../../Canteen/ITA/S85_1/ShareForShare.lean#L122), [`Canteen.ITA.ShareForShare.control_excluded`](../../Canteen/ITA/S85_1/ShareForShare.lean#L126)

### R185. Expenditures paid with options or shares, and contingent amounts

**Status:** proven · **Citation:** ITA 143.3; 143.4

An expenditure does not include what is paid by granting an option, and a corporation's expenditure paid by issuing shares is reduced by the excess of their value over what it received (or the exercise price); an expenditure the taxpayer has a right to reduce is reduced by the contingent amount less what it paid for the right, restored as paid later, and a right arising later is income. Proven: neither ever exceeds the expenditure otherwise, shares issued at value leave it whole, and a right paid for in full does not reduce it.

**Lean:** [`Canteen.ITA.ExpenditureLimits.Issued.amount`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L53), [`Canteen.ITA.ExpenditureLimits.Issued.shareExcess`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L49), [`Canteen.ITA.ExpenditureLimits.Contingent.amount`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L68), [`Canteen.ITA.ExpenditureLimits.laterPayment`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L72), [`Canteen.ITA.ExpenditureLimits.subsequent`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L75), [`Canteen.ITA.ExpenditureLimits.issued_le`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L84), [`Canteen.ITA.ExpenditureLimits.fair_share`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L90), [`Canteen.ITA.ExpenditureLimits.contingent_le`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L95), [`Canteen.ITA.ExpenditureLimits.paid_for`](../../Canteen/ITA/S143_3/ExpenditureLimits.lean#L98)

### R186. Hybrid mismatch arrangements

**Status:** proven · **Citation:** ITA 18.4(2)-(7), (10)-(13); 12.7(2), (3)

A payment deductible in Canada but not taxed abroad (or deductible abroad but not taxed in Canada), under a financial instrument or transfer between related parties or in a structured arrangement, because of a difference in how the countries treat it, is a hybrid mismatch: the Canadian deduction is denied, or the Canadian recipient includes it, to the extent of the mismatch (foreign or Canadian inclusions of 10% or less ignored), except for unknowing participants in a structured arrangement. Proven: the 10% de minimis, no mismatch when fully taxed, the denial never exceeds the deduction, and the structured exception.

**Lean:** [`Canteen.ITA.HybridMismatch.offset`](../../Canteen/ITA/S18/HybridMismatch.lean#L52), [`Canteen.ITA.HybridMismatch.canadianMismatch`](../../Canteen/ITA/S18/HybridMismatch.lean#L55), [`Canteen.ITA.HybridMismatch.foreignMismatch`](../../Canteen/ITA/S18/HybridMismatch.lean#L59), [`Canteen.ITA.HybridMismatch.hybrid`](../../Canteen/ITA/S18/HybridMismatch.lean#L63), [`Canteen.ITA.HybridMismatch.denied`](../../Canteen/ITA/S18/HybridMismatch.lean#L70), [`Canteen.ITA.HybridMismatch.included`](../../Canteen/ITA/S18/HybridMismatch.lean#L76), [`Canteen.ITA.HybridMismatch.de_minimis`](../../Canteen/ITA/S18/HybridMismatch.lean#L89), [`Canteen.ITA.HybridMismatch.matched`](../../Canteen/ITA/S18/HybridMismatch.lean#L94), [`Canteen.ITA.HybridMismatch.denied_le`](../../Canteen/ITA/S18/HybridMismatch.lean#L98), [`Canteen.ITA.HybridMismatch.excepted`](../../Canteen/ITA/S18/HybridMismatch.lean#L107)

### R187. Property surrendered to and seized by creditors

**Status:** proven · **Citation:** ITA 79(2)-(4); 79.1(2), (5)-(8)

A debtor surrendering property to a creditor for unpaid debts disposes of it for the debts settled (with senior and other debts extinguished or left unsecured, up to cost, or at value if not at arm's length), shared among the properties by value; the creditor's cost is the debts' specified cost shared by value, plus outlays to protect its interest, less reserves; it disposes of the debt at its cost, the rest costing nil for a capital debt or deductible as a bad debt otherwise. Proven: a single property for one debt is disposed of for that debt, each property's share is within the total, a capital debt's remainder costs nothing, and a single property's cost is the debt's specified cost.

**Lean:** [`Canteen.ITA.SurrenderSeizure.Surrender.d`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L49), [`Canteen.ITA.SurrenderSeizure.Surrender.e`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L52), [`Canteen.ITA.SurrenderSeizure.Surrender.total`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L55), [`Canteen.ITA.SurrenderSeizure.Surrender.proceeds`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L58), [`Canteen.ITA.SurrenderSeizure.Seizure.cost`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L78), [`Canteen.ITA.SurrenderSeizure.Seizure.remainingCost`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L85), [`Canteen.ITA.SurrenderSeizure.Seizure.badDebt`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L89), [`Canteen.ITA.SurrenderSeizure.single`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L100), [`Canteen.ITA.SurrenderSeizure.proceeds_le`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L107), [`Canteen.ITA.SurrenderSeizure.capital_nil`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L113), [`Canteen.ITA.SurrenderSeizure.single_cost`](../../Canteen/ITA/S79/SurrenderSeizure.lean#L117)

### R188. Capitalizing the cost of borrowed money

**Status:** proven · **Citation:** ITA 21(1)-(5)

A taxpayer acquiring depreciable property (or incurring resource expenses) with borrowed money may elect to add the interest and financing costs of that year and the 3 before it to the property's cost (or the resource pool) instead of deducting them, and may continue in later years only while each year since has been capitalized in full. Proven: a partial election ends the chain, never more is capitalized than the costs, and capitalized and deducted add up to them.

**Lean:** [`Canteen.ITA.CapitalizedInterest.chain`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L48), [`Canteen.ITA.CapitalizedInterest.Borrowing.counted`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L53), [`Canteen.ITA.CapitalizedInterest.Borrowing.capitalized`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L60), [`Canteen.ITA.CapitalizedInterest.Borrowing.deducted`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L66), [`Canteen.ITA.CapitalizedInterest.chain_le`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L77), [`Canteen.ITA.CapitalizedInterest.broken`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L86), [`Canteen.ITA.CapitalizedInterest.capitalized_le`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L92), [`Canteen.ITA.CapitalizedInterest.split`](../../Canteen/ITA/S21/CapitalizedInterest.lean#L102)

### R189. Amalgamations: uncancelled shares, resource pools, exchanged shares

**Status:** proven · **Citation:** ITA 87(1.1), (1.2), (4.1)-(4.4) · **Uses:** R169, R170

On a vertical or sister merger, shares not cancelled count as shares received, and the resource pools continue as one; a new share issued on the same terms as a predecessor's carries its issue and acquisition dates, grandfathering and Part VI.1 elections; and a flow-through share agreement continues with the new corporation. Proven: kept shares on a vertical merger, pools add up, same terms carry the dates, and different terms lose grandfathering.

**Lean:** [`Canteen.ITA.AmalgamationDeemings.sharesReceived`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L41), [`Canteen.ITA.AmalgamationDeemings.continuedPool`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L49), [`Canteen.ITA.AmalgamationDeemings.carry`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L75), [`Canteen.ITA.AmalgamationDeemings.FlowThrough.continues`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L94), [`Canteen.ITA.AmalgamationDeemings.vertical_kept`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L103), [`Canteen.ITA.AmalgamationDeemings.pools_add`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L106), [`Canteen.ITA.AmalgamationDeemings.same_dates`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L109), [`Canteen.ITA.AmalgamationDeemings.lose_grandfather`](../../Canteen/ITA/S87/AmalgamationDeemings.lean#L114)

### R190. What a parent inherits on a winding-up

**Status:** proven · **Citation:** ITA 88(1)(e.1)-(e.31), (e.6), (e.61), (e.7), (e.9), (f) · **Uses:** R32

On a winding-up under 88(1), the subsidiary's reserves are claimed in its last year, its investment tax credits (limited after an acquisition of control to tax on the same business), gifts and foreign tax credits carry to the parent, the association tests count its taxable income and limits, and its depreciable property keeps its capital cost with the difference deemed allowance claimed. Proven: the parent's undepreciated capital cost is the subsidiary's proceeds, its capital cost never falls below the subsidiary's, and limited credits never exceed the tax on the same business.

**Lean:** [`Canteen.ITA.WindingUpContinuity.Depreciable.parentCapitalCost`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L34), [`Canteen.ITA.WindingUpContinuity.Depreciable.deemedAllowance`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L37), [`Canteen.ITA.WindingUpContinuity.Depreciable.parentUcc`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L39), [`Canteen.ITA.WindingUpContinuity.merge`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L49), [`Canteen.ITA.WindingUpContinuity.usableCredits`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L52), [`Canteen.ITA.WindingUpContinuity.combined`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L57), [`Canteen.ITA.WindingUpContinuity.subsidiaryAfter`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L60), [`Canteen.ITA.WindingUpContinuity.ucc_is_proceeds`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L70), [`Canteen.ITA.WindingUpContinuity.keeps_cost`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L78), [`Canteen.ITA.WindingUpContinuity.credits_le`](../../Canteen/ITA/S88/WindingUpContinuity.lean#L84)

### R191. Foreign mergers, and new shares deemed listed

**Status:** proven · **Citation:** ITA 87(8)-(8.2), (10)

When non-resident corporations merge so that substantially all their property, liabilities and shares pass to the new (or parent) corporation, a Canadian shareholder receiving only shares rolls over at its adjusted cost base unless it elects out; and a listed share exchanged on a public amalgamation and redeemed within 60 days stays listed until then. Proven: the rollover leaves no gain and carries the cost, electing out taxes the value, and without substantially all the property there is no foreign merger.

**Lean:** [`Canteen.ITA.ForeignMerger.Merger.foreign`](../../Canteen/ITA/S87/ForeignMerger.lean#L38), [`Canteen.ITA.ForeignMerger.rolls`](../../Canteen/ITA/S87/ForeignMerger.lean#L52), [`Canteen.ITA.ForeignMerger.proceeds`](../../Canteen/ITA/S87/ForeignMerger.lean#L55), [`Canteen.ITA.ForeignMerger.gain`](../../Canteen/ITA/S87/ForeignMerger.lean#L58), [`Canteen.ITA.ForeignMerger.newCost`](../../Canteen/ITA/S87/ForeignMerger.lean#L61), [`Canteen.ITA.ForeignMerger.deemedListed`](../../Canteen/ITA/S87/ForeignMerger.lean#L64), [`Canteen.ITA.ForeignMerger.no_gain`](../../Canteen/ITA/S87/ForeignMerger.lean#L79), [`Canteen.ITA.ForeignMerger.elect_out`](../../Canteen/ITA/S87/ForeignMerger.lean#L83), [`Canteen.ITA.ForeignMerger.needs_property`](../../Canteen/ITA/S87/ForeignMerger.lean#L87)

### R192. Reserves, pools and carryforwards on an amalgamation

**Status:** proven · **Citation:** ITA 87(2)(h), (i), (l), (m), (v), (z) · **Uses:** R166, R174

An amalgamated corporation takes over its predecessors' receivables and doubtful debt and instalment reserves, capital gains reserves (brought into income and claimable again), SR&ED pools, unused gifts and unused foreign tax credits. Proven: the balances add the predecessors', the new reserve never exceeds theirs, and every carryforward year is kept.

**Lean:** [`Canteen.ITA.AmalgamationPools.total`](../../Canteen/ITA/S87/AmalgamationPools.lean#L38), [`Canteen.ITA.AmalgamationPools.reservesIncluded`](../../Canteen/ITA/S87/AmalgamationPools.lean#L41), [`Canteen.ITA.AmalgamationPools.scientificPool`](../../Canteen/ITA/S87/AmalgamationPools.lean#L46), [`Canteen.ITA.AmalgamationPools.capitalGainsReserve`](../../Canteen/ITA/S87/AmalgamationPools.lean#L53), [`Canteen.ITA.AmalgamationPools.gifts`](../../Canteen/ITA/S87/AmalgamationPools.lean#L49), [`Canteen.ITA.AmalgamationPools.foreignTaxCredits`](../../Canteen/ITA/S87/AmalgamationPools.lean#L51), [`Canteen.ITA.AmalgamationPools.total_append`](../../Canteen/ITA/S87/AmalgamationPools.lean#L66), [`Canteen.ITA.AmalgamationPools.reserve_le`](../../Canteen/ITA/S87/AmalgamationPools.lean#L70), [`Canteen.ITA.AmalgamationPools.gifts_kept`](../../Canteen/ITA/S87/AmalgamationPools.lean#L74)

### R193. SR&ED pools and credits after an acquisition of control

**Status:** proven · **Citation:** ITA 37(6.1); 127(9.1), (9.2) · **Uses:** R166

After a loss restriction event, the SR&ED pool built before it survives only against income from the same (or a similar) business, and the investment tax credits earned before it only against the share of tax on that income (and refundable Part VII tax); the rest is ground or denied. Proven: a discontinued business keeps nothing, the usable pool is within the same business's income, no same-business income denies all the credits, and all income from the same business leaves the whole tax available.

**Lean:** [`Canteen.ITA.ControlChange.Pool.preEvent`](../../Canteen/ITA/S127/ControlChange.lean#L41), [`Canteen.ITA.ControlChange.Pool.reduction`](../../Canteen/ITA/S127/ControlChange.lean#L47), [`Canteen.ITA.ControlChange.Pool.usable`](../../Canteen/ITA/S127/ControlChange.lean#L50), [`Canteen.ITA.ControlChange.Credits.sameBusinessTax`](../../Canteen/ITA/S127/ControlChange.lean#L66), [`Canteen.ITA.ControlChange.Credits.denied`](../../Canteen/ITA/S127/ControlChange.lean#L71), [`Canteen.ITA.ControlChange.discontinued`](../../Canteen/ITA/S127/ControlChange.lean#L84), [`Canteen.ITA.ControlChange.usable_le`](../../Canteen/ITA/S127/ControlChange.lean#L91), [`Canteen.ITA.ControlChange.no_business`](../../Canteen/ITA/S127/ControlChange.lean#L93), [`Canteen.ITA.ControlChange.all_same`](../../Canteen/ITA/S127/ControlChange.lean#L97)

### R194. Suspended losses on money lenders' and adventurers' property

**Status:** proven · **Citation:** ITA 18(13)-(16) · **Uses:** D

A money lender's loss on a share or debt held in its lending business, or a trader's loss on inventory of an adventure in trade, is suspended when it or an affiliated person holds the same or an identical property 30 days after, and recognized when the group has been out of it for 30 days, on an emigration, just before an acquisition of control, or on a winding-up. Proven: the loss is never lost, it is allowed at once without a substitute, and other property is outside.

**Lean:** [`Canteen.ITA.InventoryLossSuspension.applies`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L54), [`Canteen.ITA.InventoryLossSuspension.lossNow`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L57), [`Canteen.ITA.InventoryLossSuspension.suspended`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L60), [`Canteen.ITA.InventoryLossSuspension.lossReleased`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L63), [`Canteen.ITA.InventoryLossSuspension.conserved`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L74), [`Canteen.ITA.InventoryLossSuspension.no_substitute`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L79), [`Canteen.ITA.InventoryLossSuspension.other_outside`](../../Canteen/ITA/S18/InventoryLossSuspension.lean#L83)

### R195. CCPC and substantive CCPC status

**Status:** proven · **Citation:** ITA 125(7) "Canadian-controlled private corporation"; 248(1) "substantive CCPC"

A private Canadian corporation is a CCPC unless non-residents and public corporations control it (as a group, in fact, or on aggregating their shares), or a class of its shares is listed (or, for the income pools, it elected out); a private corporation that is not a CCPC but is controlled by Canadian resident individuals (or would be on aggregating their shares) is a substantive CCPC. Proven: a foreign majority or a listing excludes it, the two statuses exclude each other, and the election matters only for the pools.

**Lean:** [`Canteen.ITA.CcpcStatus.votes`](../../Canteen/ITA/S125/CcpcStatus.lean#L51), [`Canteen.ITA.CcpcStatus.ccpc`](../../Canteen/ITA/S125/CcpcStatus.lean#L57), [`Canteen.ITA.CcpcStatus.substantive`](../../Canteen/ITA/S125/CcpcStatus.lean#L62), [`Canteen.ITA.CcpcStatus.foreign_majority`](../../Canteen/ITA/S125/CcpcStatus.lean#L76), [`Canteen.ITA.CcpcStatus.listed_out`](../../Canteen/ITA/S125/CcpcStatus.lean#L79), [`Canteen.ITA.CcpcStatus.exclusive`](../../Canteen/ITA/S125/CcpcStatus.lean#L82), [`Canteen.ITA.CcpcStatus.election_pools_only`](../../Canteen/ITA/S125/CcpcStatus.lean#L85)

### R196. Goodwill and class 14.1

**Status:** proven · **Citation:** ITA 13(34)-(39); 20(1)(b) · **Uses:** R96

Each business has one goodwill property, added to by goodwill acquired and by capital outlays that buy no property, and reduced (up to its cost) by goodwill disposed of and by capital receipts; former eligible capital property entered class 14.1 in 2017 at 4/3 of the cumulative eligible capital, with the difference deemed claimed, and on its disposal a quarter is added back so the never-deductible quarter is not recaptured; incorporation costs are deductible up to $3,000. Proven: goodwill disposed of and left add up to its cost, the 2017 allocation is within the class, the add-back is at most a quarter of the proceeds, and the incorporation deduction at most $3,000.

**Lean:** [`Canteen.ITA.GoodwillClass.disposedCost`](../../Canteen/ITA/S13/GoodwillClass.lean#L35), [`Canteen.ITA.GoodwillClass.Outlay.goodwill`](../../Canteen/ITA/S13/GoodwillClass.lean#L51), [`Canteen.ITA.GoodwillClass.receiptProceeds`](../../Canteen/ITA/S13/GoodwillClass.lean#L55), [`Canteen.ITA.GoodwillClass.Transition.capitalCost`](../../Canteen/ITA/S13/GoodwillClass.lean#L70), [`Canteen.ITA.GoodwillClass.Transition.goodwillCost`](../../Canteen/ITA/S13/GoodwillClass.lean#L78), [`Canteen.ITA.GoodwillClass.Transition.deemedAllowance`](../../Canteen/ITA/S13/GoodwillClass.lean#L81), [`Canteen.ITA.GoodwillClass.deemedAddition`](../../Canteen/ITA/S13/GoodwillClass.lean#L89), [`Canteen.ITA.GoodwillClass.goodwillLimit`](../../Canteen/ITA/S13/GoodwillClass.lean#L93), [`Canteen.ITA.GoodwillClass.incorporation`](../../Canteen/ITA/S13/GoodwillClass.lean#L98), [`Canteen.ITA.GoodwillClass.goodwill_split`](../../Canteen/ITA/S13/GoodwillClass.lean#L107), [`Canteen.ITA.GoodwillClass.allocation_within`](../../Canteen/ITA/S13/GoodwillClass.lean#L119), [`Canteen.ITA.GoodwillClass.quarter`](../../Canteen/ITA/S13/GoodwillClass.lean#L122), [`Canteen.ITA.GoodwillClass.incorporation_le`](../../Canteen/ITA/S13/GoodwillClass.lean#L125)

### R197. Taxable capital employed in Canada

**Status:** proven · **Citation:** ITA 181.2(1)-(4) · **Uses:** R72

A corporation's capital is its equity, untaxed reserves, loans, bonds and long-term debts (with its partnerships' share), less deficits and deferred tax debits; less its investments in other corporations and partnerships, it is taxable capital, and its Canadian proportion is taxable capital employed in Canada, which (with associated corporations') grinds the small business limit. Proven: never more than the capital, a pure holding company has none, and a wholly Canadian corporation's is all of it.

**Lean:** [`Canteen.ITA.TaxableCapital.capital`](../../Canteen/ITA/S181/TaxableCapital.lean#L52), [`Canteen.ITA.TaxableCapital.taxableCapital`](../../Canteen/ITA/S181/TaxableCapital.lean#L57), [`Canteen.ITA.TaxableCapital.employedInCanada`](../../Canteen/ITA/S181/TaxableCapital.lean#L60), [`Canteen.ITA.TaxableCapital.toBusinessLimit`](../../Canteen/ITA/S181/TaxableCapital.lean#L63), [`Canteen.ITA.TaxableCapital.employed_le`](../../Canteen/ITA/S181/TaxableCapital.lean#L74), [`Canteen.ITA.TaxableCapital.holding`](../../Canteen/ITA/S181/TaxableCapital.lean#L80), [`Canteen.ITA.TaxableCapital.all_canadian`](../../Canteen/ITA/S181/TaxableCapital.lean#L83)

### R198. Aggregate and adjusted aggregate investment income

**Status:** proven · **Citation:** ITA 129(4) "aggregate investment income"; 125(7) "adjusted aggregate investment income", "active asset" · **Uses:** R72

Aggregate investment income is net taxable capital gains (less net capital losses deducted) and property income other than deductible dividends, less property losses; the adjusted amount leaves out gains on active assets and the loss deduction, counts portfolio dividends, specified investment business income and life insurance amounts, and ignores the 91(4) deduction; the group's adjusted amount grinds the business limit. Proven: active asset gains never count, a portfolio dividend leaves AII unchanged, and the net capital loss deduction does not reduce the adjusted amount.

**Lean:** [`Canteen.ITA.AdjustedInvestmentIncome.aii`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L48), [`Canteen.ITA.AdjustedInvestmentIncome.aaii`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L53), [`Canteen.ITA.AdjustedInvestmentIncome.toBusinessLimit`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L59), [`Canteen.ITA.AdjustedInvestmentIncome.active_gains_out`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L70), [`Canteen.ITA.AdjustedInvestmentIncome.portfolio_counts`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L75), [`Canteen.ITA.AdjustedInvestmentIncome.ncl_ignored`](../../Canteen/ITA/S125/AdjustedInvestmentIncome.lean#L80)

### R199. Film and video production credits

**Status:** proven · **Citation:** ITA 125.4(1), (3), (5); 125.5(1), (3)

A certified Canadian film or video production earns a refundable credit of 25% of its labour expenditure, capped at 60% of the production's cost net of assistance (so at most 15% of it), which then reduces the production's cost; an accredited production services company earns 16% of its Canadian labour expenditure net of assistance. Proven: the 15% cap, no credit without the certificate, and the 16% cap.

**Lean:** [`Canteen.ITA.FilmCredits.Production.paraA`](../../Canteen/ITA/S125_4/FilmCredits.lean#L42), [`Canteen.ITA.FilmCredits.Production.paraB`](../../Canteen/ITA/S125_4/FilmCredits.lean#L46), [`Canteen.ITA.FilmCredits.Production.qualified`](../../Canteen/ITA/S125_4/FilmCredits.lean#L49), [`Canteen.ITA.FilmCredits.Production.credit`](../../Canteen/ITA/S125_4/FilmCredits.lean#L52), [`Canteen.ITA.FilmCredits.Production.costAfterCredit`](../../Canteen/ITA/S125_4/FilmCredits.lean#L55), [`Canteen.ITA.FilmCredits.Services.qualified`](../../Canteen/ITA/S125_4/FilmCredits.lean#L71), [`Canteen.ITA.FilmCredits.Services.credit`](../../Canteen/ITA/S125_4/FilmCredits.lean#L75), [`Canteen.ITA.FilmCredits.fifteen_percent`](../../Canteen/ITA/S125_4/FilmCredits.lean#L87), [`Canteen.ITA.FilmCredits.uncertified`](../../Canteen/ITA/S125_4/FilmCredits.lean#L95), [`Canteen.ITA.FilmCredits.services_le`](../../Canteen/ITA/S125_4/FilmCredits.lean#L98)

### R200. The clean technology investment tax credit

**Status:** proven · **Citation:** ITA 127.45(1), (2), (4)-(6), (10)-(13); 127.46(2), (6), (7) · **Uses:** R180

A taxable Canadian corporation (or REIT) earns a refundable credit of 30% (15% in 2034) of the capital cost, net of assistance, of clean technology property available for use from March 28, 2023, reduced by 10 points unless it elects to meet the prevailing wage and apprenticeship requirements (with per-day and per-hour additions to tax if it then falls short); disposing of, converting or exporting the property within 10 years recaptures the credit in proportion to the proceeds or value. Proven: at most 30%, 20% without the election, and never more recaptured than the credit.

**Lean:** [`Canteen.ITA.CleanTechnology.rate`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L28), [`Canteen.ITA.CleanTechnology.Property.base`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L46), [`Canteen.ITA.CleanTechnology.Property.appliedRate`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L49), [`Canteen.ITA.CleanTechnology.Property.credit`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L54), [`Canteen.ITA.CleanTechnology.recapture`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L57), [`Canteen.ITA.CleanTechnology.labourPenalty`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L61), [`Canteen.ITA.CleanTechnology.rate_le`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L70), [`Canteen.ITA.CleanTechnology.credit_le`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L80), [`Canteen.ITA.CleanTechnology.reduced`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L90), [`Canteen.ITA.CleanTechnology.recapture_le`](../../Canteen/ITA/S127_45/CleanTechnology.lean#L96)

### R201. The clean hydrogen investment tax credit

**Status:** proven · **Citation:** ITA 127.48(1)-(3), (16)-(18); 127.46(2) · **Uses:** R200

A taxable Canadian corporation earns a refundable credit on clean hydrogen property by the project's expected carbon intensity: 40% under 0.75, 25% under 2, 15% under 4 (15% for clean ammonia equipment), halved in 2034 and nil after, 10 points less without the labour election; late compliance reports cost 4% a year of the credits, and a higher actual intensity claws back the difference in rates. Proven: never more than 40%, nil at 4 or more, the penalty within the credits, and no recovery within the same tier.

**Lean:** [`Canteen.ITA.CleanHydrogen.rate`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L25), [`Canteen.ITA.CleanHydrogen.Property.appliedRate`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L39), [`Canteen.ITA.CleanHydrogen.Property.credit`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L42), [`Canteen.ITA.CleanHydrogen.Property.recovery`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L45), [`Canteen.ITA.CleanHydrogen.latePenalty`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L50), [`Canteen.ITA.CleanHydrogen.rate_le`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L59), [`Canteen.ITA.CleanHydrogen.dirty`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L70), [`Canteen.ITA.CleanHydrogen.penalty_le`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L74), [`Canteen.ITA.CleanHydrogen.same_tier`](../../Canteen/ITA/S127_48/CleanHydrogen.lean#L77)

### R202. The CCUS tax credit and its recovery

**Status:** proven · **Citation:** ITA 127.44(1), (2), (12); 211.92(2)-(4) · **Uses:** R200

Carbon capture, transportation, storage and use expenditures earn a refundable credit (60% for direct air capture, 50% for other capture, 37.5% for transportation, storage and use, halved from 2036 and nil after 2040), measured by the share of captured carbon expected to go to eligible uses; if the actual share over a project period falls more than five points short of the projection, the excess credit is recovered, all of it below 10%. Proven: never more than 60%, no recovery within five points, no credit without eligible use, and the accelerated recovery takes the whole credit.

**Lean:** [`Canteen.ITA.CarbonCapture.rate`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L35), [`Canteen.ITA.CarbonCapture.credit`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L49), [`Canteen.ITA.CarbonCapture.effectiveActual`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L53), [`Canteen.ITA.CarbonCapture.recovery`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L56), [`Canteen.ITA.CarbonCapture.preOperation`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L62), [`Canteen.ITA.CarbonCapture.rate_le`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L71), [`Canteen.ITA.CarbonCapture.within_five`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L74), [`Canteen.ITA.CarbonCapture.no_use`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L83), [`Canteen.ITA.CarbonCapture.accelerated`](../../Canteen/ITA/S127_44/CarbonCapture.lean#L85)

### R203. The clean electricity investment tax credit

**Status:** proven · **Citation:** ITA 127.491(1)-(3), (15)-(18); 127.46(2) · **Uses:** R200

Clean electricity property acquired from April 16, 2024 to 2034 earns 15% of its capital cost (5% without the labour election), deemed paid on account of tax or, for a tax-exempt entity that agrees to be bound, paid by the Minister; a disposition within 10 years (20 for natural gas) repays the credit in proportion to the proceeds, and a natural gas system whose emissions average over 68.5 tonnes per gigawatt hour repays it all. Proven: at most 15%, nothing for an exempt entity that has not agreed, and never more repaid than the credit.

**Lean:** [`Canteen.ITA.CleanElectricity.rate`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L27), [`Canteen.ITA.CleanElectricity.Property.eligible`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L47), [`Canteen.ITA.CleanElectricity.Property.credit`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L55), [`Canteen.ITA.CleanElectricity.recapture`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L58), [`Canteen.ITA.CleanElectricity.gasRecovery`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L62), [`Canteen.ITA.CleanElectricity.rate_le`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L71), [`Canteen.ITA.CleanElectricity.credit_le`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L79), [`Canteen.ITA.CleanElectricity.unagreed`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L89), [`Canteen.ITA.CleanElectricity.recapture_le`](../../Canteen/ITA/S127_491/CleanElectricity.lean#L93)

### R204. The clean technology manufacturing credit, and one credit per property

**Status:** proven · **Citation:** ITA 127.49(1), (2), (9)-(12); 127.47(3), (4.1) · **Uses:** R200, R201, R202, R203

Clean technology manufacturing and critical mineral processing equipment earns 30% of its capital cost from 2024 to 2031, stepping down to 20%, 10% and 5% and then nil, recaptured in proportion to the proceeds on a disposition, conversion or export within 10 years; each property earns only one clean economy credit, and a limited partner's credits are capped at its at-risk amount. Proven: at most 30%, never more recaptured than the credit, the credit chosen is the best available, and the at-risk cap.

**Lean:** [`Canteen.ITA.CleanManufacturing.rate`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L25), [`Canteen.ITA.CleanManufacturing.Property.credit`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L36), [`Canteen.ITA.CleanManufacturing.recapture`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L39), [`Canteen.ITA.CleanManufacturing.best`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L43), [`Canteen.ITA.CleanManufacturing.limitedPartnerCap`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L47), [`Canteen.ITA.CleanManufacturing.rate_le`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L55), [`Canteen.ITA.CleanManufacturing.credit_le`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L67), [`Canteen.ITA.CleanManufacturing.recapture_le`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L73), [`Canteen.ITA.CleanManufacturing.best_is_best`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L91), [`Canteen.ITA.CleanManufacturing.capped`](../../Canteen/ITA/S127_49/CleanManufacturing.lean#L94)

### R205. Applying investment tax credits against tax

**Status:** proven · **Citation:** ITA 127(5); 127(9) "investment tax credit" (c), (e), (f) · **Uses:** R166

Investment tax credits are deducted from tax otherwise payable: first those of the year and earlier years within the carryforward window, oldest first, then those of the next 3 years carried back, never more than the tax; what is used reduces the ledger, and credits beyond the window expire. Proven: each step takes at most the room left, the claim never exceeds the tax, and with no tax nothing is used.

**Lean:** [`Canteen.ITA.CreditCarryover.take`](../../Canteen/ITA/S127/CreditCarryover.lean#L28), [`Canteen.ITA.CreditCarryover.claim`](../../Canteen/ITA/S127/CreditCarryover.lean#L36), [`Canteen.ITA.CreditCarryover.expiring`](../../Canteen/ITA/S127/CreditCarryover.lean#L42), [`Canteen.ITA.CreditCarryover.take_le`](../../Canteen/ITA/S127/CreditCarryover.lean#L55), [`Canteen.ITA.CreditCarryover.claim_le`](../../Canteen/ITA/S127/CreditCarryover.lean#L65), [`Canteen.ITA.CreditCarryover.no_tax`](../../Canteen/ITA/S127/CreditCarryover.lean#L70)

### R206. The Atlantic investment tax credit and the apprenticeship job creation credit

**Status:** proven · **Citation:** ITA 127(9) "qualified property", "qualified resource property", "specified percentage" (a)(iii), (a.1), "apprenticeship expenditure", "eligible salary and wages" · **Uses:** R205

New buildings, machinery and equipment for manufacturing, farming, fishing, logging and the like in the Atlantic provinces, the Gaspé and the offshore region earn a 10% credit (resource property: 10% to 2013, 5% in 2014 and 2015, then nil unless grandfathered, nil from 2017); each apprentice in the first two years earns the lesser of $2,000 and 10% of eligible wages. Proven: the $2,000 cap and when it is reached, no credit outside the region, and resource property earns nothing from 2017.

**Lean:** [`Canteen.ITA.InvestmentCredits.atlanticCredit`](../../Canteen/ITA/S127/InvestmentCredits.lean#L28), [`Canteen.ITA.InvestmentCredits.resourceRate`](../../Canteen/ITA/S127/InvestmentCredits.lean#L31), [`Canteen.ITA.InvestmentCredits.resourceCredit`](../../Canteen/ITA/S127/InvestmentCredits.lean#L37), [`Canteen.ITA.InvestmentCredits.apprenticeship`](../../Canteen/ITA/S127/InvestmentCredits.lean#L40), [`Canteen.ITA.InvestmentCredits.apprenticeships`](../../Canteen/ITA/S127/InvestmentCredits.lean#L43), [`Canteen.ITA.InvestmentCredits.apprentice_cap`](../../Canteen/ITA/S127/InvestmentCredits.lean#L52), [`Canteen.ITA.InvestmentCredits.full_cap`](../../Canteen/ITA/S127/InvestmentCredits.lean#L55), [`Canteen.ITA.InvestmentCredits.elsewhere`](../../Canteen/ITA/S127/InvestmentCredits.lean#L61), [`Canteen.ITA.InvestmentCredits.resource_ended`](../../Canteen/ITA/S127/InvestmentCredits.lean#L64)

### R207. Foreign resource expenses

**Status:** proven · **Citation:** ITA 66.21(1) "adjusted cumulative foreign resource expense", "global foreign resource limit", (3), (4) · **Uses:** R169

A resident taxpayer deducts, for each country, the greater of 10% of its foreign resource pool and the least of 30% of it, its resource income from the country and its net foreign resource income, plus whatever part of its global limit (its foreign resource income base, and 30% of all its pools, less those amounts) it designates to the country; a negative pool is income. Proven: at least 10% of the pool, and never more than the pool.

**Lean:** [`Canteen.ITA.ForeignResource.paraA`](../../Canteen/ITA/S66/ForeignResource.lean#L46), [`Canteen.ITA.ForeignResource.totalA`](../../Canteen/ITA/S66/ForeignResource.lean#L52), [`Canteen.ITA.ForeignResource.globalLimit`](../../Canteen/ITA/S66/ForeignResource.lean#L54), [`Canteen.ITA.ForeignResource.designationsValid`](../../Canteen/ITA/S66/ForeignResource.lean#L58), [`Canteen.ITA.ForeignResource.deduction`](../../Canteen/ITA/S66/ForeignResource.lean#L61), [`Canteen.ITA.ForeignResource.negative`](../../Canteen/ITA/S66/ForeignResource.lean#L65), [`Canteen.ITA.ForeignResource.floor`](../../Canteen/ITA/S66/ForeignResource.lean#L75), [`Canteen.ITA.ForeignResource.deduction_le`](../../Canteen/ITA/S66/ForeignResource.lean#L81), [`Canteen.ITA.ForeignResource.paraA_le`](../../Canteen/ITA/S66/ForeignResource.lean#L87)

### R208. Successor resource pools, and pools after an acquisition of control

**Status:** proven · **Citation:** ITA 66.7(3)-(5), (10) · **Uses:** R169

A corporation that acquires resource property may deduct the original owner's remaining exploration pool in full, development pool at 30% and oil and gas property pool at 10%, but only against its income from the acquired properties (less other successor claims); after an acquisition of control, a corporation's own pools become successor pools, sheltering only income from the properties it then held. Proven: never more than the income from the properties, nor than the remaining pool, and no old-property income shelters nothing.

**Lean:** [`Canteen.ITA.SuccessorPools.Pool.rate`](../../Canteen/ITA/S66/SuccessorPools.lean#L32), [`Canteen.ITA.SuccessorPools.Successor.paraA`](../../Canteen/ITA/S66/SuccessorPools.lean#L49), [`Canteen.ITA.SuccessorPools.Successor.paraB`](../../Canteen/ITA/S66/SuccessorPools.lean#L52), [`Canteen.ITA.SuccessorPools.Successor.deduction`](../../Canteen/ITA/S66/SuccessorPools.lean#L55), [`Canteen.ITA.SuccessorPools.afterControl`](../../Canteen/ITA/S66/SuccessorPools.lean#L58), [`Canteen.ITA.SuccessorPools.deduction_le_income`](../../Canteen/ITA/S66/SuccessorPools.lean#L70), [`Canteen.ITA.SuccessorPools.deduction_le_pool`](../../Canteen/ITA/S66/SuccessorPools.lean#L74), [`Canteen.ITA.SuccessorPools.no_old_income`](../../Canteen/ITA/S66/SuccessorPools.lean#L81)

### R209. Immediate expensing

**Status:** proven · **Citation:** ITR 1100(0.1), (0.2); 1104(3.1)-(3.3) · **Uses:** R96

A CCPC (from April 19, 2021, property available for use before 2024) or a resident individual or their partnership (from 2022, before 2025) may deduct in full, up to $1.5 million a year shared among associated persons, the cost of new or arm's length depreciable property other than buildings, goodwill and the like, designated in the year (for others than a CCPC, up to the business's income). Proven: the limit is at most $1.5 million, the deduction never exceeds the limit or the property's cost, and buildings are never eligible.

**Lean:** [`Canteen.ITA.ImmediateExpensing.Property.eligible`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L48), [`Canteen.ITA.ImmediateExpensing.limit`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L57), [`Canteen.ITA.ImmediateExpensing.designatedUcc`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L71), [`Canteen.ITA.ImmediateExpensing.deduction`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L74), [`Canteen.ITA.ImmediateExpensing.limit_le`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L88), [`Canteen.ITA.ImmediateExpensing.deduction_le`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L97), [`Canteen.ITA.ImmediateExpensing.buildings_out`](../../Canteen/ITA/S13/ImmediateExpensing.lean#L104)

### R210. Capital cost allowance on rental property

**Status:** proven · **Citation:** ITR 1100(11)-(14.2); 1101(1ac) · **Uses:** R96

Capital cost allowance on classes with rental buildings is limited to net rental income before it, so it cannot create a rental loss, except for life insurers and real estate corporations (not on leaseholds leased to the landowner); a building is rental property if used principally to earn rent and not in an active business; and each rental building costing $50,000 or more is its own class. Proven: no rental loss is created, a real estate corporation is not limited, and never more than otherwise allowed.

**Lean:** [`Canteen.ITA.RentalPropertyCca.limit`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L39), [`Canteen.ITA.RentalPropertyCca.restricted`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L42), [`Canteen.ITA.RentalPropertyCca.allowed`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L45), [`Canteen.ITA.RentalPropertyCca.netRental`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L48), [`Canteen.ITA.RentalPropertyCca.rentalProperty`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L51), [`Canteen.ITA.RentalPropertyCca.separateClass`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L55), [`Canteen.ITA.RentalPropertyCca.no_loss`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L66), [`Canteen.ITA.RentalPropertyCca.real_estate`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L75), [`Canteen.ITA.RentalPropertyCca.allowed_le`](../../Canteen/ITA/S13/RentalPropertyCca.lean#L80)

### R211. Leasing property and specified leasing property

**Status:** proven · **Citation:** ITR 1100(1.1)-(1.12), (15)-(17) · **Uses:** R96, R210

Capital cost allowance on leasing property is limited to net leasing income, except for corporations whose principal business (90% of gross revenue) is leasing; and on specified leasing property (leased for over a year at arm's length, worth over $25,000) to the principal that would have been repaid on a notional loan of its value at the prescribed rate, compounded semi-annually, by the lease payments, nil in the year of acquisition if first used by such a lease. Proven: the notional principal never exceeds the loan, the allowance never exceeds the property's value, and a leasing corporation is not limited.

**Lean:** [`Canteen.ITA.LeasingPropertyCca.leasingAllowed`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L28), [`Canteen.ITA.LeasingPropertyCca.leasingCorporation`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L32), [`Canteen.ITA.LeasingPropertyCca.specified`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L37), [`Canteen.ITA.LeasingPropertyCca.amortize`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L41), [`Canteen.ITA.LeasingPropertyCca.specifiedAllowed`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L51), [`Canteen.ITA.LeasingPropertyCca.amortize_le`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L66), [`Canteen.ITA.LeasingPropertyCca.specified_le`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L73), [`Canteen.ITA.LeasingPropertyCca.leasing_corp`](../../Canteen/ITA/S13/LeasingPropertyCca.lean#L79)

### R212. Specified investment business and active business

**Status:** proven · **Citation:** ITA 125(7) · **Uses:** R136

A business whose principal purpose is to earn income from property (not a credit union's, nor leasing movable property) is a specified investment business, unless it employs more than five full-time employees throughout the year or an associated corporation's services stand in for them (never for a prescribed labour-sponsored venture capital corporation); any other business, not a personal services business, is an active business. Proven: six full-time employees make it active, and a business not principally earning property income, or leasing equipment, is never a specified investment business.

**Lean:** [`Canteen.ITA.BusinessCharacter.Business.specifiedInvestment`](../../Canteen/ITA/S125/BusinessCharacter.lean#L50), [`Canteen.ITA.BusinessCharacter.Business.character`](../../Canteen/ITA/S125/BusinessCharacter.lean#L55), [`Canteen.ITA.BusinessCharacter.activeIncome`](../../Canteen/ITA/S125/BusinessCharacter.lean#L59), [`Canteen.ITA.BusinessCharacter.investmentIncome`](../../Canteen/ITA/S125/BusinessCharacter.lean#L62), [`Canteen.ITA.BusinessCharacter.six_employees`](../../Canteen/ITA/S125/BusinessCharacter.lean#L75), [`Canteen.ITA.BusinessCharacter.not_property`](../../Canteen/ITA/S125/BusinessCharacter.lean#L80), [`Canteen.ITA.BusinessCharacter.equipment_leasing`](../../Canteen/ITA/S125/BusinessCharacter.lean#L84)

### R213. Upstream loans from foreign affiliates

**Status:** proven · **Citation:** ITA 90(6)-(15) · **Uses:** R46, R173

A loan from a foreign affiliate (or its partnership) to a specified debtor, unless 15(2) applies or a 90(8) exception does (repaid within two years, ordinary course, an arm's length lending business), includes the loan times the surplus entitlement in the creditor less that in an affiliate debtor; back-to-back loans are traced to the initial lender; a Canadian corporation may reserve what the affiliate's surplus would have sheltered as a dividend, added back each next year, and deducts the specified amount pro rata as the loan is repaid. Proven: the specified amount never exceeds the loan, sister affiliates of equal entitlement give nothing, arm's length debtors and two-year repayments are never included, the reserve never exceeds the inclusion, back-to-back amounts reconcile, and full repayment deducts the whole specified amount.

**Lean:** [`Canteen.ITA.UpstreamLoans.specifiedAmount`](../../Canteen/ITA/S90/UpstreamLoans.lean#L55), [`Canteen.ITA.UpstreamLoans.weighted`](../../Canteen/ITA/S90/UpstreamLoans.lean#L51), [`Canteen.ITA.UpstreamLoans.Debtor.specified`](../../Canteen/ITA/S90/UpstreamLoans.lean#L72), [`Canteen.ITA.UpstreamLoans.Exceptions.applies`](../../Canteen/ITA/S90/UpstreamLoans.lean#L94), [`Canteen.ITA.UpstreamLoans.Loan.inclusion`](../../Canteen/ITA/S90/UpstreamLoans.lean#L114), [`Canteen.ITA.UpstreamLoans.backToBack`](../../Canteen/ITA/S90/UpstreamLoans.lean#L124), [`Canteen.ITA.UpstreamLoans.Surplus.hybridCounts`](../../Canteen/ITA/S90/UpstreamLoans.lean#L148), [`Canteen.ITA.UpstreamLoans.Surplus.shelter`](../../Canteen/ITA/S90/UpstreamLoans.lean#L153), [`Canteen.ITA.UpstreamLoans.reserve`](../../Canteen/ITA/S90/UpstreamLoans.lean#L159), [`Canteen.ITA.UpstreamLoans.repaymentDeduction`](../../Canteen/ITA/S90/UpstreamLoans.lean#L166), [`Canteen.ITA.UpstreamLoans.schedule`](../../Canteen/ITA/S90/UpstreamLoans.lean#L179), [`Canteen.ITA.UpstreamLoans.specified_le`](../../Canteen/ITA/S90/UpstreamLoans.lean#L201), [`Canteen.ITA.UpstreamLoans.same_entitlement`](../../Canteen/ITA/S90/UpstreamLoans.lean#L206), [`Canteen.ITA.UpstreamLoans.arms_length`](../../Canteen/ITA/S90/UpstreamLoans.lean#L210), [`Canteen.ITA.UpstreamLoans.two_years`](../../Canteen/ITA/S90/UpstreamLoans.lean#L214), [`Canteen.ITA.UpstreamLoans.reserve_le`](../../Canteen/ITA/S90/UpstreamLoans.lean#L218), [`Canteen.ITA.UpstreamLoans.back_to_back`](../../Canteen/ITA/S90/UpstreamLoans.lean#L224), [`Canteen.ITA.UpstreamLoans.full_repayment`](../../Canteen/ITA/S90/UpstreamLoans.lean#L229)

### R214. Unpaid amounts

**Status:** proven · **Citation:** ITA 78

A deductible expense owed to a non-arm's length person and unpaid at the end of the second following year is included in the debtor's income for the third year, or, by a timely joint agreement, deemed paid and lent back (a late agreement also includes 25%); a corporation wound up before then includes it on winding-up; and remuneration unpaid 180 days after the year end is deductible only when paid, to the exclusion of 78(1). Proven: never more is included than the expense, a late agreement includes no more than none, remuneration is left to 78(4), an expense paid in time has no effect, and 78(4)'s two parts add up to the remuneration.

**Lean:** [`Canteen.ITA.UnpaidAmounts.Expense.outcome`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L64), [`Canteen.ITA.UnpaidAmounts.remunerationSplit`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L78), [`Canteen.ITA.UnpaidAmounts.inclusion_le`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L91), [`Canteen.ITA.UnpaidAmounts.late_le_none`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L108), [`Canteen.ITA.UnpaidAmounts.remuneration_out`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L121), [`Canteen.ITA.UnpaidAmounts.paid`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L125), [`Canteen.ITA.UnpaidAmounts.split_sum`](../../Canteen/ITA/S78/UnpaidAmounts.lean#L134)

### R215. Deemed year-ends and short years

**Status:** proven · **Citation:** ITA 249(3.1), (4); 256(9); 125(5)(b); ITR 1100(3) · **Uses:** R109, R136

An acquisition of control, or becoming or ceasing to be a CCPC, ends the taxation year immediately before and starts a new one, unless the previous year ended within seven days before and the corporation elects to extend it; control acquired during a day is deemed acquired at its start unless elected otherwise; and in a short year the business limit and capital cost allowance are prorated by days over 365. Proven: the new year always begins on the event's day, a stub the election could absorb is at most seven days, another acquisition of control in those days blocks the election, and the prorated limit never exceeds the full one.

**Lean:** [`Canteen.ITA.DeemedYearEnd.years`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L53), [`Canteen.ITA.DeemedYearEnd.withinSevenDays`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L50), [`Canteen.ITA.DeemedYearEnd.controlTime`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L61), [`Canteen.ITA.DeemedYearEnd.businessLimit`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L65), [`Canteen.ITA.DeemedYearEnd.cca`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L68), [`Canteen.ITA.DeemedYearEnd.new_year_begins`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L79), [`Canteen.ITA.DeemedYearEnd.stub`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L83), [`Canteen.ITA.DeemedYearEnd.stub_short`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L87), [`Canteen.ITA.DeemedYearEnd.blocked`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L92), [`Canteen.ITA.DeemedYearEnd.business_limit_le`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L99), [`Canteen.ITA.DeemedYearEnd.start_of_day`](../../Canteen/ITA/S249/DeemedYearEnd.lean#L105)

### R216. Corporate emigration

**Status:** proven · **Citation:** ITA 128.1(4)(a), (b); 219.1; 219.3 · **Uses:** R86, R178, R215

A corporation ceasing to be resident in Canada ends its year and is deemed to dispose of all its property at fair market value, then pays 25% (or a treaty's parent dividend rate, unless a main reason for the move was to reduce the tax) of its property's value over its paid-up capital and debts, the paid-up capital ignored where it becomes a foreign affiliate of a non-resident-controlled Canadian corporation. Proven: the tax never exceeds 25% of the property's value, ignoring the paid-up capital never lowers it, and a corporation whose capital and debts cover its property pays none.

**Lean:** [`Canteen.ITA.CorporateEmigration.Property.gain`](../../Canteen/ITA/S219/CorporateEmigration.lean#L44), [`Canteen.ITA.CorporateEmigration.Property.income`](../../Canteen/ITA/S219/CorporateEmigration.lean#L51), [`Canteen.ITA.CorporateEmigration.Facts.b`](../../Canteen/ITA/S219/CorporateEmigration.lean#L79), [`Canteen.ITA.CorporateEmigration.Facts.rateBp`](../../Canteen/ITA/S219/CorporateEmigration.lean#L82), [`Canteen.ITA.CorporateEmigration.Facts.tax`](../../Canteen/ITA/S219/CorporateEmigration.lean#L88), [`Canteen.ITA.CorporateEmigration.rate_le`](../../Canteen/ITA/S219/CorporateEmigration.lean#L104), [`Canteen.ITA.CorporateEmigration.tax_le`](../../Canteen/ITA/S219/CorporateEmigration.lean#L111), [`Canteen.ITA.CorporateEmigration.dumping_raises`](../../Canteen/ITA/S219/CorporateEmigration.lean#L114), [`Canteen.ITA.CorporateEmigration.no_surplus`](../../Canteen/ITA/S219/CorporateEmigration.lean#L121)

### R217. Available-for-use rules

**Status:** proven · **Citation:** ITA 13(26)-(32) · **Uses:** R96

No capital cost allowance until property becomes available for use: at the earliest of first use, delivery when capable of production, the special tests, disposition, and the start of the first year beginning more than 357 days after the year of acquisition (a building: use, completion, the same rolling start); a long-term project may elect to have its older unavailable cost become available year by year; property from a non-arm's length person keeps that person's status and acquisition time; and rent to a non-arm's length lessor before availability becomes Class 13 cost. Proven: never later than the rolling start or the disposition, available on acquisition from a non-arm's length user, and the project election never makes more available than the largest eligible cost.

**Lean:** [`Canteen.ITA.AvailableForUse.rollingStart`](../../Canteen/ITA/S13/AvailableForUse.lean#L38), [`Canteen.ITA.AvailableForUse.earliest`](../../Canteen/ITA/S13/AvailableForUse.lean#L66), [`Canteen.ITA.AvailableForUse.Property.availableForUse`](../../Canteen/ITA/S13/AvailableForUse.lean#L73), [`Canteen.ITA.AvailableForUse.uccAddition`](../../Canteen/ITA/S13/AvailableForUse.lean#L82), [`Canteen.ITA.AvailableForUse.projectSchedule`](../../Canteen/ITA/S13/AvailableForUse.lean#L88), [`Canteen.ITA.AvailableForUse.leaseCost`](../../Canteen/ITA/S13/AvailableForUse.lean#L94), [`Canteen.ITA.AvailableForUse.earliest_le`](../../Canteen/ITA/S13/AvailableForUse.lean#L105), [`Canteen.ITA.AvailableForUse.by_rolling_start`](../../Canteen/ITA/S13/AvailableForUse.lean#L119), [`Canteen.ITA.AvailableForUse.by_disposition`](../../Canteen/ITA/S13/AvailableForUse.lean#L129), [`Canteen.ITA.AvailableForUse.non_arms_length`](../../Canteen/ITA/S13/AvailableForUse.lean#L138), [`Canteen.ITA.AvailableForUse.project_total`](../../Canteen/ITA/S13/AvailableForUse.lean#L145)

### R218. Accrued interest on transfers of debt, and prepayment penalties

**Status:** proven · **Citation:** ITA 20(14), (14.1), (21); 18(9.1) · **Uses:** R49

Interest accrued to a debt's transfer is the seller's income and the buyer's deduction (as is pre-issue interest paid on issue, the issuer having nothing); a holder disposing of a debt at fair market value deducts the interest it included but never received; and a payment to reduce the rate or to repay early is interest to the extent of the value of the interest it replaces, unless it extends or converts the debt or is contingent. Proven: the buyer never deducts more than accrued, the issuer includes nothing, the disposition deduction never exceeds the interest included, deemed interest never exceeds the payment or the foregone interest, and contingent payments are never interest.

**Lean:** [`Canteen.ITA.DebtTransfers.accrued`](../../Canteen/ITA/S20/DebtTransfers.lean#L34), [`Canteen.ITA.DebtTransfers.Transfer.transferorInclusion`](../../Canteen/ITA/S20/DebtTransfers.lean#L48), [`Canteen.ITA.DebtTransfers.Transfer.transfereeDeduction`](../../Canteen/ITA/S20/DebtTransfers.lean#L51), [`Canteen.ITA.DebtTransfers.issueWithInterest`](../../Canteen/ITA/S20/DebtTransfers.lean#L54), [`Canteen.ITA.DebtTransfers.dispositionDeduction`](../../Canteen/ITA/S20/DebtTransfers.lean#L60), [`Canteen.ITA.DebtTransfers.Payment.deemedInterest`](../../Canteen/ITA/S20/DebtTransfers.lean#L87), [`Canteen.ITA.DebtTransfers.Payment.deductible`](../../Canteen/ITA/S20/DebtTransfers.lean#L91), [`Canteen.ITA.DebtTransfers.transferee_le`](../../Canteen/ITA/S20/DebtTransfers.lean#L104), [`Canteen.ITA.DebtTransfers.issuer_nothing`](../../Canteen/ITA/S20/DebtTransfers.lean#L110), [`Canteen.ITA.DebtTransfers.disposition_le`](../../Canteen/ITA/S20/DebtTransfers.lean#L114), [`Canteen.ITA.DebtTransfers.deemed_le`](../../Canteen/ITA/S20/DebtTransfers.lean#L120), [`Canteen.ITA.DebtTransfers.contingent_out`](../../Canteen/ITA/S20/DebtTransfers.lean#L126)

### R219. Reclassification, and acquisitions and dispositions of leased property

**Status:** proven · **Citation:** ITA 13(5)-(5.4) · **Uses:** R96

Property moving between classes takes with it depreciation of at least its cost over the old class's balance; a tenant buying the property in which it held a leasehold interest moves the interest's cost and allowance to the property; a lessee buying below value after deducting rent takes a cost of the lesser of value and cost plus that rent, the excess treated as allowance claimed; a gain on such an option is recapture; and a lessor disposing of property rented by a related lessee adds the lesser of that rent and the value over cost. Proven: the old class is never left negative, the leasehold's undepreciated amount moves intact, the lessee's undepreciated capital cost is still only what it paid, its deemed cost never exceeds the value, and the lessor's addition never exceeds the rent.

**Lean:** [`Canteen.ITA.LeasedPropertyAcquisitions.transferredDepreciation`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L31), [`Canteen.ITA.LeasedPropertyAcquisitions.oldUccAfter`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L36), [`Canteen.ITA.LeasedPropertyAcquisitions.Leasehold.proceeds`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L48), [`Canteen.ITA.LeasedPropertyAcquisitions.Purchase.deemedCost`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L68), [`Canteen.ITA.LeasedPropertyAcquisitions.Purchase.addedDepreciation`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L71), [`Canteen.ITA.LeasedPropertyAcquisitions.optionRecapture`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L76), [`Canteen.ITA.LeasedPropertyAcquisitions.lessorAddition`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L81), [`Canteen.ITA.LeasedPropertyAcquisitions.old_class_nonneg`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L92), [`Canteen.ITA.LeasedPropertyAcquisitions.leasehold_moves`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L99), [`Canteen.ITA.LeasedPropertyAcquisitions.ucc_is_cost`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L102), [`Canteen.ITA.LeasedPropertyAcquisitions.deemed_le_value`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L113), [`Canteen.ITA.LeasedPropertyAcquisitions.lessor_le`](../../Canteen/ITA/S13/LeasedPropertyAcquisitions.lean#L117)

### R220. Corporate instalments

**Status:** proven · **Citation:** ITA 157(1)-(1.4), (2.1); 161(4.1); 248(1) "balance-due day" · **Uses:** R136

A corporation pays monthly instalments on its estimated tax, its first instalment base, or its second base for two months and the rest of the first over ten; a small-CCPC (associated taxable income up to $500,000, taxable capital up to $10 million, claiming the small business deduction, compliant) may pay quarterly; none if the tax or base is $3,000 or less; and interest is measured against whichever method gives the least total. Proven: current-method instalments never exceed the tax, the two-base method never exceeds the first base, small taxes need no instalments, and the required total is never more than any method's.

**Lean:** [`Canteen.ITA.CorporateInstalments.monthly`](../../Canteen/ITA/S157/CorporateInstalments.lean#L42), [`Canteen.ITA.CorporateInstalments.quarterly`](../../Canteen/ITA/S157/CorporateInstalments.lean#L48), [`Canteen.ITA.CorporateInstalments.SmallCcpc.qualifies`](../../Canteen/ITA/S157/CorporateInstalments.lean#L69), [`Canteen.ITA.CorporateInstalments.exempt`](../../Canteen/ITA/S157/CorporateInstalments.lean#L73), [`Canteen.ITA.CorporateInstalments.schedule`](../../Canteen/ITA/S157/CorporateInstalments.lean#L76), [`Canteen.ITA.CorporateInstalments.choose`](../../Canteen/ITA/S157/CorporateInstalments.lean#L80), [`Canteen.ITA.CorporateInstalments.leastMethod`](../../Canteen/ITA/S157/CorporateInstalments.lean#L85), [`Canteen.ITA.CorporateInstalments.required`](../../Canteen/ITA/S157/CorporateInstalments.lean#L88), [`Canteen.ITA.CorporateInstalments.shortfalls`](../../Canteen/ITA/S157/CorporateInstalments.lean#L91), [`Canteen.ITA.CorporateInstalments.balanceDueMonths`](../../Canteen/ITA/S157/CorporateInstalments.lean#L99), [`Canteen.ITA.CorporateInstalments.monthly_current_le`](../../Canteen/ITA/S157/CorporateInstalments.lean#L117), [`Canteen.ITA.CorporateInstalments.two_bases_le`](../../Canteen/ITA/S157/CorporateInstalments.lean#L125), [`Canteen.ITA.CorporateInstalments.small_exempt`](../../Canteen/ITA/S157/CorporateInstalments.lean#L130), [`Canteen.ITA.CorporateInstalments.choose_le`](../../Canteen/ITA/S157/CorporateInstalments.lean#L134), [`Canteen.ITA.CorporateInstalments.least`](../../Canteen/ITA/S157/CorporateInstalments.lean#L140)

### R221. The surplus a foreign affiliate's dividend is paid from

**Status:** proven · **Citation:** ITR 5900(1); 5901(1)-(2.1) · **Uses:** R173

A foreign affiliate's dividend comes first from exempt surplus (net of hybrid and taxable deficits), then hybrid surplus, then taxable surplus (each net of the other deficits as the regulation directs), then pre-acquisition surplus; the corporation may elect taxable before hybrid, or the whole dividend from pre-acquisition surplus; a dividend paid more than 90 days into the year has its pre-acquisition portion redetermined at the year end; and each shareholder takes its proportion. Proven: the parts always add up to the dividend, never more comes from exempt surplus than there is, ample exempt surplus with no deficits covers it all, and the election leaves nothing from the surpluses.

**Lean:** [`Canteen.ITA.SurplusOrdering.offset`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L46), [`Canteen.ITA.SurplusOrdering.parts`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L54), [`Canteen.ITA.SurplusOrdering.electPreAcquisition`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L76), [`Canteen.ITA.SurplusOrdering.latePaid`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L79), [`Canteen.ITA.SurplusOrdering.share`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L87), [`Canteen.ITA.SurplusOrdering.parts_total`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L106), [`Canteen.ITA.SurplusOrdering.exempt_le`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L113), [`Canteen.ITA.SurplusOrdering.all_exempt`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L117), [`Canteen.ITA.SurplusOrdering.elect_all_pre`](../../Canteen/ITA/Reg5900/SurplusOrdering.lean#L127)

### R222. Failing to withhold or remit, and directors' liability

**Status:** proven · **Citation:** ITA 227(8), (9); 227.1

Failing to withhold costs 10% (20% for a repeated knowing failure); remitting late costs 3%, 5%, 7% or 10% by days late (20% repeated and knowing); and the directors at the time are liable with the corporation for the unremitted amounts, but only after the Crown's execution against it fails or its claim is proved in a dissolution or bankruptcy within six months, never for a duly diligent director, never more than two years after resignation, and with contribution among them. Proven: late remittance penalties never exceed 20%, a duly diligent director is never liable, nothing is recoverable until the corporation is pursued, and a director's liability never exceeds the corporation's.

**Lean:** [`Canteen.ITA.SourceDeductions.failureToWithhold`](../../Canteen/ITA/S227/SourceDeductions.lean#L30), [`Canteen.ITA.SourceDeductions.Remittance.rate`](../../Canteen/ITA/S227/SourceDeductions.lean#L42), [`Canteen.ITA.SourceDeductions.failureToRemit`](../../Canteen/ITA/S227/SourceDeductions.lean#L48), [`Canteen.ITA.SourceDeductions.withinTwoYears`](../../Canteen/ITA/S227/SourceDeductions.lean#L78), [`Canteen.ITA.SourceDeductions.Pursuit.recoverable`](../../Canteen/ITA/S227/SourceDeductions.lean#L89), [`Canteen.ITA.SourceDeductions.Claim.liability`](../../Canteen/ITA/S227/SourceDeductions.lean#L97), [`Canteen.ITA.SourceDeductions.contribution`](../../Canteen/ITA/S227/SourceDeductions.lean#L101), [`Canteen.ITA.SourceDeductions.rate_le`](../../Canteen/ITA/S227/SourceDeductions.lean#L113), [`Canteen.ITA.SourceDeductions.remit_le`](../../Canteen/ITA/S227/SourceDeductions.lean#L118), [`Canteen.ITA.SourceDeductions.diligent`](../../Canteen/ITA/S227/SourceDeductions.lean#L126), [`Canteen.ITA.SourceDeductions.first_the_corporation`](../../Canteen/ITA/S227/SourceDeductions.lean#L130), [`Canteen.ITA.SourceDeductions.liability_le`](../../Canteen/ITA/S227/SourceDeductions.lean#L136)

### R223. Reporting in a functional currency

**Status:** proven · **Citation:** ITA 261(1)-(9)

Tax results are computed in Canadian dollars, foreign amounts converted at the spot rate for the day they arose, unless a resident corporation elects within 60 days of a year's start to compute them in its functional currency (a qualifying currency that is its books' primary currency); a revocation applies from the first year beginning six months after it; the Act's dollar amounts are then converted at the year's first-day rate, its Canadian-dollar attributes and pre-transition debts at the rate on the last day before, so earlier currency movements on those debts give no gain or loss. Proven: the Canadian dollar is never a functional currency, conversion at par changes nothing, a late election does not apply, a debt repaid at the transition rate gives no gain, and a revocation never reaches back.

**Lean:** [`Canteen.ITA.FunctionalCurrency.Currency.qualifying`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L37), [`Canteen.ITA.FunctionalCurrency.functional`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L43), [`Canteen.ITA.FunctionalCurrency.convert`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L49), [`Canteen.ITA.FunctionalCurrency.Taxpayer.applies`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L68), [`Canteen.ITA.FunctionalCurrency.sixMonthsAfter`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L77), [`Canteen.ITA.FunctionalCurrency.revocationApplies`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L87), [`Canteen.ITA.FunctionalCurrency.dollarAmount`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L92), [`Canteen.ITA.FunctionalCurrency.transition`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L95), [`Canteen.ITA.FunctionalCurrency.debtGain`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L99), [`Canteen.ITA.FunctionalCurrency.cad_not_functional`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L111), [`Canteen.ITA.FunctionalCurrency.par`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L114), [`Canteen.ITA.FunctionalCurrency.late_election`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L117), [`Canteen.ITA.FunctionalCurrency.no_pre_transition_gain`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L121), [`Canteen.ITA.FunctionalCurrency.not_retroactive`](../../Canteen/ITA/S261/FunctionalCurrency.lean#L124)

### R224. A limited partner's resource expenses

**Status:** proven · **Citation:** ITA 66.8 · **Uses:** R101, R169

A limited partner's shares of the partnership's resource expenses for a fiscal period are limited to its at-risk amount less its share of investment tax credits and farming losses; the excess reduces its shares of oil and gas property, then development, then exploration, then each country's foreign resource expenses, then global foreign expenses, and is carried to its shares of the same classes for the next fiscal period. Proven: the reductions total the lesser of the excess and the shares, a partner fully at risk has none, and they never exceed the shares.

**Lean:** [`Canteen.ITA.LimitedPartnerResource.Shares.ordered`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L31), [`Canteen.ITA.LimitedPartnerResource.reductions`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L36), [`Canteen.ITA.LimitedPartnerResource.excess`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L41), [`Canteen.ITA.LimitedPartnerResource.Shares.reduction`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L50), [`Canteen.ITA.LimitedPartnerResource.Shares.deemed`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L54), [`Canteen.ITA.LimitedPartnerResource.Shares.carry`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L58), [`Canteen.ITA.LimitedPartnerResource.reductions_sum`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L75), [`Canteen.ITA.LimitedPartnerResource.fully_at_risk`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L84), [`Canteen.ITA.LimitedPartnerResource.reduced_le`](../../Canteen/ITA/S66/LimitedPartnerResource.lean#L88)

### R225. Foreign exchange gains and losses

**Status:** proven · **Citation:** ITA 39(1.1), (2), (2.01)-(2.03); 40(10), (11)

A currency gain or loss not on income account is a capital gain or loss from disposing of foreign currency (an individual nets them, ignoring the first $200); a foreign currency debt taken over by a non-arm's length holder to avoid that is deemed settled for what the holder paid; and after 111(12) realizes a loss or gain on such a debt at an acquisition of control, a later one is adjusted by it. Proven: never both an individual gain and loss, a net within $200 is ignored, repayment at the original rate gives nothing, the adjustment without history changes nothing, and a debt is never parked without an avoidance purpose.

**Lean:** [`Canteen.ITA.ForeignExchange.toCanadian`](../../Canteen/ITA/S39/ForeignExchange.lean#L29), [`Canteen.ITA.ForeignExchange.debtGain`](../../Canteen/ITA/S39/ForeignExchange.lean#L32), [`Canteen.ITA.ForeignExchange.capital`](../../Canteen/ITA/S39/ForeignExchange.lean#L37), [`Canteen.ITA.ForeignExchange.individualNet`](../../Canteen/ITA/S39/ForeignExchange.lean#L40), [`Canteen.ITA.ForeignExchange.parked`](../../Canteen/ITA/S39/ForeignExchange.lean#L44), [`Canteen.ITA.ForeignExchange.parkingGain`](../../Canteen/ITA/S39/ForeignExchange.lean#L48), [`Canteen.ITA.ForeignExchange.adjusted`](../../Canteen/ITA/S39/ForeignExchange.lean#L53), [`Canteen.ITA.ForeignExchange.not_both`](../../Canteen/ITA/S39/ForeignExchange.lean#L68), [`Canteen.ITA.ForeignExchange.within_200`](../../Canteen/ITA/S39/ForeignExchange.lean#L70), [`Canteen.ITA.ForeignExchange.same_rate`](../../Canteen/ITA/S39/ForeignExchange.lean#L74), [`Canteen.ITA.ForeignExchange.no_history`](../../Canteen/ITA/S39/ForeignExchange.lean#L77), [`Canteen.ITA.ForeignExchange.no_purpose`](../../Canteen/ITA/S39/ForeignExchange.lean#L80)

### R226. The base erosion rules for foreign affiliates

**Status:** proven · **Citation:** ITA 95(2)(a.1)-(a.4), (b) · **Uses:** R173, R183

A foreign affiliate's income from selling property whose cost is relevant to a Canadian business (not made or located in its own country), from insuring Canadian risks, from Canadian debts and leases, and from services deductible in Canada or performed by Canadians, is income from a business other than an active business, unless (for sales, insurance and debts) more than 90% of the revenue is from arm's length (foreign) persons. Proven: never more than the sales or services income is caught, and goods made in the affiliate's own country never are.

**Lean:** [`Canteen.ITA.BaseErosion.Sale.tainted`](../../Canteen/ITA/S95/BaseErosion.lean#L46), [`Canteen.ITA.BaseErosion.salesExcepted`](../../Canteen/ITA/S95/BaseErosion.lean#L48), [`Canteen.ITA.BaseErosion.salesIncluded`](../../Canteen/ITA/S95/BaseErosion.lean#L55), [`Canteen.ITA.BaseErosion.insuranceIncluded`](../../Canteen/ITA/S95/BaseErosion.lean#L61), [`Canteen.ITA.BaseErosion.debtIncluded`](../../Canteen/ITA/S95/BaseErosion.lean#L68), [`Canteen.ITA.BaseErosion.partnershipDebtIncluded`](../../Canteen/ITA/S95/BaseErosion.lean#L73), [`Canteen.ITA.BaseErosion.servicesIncluded`](../../Canteen/ITA/S95/BaseErosion.lean#L87), [`Canteen.ITA.BaseErosion.sales_le`](../../Canteen/ITA/S95/BaseErosion.lean#L108), [`Canteen.ITA.BaseErosion.local_goods`](../../Canteen/ITA/S95/BaseErosion.lean#L114), [`Canteen.ITA.BaseErosion.services_le`](../../Canteen/ITA/S95/BaseErosion.lean#L121)

### R227. Patronage dividends

**Status:** proven · **Citation:** ITA 135(1), (2), (2.1), (3), (5), (7)

A business deducts the payments it makes, under allocations in proportion to patronage held out to its customers, within the year or 12 months after; if it does not allocate to all customers at the same rate, only up to its income from member business plus its non-member allocations, the rest carried forward against later member income. It withholds 15% of each payment to a taxable Canadian resident beyond $100 in the calendar year, and the recipient includes the payment unless it relates to consumer goods or services. Proven: the deduction never exceeds the payments, withholding never exceeds 15%, the first $100 is never withheld on, and the carryforward never exceeds what was left undeducted.

**Lean:** [`Canteen.ITA.PatronageDividends.Year.paid`](../../Canteen/ITA/S135/PatronageDividends.lean#L44), [`Canteen.ITA.PatronageDividends.Year.nonMemberPaid`](../../Canteen/ITA/S135/PatronageDividends.lean#L46), [`Canteen.ITA.PatronageDividends.Year.deduction`](../../Canteen/ITA/S135/PatronageDividends.lean#L48), [`Canteen.ITA.PatronageDividends.Year.undeducted`](../../Canteen/ITA/S135/PatronageDividends.lean#L52), [`Canteen.ITA.PatronageDividends.carryforward`](../../Canteen/ITA/S135/PatronageDividends.lean#L56), [`Canteen.ITA.PatronageDividends.withholding`](../../Canteen/ITA/S135/PatronageDividends.lean#L61), [`Canteen.ITA.PatronageDividends.inclusion`](../../Canteen/ITA/S135/PatronageDividends.lean#L65), [`Canteen.ITA.PatronageDividends.deduction_le`](../../Canteen/ITA/S135/PatronageDividends.lean#L74), [`Canteen.ITA.PatronageDividends.withholding_le`](../../Canteen/ITA/S135/PatronageDividends.lean#L82), [`Canteen.ITA.PatronageDividends.first_hundred`](../../Canteen/ITA/S135/PatronageDividends.lean#L88), [`Canteen.ITA.PatronageDividends.carry_le`](../../Canteen/ITA/S135/PatronageDividends.lean#L93)

### R228. Currency gains and losses on repaying an upstream loan

**Status:** proven · **Citation:** ITA 39(2.1)-(2.3) · **Uses:** R213, R225

A Canadian corporation (or partnership) repaying a loan from a foreign affiliate of a qualifying entity (itself, its wholly-owning Canadian parents, corporations wholly owned in the group, and partnerships of them) reduces its foreign exchange gain or loss by twice the foreign accrual property income the creditor's mirror loss or gain would give those entities, unless they elected before 2019. Proven: the reduction never exceeds the gain or loss, the election turns it off, a wholly-owned creditor's equal mirror amount eliminates it, and with no qualifying entity nothing is reduced.

**Lean:** [`Canteen.ITA.UpstreamLoanCurrency.Entity.qualifying`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L51), [`Canteen.ITA.UpstreamLoanCurrency.Creditor.twice`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L73), [`Canteen.ITA.UpstreamLoanCurrency.Repayment.reduction`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L78), [`Canteen.ITA.UpstreamLoanCurrency.Repayment.adjusted`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L82), [`Canteen.ITA.UpstreamLoanCurrency.reduction_le`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L93), [`Canteen.ITA.UpstreamLoanCurrency.elected_unchanged`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L99), [`Canteen.ITA.UpstreamLoanCurrency.wholly_owned`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L111), [`Canteen.ITA.UpstreamLoanCurrency.outsiders`](../../Canteen/ITA/S39/UpstreamLoanCurrency.lean#L117)

### R229. A landlord's payment to cancel a lease

**Status:** proven · **Citation:** ITA 18(1)(q); 20(1)(z), (z.1)

A landlord's payment to cancel a lease is deductible only over the remaining term it bought back (with renewals, at most 40 years), year by year while it or a non-arm's length person owns the property; in the first year neither does, what is left (half of it for capital property) is deducted at once. Proven: the deductions never exceed the payment, and a property kept throughout a term deducts all of it.

**Lean:** [`Canteen.ITA.LeaseCancellation.Payment.term`](../../Canteen/ITA/S20/LeaseCancellation.lean#L40), [`Canteen.ITA.LeaseCancellation.Payment.toDay`](../../Canteen/ITA/S20/LeaseCancellation.lean#L43), [`Canteen.ITA.LeaseCancellation.Payment.schedule`](../../Canteen/ITA/S20/LeaseCancellation.lean#L46), [`Canteen.ITA.LeaseCancellation.Payment.deductions`](../../Canteen/ITA/S20/LeaseCancellation.lean#L55), [`Canteen.ITA.LeaseCancellation.Payment.neverDeducted`](../../Canteen/ITA/S20/LeaseCancellation.lean#L58), [`Canteen.ITA.LeaseCancellation.schedule_le`](../../Canteen/ITA/S20/LeaseCancellation.lean#L88), [`Canteen.ITA.LeaseCancellation.deductions_le`](../../Canteen/ITA/S20/LeaseCancellation.lean#L101), [`Canteen.ITA.LeaseCancellation.owned_throughout`](../../Canteen/ITA/S20/LeaseCancellation.lean#L105)

### R230. Reorganizations among foreign affiliates

**Status:** proven · **Citation:** ITA 95(1) "designated liquidation and dissolution"; 95(2)(c), (d), (d.1), (e) · **Uses:** R173

A foreign affiliate's exchange of another affiliate's shares (not at a loss) for a third affiliate's shares is deferred, the new shares taking the old relevant cost base less other consideration; foreign mergers roll shares and property over at their relevant cost base; a liquidation into another affiliate rolls property over at its relevant cost base if it is a designated liquidation (90% surplus entitlement, distributions or ownership) or the property is excluded property shares, and otherwise realizes it at fair market value, the shares being disposed of at their cost on a designated liquidation. Proven: no gain on an exchange unless the other consideration exceeds the cost base; one class of shares received carries the cost base exactly; a designated liquidation rolls every property over, and its non-excluded shares realize nothing.

**Lean:** [`Canteen.ITA.AffiliateReorganizations.Exchange.applies`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L46), [`Canteen.ITA.AffiliateReorganizations.Exchange.shareCosts`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L49), [`Canteen.ITA.AffiliateReorganizations.Exchange.proceeds`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L53), [`Canteen.ITA.AffiliateReorganizations.Exchange.gain`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L56), [`Canteen.ITA.AffiliateReorganizations.mergerRollover`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L61), [`Canteen.ITA.AffiliateReorganizations.Liquidation.designated`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L80), [`Canteen.ITA.AffiliateReorganizations.Distributed.proceeds`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L92), [`Canteen.ITA.AffiliateReorganizations.formula`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L96), [`Canteen.ITA.AffiliateReorganizations.shareProceeds`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L99), [`Canteen.ITA.AffiliateReorganizations.no_gain`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L121), [`Canteen.ITA.AffiliateReorganizations.one_class`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L132), [`Canteen.ITA.AffiliateReorganizations.designated_rollover`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L139), [`Canteen.ITA.AffiliateReorganizations.designated_share`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L143), [`Canteen.ITA.AffiliateReorganizations.designated_excluded_le`](../../Canteen/ITA/S95/AffiliateReorganizations.lean#L148)

### R231. The capital tax on financial institutions

**Status:** proven · **Citation:** ITA 190(1) "financial institution"; 190.1(1)-(6); 190.11(a); 190.12; 190.13(a); 190.14; 190.15

A bank, trust company, deposit-taking mortgage lender, life insurer or holding corporation of them pays 1.25% of its taxable capital employed in Canada (capital less investments in related financial institutions, in the proportion of its Canadian to total assets) above a $1 billion capital deduction shared within a related group, prorated for a short year; less its Part I tax and its unused Part I tax credits of the 7 years before and 3 after, claimed oldest first, and restricted across an acquisition of control. Proven: the credits claimed never exceed the tax left, each is claimed only to the extent unclaimed, Part I tax at least the gross tax leaves nothing payable, and capital employed under $1 billion bears no tax.

**Lean:** [`Canteen.ITA.FinancialInstitutionsCapitalTax.Kind.financialInstitution`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L43), [`Canteen.ITA.FinancialInstitutionsCapitalTax.Balance.capital`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L60), [`Canteen.ITA.FinancialInstitutionsCapitalTax.Balance.taxableCapital`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L63), [`Canteen.ITA.FinancialInstitutionsCapitalTax.Balance.employedInCanada`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L66), [`Canteen.ITA.FinancialInstitutionsCapitalTax.capitalDeduction`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L69), [`Canteen.ITA.FinancialInstitutionsCapitalTax.gross`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L73), [`Canteen.ITA.FinancialInstitutionsCapitalTax.unusedCredit`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L78), [`Canteen.ITA.FinancialInstitutionsCapitalTax.claim`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L88), [`Canteen.ITA.FinancialInstitutionsCapitalTax.payable`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L93), [`Canteen.ITA.FinancialInstitutionsCapitalTax.acrossControl`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L97), [`Canteen.ITA.FinancialInstitutionsCapitalTax.claim_le`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L112), [`Canteen.ITA.FinancialInstitutionsCapitalTax.claim_each`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L119), [`Canteen.ITA.FinancialInstitutionsCapitalTax.part_I_covers`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L128), [`Canteen.ITA.FinancialInstitutionsCapitalTax.under_deduction`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L132), [`Canteen.ITA.FinancialInstitutionsCapitalTax.payable_le`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L136), [`Canteen.ITA.FinancialInstitutionsCapitalTax.across_le`](../../Canteen/ITA/S190/FinancialInstitutionsCapitalTax.lean#L140)

### R232. A foreign affiliate's exempt, taxable and hybrid surplus

**Status:** proven · **Citation:** ITR 5907(1) "exempt earnings", "exempt surplus", "taxable earnings", "taxable surplus", "underlying foreign tax applicable" · **Uses:** R221

A foreign affiliate's active business earnings in Canada or a designated treaty country, while resident in one, and the non-taxable half of its capital gains, are exempt earnings; its other active business earnings, foreign accrual property income and the taxable half of gains are taxable earnings; gains on shares of other affiliates are hybrid; each net of the tax on it. The surplus accounts run forward with earnings, dividends received and dividends paid, and a dividend out of taxable surplus carries the proportionate underlying foreign tax, plus any further amount claimed. Proven: every cent of earnings net of tax lands in exactly one account; a treaty-country affiliate's local active earnings add nothing to taxable surplus; and the tax applicable never exceeds the underlying foreign tax, all of it going with a dividend of the whole taxable surplus.

**Lean:** [`Canteen.ITA.SurplusAccounts.Year.activeExempt`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L49), [`Canteen.ITA.SurplusAccounts.Year.activeTaxable`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L53), [`Canteen.ITA.SurplusAccounts.Year.taxableGains`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L56), [`Canteen.ITA.SurplusAccounts.Year.exemptGains`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L58), [`Canteen.ITA.SurplusAccounts.Year.exemptNet`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L60), [`Canteen.ITA.SurplusAccounts.Year.taxableNet`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L63), [`Canteen.ITA.SurplusAccounts.Year.hybridNet`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L66), [`Canteen.ITA.SurplusAccounts.roll`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L103), [`Canteen.ITA.SurplusAccounts.uftApplicable`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L111), [`Canteen.ITA.SurplusAccounts.conserved`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L122), [`Canteen.ITA.SurplusAccounts.treaty_active`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L130), [`Canteen.ITA.SurplusAccounts.non_treaty_active`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L136), [`Canteen.ITA.SurplusAccounts.uft_all`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L140), [`Canteen.ITA.SurplusAccounts.uft_le`](../../Canteen/ITA/Reg5900/SurplusAccounts.lean#L149)

### R233. SR&ED expenditures and the prescribed proxy amount

**Status:** proven · **Citation:** ITA 37(8), (9)-(9.5); 127(9) "qualified expenditure", (18), (26); 248(1) "specified employee"; ITR 2900(4)-(10) · **Uses:** R166

SR&ED expenditures are, by the traditional method, those all or substantially all or directly attributable to SR&ED in Canada, overhead included; by the proxy method, only salaries for the time on SR&ED, materials, dedicated leases, half of shared leases and work on the taxpayer's behalf, with 55% of the salary base (no bonuses) as a prescribed proxy amount for overhead, capped by other business deductions. A specified employee's salary counts up to five times the Year's Maximum Pensionable Earnings (2.5 times, and 75%, in the proxy base), shared across an associated group only by agreement. Qualified expenditures take 80% of arm's length contracts, none of non-arm's length work or non-taxable suppliers, less assistance, and amounts unpaid 180 days after the year wait until paid. Proven: the specified employee caps, the traditional method has no proxy amount, and related contracts never qualify.

**Lean:** [`Canteen.ITA.ResearchExpenditures.Employee.portion`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L55), [`Canteen.ITA.ResearchExpenditures.Employee.expenditure`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L59), [`Canteen.ITA.ResearchExpenditures.Employee.proxyBase`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L64), [`Canteen.ITA.ResearchExpenditures.Facts.salaries`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L101), [`Canteen.ITA.ResearchExpenditures.Facts.inHouse`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L103), [`Canteen.ITA.ResearchExpenditures.Facts.current`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L107), [`Canteen.ITA.ResearchExpenditures.Facts.proxyAmount`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L111), [`Canteen.ITA.ResearchExpenditures.Facts.qualifiedCurrent`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L118), [`Canteen.ITA.ResearchExpenditures.Facts.qualifiedCapital`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L122), [`Canteen.ITA.ResearchExpenditures.specified_cap`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L132), [`Canteen.ITA.ResearchExpenditures.proxy_specified`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L139), [`Canteen.ITA.ResearchExpenditures.traditional_no_proxy`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L144), [`Canteen.ITA.ResearchExpenditures.related_contracts`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L147), [`Canteen.ITA.ResearchExpenditures.contracts_le`](../../Canteen/ITA/S37/ResearchExpenditures.lean#L151)

### R234. Tax deferred cooperative shares

**Status:** proven · **Citation:** ITA 135.1 · **Uses:** R227

A patronage dividend paid by an agricultural cooperative in shares (issued 2006 to 2030, not redeemable for more, nor within five years but on disability, leaving or death) is included not on receipt but as elected or on disposition, beyond the tax paid balance already elected; the cooperative deducts such payments only up to 85% of member income; nothing is withheld on issue, 15% on redemption; pledging or reducing paid-up capital is a disposition at the patronage amount. Proven: each year, the inclusion and the change in the tax paid balance account exactly for the proceeds, so over any run of years the patronage is taxed once; nothing is included on receipt without an election; the cooperative's deduction is within 85% of member income.

**Lean:** [`Canteen.ITA.CooperativeShares.Share.qualifies`](../../Canteen/ITA/S135/CooperativeShares.lean#L51), [`Canteen.ITA.CooperativeShares.allowable`](../../Canteen/ITA/S135/CooperativeShares.lean#L55), [`Canteen.ITA.CooperativeShares.Year.electedInclusion`](../../Canteen/ITA/S135/CooperativeShares.lean#L69), [`Canteen.ITA.CooperativeShares.Year.inclusion`](../../Canteen/ITA/S135/CooperativeShares.lean#L72), [`Canteen.ITA.CooperativeShares.Year.balance`](../../Canteen/ITA/S135/CooperativeShares.lean#L75), [`Canteen.ITA.CooperativeShares.inclusions`](../../Canteen/ITA/S135/CooperativeShares.lean#L78), [`Canteen.ITA.CooperativeShares.cooperativeDeduction`](../../Canteen/ITA/S135/CooperativeShares.lean#L83), [`Canteen.ITA.CooperativeShares.deemedProceeds`](../../Canteen/ITA/S135/CooperativeShares.lean#L86), [`Canteen.ITA.CooperativeShares.issueWithholding`](../../Canteen/ITA/S135/CooperativeShares.lean#L91), [`Canteen.ITA.CooperativeShares.redemptionWithholding`](../../Canteen/ITA/S135/CooperativeShares.lean#L94), [`Canteen.ITA.CooperativeShares.accounts`](../../Canteen/ITA/S135/CooperativeShares.lean#L109), [`Canteen.ITA.CooperativeShares.lifetime`](../../Canteen/ITA/S135/CooperativeShares.lean#L114), [`Canteen.ITA.CooperativeShares.deferred`](../../Canteen/ITA/S135/CooperativeShares.lean#L125), [`Canteen.ITA.CooperativeShares.cooperative_le`](../../Canteen/ITA/S135/CooperativeShares.lean#L129)

### R235. Credit unions

**Status:** proven · **Citation:** ITA 137(2)-(7) · **Uses:** R136

A credit union deducts bonus interest and allocations in proportion to borrowing paid within the year or 12 months after; members include borrowing allocations on business or investment loans; payments on members' unlisted shares are interest, not dividends. Its additional deduction (the small business rate on the lesser of taxable income and 4/3 of 5% of member deposits and shares less the preferred-rate amount, beyond the small business base) was phased out by 2017. It may pass its dividends and non-taxable gains to member credit unions, and is a private corporation only for the listed purposes. Proven: no additional deduction for a year after 2016, never more than the full rate on the base, the phase-out never above 100%, the preferred-rate amount never falls.

**Lean:** [`Canteen.ITA.CreditUnions.paymentsDeduction`](../../Canteen/ITA/S137/CreditUnions.lean#L32), [`Canteen.ITA.CreditUnions.memberInclusion`](../../Canteen/ITA/S137/CreditUnions.lean#L37), [`Canteen.ITA.CreditUnions.interest`](../../Canteen/ITA/S137/CreditUnions.lean#L40), [`Canteen.ITA.CreditUnions.maximumCumulativeReserve`](../../Canteen/ITA/S137/CreditUnions.lean#L45), [`Canteen.ITA.CreditUnions.preferredRateAmount`](../../Canteen/ITA/S137/CreditUnions.lean#L48), [`Canteen.ITA.CreditUnions.phaseOut`](../../Canteen/ITA/S137/CreditUnions.lean#L53), [`Canteen.ITA.CreditUnions.base`](../../Canteen/ITA/S137/CreditUnions.lean#L58), [`Canteen.ITA.CreditUnions.additionalDeduction`](../../Canteen/ITA/S137/CreditUnions.lean#L62), [`Canteen.ITA.CreditUnions.allocate`](../../Canteen/ITA/S137/CreditUnions.lean#L66), [`Canteen.ITA.CreditUnions.privateFor`](../../Canteen/ITA/S137/CreditUnions.lean#L83), [`Canteen.ITA.CreditUnions.phased_out`](../../Canteen/ITA/S137/CreditUnions.lean#L91), [`Canteen.ITA.CreditUnions.additional_le`](../../Canteen/ITA/S137/CreditUnions.lean#L96), [`Canteen.ITA.CreditUnions.phaseOut_le`](../../Canteen/ITA/S137/CreditUnions.lean#L105), [`Canteen.ITA.CreditUnions.pra_grows`](../../Canteen/ITA/S137/CreditUnions.lean#L111), [`Canteen.ITA.CreditUnions.personal_loan`](../../Canteen/ITA/S137/CreditUnions.lean#L114)

### R236. Which capital cost allowance class a property joins

**Status:** proven · **Citation:** ITR 1101(1), (1a), (5b.1), (5p), (5q); 1102(14), (14.11), (14.12) · **Uses:** R96

Properties of a class used in different businesses, or in a business and to earn property income, are in separate classes; eligible non-residential buildings and Class 8 office equipment of $1,000 or more may be elected into classes of their own. Property acquired from a non-arm's length person or in a butterfly keeps the transferor's class, except that Class 41 property stays there only up to the transferor's Class 41 balance. Proven: different businesses never share a class, a rollover keeps the transferor's class, and the Class 41 split adds up to the cost without exceeding the transferor's balance.

**Lean:** [`Canteen.ITA.ClassRules.Property.key`](../../Canteen/ITA/S13/ClassRules.lean#L56), [`Canteen.ITA.ClassRules.pools`](../../Canteen/ITA/S13/ClassRules.lean#L62), [`Canteen.ITA.ClassRules.officeEquipmentEligible`](../../Canteen/ITA/S13/ClassRules.lean#L67), [`Canteen.ITA.ClassRules.class41Split`](../../Canteen/ITA/S13/ClassRules.lean#L71), [`Canteen.ITA.ClassRules.separate_businesses`](../../Canteen/ITA/S13/ClassRules.lean#L83), [`Canteen.ITA.ClassRules.rollover_keeps`](../../Canteen/ITA/S13/ClassRules.lean#L90), [`Canteen.ITA.ClassRules.split_total`](../../Canteen/ITA/S13/ClassRules.lean#L95), [`Canteen.ITA.ClassRules.split_le`](../../Canteen/ITA/S13/ClassRules.lean#L100)

### R237. Recapture of SR&ED investment tax credits

**Status:** proven · **Citation:** ITA 127(27)-(35) · **Uses:** R166, R233

Property whose cost earned an SR&ED investment tax credit, converted to commercial use or disposed of within 10 years, gives back the lesser of the credit and the credit rate on the proceeds (at arm's length) or value (25% or 50% of it for shared-use equipment); a transferor of the expenditure recaptures the transferee's credit the same way; a sale to a related researcher defers the recapture to that purchaser; a partnership's recapture reduces its credit, the excess going to its members. Proven: never more than the credit, nothing after 10 years or on a sale to a related researcher, all of it at full price, and a partnership has either a remaining credit or a member addition, not both.

**Lean:** [`Canteen.ITA.ResearchCreditRecapture.SharedUse.pct`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L31), [`Canteen.ITA.ResearchCreditRecapture.Event.base`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L57), [`Canteen.ITA.ResearchCreditRecapture.Event.recapture`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L62), [`Canteen.ITA.ResearchCreditRecapture.transferorRecapture`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L66), [`Canteen.ITA.ResearchCreditRecapture.purchaserRecapture`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L71), [`Canteen.ITA.ResearchCreditRecapture.partnership`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L76), [`Canteen.ITA.ResearchCreditRecapture.recapture_le`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L87), [`Canteen.ITA.ResearchCreditRecapture.after_ten`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L93), [`Canteen.ITA.ResearchCreditRecapture.related_researcher`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L97), [`Canteen.ITA.ResearchCreditRecapture.full_price`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L101), [`Canteen.ITA.ResearchCreditRecapture.partnership_either`](../../Canteen/ITA/S127/ResearchCreditRecapture.lean#L107)

### R238. Computing a foreign affiliate's gains, and in what currency

**Status:** proven · **Citation:** ITA 95(2)(f), (f.1), (f.12)-(f.15), (i) · **Uses:** R173, R225

A foreign affiliate computes its capital gains and property income as if resident in Canada, without what accrued before any specified person held the property. Gains on excluded property and active business income are computed in its calculating currency (an excluded property gain converted at the disposition date for foreign accrual property income); everything else in Canadian dollars, so currency movements on cost are gains. Currency gains on debt used for excluded property or an active business (or refinancing or hedging it) are excluded property gains, not foreign accrual property income. Proven: at a rate of one the measures agree; a pure currency movement is a Canadian-dollar gain and not a calculating-currency one; the (f.1) gain never exceeds the gain; active business debt gives no foreign accrual property income.

**Lean:** [`Canteen.ITA.AffiliateGainCurrency.Item.currency`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L47), [`Canteen.ITA.AffiliateGainCurrency.convert`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L54), [`Canteen.ITA.AffiliateGainCurrency.canadianGain`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L57), [`Canteen.ITA.AffiliateGainCurrency.calculatingGain`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L62), [`Canteen.ITA.AffiliateGainCurrency.specifiedAccrual`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L65), [`Canteen.ITA.AffiliateGainCurrency.qualifyingDebt`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L70), [`Canteen.ITA.AffiliateGainCurrency.fapiFromDebt`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L74), [`Canteen.ITA.AffiliateGainCurrency.same_rate`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L85), [`Canteen.ITA.AffiliateGainCurrency.currency_gain`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L89), [`Canteen.ITA.AffiliateGainCurrency.accrual_le`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L94), [`Canteen.ITA.AffiliateGainCurrency.active_debt`](../../Canteen/ITA/S95/AffiliateGainCurrency.lean#L101)

### R239. The Canada Carbon Rebate for Small Businesses

**Status:** proven · **Citation:** ITA 127.421

A corporation that was a CCPC throughout its year and filed in time is deemed to have paid, for each designated province and calendar year, the Minister's amount per employee times its employees there, unless it employed more than 499 people in Canada that year. Proven: nothing for a non-CCPC, a large employer's year, or a late return.

**Lean:** [`Canteen.ITA.CarbonRebate.CalendarYear.rebate`](../../Canteen/ITA/S127/CarbonRebate.lean#L35), [`Canteen.ITA.CarbonRebate.deemedPaid`](../../Canteen/ITA/S127/CarbonRebate.lean#L40), [`Canteen.ITA.CarbonRebate.not_ccpc`](../../Canteen/ITA/S127/CarbonRebate.lean#L54), [`Canteen.ITA.CarbonRebate.large_employer`](../../Canteen/ITA/S127/CarbonRebate.lean#L62), [`Canteen.ITA.CarbonRebate.late`](../../Canteen/ITA/S127/CarbonRebate.lean#L66)

### R240. SR&ED bought from non-arm's length suppliers

**Status:** proven · **Citation:** ITA 127(11.5)-(11.8) · **Uses:** R233

A qualified expenditure for SR&ED services or property bought from a non-arm's length supplier is the lesser of what was paid and the supplier's adjusted cost: its cost less the markups of its own related suppliers (recursively), bonuses, assistance and what would not be a qualified expenditure; shared-use equipment counts a quarter of its cost each period. Proven: never more than paid nor the supplier's cost, and a plain supplier's cost counts in full.

**Lean:** [`Canteen.ITA.RelatedSupplies.Supply.adjusted`](../../Canteen/ITA/S127/RelatedSupplies.lean#L28), [`Canteen.ITA.RelatedSupplies.excess`](../../Canteen/ITA/S127/RelatedSupplies.lean#L33), [`Canteen.ITA.RelatedSupplies.Supply.cost`](../../Canteen/ITA/S127/RelatedSupplies.lean#L39), [`Canteen.ITA.RelatedSupplies.expenditure`](../../Canteen/ITA/S127/RelatedSupplies.lean#L42), [`Canteen.ITA.RelatedSupplies.sharedUse`](../../Canteen/ITA/S127/RelatedSupplies.lean#L45), [`Canteen.ITA.RelatedSupplies.adjusted_le`](../../Canteen/ITA/S127/RelatedSupplies.lean#L54), [`Canteen.ITA.RelatedSupplies.expenditure_le`](../../Canteen/ITA/S127/RelatedSupplies.lean#L61), [`Canteen.ITA.RelatedSupplies.plain_supplier`](../../Canteen/ITA/S127/RelatedSupplies.lean#L65)

### R241. A financial institution's securities and debt obligations

**Status:** proven · **Citation:** ITA 142.4; 142.5(1)-(3); ITR 9203(1)-(3); 9204(1), (5), (6)

A financial institution's mark-to-market property is on income account and revalued each year end. A gain or loss on its other specified debt obligations (proceeds less tax basis and transition amount) is recognized now only for the part due to a change in the debtor's credit; the residual is spread by days over the period to the obligation's amortization date (at most 20 years), accelerated when it stops the business or being a financial institution; indexed obligations and business transfers recognize it all at once. Proven: mark-to-market income over any run of years is the final value less cost; the allocations add up to the residual exactly; acceleration recognizes all of it.

**Lean:** [`Canteen.ITA.FinancialInstitutionDebt.markToMarket`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L35), [`Canteen.ITA.FinancialInstitutionDebt.taxBasis`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L43), [`Canteen.ITA.FinancialInstitutionDebt.gainOrLoss`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L46), [`Canteen.ITA.FinancialInstitutionDebt.residual`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L49), [`Canteen.ITA.FinancialInstitutionDebt.allocate`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L55), [`Canteen.ITA.FinancialInstitutionDebt.accelerate`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L66), [`Canteen.ITA.FinancialInstitutionDebt.recognized`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L71), [`Canteen.ITA.FinancialInstitutionDebt.mark_total`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L84), [`Canteen.ITA.FinancialInstitutionDebt.allocate_go_sum`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L95), [`Canteen.ITA.FinancialInstitutionDebt.allocate_sum`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L113), [`Canteen.ITA.FinancialInstitutionDebt.accelerate_total`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L122), [`Canteen.ITA.FinancialInstitutionDebt.whole_now`](../../Canteen/ITA/S142/FinancialInstitutionDebt.lean#L126)

### R242. Accruing a financial institution's return on debt

**Status:** proven · **Citation:** ITA 142.3; 142.6(1), (1.1), (1.2); ITR 9100; 9101(1), (2); 9102(1)-(5) · **Uses:** R241

A financial institution amortizes the total return on its specified debt obligations (payments less cost) into income by the level-yield method, adjusting each year for redetermined earlier returns, and catching up anything missed; not for mark-to-market or indexed obligations or while impaired. Becoming a financial institution, or a non-resident's starting or stopping Canadian business use, is a disposition at fair market value. Proven: whatever the yield, the closing balance is cost plus return less payments, so the allocations are exactly the total return when the balance runs out; grouping into years loses nothing; an adjustment is never both included and deducted.

**Lean:** [`Canteen.ITA.DebtAccrual.totalReturn`](../../Canteen/ITA/S142/DebtAccrual.lean#L30), [`Canteen.ITA.DebtAccrual.levelYield`](../../Canteen/ITA/S142/DebtAccrual.lean#L33), [`Canteen.ITA.DebtAccrual.finalBalance`](../../Canteen/ITA/S142/DebtAccrual.lean#L41), [`Canteen.ITA.DebtAccrual.byYear`](../../Canteen/ITA/S142/DebtAccrual.lean#L46), [`Canteen.ITA.DebtAccrual.accrualAdjustment`](../../Canteen/ITA/S142/DebtAccrual.lean#L51), [`Canteen.ITA.DebtAccrual.inclusion`](../../Canteen/ITA/S142/DebtAccrual.lean#L55), [`Canteen.ITA.DebtAccrual.deduction`](../../Canteen/ITA/S142/DebtAccrual.lean#L59), [`Canteen.ITA.DebtAccrual.catchUp`](../../Canteen/ITA/S142/DebtAccrual.lean#L62), [`Canteen.ITA.DebtAccrual.deemedDisposition`](../../Canteen/ITA/S142/DebtAccrual.lean#L65), [`Canteen.ITA.DebtAccrual.telescopes`](../../Canteen/ITA/S142/DebtAccrual.lean#L73), [`Canteen.ITA.DebtAccrual.allocates_total`](../../Canteen/ITA/S142/DebtAccrual.lean#L83), [`Canteen.ITA.DebtAccrual.byYear_sum`](../../Canteen/ITA/S142/DebtAccrual.lean#L89), [`Canteen.ITA.DebtAccrual.one_way`](../../Canteen/ITA/S142/DebtAccrual.lean#L97), [`Canteen.ITA.DebtAccrual.deemed_consistent`](../../Canteen/ITA/S142/DebtAccrual.lean#L106)

### R243. Financial institutions and mark-to-market property

**Status:** proven · **Citation:** ITA 142.2(1)-(4); 248(1) "restricted financial institution" (a)-(e.1)

A bank, trust company, credit union, insurer, money lender or investment dealer is a financial institution, as is a corporation controlled by financial institutions (not on a debtor's default) and a trust or partnership more than half held by them, unless it is an investment, mortgage investment, mutual fund or deposit insurance corporation or mutual fund trust. Its shares, fair value specified debt obligations (all of them for a dealer) and fair value tracking property are marked to market, except shares of corporations in which it has a significant interest (relation, or 10% of votes and value, counting related holders) and other excluded property. Proven: status only grows as control chains are followed; excluded entities never qualify, listed ones always do; default control and default or prescribed shares do not count; votes alone are not a significant interest; a related debt or a significant-interest share is never marked to market.

**Lean:** [`Canteen.ITA.FinancialInstitutions.Entity`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L65), [`Canteen.ITA.FinancialInstitutions.Entity.qualifies`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L91), [`Canteen.ITA.FinancialInstitutions.status`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L100), [`Canteen.ITA.FinancialInstitutions.financialInstitution`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L107), [`Canteen.ITA.FinancialInstitutions.qualifies_mono`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L120), [`Canteen.ITA.FinancialInstitutions.status_mono`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L136), [`Canteen.ITA.FinancialInstitutions.excluded_never`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L147), [`Canteen.ITA.FinancialInstitutions.listed_is`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L155), [`Canteen.ITA.FinancialInstitutions.default_control`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L161), [`Canteen.ITA.FinancialInstitutions.significantInterest`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L186), [`Canteen.ITA.FinancialInstitutions.deemedShares`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L191), [`Canteen.ITA.FinancialInstitutions.disregarded`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L195), [`Canteen.ITA.FinancialInstitutions.needs_value`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L200), [`Canteen.ITA.FinancialInstitutions.fairValueProperty`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L208), [`Canteen.ITA.FinancialInstitutions.Instrument.specified`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L225), [`Canteen.ITA.FinancialInstitutions.Property.excluded`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L254), [`Canteen.ITA.FinancialInstitutions.Property.markToMarket`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L259), [`Canteen.ITA.FinancialInstitutions.significant_share`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L268), [`Canteen.ITA.FinancialInstitutions.debt_needs_fair_value`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L274), [`Canteen.ITA.FinancialInstitutions.dealer_debt`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L280), [`Canteen.ITA.FinancialInstitutions.related_debt`](../../Canteen/ITA/S142/FinancialInstitutions.lean#L285)

### R244. An employer's registered pension plan contributions

**Status:** proven · **Citation:** ITA 20(1)(q); 147.2(1)-(3), (7), (8); ITR 8516(1)-(3)

An employer deducts registered pension plan contributions made in the year or within 120 days after, for past service of its employees, once: money purchase and multi-employer contributions as the plan is registered, defined benefit contributions only as eligible contributions, recommended by an actuary on a valuation no more than 4 years old and approved by the Minister, which may disregard assets up to the lesser of the surplus and 25% of the liabilities; or prescribed solvency or pension standards contributions, not to a designated plan. Letter of credit payments and a predecessor's former employees count. Proven: the deduction never exceeds the contributions; the disregard is capped; with a surplus up to 25% the current service cost can still be funded, and beyond it a surplus covering that cost forces a contribution holiday; late or already deducted contributions and designated plans get nothing.

**Lean:** [`Canteen.ITA.EmployerPensionContributions.Valuation.supports`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L76), [`Canteen.ITA.EmployerPensionContributions.Valuation.disregarded`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L84), [`Canteen.ITA.EmployerPensionContributions.Valuation.recommendation`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L87), [`Canteen.ITA.EmployerPensionContributions.Contribution.inWindow`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L113), [`Canteen.ITA.EmployerPensionContributions.Contribution.employees`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L117), [`Canteen.ITA.EmployerPensionContributions.Contribution.qualifies`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L121), [`Canteen.ITA.EmployerPensionContributions.deduction`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L133), [`Canteen.ITA.EmployerPensionContributions.deduction_le`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L171), [`Canteen.ITA.EmployerPensionContributions.disregard_le`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L189), [`Canteen.ITA.EmployerPensionContributions.current_service`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L197), [`Canteen.ITA.EmployerPensionContributions.holiday`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L205), [`Canteen.ITA.EmployerPensionContributions.late`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L211), [`Canteen.ITA.EmployerPensionContributions.once`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L215), [`Canteen.ITA.EmployerPensionContributions.designated`](../../Canteen/ITA/S147/EmployerPensionContributions.lean#L219)

### R245. Assistance applied to investment tax credits, and its repayment

**Status:** proven · **Citation:** ITA 20(1)(hh); 127(9) "investment tax credit" (e.1); 127(10.7), (10.8), (11.1)(a), (b), (18)-(20) · **Uses:** R166

Assistance or a contract payment for SR&ED reduces the recipient's qualified expenditures year by year until used up; beyond its own and its non-arm's length performers' expenditures it reduces theirs too, and otherwise an agreement can transfer it to them. Assistance for property reduces the capital cost for the credit, as does capitalized interest. Repaying it earns back the specified percentage (15% for SR&ED), and 127(10.7) restores the extra 20% that the earlier year would have had within its expenditure limit; assistance no longer expected is deemed repaid. Repaying a 12(1)(x) amount for a deductible expense is deductible. Proven: assistance is applied at most once in total, never beyond each year's expenditures; the (10.7) addition is at most 20% of the repayment and nil for a year already at its limit; received assistance is never deemed repaid; a property-cost repayment not included is not deductible.

**Lean:** [`Canteen.ITA.AssistanceRepayments.Applied.total`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L62), [`Canteen.ITA.AssistanceRepayments.applyYear`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L64), [`Canteen.ITA.AssistanceRepayments.apply`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L70), [`Canteen.ITA.AssistanceRepayments.creditCapitalCost`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L81), [`Canteen.ITA.AssistanceRepayments.deemedRepaid`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L87), [`Canteen.ITA.AssistanceRepayments.propertyRestored`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L91), [`Canteen.ITA.AssistanceRepayments.basicRestored`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L94), [`Canteen.ITA.AssistanceRepayments.enhancedRestored`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L97), [`Canteen.ITA.AssistanceRepayments.Repayment.deduction`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L116), [`Canteen.ITA.AssistanceRepayments.applyYear_le`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L126), [`Canteen.ITA.AssistanceRepayments.applyYear_bounds`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L131), [`Canteen.ITA.AssistanceRepayments.applied_le`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L140), [`Canteen.ITA.AssistanceRepayments.excess_reduces_all`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L145), [`Canteen.ITA.AssistanceRepayments.enhanced_restored_le`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L163), [`Canteen.ITA.AssistanceRepayments.at_limit`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L184), [`Canteen.ITA.AssistanceRepayments.deemed_none`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L199), [`Canteen.ITA.AssistanceRepayments.property_cost`](../../Canteen/ITA/S127/AssistanceRepayments.lean#L206)

### R246. Interest and penalties on a corporation's late tax

**Status:** proven · **Citation:** ITA 161(1), (2), (2.2); 162(1), (2); 163.1; 235; 248(11); ITR 4301 · **Uses:** R220

Unpaid instalments bear interest, compounded daily at the basic rate plus 4 points, from their due days to payment or the balance-due day (payments applied to the earliest first), and unpaid tax bears it after; the interest to the balance-due day is limited to what it would be if nothing were paid less the same interest on the payments made, so early payments offset late ones. Instalment interest over the greater of $1,000 and a quarter of the no-payment interest draws a 50% penalty. A late return costs 5% of the unpaid tax and 1% a month up to 12 (10% and 2% up to 20 on a repeat after a demand), and a large corporation 0.0005% of its capital a month up to 40. Proven: compounding only grows and is monotone; payments account for every instalment exactly once; the limit holds; no penalty under $1,000 and at most half the interest; late filing at most 17% (50% on a repeat), nothing if the tax was paid; at most 40 months.

**Lean:** [`Canteen.ITA.LateTax.owedRate`](../../Canteen/ITA/S161/LateTax.lean#L31), [`Canteen.ITA.LateTax.grow`](../../Canteen/ITA/S161/LateTax.lean#L34), [`Canteen.ITA.LateTax.interestOn`](../../Canteen/ITA/S161/LateTax.lean#L39), [`Canteen.ITA.LateTax.cover`](../../Canteen/ITA/S161/LateTax.lean#L44), [`Canteen.ITA.LateTax.allocate`](../../Canteen/ITA/S161/LateTax.lean#L53), [`Canteen.ITA.LateTax.partInterest`](../../Canteen/ITA/S161/LateTax.lean#L58), [`Canteen.ITA.LateTax.instalmentInterest`](../../Canteen/ITA/S161/LateTax.lean#L66), [`Canteen.ITA.LateTax.ifNothingPaid`](../../Canteen/ITA/S161/LateTax.lean#L69), [`Canteen.ITA.LateTax.offset`](../../Canteen/ITA/S161/LateTax.lean#L73), [`Canteen.ITA.LateTax.limited`](../../Canteen/ITA/S161/LateTax.lean#L77), [`Canteen.ITA.LateTax.arrears`](../../Canteen/ITA/S161/LateTax.lean#L84), [`Canteen.ITA.LateTax.instalmentPenalty`](../../Canteen/ITA/S161/LateTax.lean#L93), [`Canteen.ITA.LateTax.lateFiling`](../../Canteen/ITA/S161/LateTax.lean#L96), [`Canteen.ITA.LateTax.repeatLateFiling`](../../Canteen/ITA/S161/LateTax.lean#L99), [`Canteen.ITA.LateTax.filingPenalty`](../../Canteen/ITA/S161/LateTax.lean#L102), [`Canteen.ITA.LateTax.largeCorporation`](../../Canteen/ITA/S161/LateTax.lean#L106), [`Canteen.ITA.LateTax.grow_ge`](../../Canteen/ITA/S161/LateTax.lean#L113), [`Canteen.ITA.LateTax.grow_zero`](../../Canteen/ITA/S161/LateTax.lean#L117), [`Canteen.ITA.LateTax.grow_mono`](../../Canteen/ITA/S161/LateTax.lean#L123), [`Canteen.ITA.LateTax.cover_total`](../../Canteen/ITA/S161/LateTax.lean#L143), [`Canteen.ITA.LateTax.allocate_total`](../../Canteen/ITA/S161/LateTax.lean#L156), [`Canteen.ITA.LateTax.limited_le`](../../Canteen/ITA/S161/LateTax.lean#L162), [`Canteen.ITA.LateTax.penalty_threshold`](../../Canteen/ITA/S161/LateTax.lean#L171), [`Canteen.ITA.LateTax.penalty_half`](../../Canteen/ITA/S161/LateTax.lean#L175), [`Canteen.ITA.LateTax.late_filing_le`](../../Canteen/ITA/S161/LateTax.lean#L182), [`Canteen.ITA.LateTax.repeat_le`](../../Canteen/ITA/S161/LateTax.lean#L192), [`Canteen.ITA.LateTax.paid_no_penalty`](../../Canteen/ITA/S161/LateTax.lean#L197), [`Canteen.ITA.LateTax.large_cap`](../../Canteen/ITA/S161/LateTax.lean#L201)

### R247. Foreign property and foreign affiliate reporting

**Status:** proven · **Citation:** ITA 162(7), (10), (10.1), (10.2); 233.3(1)-(3); 233.4(1), (4)

A resident taxpayer or a partnership mostly owned by residents, not tax-exempt, reports its specified foreign property (foreign accounts, property, shares, trusts and debts, but not active business property, foreign affiliates, personal-use property and the like) for a year in which its total cost exceeded $100,000 at any time, and files a return for each foreign affiliate. Failing to file costs $25 a day (between $100 and $2,500); knowingly, $500 a month up to 24 (doubled after a demand); and after 24 months 5% of the property's greatest cost, each net of the others, with affiliate shares held by a controlled affiliate at 20%. Proven: the year's peak is at least every day's total, so one day over $100,000 requires a return; active business property never counts; a nil-income partnership qualifies; the daily penalty is bounded; the three penalties together are their greatest, not their sum; without knowledge only the daily penalty applies.

**Lean:** [`Canteen.ITA.ForeignReporting.Holding.specified`](../../Canteen/ITA/S233/ForeignReporting.lean#L55), [`Canteen.ITA.ForeignReporting.Holding.heldOn`](../../Canteen/ITA/S233/ForeignReporting.lean#L57), [`Canteen.ITA.ForeignReporting.totalOn`](../../Canteen/ITA/S233/ForeignReporting.lean#L59), [`Canteen.ITA.ForeignReporting.peak`](../../Canteen/ITA/S233/ForeignReporting.lean#L63), [`Canteen.ITA.ForeignReporting.specifiedTaxpayer`](../../Canteen/ITA/S233/ForeignReporting.lean#L67), [`Canteen.ITA.ForeignReporting.partnershipTest`](../../Canteen/ITA/S233/ForeignReporting.lean#L70), [`Canteen.ITA.ForeignReporting.reportingEntity`](../../Canteen/ITA/S233/ForeignReporting.lean#L76), [`Canteen.ITA.ForeignReporting.affiliateReturns`](../../Canteen/ITA/S233/ForeignReporting.lean#L80), [`Canteen.ITA.ForeignReporting.dailyPenalty`](../../Canteen/ITA/S233/ForeignReporting.lean#L86), [`Canteen.ITA.ForeignReporting.grossPenalty`](../../Canteen/ITA/S233/ForeignReporting.lean#L89), [`Canteen.ITA.ForeignReporting.affiliateCost`](../../Canteen/ITA/S233/ForeignReporting.lean#L93), [`Canteen.ITA.ForeignReporting.extendedPenalty`](../../Canteen/ITA/S233/ForeignReporting.lean#L96), [`Canteen.ITA.ForeignReporting.penalties`](../../Canteen/ITA/S233/ForeignReporting.lean#L100), [`Canteen.ITA.ForeignReporting.total_le_peak`](../../Canteen/ITA/S233/ForeignReporting.lean#L121), [`Canteen.ITA.ForeignReporting.one_day`](../../Canteen/ITA/S233/ForeignReporting.lean#L129), [`Canteen.ITA.ForeignReporting.active_excluded`](../../Canteen/ITA/S233/ForeignReporting.lean#L136), [`Canteen.ITA.ForeignReporting.nil_income`](../../Canteen/ITA/S233/ForeignReporting.lean#L140), [`Canteen.ITA.ForeignReporting.daily_bounds`](../../Canteen/ITA/S233/ForeignReporting.lean#L143), [`Canteen.ITA.ForeignReporting.greatest`](../../Canteen/ITA/S233/ForeignReporting.lean#L152), [`Canteen.ITA.ForeignReporting.innocent`](../../Canteen/ITA/S233/ForeignReporting.lean#L160)

### R248. Corporate residence

**Status:** proven · **Citation:** ITA 250(4), (5), (5.1) · **Uses:** R216

A corporation incorporated in Canada after April 26, 1965 is deemed resident; one incorporated here earlier is if it was resident or carried on business here since; others are resident where their central management and control is. Articles of continuance move the place of incorporation from then on. A treaty tie-breaker that makes it resident only in the other country makes it non-resident. Proven: a Canadian corporation is resident however managed, unless a treaty says otherwise; the treaty overrides everything; continued out and managed abroad, it is not resident from the continuance; continued in, it is.

**Lean:** [`Canteen.ITA.CorporateResidence.Corporation`](../../Canteen/ITA/S250/CorporateResidence.lean#L26), [`Canteen.ITA.CorporateResidence.incorporation`](../../Canteen/ITA/S250/CorporateResidence.lean#L43), [`Canteen.ITA.CorporateResidence.deemedResident`](../../Canteen/ITA/S250/CorporateResidence.lean#L47), [`Canteen.ITA.CorporateResidence.resident`](../../Canteen/ITA/S250/CorporateResidence.lean#L52), [`Canteen.ITA.CorporateResidence.emigrates`](../../Canteen/ITA/S250/CorporateResidence.lean#L56), [`Canteen.ITA.CorporateResidence.canadian`](../../Canteen/ITA/S250/CorporateResidence.lean#L61), [`Canteen.ITA.CorporateResidence.treaty`](../../Canteen/ITA/S250/CorporateResidence.lean#L67), [`Canteen.ITA.CorporateResidence.continued_out`](../../Canteen/ITA/S250/CorporateResidence.lean#L71), [`Canteen.ITA.CorporateResidence.continued_in`](../../Canteen/ITA/S250/CorporateResidence.lean#L76)

### R249. Insurers' policy reserves and the IFRS 17 transition

**Status:** proven · **Citation:** ITA 12(1)(e), (e.1); 20(7)(c), (22); 138(3), (4), (12), (16)-(19); 140(1); ITR 1400(1)-(3); 1404

A life insurer deducts a policy reserve up to the positive IFRS 17 amount of Reg. 1404 (remaining coverage and incurred claims less 90% of the contractual service margin, net of reinsurance), and a property and casualty insurer up to that of Reg. 1400 (with 95% of incurred claims and reasonable special reserves); last year's reserve is included, and a negative amount is included and deducted the next year. Policy dividends paid within 12 months are deducted. The transition to IFRS 17 is measured by the base year's reserves recomputed under the new standard, included or deducted in the transition year and reversed over 1,825 days in proportion to each year's days. Proven: a claim never exceeds the maximum and never coexists with a negative amount; reserves only defer (the net inclusions over any run of years are the opening position less the closing one); the reversals never exceed the transition amount.

**Lean:** [`Canteen.ITA.InsuranceReserves.LifeGroups.amount`](../../Canteen/ITA/S138/InsuranceReserves.lean#L50), [`Canteen.ITA.InsuranceReserves.OtherGroups.amount`](../../Canteen/ITA/S138/InsuranceReserves.lean#L69), [`Canteen.ITA.InsuranceReserves.maximum`](../../Canteen/ITA/S138/InsuranceReserves.lean#L74), [`Canteen.ITA.InsuranceReserves.negative`](../../Canteen/ITA/S138/InsuranceReserves.lean#L77), [`Canteen.ITA.InsuranceReserves.Year.claimed`](../../Canteen/ITA/S138/InsuranceReserves.lean#L89), [`Canteen.ITA.InsuranceReserves.Year.position`](../../Canteen/ITA/S138/InsuranceReserves.lean#L91), [`Canteen.ITA.InsuranceReserves.netInclusion`](../../Canteen/ITA/S138/InsuranceReserves.lean#L94), [`Canteen.ITA.InsuranceReserves.inclusions`](../../Canteen/ITA/S138/InsuranceReserves.lean#L99), [`Canteen.ITA.InsuranceReserves.policyDividends`](../../Canteen/ITA/S138/InsuranceReserves.lean#L107), [`Canteen.ITA.InsuranceReserves.Transition.amount`](../../Canteen/ITA/S138/InsuranceReserves.lean#L125), [`Canteen.ITA.InsuranceReserves.daysBefore`](../../Canteen/ITA/S138/InsuranceReserves.lean#L129), [`Canteen.ITA.InsuranceReserves.magnitudes`](../../Canteen/ITA/S138/InsuranceReserves.lean#L133), [`Canteen.ITA.InsuranceReserves.reversals`](../../Canteen/ITA/S138/InsuranceReserves.lean#L138), [`Canteen.ITA.InsuranceReserves.transitionSchedule`](../../Canteen/ITA/S138/InsuranceReserves.lean#L142), [`Canteen.ITA.InsuranceReserves.claimed_le`](../../Canteen/ITA/S138/InsuranceReserves.lean#L150), [`Canteen.ITA.InsuranceReserves.netInclusion_eq`](../../Canteen/ITA/S138/InsuranceReserves.lean#L159), [`Canteen.ITA.InsuranceReserves.telescopes`](../../Canteen/ITA/S138/InsuranceReserves.lean#L162), [`Canteen.ITA.InsuranceReserves.reversed_le`](../../Canteen/ITA/S138/InsuranceReserves.lean#L180)

### R250. Property moving in and out of mark-to-market

**Status:** proven · **Citation:** ITA 142.5(1), (2); 142.6(1.3)-(1.6), (2), (3), (7) · **Uses:** R241, R243

A financial institution's mark-to-market property is income account and deemed sold and bought back at each year end. A payment card share or securities exchange investment that stops being prescribed is deemed sold at fair market value when it becomes mark-to-market, outside 142.5(1); so is a share at the end of a year of significant interest before it becomes mark-to-market. Property that leaves mark-to-market keeps its last year-end value as cost. These deemed dispositions do not change when a share was acquired; inventory excludes such property; 18(13) does not apply to it. Proven: across any history the amounts on income and own account add up to the final proceeds less the original cost; a marked year is all income account unless it became marked in the year; the significant-interest gain crystallizes at the year end; nothing is recognized after leaving until sale.

**Lean:** [`Canteen.ITA.MarkToMarketChanges.Year`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L29), [`Canteen.ITA.MarkToMarketChanges.step`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L46), [`Canteen.ITA.MarkToMarketChanges.history`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L59), [`Canteen.ITA.MarkToMarketChanges.total`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L67), [`Canteen.ITA.MarkToMarketChanges.lastValue`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L71), [`Canteen.ITA.MarkToMarketChanges.inventory`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L76), [`Canteen.ITA.MarkToMarketChanges.superficialLossRule`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L79), [`Canteen.ITA.MarkToMarketChanges.conserved`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L101), [`Canteen.ITA.MarkToMarketChanges.marked_income`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L116), [`Canteen.ITA.MarkToMarketChanges.significant_crystallizes`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L122), [`Canteen.ITA.MarkToMarketChanges.leaving`](../../Canteen/ITA/S142/MarkToMarketChanges.lean#L128)

### R251. Partnerships, non-residents and foreign banks under Part XIII

**Status:** proven · **Citation:** ITA 212(13.1)-(13.3) · **Uses:** R82

A partnership paying a non-resident is a resident payer for the part of the payment deductible against its Canadian income; a foreign partnership paid by a resident is a non-resident payee, a Canadian partnership is not; a non-resident paying another non-resident or a foreign partnership is a resident payer for the part deductible against its non-treaty-protected Canadian income; an authorized foreign bank is resident for its Canadian banking business, as payer and payee. Proven: the portion never exceeds the payment, and Part XIII grows with the amount, so no payer owes more than a resident payer would; treaty-protected deductions bear nothing; residents, Canadian partnerships and a foreign bank's Canadian banking business are never taxed as payees.

**Lean:** [`Canteen.ITA.DeemedResidence.Payer`](../../Canteen/ITA/S212/DeemedResidence.lean#L32), [`Canteen.ITA.DeemedResidence.Payee`](../../Canteen/ITA/S212/DeemedResidence.lean#L43), [`Canteen.ITA.DeemedResidence.residentPortion`](../../Canteen/ITA/S212/DeemedResidence.lean#L55), [`Canteen.ITA.DeemedResidence.Payee.nonResidentFor`](../../Canteen/ITA/S212/DeemedResidence.lean#L66), [`Canteen.ITA.DeemedResidence.partXIII`](../../Canteen/ITA/S212/DeemedResidence.lean#L72), [`Canteen.ITA.DeemedResidence.portion_le`](../../Canteen/ITA/S212/DeemedResidence.lean#L78), [`Canteen.ITA.DeemedResidence.tax_mono`](../../Canteen/ITA/S212/DeemedResidence.lean#L88), [`Canteen.ITA.DeemedResidence.le_resident`](../../Canteen/ITA/S212/DeemedResidence.lean#L104), [`Canteen.ITA.DeemedResidence.treaty_protected`](../../Canteen/ITA/S212/DeemedResidence.lean#L118), [`Canteen.ITA.DeemedResidence.resident_payees`](../../Canteen/ITA/S212/DeemedResidence.lean#L125)

### R252. A multinational insurer's Canadian investment income

**Status:** proven · **Citation:** ITA 138(9), (12) "designated insurance property"; ITR 2400(1); 2401(1)-(4); 2411(1)-(3), (6); 2412(1), (2) · **Uses:** R249

An insurer carrying on business in Canada and abroad includes the revenue from property it designates to back its Canadian business, and a prescribed top-up. It designates investment property worth its mean Canadian reserve liabilities and the rest of its mean Canadian investment fund (the average of two year ends, adjusted for the timing of the year's cash flows), last year's Canadian property first, and Canadian shares only to the equity limit. The top-up is the income that property would earn at the insurer's overall yields on Canadian, equity and foreign property (Canadian yields for small foreign holdings, by election), less what it actually earned and any claim from the excesses of the seven years before, not below nil. Proven: the amount to designate covers both tests; designation never exceeds it, nor the equity limit, nor any property's value; no top-up when designated property earns its attributed income; a claim only reduces the top-up.

**Lean:** [`Canteen.ITA.DesignatedInsuranceProperty.mean`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L41), [`Canteen.ITA.DesignatedInsuranceProperty.cashFlowAdjustment`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L44), [`Canteen.ITA.DesignatedInsuranceProperty.meanFund`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L52), [`Canteen.ITA.DesignatedInsuranceProperty.Property.rank`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L68), [`Canteen.ITA.DesignatedInsuranceProperty.ordered`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L77), [`Canteen.ITA.DesignatedInsuranceProperty.required`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L80), [`Canteen.ITA.DesignatedInsuranceProperty.designateFrom`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L85), [`Canteen.ITA.DesignatedInsuranceProperty.designate`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L93), [`Canteen.ITA.DesignatedInsuranceProperty.designatedTotal`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L96), [`Canteen.ITA.DesignatedInsuranceProperty.designatedEquity`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L97), [`Canteen.ITA.DesignatedInsuranceProperty.attributed`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L112), [`Canteen.ITA.DesignatedInsuranceProperty.excessAccount`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L119), [`Canteen.ITA.DesignatedInsuranceProperty.prescribed`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L124), [`Canteen.ITA.DesignatedInsuranceProperty.inclusion`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L128), [`Canteen.ITA.DesignatedInsuranceProperty.required_ge`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L135), [`Canteen.ITA.DesignatedInsuranceProperty.designated_le`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L144), [`Canteen.ITA.DesignatedInsuranceProperty.equity_le`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L153), [`Canteen.ITA.DesignatedInsuranceProperty.each_le`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L164), [`Canteen.ITA.DesignatedInsuranceProperty.no_shortfall`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L176), [`Canteen.ITA.DesignatedInsuranceProperty.claim_reduces`](../../Canteen/ITA/S138/DesignatedInsuranceProperty.lean#L183)

### R253. The branch tax on non-resident insurers

**Status:** proven · **Citation:** ITA 219(4), (5.1)-(5.3), (7) "tax deferred account", (8); 138(12) "surplus funds derived from operations" · **Uses:** R178, R252

A non-resident insurer pays no ordinary branch tax. It pays 25% of what it elects to take out of its Canadian investment fund, up to its accumulated surplus funds derived from operations (incomes, gains and deemed losses since 1969 less losses, taxes and gifts, plus pre-1988 transfer excesses, less amounts already taxed, pre-1969 items and earlier rollover elections) beyond its attributed surplus. Ceasing an insurance business, it pays 25% of the accumulated amount attributable to it, less what it and a qualified related corporation that took the business for shares elect, up to the shares' paid-up capital and contributed surplus; the elections form the corporation's tax deferred account, paid out as a deemed dividend when it exceeds that capital or the corporation leaves the group. Proven: the tax within 25% of the ceiling, nil without an election, a full rollover defers the whole tax, the account brought within the capital, and emptied on ceasing to qualify.

**Lean:** [`Canteen.ITA.InsurerBranchTax.Operations.surplusFunds`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L44), [`Canteen.ITA.InsurerBranchTax.Facts.accumulated`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L60), [`Canteen.ITA.InsurerBranchTax.Facts.ceiling`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L64), [`Canteen.ITA.InsurerBranchTax.tax`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L67), [`Canteen.ITA.InsurerBranchTax.maxElection`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L70), [`Canteen.ITA.InsurerBranchTax.cessationTax`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L73), [`Canteen.ITA.InsurerBranchTax.taxDeferredAccount`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L76), [`Canteen.ITA.InsurerBranchTax.deemedDividend`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L79), [`Canteen.ITA.InsurerBranchTax.qualifiedRelated`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L83), [`Canteen.ITA.InsurerBranchTax.tax_le`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L88), [`Canteen.ITA.InsurerBranchTax.no_election`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L95), [`Canteen.ITA.InsurerBranchTax.rollover_defers`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L101), [`Canteen.ITA.InsurerBranchTax.account_restored`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L110), [`Canteen.ITA.InsurerBranchTax.ceases`](../../Canteen/ITA/S219/InsurerBranchTax.lean#L117)

### R254. Mutual fund corporations

**Status:** proven · **Citation:** ITA 131(1), (1.1), (1.3), (2), (5.1), (5.2), (6) "capital gains dividend account", "capital gains redemptions", "refundable capital gains tax on hand", "TCP gains balance", "pro rata portion", (8)-(8.3) · **Uses:** R45, R253

A Canadian public corporation investing (or holding real capital property) with at least 95% of its share value redeemable on demand is a mutual fund corporation, unless maintained for non-residents while holding taxable Canadian property and issuing them shares, or held more than 10% by a controlling person or group (except in its first two years with that group's shares worth $5 million or less). Its elected dividends are capital gains dividends to the extent of its capital gains dividend account (late elections cost the lesser of 1% and $500 a year). Each year it adds the least of 28% of taxable income, 28% of taxed capital gains and its Part I tax to its refundable capital gains tax on hand, and recovers 14% of its capital gains dividends and capital gains redemptions (redemptions' share of that account grossed up and of its unrealized gains), up to the account; refunds reduce the dividend account by 100/14. Proven: the refund within the account, the addition within 28% of taxable income, capital gains dividends within the dividend account, refunds plus the account conserved, the late penalty within $500 a year, start-ups exempt from the concentration test, a pro rata portion within the balance.

**Lean:** [`Canteen.ITA.MutualFundCorporations.Corporation.basic`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L60), [`Canteen.ITA.MutualFundCorporations.Corporation.nonResidentTaint`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L63), [`Canteen.ITA.MutualFundCorporations.Corporation.startUp`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L66), [`Canteen.ITA.MutualFundCorporations.Corporation.concentrated`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L69), [`Canteen.ITA.MutualFundCorporations.Corporation.mutualFund`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L72), [`Canteen.ITA.MutualFundCorporations.latePenalty`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L76), [`Canteen.ITA.MutualFundCorporations.Year.addition`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L102), [`Canteen.ITA.MutualFundCorporations.Year.capitalGainsRedemptions`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L106), [`Canteen.ITA.MutualFundCorporations.Year.refund`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L114), [`Canteen.ITA.MutualFundCorporations.step`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L134), [`Canteen.ITA.MutualFundCorporations.run`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L146), [`Canteen.ITA.MutualFundCorporations.tcpApplies`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L152), [`Canteen.ITA.MutualFundCorporations.tcpBalance`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L155), [`Canteen.ITA.MutualFundCorporations.proRata`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L159), [`Canteen.ITA.MutualFundCorporations.refund_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L164), [`Canteen.ITA.MutualFundCorporations.addition_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L166), [`Canteen.ITA.MutualFundCorporations.dividend_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L169), [`Canteen.ITA.MutualFundCorporations.conserved`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L173), [`Canteen.ITA.MutualFundCorporations.refunds_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L182), [`Canteen.ITA.MutualFundCorporations.penalty_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L187), [`Canteen.ITA.MutualFundCorporations.start_up`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L189), [`Canteen.ITA.MutualFundCorporations.proRata_le`](../../Canteen/ITA/S131/MutualFundCorporations.lean#L193)

### R255. Securities lending arrangements

**Status:** proven · **Citation:** ITA 260(1) "securities lending arrangement", "specified securities lending arrangement", "qualified security", (1.1)-(8.1), (8.3) · **Uses:** R45, R82, R254

Lending a qualified security (a listed share, public or government debt, an option on a listed share or a listed trust unit) for compensation, with an identical security expected back, the lender's risk unchanged, no avoidance purpose and, between related parties, an intended term of 270 days or less, is not a disposition, until the lender takes other property for its right. Compensation from a Canadian payer or dealer takes the underlying payment's character (a dividend, eligible for a resident if the original was, trust income, or interest). The payer deducts 2/3 of dividend compensation if a registered dealer (and is deemed to pay the other 1/3 as a dividend), none otherwise (the whole being a dividend paid); interest compensation in full if the short sale is business income, otherwise up to what was included. For Part XIII the payment is interest or a dividend as the underlying, but interest for a foreign share lent between related parties without full collateral, and a lender without a reasonable fee is deemed paid prescribed interest on cash collateral less its rebate. Proven: arm's length terms unlimited, avoidance makes a disposition, the two arrangements exclusive, a dealer's deduction and deemed dividend within the payment, deductions within the payment and the matched inclusion, no character without a qualifying payer, Part XIII portions within the payment, the deemed fee within the prescribed interest.

**Lean:** [`Canteen.ITA.SecuritiesLending.Security.qualified`](../../Canteen/ITA/S260/SecuritiesLending.lean#L59), [`Canteen.ITA.SecuritiesLending.Arrangement.securitiesLending`](../../Canteen/ITA/S260/SecuritiesLending.lean#L75), [`Canteen.ITA.SecuritiesLending.Arrangement.specified`](../../Canteen/ITA/S260/SecuritiesLending.lean#L79), [`Canteen.ITA.SecuritiesLending.Arrangement.disposition`](../../Canteen/ITA/S260/SecuritiesLending.lean#L83), [`Canteen.ITA.SecuritiesLending.settlementProceeds`](../../Canteen/ITA/S260/SecuritiesLending.lean#L86), [`Canteen.ITA.SecuritiesLending.Receipt.character`](../../Canteen/ITA/S260/SecuritiesLending.lean#L116), [`Canteen.ITA.SecuritiesLending.Payment.deduction`](../../Canteen/ITA/S260/SecuritiesLending.lean#L137), [`Canteen.ITA.SecuritiesLending.rentalDeduction`](../../Canteen/ITA/S260/SecuritiesLending.lean#L143), [`Canteen.ITA.SecuritiesLending.Payment.deemedDividendPaid`](../../Canteen/ITA/S260/SecuritiesLending.lean#L146), [`Canteen.ITA.SecuritiesLending.partXIII`](../../Canteen/ITA/S260/SecuritiesLending.lean#L157), [`Canteen.ITA.SecuritiesLending.deemedFee`](../../Canteen/ITA/S260/SecuritiesLending.lean#L165), [`Canteen.ITA.SecuritiesLending.portfolioHolding`](../../Canteen/ITA/S260/SecuritiesLending.lean#L170), [`Canteen.ITA.SecuritiesLending.arms_length_any_term`](../../Canteen/ITA/S260/SecuritiesLending.lean#L175), [`Canteen.ITA.SecuritiesLending.avoidance_disposes`](../../Canteen/ITA/S260/SecuritiesLending.lean#L181), [`Canteen.ITA.SecuritiesLending.exclusive`](../../Canteen/ITA/S260/SecuritiesLending.lean#L185), [`Canteen.ITA.SecuritiesLending.dealer_split`](../../Canteen/ITA/S260/SecuritiesLending.lean#L191), [`Canteen.ITA.SecuritiesLending.matched`](../../Canteen/ITA/S260/SecuritiesLending.lean#L197), [`Canteen.ITA.SecuritiesLending.deduction_le`](../../Canteen/ITA/S260/SecuritiesLending.lean#L203), [`Canteen.ITA.SecuritiesLending.ordinary_without_payer`](../../Canteen/ITA/S260/SecuritiesLending.lean#L213), [`Canteen.ITA.SecuritiesLending.portions_le`](../../Canteen/ITA/S260/SecuritiesLending.lean#L219), [`Canteen.ITA.SecuritiesLending.fee_le`](../../Canteen/ITA/S260/SecuritiesLending.lean#L227)

### R256. A subsidiary's losses on its winding-up

**Status:** proven · **Citation:** ITA 88(1.1), (1.2) · **Uses:** R71, R109, R190, R255

When a Canadian subsidiary is wound up into a Canadian parent owning at least 90% of each class (the rest at arm's length), its unused losses that it could still have deducted become the parent's, from the same business or source, for the parent's year in which the subsidiary's loss year ended, never deductible in a parent year that began before the winding-up began; the parent may elect to treat a loss for a year that began after it as its loss for the year before. After an acquisition of control of the parent (after the winding-up began) or the subsidiary, earlier business and farm losses and business interest expense are deductible only against income from that business carried on for profit, and other non-capital and net capital losses not at all. Proven: none without a qualifying winding-up, never more than what passes, never in the year the loss belongs to, the streaming limit, other-source and net capital losses lost, and the election never making a loss later.

**Lean:** [`Canteen.ITA.WindingUpLosses.Kind.forward`](../../Canteen/ITA/S88/WindingUpLosses.lean#L44), [`Canteen.ITA.WindingUpLosses.Kind.back`](../../Canteen/ITA/S88/WindingUpLosses.lean#L49), [`Canteen.ITA.WindingUpLosses.Kind.streamed`](../../Canteen/ITA/S88/WindingUpLosses.lean#L53), [`Canteen.ITA.WindingUpLosses.Kind.unrestricted`](../../Canteen/ITA/S88/WindingUpLosses.lean#L58), [`Canteen.ITA.WindingUpLosses.WindUp.qualifies`](../../Canteen/ITA/S88/WindingUpLosses.lean#L89), [`Canteen.ITA.WindingUpLosses.yearIndex`](../../Canteen/ITA/S88/WindingUpLosses.lean#L92), [`Canteen.ITA.WindingUpLosses.WindUp.beganAfter`](../../Canteen/ITA/S88/WindingUpLosses.lean#L95), [`Canteen.ITA.WindingUpLosses.WindUp.lossYear`](../../Canteen/ITA/S88/WindingUpLosses.lean#L101), [`Canteen.ITA.WindingUpLosses.Loss.carried`](../../Canteen/ITA/S88/WindingUpLosses.lean#L106), [`Canteen.ITA.WindingUpLosses.WindUp.inPeriod`](../../Canteen/ITA/S88/WindingUpLosses.lean#L109), [`Canteen.ITA.WindingUpLosses.WindUp.restricted`](../../Canteen/ITA/S88/WindingUpLosses.lean#L126), [`Canteen.ITA.WindingUpLosses.WindUp.deductible`](../../Canteen/ITA/S88/WindingUpLosses.lean#L132), [`Canteen.ITA.WindingUpLosses.nonqualifying`](../../Canteen/ITA/S88/WindingUpLosses.lean#L141), [`Canteen.ITA.WindingUpLosses.le_carried`](../../Canteen/ITA/S88/WindingUpLosses.lean#L144), [`Canteen.ITA.WindingUpLosses.not_own_year`](../../Canteen/ITA/S88/WindingUpLosses.lean#L154), [`Canteen.ITA.WindingUpLosses.streamed_le_income`](../../Canteen/ITA/S88/WindingUpLosses.lean#L167), [`Canteen.ITA.WindingUpLosses.lost`](../../Canteen/ITA/S88/WindingUpLosses.lean#L181), [`Canteen.ITA.WindingUpLosses.election_earlier`](../../Canteen/ITA/S88/WindingUpLosses.lean#L190)

### R257. Carrying costs of land and soft costs of construction

**Status:** proven · **Citation:** ITA 18(2), (2.2)-(2.5), (3) "interest on debt relating to the acquisition of land", "land", (3.1)-(3.3); 10(1.1); 53(1)(h) · **Uses:** R49, R148, R256

Interest on debt to acquire land and property taxes on it are deductible only up to the land's net revenue plus, for a real estate corporation, its base level deduction (prescribed-rate interest on $1 million, shared by agreement among associated corporations and prorated for a year under 51 weeks), unless the land is used in a business other than resale or development or held to earn income from it; the rest is added to the land's inventory cost or adjusted cost base. Land excludes buildings and the land under and around them, except paid parking. Costs attributable to the period of construction, renovation or alteration of a building (and to owning the land under it and its yard), other than capital cost allowance, landscaping and similar amounts, are added to the building's cost; the period ends on completion or substantial use, whichever is first. Proven: the deduction within the costs, deductions and capitalized amounts summing to the costs, exempt uses fully deductible, the limit otherwise, no base level deduction outside real estate or for an associated corporation without an allocation, never more than a full year's interest on $1 million, the period ending by both dates, nothing added after completion, and each outlay either deducted or capitalized.

**Lean:** [`Canteen.ITA.LandAndSoftCosts.Site.isLand`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L45), [`Canteen.ITA.LandAndSoftCosts.Land.carrying`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L63), [`Canteen.ITA.LandAndSoftCosts.Land.netRevenue`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L65), [`Canteen.ITA.LandAndSoftCosts.Land.deduction`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L67), [`Canteen.ITA.LandAndSoftCosts.Land.capitalized`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L71), [`Canteen.ITA.LandAndSoftCosts.baseLevel`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L74), [`Canteen.ITA.LandAndSoftCosts.allocationValid`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L82), [`Canteen.ITA.LandAndSoftCosts.Construction.completion`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L93), [`Canteen.ITA.LandAndSoftCosts.Outlay.capitalized`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L107), [`Canteen.ITA.LandAndSoftCosts.addedToBuilding`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L111), [`Canteen.ITA.LandAndSoftCosts.deductibleOutlays`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L113), [`Canteen.ITA.LandAndSoftCosts.deduction_le`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L119), [`Canteen.ITA.LandAndSoftCosts.conserved`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L125), [`Canteen.ITA.LandAndSoftCosts.exempt`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L129), [`Canteen.ITA.LandAndSoftCosts.limited`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L134), [`Canteen.ITA.LandAndSoftCosts.base_nil`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L140), [`Canteen.ITA.LandAndSoftCosts.associated_nil`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L142), [`Canteen.ITA.LandAndSoftCosts.base_le`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L148), [`Canteen.ITA.LandAndSoftCosts.completion_le`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L161), [`Canteen.ITA.LandAndSoftCosts.after_completion`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L165), [`Canteen.ITA.LandAndSoftCosts.soft_conserved`](../../Canteen/ITA/S18/LandAndSoftCosts.lean#L176)

### R258. Electing to treat a lease as a purchase

**Status:** proven · **Citation:** ITA 16.1(1)-(7) · **Uses:** R49, R96, R229, R257

A lessee of depreciable tangible property, leased for more than a year from an arm's length owner taxable in Canada on the lease, may jointly elect to be treated as having bought the property at its fair market value with a loan of that amount from the lessor, bearing interest at the prescribed rate compounded semi-annually. Its lease payments are blended payments: first interest on principal, then interest on unpaid interest, then principal, any excess being interest. When the lease ends, is assigned or the property is subleased, it disposes of the property for the loan plus amounts received on the cancellation or assignment, less the principal repaid and amounts paid; a related assignee continues it at that cost; an addition that raises the rent is a separate lease of the excess. Proven: each payment wholly interest or principal, principal repaid within the principal, principal outstanding plus repaid equal to the loan, the expiry proceeds equal to the principal outstanding, and no election for a term of a year or less.

**Lean:** [`Canteen.ITA.LeaseElection.Lease.eligible`](../../Canteen/ITA/S16_1/LeaseElection.lean#L46), [`Canteen.ITA.LeaseElection.period`](../../Canteen/ITA/S16_1/LeaseElection.lean#L64), [`Canteen.ITA.LeaseElection.schedule`](../../Canteen/ITA/S16_1/LeaseElection.lean#L75), [`Canteen.ITA.LeaseElection.principalRepaid`](../../Canteen/ITA/S16_1/LeaseElection.lean#L82), [`Canteen.ITA.LeaseElection.interestPaid`](../../Canteen/ITA/S16_1/LeaseElection.lean#L84), [`Canteen.ITA.LeaseElection.proceeds`](../../Canteen/ITA/S16_1/LeaseElection.lean#L88), [`Canteen.ITA.LeaseElection.assigneeCost`](../../Canteen/ITA/S16_1/LeaseElection.lean#L91), [`Canteen.ITA.LeaseElection.additionalRent`](../../Canteen/ITA/S16_1/LeaseElection.lean#L94), [`Canteen.ITA.LeaseElection.split`](../../Canteen/ITA/S16_1/LeaseElection.lean#L104), [`Canteen.ITA.LeaseElection.repaid_le`](../../Canteen/ITA/S16_1/LeaseElection.lean#L110), [`Canteen.ITA.LeaseElection.principal_conserved`](../../Canteen/ITA/S16_1/LeaseElection.lean#L118), [`Canteen.ITA.LeaseElection.proceeds_outstanding`](../../Canteen/ITA/S16_1/LeaseElection.lean#L128), [`Canteen.ITA.LeaseElection.eligible_term`](../../Canteen/ITA/S16_1/LeaseElection.lean#L133)

### R259. Matchable expenditures

**Status:** proven · **Citation:** ITA 18.1(1) "matchable expenditure", "right to receive production", (2)-(5), (7), (8), (10), (14)-(17) · **Uses:** R258

An expenditure to acquire, preserve or protect a right to amounts computed by reference to another's production, revenue, profit or similar is deductible each year only to the least of (a) the lesser of a fifth of it and its share for the year's months of the right's term (at most 240 months, renewals included, 240 if indefinite), (b) the year's income from the right, each with last year's unused amount, and (c) what would otherwise have been deductible to date less what has been deducted. On disposing of the right or its expiry the remainder is deducted, unless the taxpayer or an affiliate holds a substitute around then, in which case the least amount continues until the substitute is gone. A right with a certain return gives no deduction; ceded insurance commissions and expenditures not paid to buy the right from another, not tax shelter related and not for a tax benefit are outside the rules; (a) does not apply where 80% is recovered in the first year. Proven: the deduction within the remainder, total deductions within what was deferred, matched to income before the end, at most a fifth a year plus carry, nothing for a certain return, and the whole remainder on a clean end.

**Lean:** [`Canteen.ITA.MatchableExpenditures.Right.b`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L45), [`Canteen.ITA.MatchableExpenditures.Right.aLimit`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L74), [`Canteen.ITA.MatchableExpenditures.remaining`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L78), [`Canteen.ITA.MatchableExpenditures.Right.a`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L81), [`Canteen.ITA.MatchableExpenditures.b`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L85), [`Canteen.ITA.MatchableExpenditures.releases`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L88), [`Canteen.ITA.MatchableExpenditures.deduction`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L92), [`Canteen.ITA.MatchableExpenditures.step`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L98), [`Canteen.ITA.MatchableExpenditures.run`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L103), [`Canteen.ITA.MatchableExpenditures.deduction_le`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L112), [`Canteen.ITA.MatchableExpenditures.deducted_le`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L123), [`Canteen.ITA.MatchableExpenditures.matched`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L130), [`Canteen.ITA.MatchableExpenditures.fifth`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L136), [`Canteen.ITA.MatchableExpenditures.certain`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L144), [`Canteen.ITA.MatchableExpenditures.ends_all`](../../Canteen/ITA/S18_1/MatchableExpenditures.lean#L148)

### R260. Tax shelter investments

**Status:** proven · **Citation:** ITA 143.2(1) "limited-recourse amount", (2)-(8), (10)-(13) · **Uses:** R259

An expenditure on a tax shelter investment is reduced by the limited-recourse debt of the investor and non-arm's length persons relating to it, its at-risk adjustments and those of upper-tier holders. Debt is limited-recourse if recourse is limited, or is deemed so unless there was a bona fide written plan when it arose to repay it and its interest within ten years (not part of a longer series) and interest at least at the prescribed rate is payable annually and paid within 60 days of each year end; a partnership's debt is limited-recourse if recourse against any member is limited; a debt caught only by those deeming rules escapes if repaid within 60 days; one whose records are kept abroad out of the Minister's reach is always caught. At-risk adjustments are any benefits protecting against loss, rights to acquire property counting at least at its value and guarantees at least at the debt outstanding, except resource assistance, arm's length liability insurance, death and similar items. Repaying the debt makes the expenditure to that extent. Proven: the reduced expenditure within the original, commercial debt not caught, prompt repayment rescuing deemed debt but not actual limited recourse, hidden records always caught, the guarantee and right-to-acquire floors, and repayment never reducing the recognized expenditure.

**Lean:** [`Canteen.ITA.TaxShelterInvestments.Debt.deemed`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L54), [`Canteen.ITA.TaxShelterInvestments.Debt.limitedRecourse`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L61), [`Canteen.ITA.TaxShelterInvestments.Debt.amount`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L64), [`Canteen.ITA.TaxShelterInvestments.Protection.amount`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L80), [`Canteen.ITA.TaxShelterInvestments.Expenditure.limitedRecourse`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L97), [`Canteen.ITA.TaxShelterInvestments.Expenditure.atRisk`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L99), [`Canteen.ITA.TaxShelterInvestments.Expenditure.reduced`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L101), [`Canteen.ITA.TaxShelterInvestments.Debt.repay`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L105), [`Canteen.ITA.TaxShelterInvestments.giftDebt`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L108), [`Canteen.ITA.TaxShelterInvestments.reduced_le`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L117), [`Canteen.ITA.TaxShelterInvestments.commercial`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L119), [`Canteen.ITA.TaxShelterInvestments.prompt`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L125), [`Canteen.ITA.TaxShelterInvestments.actual`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L130), [`Canteen.ITA.TaxShelterInvestments.hidden`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L134), [`Canteen.ITA.TaxShelterInvestments.guarantee_ge`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L138), [`Canteen.ITA.TaxShelterInvestments.right_ge`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L141), [`Canteen.ITA.TaxShelterInvestments.repay_mono`](../../Canteen/ITA/S143_2/TaxShelterInvestments.lean#L153)

### R261. Distress preferred shares

**Status:** proven · **Citation:** ITA 80.02(2)-(7); 80(1) "distress preferred share" · **Uses:** R137, R260

A distress preferred share (a share issued in financial difficulty in place of debt) is a commercial obligation of its issuer: its principal and issue amount are what it was issued for, plus later paid-up capital increases, less paid-up capital returned other than as dividends. Settling a debt with one pays the debt to the lesser of the principal and the paid-up capital added, which becomes the share's issue amount. Settling the share for a new debt pays it by the debt's principal, for another distress preferred share by that share's paid-up capital, and for other shares or property by their value; a share that stops qualifying is settled for its value. Section 80 then applies to what is not paid. Proven: the forgiven amount within the share's amount, debt for shares with paid-up capital at least the principal forgiving nothing, full-value exchanges forgiving nothing, ceasing at full value forgiving nothing, and returns of capital only reducing the share's amount.

**Lean:** [`Canteen.ITA.DistressPreferredShares.Share.amount`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L38), [`Canteen.ITA.DistressPreferredShares.Consideration.paid`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L52), [`Canteen.ITA.DistressPreferredShares.settlement`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L58), [`Canteen.ITA.DistressPreferredShares.paidByShare`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L62), [`Canteen.ITA.DistressPreferredShares.debtSettlement`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L66), [`Canteen.ITA.DistressPreferredShares.ceases`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L70), [`Canteen.ITA.DistressPreferredShares.forgiven_le`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L75), [`Canteen.ITA.DistressPreferredShares.debt_for_share`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L84), [`Canteen.ITA.DistressPreferredShares.full_exchange`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L94), [`Canteen.ITA.DistressPreferredShares.ceases_at_value`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L104), [`Canteen.ITA.DistressPreferredShares.returned_reduces`](../../Canteen/ITA/S80/DistressPreferredShares.lean#L108)

### R262. The Canadian journalism labour tax credit

**Status:** proven · **Citation:** ITA 125.6(1) "qualifying journalism organization", "eligible newsroom employee", "qualifying labour expenditure" (b), (2)(b)-(d), (2.1), (3) · **Uses:** R180, R199, R261

A qualified Canadian journalism organization without a broadcasting licence (and Canadian-owned, if a corporation with share capital) is deemed to have paid tax of 35% of its qualifying labour expenditures for years before 2027 and 25% after (prorated by days for a year straddling 2027), less its Aid to Publishers funding. For each newsroom employee working at least 26 hours a week, employed for 40 consecutive weeks and spending at least 75% of their time on original written news, the expenditure is the lesser of $85,000 (prorated for a short year) and the salary less assistance. A partnership's credit goes to its eligible members by their specified proportions; the credit is itself assistance. Proven: at most $85,000 per employee, none for an ineligible employee, the credit within 35% of the expenditures, none for a non-qualifying organization, and a member's share within the credit.

**Lean:** [`Canteen.ITA.JournalismLabourCredit.Organization.qualifying`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L34), [`Canteen.ITA.JournalismLabourCredit.Employee.eligible`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L48), [`Canteen.ITA.JournalismLabourCredit.Employee.expenditure`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L51), [`Canteen.ITA.JournalismLabourCredit.Year.total`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L64), [`Canteen.ITA.JournalismLabourCredit.credit`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L66), [`Canteen.ITA.JournalismLabourCredit.memberShare`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L74), [`Canteen.ITA.JournalismLabourCredit.expenditure_le`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L80), [`Canteen.ITA.JournalismLabourCredit.ineligible`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L89), [`Canteen.ITA.JournalismLabourCredit.credit_le`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L106), [`Canteen.ITA.JournalismLabourCredit.not_qualifying`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L114), [`Canteen.ITA.JournalismLabourCredit.share_le`](../../Canteen/ITA/S125_6/JournalismLabourCredit.lean#L117)

### R263. Tax on dividend substitutes

**Status:** proven · **Citation:** ITA 183.1(1)-(7) · **Uses:** R254, R262

A public corporation, or a Canadian resident with openly traded shares (not a mutual fund corporation), pays 45% of any amount it or a non-arm's length person pays, directly or through another, as proceeds of disposition in place of dividends it would normally have paid, where a purpose was to let individual or non-resident shareholders take proceeds instead of dividends. A buyback premium over paid-up capital after a below-value stock dividend, and the part of a share's price paying for a declared unpaid dividend, are such substitutes; the shareholder's gain is then not eligible for the capital gains exemption. Proven: the tax within 45% of the proceeds, none without the purpose or for a mutual fund corporation, and at least 45% of the premium in the stock dividend case.

**Lean:** [`Canteen.ITA.DividendSubstitutes.Corporation.subject`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L32), [`Canteen.ITA.DividendSubstitutes.Payment.substitute`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L49), [`Canteen.ITA.DividendSubstitutes.tax`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L54), [`Canteen.ITA.DividendSubstitutes.exemptionDenied`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L58), [`Canteen.ITA.DividendSubstitutes.tax_le`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L63), [`Canteen.ITA.DividendSubstitutes.no_purpose`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L69), [`Canteen.ITA.DividendSubstitutes.mutual_fund`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L71), [`Canteen.ITA.DividendSubstitutes.premium`](../../Canteen/ITA/S183_1/DividendSubstitutes.lean#L74)

### R264. The zero-emission technology manufacturing deduction

**Status:** proven · **Citation:** ITA 125.2(1) "zero-emission technology manufacturing profits", (2) · **Uses:** R136, R168, R263

A corporation's zero-emission technology manufacturing profits are its adjusted business income times its share of capital and labour costs in that manufacturing (all of it, if the share is at least 90%). It deducts from its tax 7.5% of the profits taxed at the general rate (the least of those profits, its adjusted business income less any small business amount, and its taxable income less that amount, its investment income and grossed-up foreign tax credits) and, for a CCPC, 4.5% of the rest up to its small business amount, for years beginning 2022 to 2031, the rates falling by a quarter each year to nil for years beginning after 2034. Proven: the profits within adjusted business income, all of it at 90%, the general-rate amount within the profits, the two amounts within the profits together, nothing at the small business rate for a non-CCPC, nothing after the phase-out, and at most 7.5% of the profits.

**Lean:** [`Canteen.ITA.ZeroEmissionManufacturing.Facts.profits`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L43), [`Canteen.ITA.ZeroEmissionManufacturing.rateA`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L49), [`Canteen.ITA.ZeroEmissionManufacturing.rateC`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L53), [`Canteen.ITA.ZeroEmissionManufacturing.Facts.sbd`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L57), [`Canteen.ITA.ZeroEmissionManufacturing.Facts.b`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L59), [`Canteen.ITA.ZeroEmissionManufacturing.Facts.d`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L64), [`Canteen.ITA.ZeroEmissionManufacturing.deduction`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L67), [`Canteen.ITA.ZeroEmissionManufacturing.profits_le`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L73), [`Canteen.ITA.ZeroEmissionManufacturing.ninety`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L85), [`Canteen.ITA.ZeroEmissionManufacturing.b_le`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L104), [`Canteen.ITA.ZeroEmissionManufacturing.split_le`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L106), [`Canteen.ITA.ZeroEmissionManufacturing.non_ccpc`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L114), [`Canteen.ITA.ZeroEmissionManufacturing.expired`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L116), [`Canteen.ITA.ZeroEmissionManufacturing.deduction_le`](../../Canteen/ITA/S125_2/ZeroEmissionManufacturing.lean#L121)

### R265. Offshore investment fund property

**Status:** proven · **Citation:** ITA 94.1(1), (2) "designated cost", (3) · **Uses:** R264

A taxpayer holding an interest in a non-resident entity (not a controlled foreign affiliate or prescribed) that derives its value primarily from portfolio investments, where one of the main reasons was to earn that return with significantly less tax than if earned directly, includes each year the excess of its designated cost at each month end times 1/12 of the prescribed rate plus 2% over its income from the property (other than capital gains). The designated cost includes the amounts so included in earlier years. Proven: the inclusion within the imputed return, nil when the income distributed covers it, nil outside the section and for a controlled foreign affiliate, and earlier inclusions only raising the imputed return.

**Lean:** [`Canteen.ITA.OffshoreInvestmentFunds.Property.applies`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L40), [`Canteen.ITA.OffshoreInvestmentFunds.imputed`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L56), [`Canteen.ITA.OffshoreInvestmentFunds.inclusion`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L60), [`Canteen.ITA.OffshoreInvestmentFunds.run`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L64), [`Canteen.ITA.OffshoreInvestmentFunds.inclusion_le`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L71), [`Canteen.ITA.OffshoreInvestmentFunds.distributed`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L77), [`Canteen.ITA.OffshoreInvestmentFunds.not_applies`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L85), [`Canteen.ITA.OffshoreInvestmentFunds.cfa`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L88), [`Canteen.ITA.OffshoreInvestmentFunds.imputed_mono`](../../Canteen/ITA/S94_1/OffshoreInvestmentFunds.lean#L92)

### R266. Livestock and bees in drought and flood regions

**Status:** proven · **Citation:** ITA 80.3(1) "breeding herd", (2) to (7) · **Uses:** R79, R167, R265

A farmer in a prescribed drought or flood region whose breeding herd (or breeding bee stock) falls to 85% or less over the year may deduct up to 30% of the net proceeds of breeding animals sold (less those bought), or 90% if it falls to 70% or less; heifers count in the herd only up to half the cows. The deferral comes back into income by election, and the rest in the first year beginning after the region stops being prescribed, on emigration or on death. A forced-destruction payment may be deferred a year. Proven: the deferral within 90% of the proceeds, nil without the reduction, outside a prescribed region or in the year of death, the herd within the animals, never more brought back than deferred, and all of it once the region ends.

**Lean:** [`Canteen.ITA.LivestockDeferral.Herd.halves`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L47), [`Canteen.ITA.LivestockDeferral.Year.reduced`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L68), [`Canteen.ITA.LivestockDeferral.Year.rate`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L71), [`Canteen.ITA.LivestockDeferral.Year.maxDeferral`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L74), [`Canteen.ITA.LivestockDeferral.forcedMax`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L78), [`Canteen.ITA.LivestockDeferral.recapture`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L94), [`Canteen.ITA.LivestockDeferral.maxDeferral_le`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L110), [`Canteen.ITA.LivestockDeferral.not_reduced`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L119), [`Canteen.ITA.LivestockDeferral.excluded`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L123), [`Canteen.ITA.LivestockDeferral.unprescribed`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L127), [`Canteen.ITA.LivestockDeferral.halves_le`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L131), [`Canteen.ITA.LivestockDeferral.recapture_le`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L134), [`Canteen.ITA.LivestockDeferral.recapture_all`](../../Canteen/ITA/S80_3/LivestockDeferral.lean#L146)

### R267. The Canada emergency wage subsidy

**Status:** proven · **Citation:** ITA 125.7(1) "base percentage", "top-up percentage", "revenue reduction percentage", (2), (2.01), (5)(a), (6), (9)-(9.2) · **Uses:** R180, R262, R266

For each of twenty-eight four-week periods from March 2020 to May 2022, an employer whose revenue fell is deemed to have overpaid its tax. For the first four periods (revenue down 15%, then 30%) it gets for each employee and week the greater of 75% of pay up to $847 (nil if not at arm's length) and the least of pay, 75% of baseline pay and $847. Later it gets a base percentage (stepping down with the period and with the decline) plus a top-up for declines over 50%, times pay up to $1,129 (up to baseline pay if not at arm's length), with separate rules for employees on leave with pay, less the 10% subsidy and work-sharing benefits, plus employer contributions for those on leave. A lower decline is raised to the previous period's; public companies paying dividends to individuals get nothing. Proven: the base percentage at most 75% and the top-up at most 35%, both nil without a decline, the safe harbour never lowering the decline, at most $846.75 a week from (E + F) × G at a combined 75%, nil for a non-arm's length employee with no baseline, nil after dividends, never more than claimed, and only one of the wage and hiring subsidies.

**Lean:** [`Canteen.ITA.WageSubsidy.reduction`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L55), [`Canteen.ITA.WageSubsidy.specified`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L59), [`Canteen.ITA.WageSubsidy.basePct`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L62), [`Canteen.ITA.WageSubsidy.topUpPct`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L79), [`Canteen.ITA.WageSubsidy.Period.rrp`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L123), [`Canteen.ITA.WageSubsidy.Period.topUpRrp`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L127), [`Canteen.ITA.WageSubsidy.Period.qualifies`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L135), [`Canteen.ITA.WageSubsidy.Week.early`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L157), [`Canteen.ITA.WageSubsidy.Week.later`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L162), [`Canteen.ITA.WageSubsidy.Week.amount`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L166), [`Canteen.ITA.WageSubsidy.Week.d`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L176), [`Canteen.ITA.WageSubsidy.subsidy`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L180), [`Canteen.ITA.WageSubsidy.choose`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L186), [`Canteen.ITA.WageSubsidy.base_le`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L191), [`Canteen.ITA.WageSubsidy.topUp_le`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L196), [`Canteen.ITA.WageSubsidy.base_zero`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L201), [`Canteen.ITA.WageSubsidy.topUp_zero`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L207), [`Canteen.ITA.WageSubsidy.safe_harbour`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L213), [`Canteen.ITA.WageSubsidy.later_le`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L219), [`Canteen.ITA.WageSubsidy.non_arms_length`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L227), [`Canteen.ITA.WageSubsidy.dividends`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L239), [`Canteen.ITA.WageSubsidy.claimed_le`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L243), [`Canteen.ITA.WageSubsidy.choose_one`](../../Canteen/ITA/S125_7/WageSubsidy.lean#L250)

### R268. The Canada emergency rent subsidy

**Status:** proven · **Citation:** ITA 125.7(1) "rent subsidy percentage", "rent top-up percentage", "qualifying rent expense", (2.1), (11)-(13) · **Uses:** R267

From October 2020 to May 2022 a renter whose revenue fell is deemed to have overpaid its tax by its rent subsidy percentage (up to 65% until June 2021, then the wage subsidy's base and top-up percentages) of its qualifying rent expenses, up to $75,000 a property and $300,000 (later $1,000,000) shared among affiliated claimants, plus a top-up of up to 25% for each property closed by a public health order. Proven: the percentage at most 65% in the early periods, the expense at most $75,000, the top-up at most 25%, the shared cap, nothing for an affiliate without an agreed share, no top-up without a base subsidy, and never more than claimed.

**Lean:** [`Canteen.ITA.RentSubsidy.rentPct`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L37), [`Canteen.ITA.RentSubsidy.Property.expense`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L53), [`Canteen.ITA.RentSubsidy.Property.topUpPct`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L56), [`Canteen.ITA.RentSubsidy.cap`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L60), [`Canteen.ITA.RentSubsidy.Claim.d`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L72), [`Canteen.ITA.RentSubsidy.Claim.a`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L75), [`Canteen.ITA.RentSubsidy.Claim.b`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L77), [`Canteen.ITA.RentSubsidy.subsidy`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L80), [`Canteen.ITA.RentSubsidy.rentPct_le`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L91), [`Canteen.ITA.RentSubsidy.rentPct_early`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L100), [`Canteen.ITA.RentSubsidy.expense_le`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L105), [`Canteen.ITA.RentSubsidy.topUp_le'`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L109), [`Canteen.ITA.RentSubsidy.d_le`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L116), [`Canteen.ITA.RentSubsidy.no_share`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L119), [`Canteen.ITA.RentSubsidy.no_topUp`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L123), [`Canteen.ITA.RentSubsidy.claimed_le`](../../Canteen/ITA/S125_7/RentSubsidy.lean#L127)

### R269. The Canada recovery hiring program

**Status:** proven · **Citation:** ITA 125.7(1) "qualifying recovery entity", "recovery wage subsidy rate", "total current period remuneration", "total base period remuneration", (2.2), (9.2) · **Uses:** R267, R268

From June 2021 to May 2022 a CCPC (or a partnership mostly held by them, or another non-corporate employer) whose revenue fell (by more than 10% from July 2021) is deemed to have overpaid its tax by 50% (40% and 30% in September and October 2021) of the growth in its payroll over March 14 to April 10, 2021, each week's pay counted up to $1,129 (up to baseline for a non-arm's length employee, nil on leave), only if larger than its wage subsidy. Proven: each week at most $1,129, the rate at most 50%, nothing without payroll growth, at most half the growth, and nothing for a non-CCPC corporation.

**Lean:** [`Canteen.ITA.RecoveryHiring.rate`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L30), [`Canteen.ITA.RecoveryHiring.counted`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L35), [`Canteen.ITA.RecoveryHiring.total`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L39), [`Canteen.ITA.RecoveryHiring.qualifies`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L50), [`Canteen.ITA.RecoveryHiring.subsidy`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L55), [`Canteen.ITA.RecoveryHiring.counted_le`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L61), [`Canteen.ITA.RecoveryHiring.rate_le`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L67), [`Canteen.ITA.RecoveryHiring.no_growth`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L72), [`Canteen.ITA.RecoveryHiring.half`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L80), [`Canteen.ITA.RecoveryHiring.non_ccpc`](../../Canteen/ITA/S125_7/RecoveryHiring.lean#L97)

### R270. SIFT trusts and partnerships

**Status:** proven · **Citation:** ITA 122.1(1) "non-portfolio property", "non-portfolio earnings", "real estate investment trust", "SIFT trust"; 104(6)(b)(ii), (16); 122(1)(b), (3) "taxable SIFT trust distributions"; 197(1), (2); 96(1.11) · **Uses:** R91, R163, R269

A Canadian resident trust or partnership whose units are listed and that holds a non-portfolio property (a large stake in a Canadian entity, mostly Canadian real or resource property, or property used in a Canadian business) is a SIFT, unless it is a REIT or an excluded subsidiary. A SIFT trust cannot deduct distributions to the extent of its non-portfolio earnings; those are taxed at the 15% net corporate rate plus the provincial SIFT rate, grossed up, and reach unitholders as taxable dividends pro rata. A SIFT partnership pays the same rate on the lesser of its income and its non-portfolio earnings, and its members receive the rest as a dividend. Proven: the 15% rate, no SIFT without a listing or a non-portfolio property, a REIT never a SIFT trust, the non-deductible amount the lesser of distributions and earnings, no unitholder's dividend above its distribution, taxable distributions within the amount taxable, ordinary trust tax without earnings, and the partnership's income split between members, tax and dividend.

**Lean:** [`Canteen.ITA.SiftEntities.netCorporateRate`](../../Canteen/ITA/S122_1/SiftEntities.lean#L41), [`Canteen.ITA.SiftEntities.Holding.nonPortfolio`](../../Canteen/ITA/S122_1/SiftEntities.lean#L57), [`Canteen.ITA.SiftEntities.Entity.holdsNonPortfolio`](../../Canteen/ITA/S122_1/SiftEntities.lean#L74), [`Canteen.ITA.SiftEntities.ReitFacts.reit`](../../Canteen/ITA/S122_1/SiftEntities.lean#L89), [`Canteen.ITA.SiftEntities.Entity.siftTrust`](../../Canteen/ITA/S122_1/SiftEntities.lean#L93), [`Canteen.ITA.SiftEntities.Entity.siftPartnership`](../../Canteen/ITA/S122_1/SiftEntities.lean#L97), [`Canteen.ITA.SiftEntities.Earnings.amount`](../../Canteen/ITA/S122_1/SiftEntities.lean#L112), [`Canteen.ITA.SiftEntities.Trust.nonDeductible`](../../Canteen/ITA/S122_1/SiftEntities.lean#L130), [`Canteen.ITA.SiftEntities.Trust.deduction`](../../Canteen/ITA/S122_1/SiftEntities.lean#L133), [`Canteen.ITA.SiftEntities.Trust.dividends`](../../Canteen/ITA/S122_1/SiftEntities.lean#L136), [`Canteen.ITA.SiftEntities.Trust.taxableDistributions`](../../Canteen/ITA/S122_1/SiftEntities.lean#L140), [`Canteen.ITA.SiftEntities.Trust.tax`](../../Canteen/ITA/S122_1/SiftEntities.lean#L144), [`Canteen.ITA.SiftEntities.Partnership.taxable`](../../Canteen/ITA/S122_1/SiftEntities.lean#L157), [`Canteen.ITA.SiftEntities.Partnership.tax`](../../Canteen/ITA/S122_1/SiftEntities.lean#L160), [`Canteen.ITA.SiftEntities.Partnership.dividend`](../../Canteen/ITA/S122_1/SiftEntities.lean#L163), [`Canteen.ITA.SiftEntities.Partnership.allocable`](../../Canteen/ITA/S122_1/SiftEntities.lean#L166), [`Canteen.ITA.SiftEntities.netCorporateRate_eq`](../../Canteen/ITA/S122_1/SiftEntities.lean#L171), [`Canteen.ITA.SiftEntities.unlisted`](../../Canteen/ITA/S122_1/SiftEntities.lean#L173), [`Canteen.ITA.SiftEntities.portfolio`](../../Canteen/ITA/S122_1/SiftEntities.lean#L177), [`Canteen.ITA.SiftEntities.reit`](../../Canteen/ITA/S122_1/SiftEntities.lean#L181), [`Canteen.ITA.SiftEntities.nonDeductible_eq`](../../Canteen/ITA/S122_1/SiftEntities.lean#L189), [`Canteen.ITA.SiftEntities.deduction_eq`](../../Canteen/ITA/S122_1/SiftEntities.lean#L193), [`Canteen.ITA.SiftEntities.dividend_le`](../../Canteen/ITA/S122_1/SiftEntities.lean#L200), [`Canteen.ITA.SiftEntities.taxableDistributions_le`](../../Canteen/ITA/S122_1/SiftEntities.lean#L208), [`Canteen.ITA.SiftEntities.no_earnings`](../../Canteen/ITA/S122_1/SiftEntities.lean#L211), [`Canteen.ITA.SiftEntities.partnership_taxable_le`](../../Canteen/ITA/S122_1/SiftEntities.lean#L217), [`Canteen.ITA.SiftEntities.partnership_conserved`](../../Canteen/ITA/S122_1/SiftEntities.lean#L221)

### R271. Weak currency debt

**Status:** proven · **Citation:** ITA 20.3(1) "weak currency debt", (2) to (4) · **Uses:** R49, R225, R270

A debt of over $500,000 in a high-interest foreign currency, used to earn income in another currency, at a rate more than two points above an equivalent debt in that currency, is a weak currency debt. Interest is deductible only up to what the equivalent debt would bear; the denied interest is treated as paid to settle the debt, and the foreign exchange gain or loss on settlement is business or property income. Hedges adjust the amounts paid. Proven: the deduction within the interest and within the equivalent interest, full deduction for a narrow spread, a small series or a financial institution, each period's interest split between deduction and denial, and over the life of the debt the deductions less the foreign exchange gain equal the whole cost of the borrowing.

**Lean:** [`Canteen.ITA.WeakCurrencyDebt.Debt.weak`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L43), [`Canteen.ITA.WeakCurrencyDebt.Debt.applies`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L47), [`Canteen.ITA.WeakCurrencyDebt.Period.hedged`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L58), [`Canteen.ITA.WeakCurrencyDebt.deduction`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L61), [`Canteen.ITA.WeakCurrencyDebt.denied`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L64), [`Canteen.ITA.WeakCurrencyDebt.fxGain`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L67), [`Canteen.ITA.WeakCurrencyDebt.deduction_le`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L74), [`Canteen.ITA.WeakCurrencyDebt.deduction_le_equivalent`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L80), [`Canteen.ITA.WeakCurrencyDebt.not_weak`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L85), [`Canteen.ITA.WeakCurrencyDebt.split`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L98), [`Canteen.ITA.WeakCurrencyDebt.conserved`](../../Canteen/ITA/S20_3/WeakCurrencyDebt.lean#L122)

### R272. Employee life and health trusts

**Status:** proven · **Citation:** ITA 144.1(2) to (8) · **Uses:** R244, R271

A trust providing designated employee benefits to employees and their families is an employee life and health trust if its terms restrict its purpose, beneficiaries, wind-up and employer rights, have no majority of non-arm's length trustees, and either include a broad class (at least 25% of employees, at least 75% of them not key employees) or cap key employees' health benefits at $2,500 per covered person. An employer deducts contributions as they fund the year's (or earlier years') premiums and benefits, prefunded amounts in the later year whose benefits they fund, and fixed-formula negotiated contributions as required, never more in total than contributed. Proven: each year's deduction within the contributions not yet deducted and (outside (6)) within the benefits funded, the total deducted within the total contributed, and the full-year key employee cap.

**Lean:** [`Canteen.ITA.EmployeeHealthTrusts.Terms.broadClass`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L55), [`Canteen.ITA.EmployeeHealthTrusts.keyCap`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L59), [`Canteen.ITA.EmployeeHealthTrusts.Terms.elht`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L63), [`Canteen.ITA.EmployeeHealthTrusts.trustMayDeduct`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L68), [`Canteen.ITA.EmployeeHealthTrusts.deduction`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L82), [`Canteen.ITA.EmployeeHealthTrusts.run`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L89), [`Canteen.ITA.EmployeeHealthTrusts.deduction_le`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L96), [`Canteen.ITA.EmployeeHealthTrusts.deduction_le_benefits`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L101), [`Canteen.ITA.EmployeeHealthTrusts.total_le`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L109), [`Canteen.ITA.EmployeeHealthTrusts.keyCap_full`](../../Canteen/ITA/S144_1/EmployeeHealthTrusts.lean#L117)

### R273. Investments in non-resident commercial trusts

**Status:** proven · **Citation:** ITA 94.2(1) to (5) · **Uses:** R173, R265, R272

A Canadian resident beneficiary (or mutual fund, or controlled foreign affiliate) that, with non-arm's length persons, holds at least 10% by value of a class of fixed interests in a foreign commercial trust, or has contributed restricted property to it, is treated for the foreign affiliate rules as holding shares of a controlled non-resident corporation: 100 shares for each class, held in proportion to value. The trust's FAPI is reduced by the income payable to its beneficiaries before it is attributed. Proven: outside the section below 10% without restricted property and for non-commercial trusts, at most 100 deemed shares, the FAPI and payable income together the whole, nothing attributed when all is distributed, and the inclusion within the FAPI.

**Lean:** [`Canteen.ITA.CommercialTrusts.FixedClass.tenPercent`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L44), [`Canteen.ITA.CommercialTrusts.Facts.applies`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L56), [`Canteen.ITA.CommercialTrusts.Facts.controlled`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L60), [`Canteen.ITA.CommercialTrusts.FixedClass.shares`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L64), [`Canteen.ITA.CommercialTrusts.Year.adjusted`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L74), [`Canteen.ITA.CommercialTrusts.inclusion`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L77), [`Canteen.ITA.CommercialTrusts.below_ten`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L83), [`Canteen.ITA.CommercialTrusts.noncommercial`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L92), [`Canteen.ITA.CommercialTrusts.shares_le`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L96), [`Canteen.ITA.CommercialTrusts.adjusted_add`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L103), [`Canteen.ITA.CommercialTrusts.distributed`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L106), [`Canteen.ITA.CommercialTrusts.inclusion_le`](../../Canteen/ITA/S94_2/CommercialTrusts.lean#L112)

### R274. Transferee liability for a transferor's tax

**Status:** proven · **Citation:** ITA 160(1)(d), (e), (3), (4), (5); 160.01(2), (3) · **Uses:** R21, R176, R273

A person who receives property from a spouse, a minor or a non-arm's length person (including one made non-arm's length in a series to avoid this rule) is jointly liable for the transferor's tax debts for the year of transfer and earlier (and later debts the transfer was meant to avoid) up to the shortfall of the consideration below the property's value, measured with the consideration at its lowest value in the series. A transfer on marriage breakdown is excepted. The transferor's payments relieve the transferee only once its debt falls below the joint amount. A planner of section 160 avoidance is liable to a penalty of the lesser of half the amount sought to be avoided and $100,000 plus its fees. Proven: the liability within the debts and within the shortfall, nil at arm's length without avoidance, for fair value and on separation, the series value never lowering the shortfall, the transferor's partial payments not reducing the joint amount, and the penalty limits.

**Lean:** [`Canteen.ITA.TransfereeLiability.Transfer.covered`](../../Canteen/ITA/S160/TransfereeLiability.lean#L57), [`Canteen.ITA.TransfereeLiability.Transfer.excess`](../../Canteen/ITA/S160/TransfereeLiability.lean#L59), [`Canteen.ITA.TransfereeLiability.Transfer.debts`](../../Canteen/ITA/S160/TransfereeLiability.lean#L68), [`Canteen.ITA.TransfereeLiability.Transfer.liability`](../../Canteen/ITA/S160/TransfereeLiability.lean#L71), [`Canteen.ITA.TransfereeLiability.Transfer.attributed`](../../Canteen/ITA/S160/TransfereeLiability.lean#L74), [`Canteen.ITA.TransfereeLiability.remaining`](../../Canteen/ITA/S160/TransfereeLiability.lean#L77), [`Canteen.ITA.TransfereeLiability.penalty`](../../Canteen/ITA/S160/TransfereeLiability.lean#L81), [`Canteen.ITA.TransfereeLiability.liability_le_debts`](../../Canteen/ITA/S160/TransfereeLiability.lean#L87), [`Canteen.ITA.TransfereeLiability.liability_le_excess`](../../Canteen/ITA/S160/TransfereeLiability.lean#L93), [`Canteen.ITA.TransfereeLiability.arms_length`](../../Canteen/ITA/S160/TransfereeLiability.lean#L99), [`Canteen.ITA.TransfereeLiability.fair_value`](../../Canteen/ITA/S160/TransfereeLiability.lean#L103), [`Canteen.ITA.TransfereeLiability.separation`](../../Canteen/ITA/S160/TransfereeLiability.lean#L116), [`Canteen.ITA.TransfereeLiability.series_ge`](../../Canteen/ITA/S160/TransfereeLiability.lean#L120), [`Canteen.ITA.TransfereeLiability.transferor_payment`](../../Canteen/ITA/S160/TransfereeLiability.lean#L126), [`Canteen.ITA.TransfereeLiability.penalty_le`](../../Canteen/ITA/S160/TransfereeLiability.lean#L133)

### R275. Repaying the wage subsidy for executive pay and dividends

**Status:** proven · **Citation:** ITA 125.7(1) "executive compensation repayment amount", "executive remuneration", (14), (14.1) · **Uses:** R267, R274

A listed company (or one it controls) must repay wage subsidy for the 17th to 23rd periods up to the rise in its named executive officers' pay from 2019 to 2021, and for later periods up to the further rise to 2022 (or, if greater, the taxable dividends it paid to individual shareholders), shared within the group by a filed agreement. Refunds are deemed excess refunds, the latest first, until the amount is reached. Proven: the repayments total the lesser of the refunds and the amount, nothing for a private company or without a rise in executive pay, and never more than the rise or the subsidies.

**Lean:** [`Canteen.ITA.ExecutiveCompensation.Facts.b17`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L43), [`Canteen.ITA.ExecutiveCompensation.Facts.b24`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L46), [`Canteen.ITA.ExecutiveCompensation.Facts.amount17`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L50), [`Canteen.ITA.ExecutiveCompensation.Facts.amount24`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L52), [`Canteen.ITA.ExecutiveCompensation.Facts.limit24`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L54), [`Canteen.ITA.ExecutiveCompensation.excess`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L57), [`Canteen.ITA.ExecutiveCompensation.total`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L68), [`Canteen.ITA.ExecutiveCompensation.not_public`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L77), [`Canteen.ITA.ExecutiveCompensation.no_increase`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L81), [`Canteen.ITA.ExecutiveCompensation.amount17_le`](../../Canteen/ITA/S125_7/ExecutiveCompensation.lean#L85)

### R276. The tax on life insurers' investment income

**Status:** proven · **Citation:** ITA 211(1) "net interest rate", "taxable life insurance policy"; 211.1(1) to (4); 211.3 · **Uses:** R249, R253, R275

A life insurer pays 15% of the investment income it is deemed to earn on behalf of holders of taxable life insurance policies: 55% of the five-year average long bond yield (65% of the excess over the guaranteed rate, at least 4%, for benefits guaranteed in 1988) times the average policy reserves, plus the bond yield times the average Reg. 1401(1)(c.1) amounts, less the accrued income already taxed to policyholders, with losses carried forward 20 years and short years prorated, paid in monthly instalments. Proven: the guaranteed-benefit rate at most 65% of the yield above 4%, the ordinary rate 55%, the phase-in at most 50%, a full year unprorated, no tax in a loss year, and each instalment within a twelfth of last year's annualized tax.

**Lean:** [`Canteen.ITA.LifeInvestmentIncome.netInterestRate`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L33), [`Canteen.ITA.LifeInvestmentIncome.phaseIn`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L58), [`Canteen.ITA.LifeInvestmentIncome.Year.prorate`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L69), [`Canteen.ITA.LifeInvestmentIncome.Year.a`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L71), [`Canteen.ITA.LifeInvestmentIncome.Year.d`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L75), [`Canteen.ITA.LifeInvestmentIncome.Year.c`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L80), [`Canteen.ITA.LifeInvestmentIncome.Year.income`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L83), [`Canteen.ITA.LifeInvestmentIncome.run`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L86), [`Canteen.ITA.LifeInvestmentIncome.annualized`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L101), [`Canteen.ITA.LifeInvestmentIncome.instalment`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L104), [`Canteen.ITA.LifeInvestmentIncome.guaranteed_le`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L109), [`Canteen.ITA.LifeInvestmentIncome.ordinary`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L113), [`Canteen.ITA.LifeInvestmentIncome.phaseIn_le`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L116), [`Canteen.ITA.LifeInvestmentIncome.full_year`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L118), [`Canteen.ITA.LifeInvestmentIncome.loss_year`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L121), [`Canteen.ITA.LifeInvestmentIncome.instalment_le`](../../Canteen/ITA/S211/LifeInvestmentIncome.lean#L125)

### R277. Demutualization of insurance corporations

**Status:** proven · **Citation:** ITA 139.1(1) "conversion benefit", "taxable conversion benefit", "specified insurance benefit", (3)(b), (4), (6), (9), (10), (14), (16)-(18) · **Uses:** R109, R276

When a mutual insurer converts to a stock company, policyholders' ownership rights are disposed of at no gain or loss; shares of the insurer or its holding corporation received for them cost nil and are not taxed now; any other benefit (cash, policy enhancements, premium reductions valued at their present value) is a dividend from the insurer, costing its value, and an insurance benefit is also a premium paid to the insurer. A group policyholder passing benefits on to the individuals covered shifts the dividend to them, or adds the payment to the cost of its tax-free shares. The insurer's paid-up capital excludes the increase, and a widely held, mostly liquid holding corporation does not acquire control. Proven: shares bring no dividend and nil cost, the dividend split between stakeholder and individuals without doubling, matching deemed premiums, the present value within the reductions, the paid-up capital increase ground out, and a controlled holding corporation acquiring control.

**Lean:** [`Canteen.ITA.Demutualization.Kind.taxable`](../../Canteen/ITA/S139_1/Demutualization.lean#L43), [`Canteen.ITA.Demutualization.Kind.specified`](../../Canteen/ITA/S139_1/Demutualization.lean#L48), [`Canteen.ITA.Demutualization.presentValue`](../../Canteen/ITA/S139_1/Demutualization.lean#L53), [`Canteen.ITA.Demutualization.Benefit.dividend`](../../Canteen/ITA/S139_1/Demutualization.lean#L68), [`Canteen.ITA.Demutualization.Benefit.individualDividends`](../../Canteen/ITA/S139_1/Demutualization.lean#L71), [`Canteen.ITA.Demutualization.Benefit.cost`](../../Canteen/ITA/S139_1/Demutualization.lean#L74), [`Canteen.ITA.Demutualization.Benefit.insurerPremium`](../../Canteen/ITA/S139_1/Demutualization.lean#L78), [`Canteen.ITA.Demutualization.sharePayment`](../../Canteen/ITA/S139_1/Demutualization.lean#L81), [`Canteen.ITA.Demutualization.paidUpCapital`](../../Canteen/ITA/S139_1/Demutualization.lean#L86), [`Canteen.ITA.Demutualization.Holding.noAcquisition`](../../Canteen/ITA/S139_1/Demutualization.lean#L96), [`Canteen.ITA.Demutualization.shares`](../../Canteen/ITA/S139_1/Demutualization.lean#L101), [`Canteen.ITA.Demutualization.split`](../../Canteen/ITA/S139_1/Demutualization.lean#L105), [`Canteen.ITA.Demutualization.premiums_match`](../../Canteen/ITA/S139_1/Demutualization.lean#L112), [`Canteen.ITA.Demutualization.presentValue_le`](../../Canteen/ITA/S139_1/Demutualization.lean#L116), [`Canteen.ITA.Demutualization.no_increase`](../../Canteen/ITA/S139_1/Demutualization.lean#L127), [`Canteen.ITA.Demutualization.controlled_holding`](../../Canteen/ITA/S139_1/Demutualization.lean#L133)

### R278. Taxable income earned in a province

**Status:** proven · **Citation:** ITA 124(1), (4); ITR 400(2), 402(1)-(4), (6), 403, 404, 406, 407, 409, 411, 413 · **Uses:** R44, R277

A corporation's 10% abatement applies to its taxable income earned in a province, allocated among the provinces where it has permanent establishments: all of it where it has establishments in only one, none where it has none, and otherwise half in proportion to gross revenue and half in proportion to salaries and wages (only one if the other total is nil). Sales go to the establishment in the destination province, else to the negotiator's, and exports to a country with no establishment go where the goods were made; partnership revenue and wages count by the partner's share. Insurers, banks, railways, airlines, carriers and pipelines use their own formulas. Proven: nothing allocated without an establishment, everything with only one, no place over the total, and the bank and airline formulas within the total.

**Lean:** [`Canteen.ITA.ProvincialAllocation.share`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L42), [`Canteen.ITA.ProvincialAllocation.Establishment`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L45), [`Canteen.ITA.ProvincialAllocation.totalRevenue`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L54), [`Canteen.ITA.ProvincialAllocation.totalWages`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L55), [`Canteen.ITA.ProvincialAllocation.allocate`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L57), [`Canteen.ITA.ProvincialAllocation.abatement`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L67), [`Canteen.ITA.ProvincialAllocation.Sale`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L73), [`Canteen.ITA.ProvincialAllocation.attributeSale`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L85), [`Canteen.ITA.ProvincialAllocation.partnershipShare`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L93), [`Canteen.ITA.ProvincialAllocation.insurer`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L98), [`Canteen.ITA.ProvincialAllocation.bank`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L101), [`Canteen.ITA.ProvincialAllocation.halves`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L105), [`Canteen.ITA.ProvincialAllocation.airline`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L108), [`Canteen.ITA.ProvincialAllocation.share_le`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L114), [`Canteen.ITA.ProvincialAllocation.none_here`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L120), [`Canteen.ITA.ProvincialAllocation.only_here`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L128), [`Canteen.ITA.ProvincialAllocation.allocate_le`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L148), [`Canteen.ITA.ProvincialAllocation.bank_le`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L167), [`Canteen.ITA.ProvincialAllocation.airline_le`](../../Canteen/ITA/Reg400/ProvincialAllocation.lean#L170)

### R279. Income earned in a province by an individual

**Status:** proven · **Citation:** ITA 120(1), (2), (4); ITR 2601(1)-(4), 2602, 2603(1)-(3), 2604, 2605, 2606(1), 2607 · **Uses:** R41, R278

An individual's income is earned in the province where they reside on the last day of the year, except business income allocated to permanent establishments in other provinces or countries: all of a business's income where its establishments are all in one place, none where it has none, and otherwise half by gross revenue (miles, for truckers and bus operators) and half by wages, each business separately, prorated if the total exceeds income. A non-resident's employment and business income in each province is prorated to their taxable income earned in Canada. Income not earned in a province bears a 48% federal surtax; income earned in Quebec gives a 3% deemed payment. Proven: all income at home and no surtax when every establishment is there, the prorated amount within the allocation, and the surtax and deemed payment within 48% and 3% of the tax.

**Lean:** [`Canteen.ITA.IndividualAllocation.Business`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L30), [`Canteen.ITA.IndividualAllocation.rawIn`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L37), [`Canteen.ITA.IndividualAllocation.places`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L40), [`Canteen.ITA.IndividualAllocation.rawTotal`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L44), [`Canteen.ITA.IndividualAllocation.earnedIn`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L46), [`Canteen.ITA.IndividualAllocation.onlyAtHome`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L50), [`Canteen.ITA.IndividualAllocation.incomeIn`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L53), [`Canteen.ITA.IndividualAllocation.inProvinces`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L60), [`Canteen.ITA.IndividualAllocation.surtax`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L64), [`Canteen.ITA.IndividualAllocation.schoolingCredit`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L68), [`Canteen.ITA.IndividualAllocation.nonResidentRaw`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L72), [`Canteen.ITA.IndividualAllocation.nonResidentIn`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L77), [`Canteen.ITA.IndividualAllocation.earnedIn_le`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L84), [`Canteen.ITA.IndividualAllocation.at_home`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L93), [`Canteen.ITA.IndividualAllocation.no_surtax`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L100), [`Canteen.ITA.IndividualAllocation.surtax_le`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L114), [`Canteen.ITA.IndividualAllocation.schoolingCredit_le`](../../Canteen/ITA/Reg2600/IndividualAllocation.lean#L121)

### R280. Deemed acquisition of control: attribute trading

**Status:** proven · **Citation:** ITA 256.1(1) "attribute trading restriction", "specified provision", (2)-(6) · **Uses:** R20, R109, R279

A person or group that comes to hold shares worth more than 75% of a corporation's equity, having held no more than 75% immediately before, without controlling it, where one of the main reasons for not controlling it is to avoid the loss and tax-attribute restrictions, is deemed to acquire control of it and of each corporation it controls, and those corporations are deemed unrelated to and unaffiliated with their former relations while the 75% threshold is met. Rights to acquire shares are deemed exercised, transactions to stay under 75% are disregarded, and nil-value shares are valued on a deemed $100,000 of net assets and income. Control acquired in a series mainly to avoid those restrictions triggers them even if otherwise excepted. Proven: no deemed acquisition with control, at or below 75%, above 75% before, or without the avoidance purpose; the corporation itself always caught; and the relations restored once the threshold is no longer met.

**Lean:** [`Canteen.ITA.AttributeTrading.Holding`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L41), [`Canteen.ITA.AttributeTrading.Facts`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L52), [`Canteen.ITA.AttributeTrading.values`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L68), [`Canteen.ITA.AttributeTrading.over`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L73), [`Canteen.ITA.AttributeTrading.applies`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L79), [`Canteen.ITA.AttributeTrading.deemedAcquired`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L82), [`Canteen.ITA.AttributeTrading.deemedUnrelated`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L85), [`Canteen.ITA.AttributeTrading.sixApplies`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L89), [`Canteen.ITA.AttributeTrading.restricted`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L93), [`Canteen.ITA.AttributeTrading.controlled_no`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L101), [`Canteen.ITA.AttributeTrading.already_over`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L104), [`Canteen.ITA.AttributeTrading.not_over`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L107), [`Canteen.ITA.AttributeTrading.no_avoidance`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L110), [`Canteen.ITA.AttributeTrading.self_caught`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L113), [`Canteen.ITA.AttributeTrading.relation_restored`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L117), [`Canteen.ITA.AttributeTrading.restricted_of_applies`](../../Canteen/ITA/S256_1/AttributeTrading.lean#L120)

### R281. Amounts deemed paid to non-residents

**Status:** proven · **Citation:** ITA 214(1), (3)(a), (e), (f), (3.1), (6)-(10), (14), (15) · **Uses:** R82, R280

For Part XIII, a shareholder benefit to a non-resident is a dividend, a mortgage investment corporation dividend is interest, and trust income is paid on the earliest of payment, 90 days after the trust's year end and an emigration year end. Guarantee, standby and restructuring fees are interest. When a non-resident sells or redeems a Canadian-issued debt to a resident, the accrued interest and, unless it is an excluded obligation (issued at 97% or more with a yield no more than 4/3 of its coupon, public issue or fully exempt), the discount over the issue price are deemed interest; a round trip from a resident measures the gain from the earlier price; and a non-resident who bought from a resident is liable only for the days it held. Proven: benefits are dividends and fees interest, trust income deemed paid by 90 days after the year end, no discount on excluded obligations or without a gain, nothing between non-residents, and the liable part within the tax.

**Lean:** [`Canteen.ITA.DeemedPayments.Inclusion`](../../Canteen/ITA/S214/DeemedPayments.lean#L40), [`Canteen.ITA.DeemedPayments.deemedKind`](../../Canteen/ITA/S214/DeemedPayments.lean#L52), [`Canteen.ITA.DeemedPayments.deemedPayment`](../../Canteen/ITA/S214/DeemedPayments.lean#L57), [`Canteen.ITA.DeemedPayments.trustPaymentDay`](../../Canteen/ITA/S214/DeemedPayments.lean#L61), [`Canteen.ITA.DeemedPayments.Obligation`](../../Canteen/ITA/S214/DeemedPayments.lean#L70), [`Canteen.ITA.DeemedPayments.Obligation.excluded8c`](../../Canteen/ITA/S214/DeemedPayments.lean#L85), [`Canteen.ITA.DeemedPayments.Obligation.excluded`](../../Canteen/ITA/S214/DeemedPayments.lean#L88), [`Canteen.ITA.DeemedPayments.Transfer`](../../Canteen/ITA/S214/DeemedPayments.lean#L91), [`Canteen.ITA.DeemedPayments.Transfer.six`](../../Canteen/ITA/S214/DeemedPayments.lean#L106), [`Canteen.ITA.DeemedPayments.Transfer.seven`](../../Canteen/ITA/S214/DeemedPayments.lean#L111), [`Canteen.ITA.DeemedPayments.Transfer.deemedInterest`](../../Canteen/ITA/S214/DeemedPayments.lean#L115), [`Canteen.ITA.DeemedPayments.Transfer.liablePart`](../../Canteen/ITA/S214/DeemedPayments.lean#L121), [`Canteen.ITA.DeemedPayments.benefit_dividend`](../../Canteen/ITA/S214/DeemedPayments.lean#L131), [`Canteen.ITA.DeemedPayments.fees_interest`](../../Canteen/ITA/S214/DeemedPayments.lean#L133), [`Canteen.ITA.DeemedPayments.trust_day_le`](../../Canteen/ITA/S214/DeemedPayments.lean#L136), [`Canteen.ITA.DeemedPayments.excluded_no_discount`](../../Canteen/ITA/S214/DeemedPayments.lean#L150), [`Canteen.ITA.DeemedPayments.no_gain`](../../Canteen/ITA/S214/DeemedPayments.lean#L154), [`Canteen.ITA.DeemedPayments.between_nonresidents`](../../Canteen/ITA/S214/DeemedPayments.lean#L161), [`Canteen.ITA.DeemedPayments.liablePart_le`](../../Canteen/ITA/S214/DeemedPayments.lean#L166)

### R282. Excluded dividends, substantial interest, and transfers of Part VI.1 tax

**Status:** proven · **Citation:** ITA 191(1) "excluded dividend", (2)-(6); 191.3(1), (1.1) · **Uses:** R156, R281

Part VI.1 and Part IV.1 do not reach a dividend to a shareholder with a substantial interest in the payer (related to it, or holding with related persons 25% of the votes and value, and 25% of the common value or of each class), unless the interest was acquired mainly to avoid the tax, nor one paid by a financial intermediary, private holding or mortgage investment corporation, nor a capital gains dividend. A redemption dividend on a share whose specified redemption amount did not exceed the value it was issued for (an estate freeze share) is excluded, and deductible despite 112(2.1), up to that amount. A related corporation may take on another's Part VI.1 tax by agreement. Proven: relatedness gives a substantial interest, avoidance removes it, mortgage investment corporation dividends excluded, a redemption at the specified amount fully covered and one above the issue value not, and transfers conserving the tax.

**Lean:** [`Canteen.ITA.ExcludedDividends.Share`](../../Canteen/ITA/S191/ExcludedDividends.lean#L46), [`Canteen.ITA.ExcludedDividends.Holder`](../../Canteen/ITA/S191/ExcludedDividends.lean#L56), [`Canteen.ITA.ExcludedDividends.ownershipTest`](../../Canteen/ITA/S191/ExcludedDividends.lean#L78), [`Canteen.ITA.ExcludedDividends.substantialInterest`](../../Canteen/ITA/S191/ExcludedDividends.lean#L87), [`Canteen.ITA.ExcludedDividends.Payer`](../../Canteen/ITA/S191/ExcludedDividends.lean#L92), [`Canteen.ITA.ExcludedDividends.excluded`](../../Canteen/ITA/S191/ExcludedDividends.lean#L102), [`Canteen.ITA.ExcludedDividends.Specified`](../../Canteen/ITA/S191/ExcludedDividends.lean#L106), [`Canteen.ITA.ExcludedDividends.Specified.covered`](../../Canteen/ITA/S191/ExcludedDividends.lean#L123), [`Canteen.ITA.ExcludedDividends.Specified.excludedPart`](../../Canteen/ITA/S191/ExcludedDividends.lean#L127), [`Canteen.ITA.ExcludedDividends.Specified.deductiblePart`](../../Canteen/ITA/S191/ExcludedDividends.lean#L131), [`Canteen.ITA.ExcludedDividends.memberDividend`](../../Canteen/ITA/S191/ExcludedDividends.lean#L135), [`Canteen.ITA.ExcludedDividends.transferorTax`](../../Canteen/ITA/S191/ExcludedDividends.lean#L138), [`Canteen.ITA.ExcludedDividends.transfereeTax`](../../Canteen/ITA/S191/ExcludedDividends.lean#L140), [`Canteen.ITA.ExcludedDividends.related_substantial`](../../Canteen/ITA/S191/ExcludedDividends.lean#L144), [`Canteen.ITA.ExcludedDividends.avoidance_none`](../../Canteen/ITA/S191/ExcludedDividends.lean#L149), [`Canteen.ITA.ExcludedDividends.mic_excluded`](../../Canteen/ITA/S191/ExcludedDividends.lean#L153), [`Canteen.ITA.ExcludedDividends.covered_le`](../../Canteen/ITA/S191/ExcludedDividends.lean#L156), [`Canteen.ITA.ExcludedDividends.covered_all`](../../Canteen/ITA/S191/ExcludedDividends.lean#L161), [`Canteen.ITA.ExcludedDividends.over_value`](../../Canteen/ITA/S191/ExcludedDividends.lean#L166), [`Canteen.ITA.ExcludedDividends.transfer_conserved`](../../Canteen/ITA/S191/ExcludedDividends.lean#L173)

### R283. Farm and fishing property passed to a child

**Status:** proven · **Citation:** ITA 70(9), (9.01), (9.2), (9.21), (10) "child", "interest in a family farm or fishing partnership", "share of the capital stock of a family farm or fishing corporation"; 73(3), (3.1), (4), (4.1) · **Uses:** R14, R19, R282

Farmland, farm or fishing depreciable property, family farm or fishing corporation shares and family farm or fishing partnership interests pass to a child (including a grandchild, a child's spouse or a dependant) resident in Canada without the deemed disposition at fair market value: on death, at adjusted cost base (or the lesser of capital cost and the property's share of the class's undepreciated capital cost), a partnership interest not disposed of at all, or at an elected amount between that and fair market value; during life, at the actual price but no less than the lesser and no more than the greater of cost and value, an elected gift of a partnership interest passing at cost. The child takes the same cost and keeps the capital cost of depreciable property. Proven: the designated or actual amount clamped to the range and unchanged within it, depreciable proceeds within capital cost, no gain without an election, fair market value for a non-child, and no disposition on an elected partnership gift.

**Lean:** [`Canteen.ITA.FarmFishingRollover.Relation`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L45), [`Canteen.ITA.FarmFishingRollover.Kind`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L59), [`Canteen.ITA.FarmFishingRollover.Transfer`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L68), [`Canteen.ITA.FarmFishingRollover.depreciableAmount`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L80), [`Canteen.ITA.FarmFishingRollover.Kind.floor`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L83), [`Canteen.ITA.FarmFishingRollover.clamp`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L88), [`Canteen.ITA.FarmFishingRollover.deathApplies`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L91), [`Canteen.ITA.FarmFishingRollover.deathProceeds`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L94), [`Canteen.ITA.FarmFishingRollover.lifetimeApplies`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L102), [`Canteen.ITA.FarmFishingRollover.lifetimeProceeds`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L104), [`Canteen.ITA.FarmFishingRollover.childCost`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L112), [`Canteen.ITA.FarmFishingRollover.childCapitalCost`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L118), [`Canteen.ITA.FarmFishingRollover.gain`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L124), [`Canteen.ITA.FarmFishingRollover.clamp_ge`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L132), [`Canteen.ITA.FarmFishingRollover.clamp_le`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L134), [`Canteen.ITA.FarmFishingRollover.clamp_within`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L137), [`Canteen.ITA.FarmFishingRollover.depreciableAmount_le`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L142), [`Canteen.ITA.FarmFishingRollover.no_gain`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L144), [`Canteen.ITA.FarmFishingRollover.not_child`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L149), [`Canteen.ITA.FarmFishingRollover.partnership_gift`](../../Canteen/ITA/S70/FarmFishingRollover.lean#L153)

### R284. Back-to-back arrangements under Part XIII

**Status:** proven · **Citation:** ITA 212(3.1)-(3.7), (3.8) "relevant funder", "relevant funding arrangement", "ultimate funder", (3.9), (3.91), (3.94) · **Uses:** R82, R281, R283

Interest paid to an intermediary (such as an arm's length bank) whose funding is linked to a loan, deposit, specified right, linked shares or a linked royalty of an ultimate funder taxed more heavily is deemed paid to the ultimate funder, in proportion to the average funding traced to it over the average debt and to the rate difference, once the intermediary's linked arrangements reach 25% of the debt; ultimate funders may elect to route it all to one taxed at least as heavily. Over-funded relevant funders are scaled, shared arrangements split, and linked shares or royalties treated as debt. Rents and royalties paid through a linked sublicence to a related (or, for avoidance, unrelated) ultimate licensor are deemed paid to it the same way. Proven: no deemed interest for a related Canadian lender, without linkage, or without a higher rate, the deemed interest within the interest paid when the traced funding is within the debt, scaling never increasing an amount, and no royalty deemed without linkage.

**Lean:** [`Canteen.ITA.BackToBack.avg`](../../Canteen/ITA/S212/BackToBack.lean#L43), [`Canteen.ITA.BackToBack.Funder`](../../Canteen/ITA/S212/BackToBack.lean#L45), [`Canteen.ITA.BackToBack.Interest`](../../Canteen/ITA/S212/BackToBack.lean#L54), [`Canteen.ITA.BackToBack.Interest.twentyFive`](../../Canteen/ITA/S212/BackToBack.lean#L73), [`Canteen.ITA.BackToBack.Interest.applies`](../../Canteen/ITA/S212/BackToBack.lean#L77), [`Canteen.ITA.BackToBack.Interest.c`](../../Canteen/ITA/S212/BackToBack.lean#L81), [`Canteen.ITA.BackToBack.Interest.deemed`](../../Canteen/ITA/S212/BackToBack.lean#L85), [`Canteen.ITA.BackToBack.Interest.deemedAll`](../../Canteen/ITA/S212/BackToBack.lean#L91), [`Canteen.ITA.BackToBack.elect`](../../Canteen/ITA/S212/BackToBack.lean#L93), [`Canteen.ITA.BackToBack.scaled`](../../Canteen/ITA/S212/BackToBack.lean#L102), [`Canteen.ITA.BackToBack.split`](../../Canteen/ITA/S212/BackToBack.lean#L105), [`Canteen.ITA.BackToBack.characterDebt`](../../Canteen/ITA/S212/BackToBack.lean#L108), [`Canteen.ITA.BackToBack.Licensor`](../../Canteen/ITA/S212/BackToBack.lean#L112), [`Canteen.ITA.BackToBack.Royalty`](../../Canteen/ITA/S212/BackToBack.lean#L119), [`Canteen.ITA.BackToBack.Royalty.applies`](../../Canteen/ITA/S212/BackToBack.lean#L127), [`Canteen.ITA.BackToBack.Royalty.deemed`](../../Canteen/ITA/S212/BackToBack.lean#L131), [`Canteen.ITA.BackToBack.resident_related`](../../Canteen/ITA/S212/BackToBack.lean#L143), [`Canteen.ITA.BackToBack.not_linked`](../../Canteen/ITA/S212/BackToBack.lean#L146), [`Canteen.ITA.BackToBack.same_rate`](../../Canteen/ITA/S212/BackToBack.lean#L149), [`Canteen.ITA.BackToBack.deemed_le`](../../Canteen/ITA/S212/BackToBack.lean#L163), [`Canteen.ITA.BackToBack.scaled_le`](../../Canteen/ITA/S212/BackToBack.lean#L171), [`Canteen.ITA.BackToBack.royalty_not_linked`](../../Canteen/ITA/S212/BackToBack.lean#L176)

### R285. Stapled securities

**Status:** proven · **Citation:** ITA 18.3(1) "security", "stapled security", "subsidiary", (2), (3); 12.6(2), (3) · **Uses:** R270, R284

A security that must be transferred with, or trades under one symbol with, a reference security, either of them publicly traded, is stapled where both are of one corporation, SIFT trust or SIFT partnership, of two entities one the other's subsidiary (more than 10% of equity value, through chains) with either a corporation or SIFT, or of two entities either of which is a REIT or a REIT's subsidiary. Interest on a stapled liability is not deductible unless every reference security is a liability, and where a security of the payer's group is stapled to a REIT group security, amounts paid to the REIT group (or on condition of such a payment) are not deductible. On re-stapling, amounts deducted since destapling that would have been denied are included in income. Proven: unlisted securities are not stapled, debt-only staples and shares leave interest deductible, and the recapture within the amounts deducted.

**Lean:** [`Canteen.ITA.StapledSecurities.EntityKind`](../../Canteen/ITA/S18/StapledSecurities.lean#L35), [`Canteen.ITA.StapledSecurities.Entity`](../../Canteen/ITA/S18/StapledSecurities.lean#L44), [`Canteen.ITA.StapledSecurities.Holding`](../../Canteen/ITA/S18/StapledSecurities.lean#L50), [`Canteen.ITA.StapledSecurities.World`](../../Canteen/ITA/S18/StapledSecurities.lean#L57), [`Canteen.ITA.StapledSecurities.World.direct`](../../Canteen/ITA/S18/StapledSecurities.lean#L64), [`Canteen.ITA.StapledSecurities.World.subsidiaries`](../../Canteen/ITA/S18/StapledSecurities.lean#L69), [`Canteen.ITA.StapledSecurities.World.reitOrSub`](../../Canteen/ITA/S18/StapledSecurities.lean#L80), [`Canteen.ITA.StapledSecurities.SecurityKind`](../../Canteen/ITA/S18/StapledSecurities.lean#L83), [`Canteen.ITA.StapledSecurities.Security`](../../Canteen/ITA/S18/StapledSecurities.lean#L89), [`Canteen.ITA.StapledSecurities.Staple`](../../Canteen/ITA/S18/StapledSecurities.lean#L96), [`Canteen.ITA.StapledSecurities.stapledTo`](../../Canteen/ITA/S18/StapledSecurities.lean#L102), [`Canteen.ITA.StapledSecurities.Staple.stapled`](../../Canteen/ITA/S18/StapledSecurities.lean#L110), [`Canteen.ITA.StapledSecurities.interestDenied`](../../Canteen/ITA/S18/StapledSecurities.lean#L112), [`Canteen.ITA.StapledSecurities.paymentDenied`](../../Canteen/ITA/S18/StapledSecurities.lean#L117), [`Canteen.ITA.StapledSecurities.recapture`](../../Canteen/ITA/S18/StapledSecurities.lean#L125), [`Canteen.ITA.StapledSecurities.unlisted`](../../Canteen/ITA/S18/StapledSecurities.lean#L131), [`Canteen.ITA.StapledSecurities.all_debt`](../../Canteen/ITA/S18/StapledSecurities.lean#L136), [`Canteen.ITA.StapledSecurities.share_no_interest`](../../Canteen/ITA/S18/StapledSecurities.lean#L144), [`Canteen.ITA.StapledSecurities.recapture_le`](../../Canteen/ITA/S18/StapledSecurities.lean#L147)

### R286. Labour requirements and partnership allocations for the clean economy credits

**Status:** proven · **Citation:** ITA 127.46(1) "reduced tax credit rate", (2)-(16); 127.47(2), (3), (4.1) · **Uses:** R200, R285

The CCUS, clean technology, clean hydrogen and clean electricity credits are 10 points lower unless the claimant elects to pay covered workers prevailing wages and to have registered Red Seal apprentices work 10% of Red Seal hours (or the most a law or agreement allows, with job postings deeming hours met). Electing and falling short adds $20 a day for each underpaid worker and $50 for each apprentice hour short; a knowing or grossly negligent failure instead denies the regular rate and costs half the credit difference; a notified underpayment must be topped up with interest or attract a 120% penalty. Class 43.1(d)(i) and 56 property is outside these rules. A partner's credit is the reasonable share, a limited partner's capped at its at-risk amount, and no member takes two credits on one property except CCUS with clean hydrogen. Proven: no election means the reduced rate and no additions, excluded property the regular rate, gross negligence displacing the daily and hourly amounts, required apprentice hours within 10%, and a limited partner's credit within its at-risk amount.

**Lean:** [`Canteen.ITA.LabourRequirements.Worker`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L41), [`Canteen.ITA.LabourRequirements.Worker.topUp`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L53), [`Canteen.ITA.LabourRequirements.Site`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L56), [`Canteen.ITA.LabourRequirements.Claim`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L66), [`Canteen.ITA.LabourRequirements.Site.required`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L86), [`Canteen.ITA.LabourRequirements.Site.shortfall`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L89), [`Canteen.ITA.LabourRequirements.Claim.applies`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L92), [`Canteen.ITA.LabourRequirements.Claim.negligent`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L94), [`Canteen.ITA.LabourRequirements.Claim.credit`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L96), [`Canteen.ITA.LabourRequirements.Claim.wageTax`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L100), [`Canteen.ITA.LabourRequirements.Claim.apprenticeTax`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L104), [`Canteen.ITA.LabourRequirements.Claim.negligencePenalty`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L108), [`Canteen.ITA.LabourRequirements.Claim.topUpPenalty`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L111), [`Canteen.ITA.LabourRequirements.Credit`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L118), [`Canteen.ITA.LabourRequirements.memberCredit`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L126), [`Canteen.ITA.LabourRequirements.allowedCombination`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L131), [`Canteen.ITA.LabourRequirements.not_elected`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L137), [`Canteen.ITA.LabourRequirements.excluded_regular`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L142), [`Canteen.ITA.LabourRequirements.negligent_no_daily`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L146), [`Canteen.ITA.LabourRequirements.shortfall_zero`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L150), [`Canteen.ITA.LabourRequirements.required_le`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L153), [`Canteen.ITA.LabourRequirements.limited_capped`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L160), [`Canteen.ITA.LabourRequirements.two_clean_tech_denied`](../../Canteen/ITA/S127_46/LabourRequirements.lean#L163)

### R287. CCUS credit recovery on dispositions, outages and reporting

**Status:** proven · **Citation:** ITA 211.92(1) "actual eligible use percentage", "first project period", (5)-(16); 211.93(1), (4), (5), (7) · **Uses:** R202, R286

A CCUS project's actual eligible use percentage is the share of captured carbon stored or used in eligible uses, ignoring time lost to accepted extraordinary circumstances or inoperation (and nothing is recovered if they took substantially the whole period); until the annual carbon reports are filed it is nil. The refurbishment credit is recovered like the development credit. Disposing of or exporting credited property during the review period recovers the credit in proportion to the proceeds (or value, if not at arm's length) over capital cost, less earlier recovery, unless the project is sold under a joint election. Partnerships' recovery flows to members, a former member's capped at the credits it received. Missing knowledge sharing reports cost $2,000,000; missing climate disclosure, 4% of the credits up to $1,000,000. Proven: the percentage within 100%, nil without reports, nothing recovered for a wholly affected period or an elected sale, proceeds capped at capital cost, the disclosure penalty within $1,000,000, and a former member's share within its credits.

**Lean:** [`Canteen.ITA.CcusRecovery.Segment`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L41), [`Canteen.ITA.CcusRecovery.actualBp`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L49), [`Canteen.ITA.CcusRecovery.Period`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L55), [`Canteen.ITA.CcusRecovery.Period.actual`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L65), [`Canteen.ITA.CcusRecovery.Period.recovery`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L67), [`Canteen.ITA.CcusRecovery.firstPeriodEnd`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L71), [`Canteen.ITA.CcusRecovery.periodEnds`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L74), [`Canteen.ITA.CcusRecovery.Disposal`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L79), [`Canteen.ITA.CcusRecovery.Disposal.c`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L94), [`Canteen.ITA.CcusRecovery.Disposal.tax`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L96), [`Canteen.ITA.CcusRecovery.memberTax`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L100), [`Canteen.ITA.CcusRecovery.knowledgePenalty`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L106), [`Canteen.ITA.CcusRecovery.disclosurePenalty`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L109), [`Canteen.ITA.CcusRecovery.actualBp_le`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L122), [`Canteen.ITA.CcusRecovery.no_reports`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L132), [`Canteen.ITA.CcusRecovery.whole_period`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L135), [`Canteen.ITA.CcusRecovery.elected_none`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L138), [`Canteen.ITA.CcusRecovery.c_le`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L140), [`Canteen.ITA.CcusRecovery.disclosure_le`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L142), [`Canteen.ITA.CcusRecovery.former_capped`](../../Canteen/ITA/S127_44/CcusRecovery.lean#L147)

### R288. Thin capitalization: trusts, non-residents, back-to-back loans and partnerships

**Status:** proven · **Citation:** ITA 18(4); 18(5) "equity amount" (b), (c), "outstanding debts to specified non-residents", "specified beneficiary", "specified shareholder"; 18(5.1)-(8); 12(1)(l.1) · **Uses:** R81, R284, R287

Thin capitalization reaches trusts (equity: specified non-resident beneficiaries' contributions and tax-paid earnings less non-income distributions to them) and non-resident corporations and trusts (40% of Canadian business property cost less related debts). Specified shareholders and beneficiaries hold 25% with related persons and rights, unless only safeguarding a loan; debts to a non-resident insurer's designated property, an authorized foreign bank's Canadian business, or funding a pertinent loan do not count. A loan through an arm's length intermediary backed by a linked debt to a specified non-resident reaching 25% is treated, in proportion, as owed to that non-resident, with its interest. Partners owe their specified proportion of partnership debts and include the denied share of partnership interest, less related FAPI; interest denied on a controlled foreign affiliate's loan is deductible against FAPI in respect of it. Proven: nothing denied within 1.5 times equity, the denial within the interest, safeguarding shareholders excluded, the deemed debt within the intermediary debt and nil when the rule does not apply, the FAPI relief within the denial, and only non-resident lenders counting.

**Lean:** [`Canteen.ITA.ThinCapExtensions.quarter`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L41), [`Canteen.ITA.ThinCapExtensions.specifiedShareholder`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L44), [`Canteen.ITA.ThinCapExtensions.specifiedBeneficiary`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L49), [`Canteen.ITA.ThinCapExtensions.Lender`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L53), [`Canteen.ITA.ThinCapExtensions.Lender.counts`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L67), [`Canteen.ITA.ThinCapExtensions.trustEquity`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L71), [`Canteen.ITA.ThinCapExtensions.nonResidentEquity`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L75), [`Canteen.ITA.ThinCapExtensions.denied`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L78), [`Canteen.ITA.ThinCapExtensions.cfaRelief`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L82), [`Canteen.ITA.ThinCapExtensions.BackToBack`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L85), [`Canteen.ITA.ThinCapExtensions.BackToBack.total`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L98), [`Canteen.ITA.ThinCapExtensions.BackToBack.applies`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L100), [`Canteen.ITA.ThinCapExtensions.BackToBack.deemedDebt`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L103), [`Canteen.ITA.ThinCapExtensions.deemedInterest`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L110), [`Canteen.ITA.ThinCapExtensions.debtAmount`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L114), [`Canteen.ITA.ThinCapExtensions.partnershipInclusion`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L118), [`Canteen.ITA.ThinCapExtensions.within_ratio`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L124), [`Canteen.ITA.ThinCapExtensions.denied_le`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L131), [`Canteen.ITA.ThinCapExtensions.safeguard_not_specified`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L140), [`Canteen.ITA.ThinCapExtensions.not_applies_zero`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L145), [`Canteen.ITA.ThinCapExtensions.deemed_le_intermediary`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L148), [`Canteen.ITA.ThinCapExtensions.cfaRelief_le`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L156), [`Canteen.ITA.ThinCapExtensions.nonResident_lender_only`](../../Canteen/ITA/S18/ThinCapExtensions.lean#L158)

### R289. Qualified small business corporation shares: holding, relatedness and valuation rules

**Status:** proven · **Citation:** ITA 110.6(14)-(16) · **Uses:** R160, R288

For qualified small business corporation shares, identical shares leave in the order acquired; trusts are related to their beneficiaries (and, on disposing of shares, to a transferor all of whose beneficiaries are related to), partnerships to their members, and a corporation to a person it pays all or substantially all in common shares. Shares issued after June 13, 1988 are deemed owned before issue by an unrelated person, so they fail the 24-month test, unless issued for other shares, for all or substantially all of an active business's assets (or such a partnership interest), or as a stock dividend. On death, a share failing only the holding test qualifies if it qualified in the prior 12 months. A corporate-owned life insurance policy on a shareholder counts at its cash surrender value, and proceeds used to redeem the deceased's shares count at no more than that during the window; shares and debt of a corporation connected only in the qualified-share sense are nil. Proven: FIFO takes no more than the disposition, rollover issues keep the holding test, cash issues within 24 months fail, the policy counts at cash surrender value before death, and connected holdings are nil.

**Lean:** [`Canteen.ITA.QsbcRules.monthIndex`](../../Canteen/ITA/S110_6/QsbcRules.lean#L33), [`Canteen.ITA.QsbcRules.held24`](../../Canteen/ITA/S110_6/QsbcRules.lean#L36), [`Canteen.ITA.QsbcRules.fifo`](../../Canteen/ITA/S110_6/QsbcRules.lean#L40), [`Canteen.ITA.QsbcRules.Issue`](../../Canteen/ITA/S110_6/QsbcRules.lean#L45), [`Canteen.ITA.QsbcRules.deemedUnrelatedBefore`](../../Canteen/ITA/S110_6/QsbcRules.lean#L60), [`Canteen.ITA.QsbcRules.holdingTest`](../../Canteen/ITA/S110_6/QsbcRules.lean#L63), [`Canteen.ITA.QsbcRules.Relation`](../../Canteen/ITA/S110_6/QsbcRules.lean#L68), [`Canteen.ITA.QsbcRules.Relation.holds`](../../Canteen/ITA/S110_6/QsbcRules.lean#L81), [`Canteen.ITA.QsbcRules.onDeath`](../../Canteen/ITA/S110_6/QsbcRules.lean#L84), [`Canteen.ITA.QsbcRules.policyValue`](../../Canteen/ITA/S110_6/QsbcRules.lean#L87), [`Canteen.ITA.QsbcRules.connectedValue`](../../Canteen/ITA/S110_6/QsbcRules.lean#L96), [`Canteen.ITA.QsbcRules.ninety`](../../Canteen/ITA/S110_6/QsbcRules.lean#L101), [`Canteen.ITA.QsbcRules.overHalf`](../../Canteen/ITA/S110_6/QsbcRules.lean#L103), [`Canteen.ITA.QsbcRules.fifo_nil`](../../Canteen/ITA/S110_6/QsbcRules.lean#L107), [`Canteen.ITA.QsbcRules.fifo_total`](../../Canteen/ITA/S110_6/QsbcRules.lean#L109), [`Canteen.ITA.QsbcRules.cash_issue_unrelated`](../../Canteen/ITA/S110_6/QsbcRules.lean#L123), [`Canteen.ITA.QsbcRules.rollover_issue`](../../Canteen/ITA/S110_6/QsbcRules.lean#L125), [`Canteen.ITA.QsbcRules.fresh_cash`](../../Canteen/ITA/S110_6/QsbcRules.lean#L130), [`Canteen.ITA.QsbcRules.policy_before`](../../Canteen/ITA/S110_6/QsbcRules.lean#L134), [`Canteen.ITA.QsbcRules.connected_nil`](../../Canteen/ITA/S110_6/QsbcRules.lean#L136), [`Canteen.ITA.QsbcRules.explain`](../../Canteen/ITA/S110_6/QsbcRules.lean#L138)

### R290. Successor resource rules: foreign and pre-1972 pools, conditions, original and predecessor owners

**Status:** proven · **Citation:** ITA 66.7(1)-(2.3), (6)-(9), (10.1), (11)-(18) · **Uses:** R208, R289

A successor deducts an original owner's pre-1972 pool, foreign exploration and development expenses, and 30% of its cumulative foreign resource expense for a country, each against income from the acquired property (plus, for foreign pools, Canadian production income designated up to 10% of the pool), nil in the year of a non-arm's length acquisition for the country pool, sourced to countries reasonably. The rules apply only where all or substantially all the resource properties were acquired or an election was filed, never on a vertical amalgamation or winding-up. A development expense that would become exploration expense moves between the owner's pools; on an amalgamation, a partnership share of resource properties passes, its income limited to the wind-up share; acquisitions to avoid the limits are ignored. An original owner disposing of all its properties loses its pools, the year's claim deemed taken from them up to the specified amount; predecessors are deemed never to have acquired the properties (except for the year's deduction where allowed); an acquisition outside the rules breaks the chain; pre-June 6, 1987 dispositions bar later deductions. Proven: each deduction within its pool, the pre-1972 deduction within income, nil on a non-arm's length acquisition, the designation within 10%, vertical amalgamations excluded, reclassification preserving the total, amalgamated income within the actual share, the deemed claims within the specified amount, no predecessor exception for foreign exploration and development expenses, and a break resetting the chain.

**Lean:** [`Canteen.ITA.SuccessorRules.Cede`](../../Canteen/ITA/S66/SuccessorRules.lean#L48), [`Canteen.ITA.SuccessorRules.Cede.paraB`](../../Canteen/ITA/S66/SuccessorRules.lean#L60), [`Canteen.ITA.SuccessorRules.Cede.deduction`](../../Canteen/ITA/S66/SuccessorRules.lean#L61), [`Canteen.ITA.SuccessorRules.Foreign`](../../Canteen/ITA/S66/SuccessorRules.lean#L63), [`Canteen.ITA.SuccessorRules.Foreign.fedeA`](../../Canteen/ITA/S66/SuccessorRules.lean#L89), [`Canteen.ITA.SuccessorRules.Foreign.freA`](../../Canteen/ITA/S66/SuccessorRules.lean#L92), [`Canteen.ITA.SuccessorRules.Foreign.designatedPart`](../../Canteen/ITA/S66/SuccessorRules.lean#L95), [`Canteen.ITA.SuccessorRules.Foreign.fedeB`](../../Canteen/ITA/S66/SuccessorRules.lean#L98), [`Canteen.ITA.SuccessorRules.Foreign.freB`](../../Canteen/ITA/S66/SuccessorRules.lean#L101), [`Canteen.ITA.SuccessorRules.Foreign.fede`](../../Canteen/ITA/S66/SuccessorRules.lean#L104), [`Canteen.ITA.SuccessorRules.Foreign.fre`](../../Canteen/ITA/S66/SuccessorRules.lean#L107), [`Canteen.ITA.SuccessorRules.sourced`](../../Canteen/ITA/S66/SuccessorRules.lean#L110), [`Canteen.ITA.SuccessorRules.Acquisition`](../../Canteen/ITA/S66/SuccessorRules.lean#L114), [`Canteen.ITA.SuccessorRules.Acquisition.applies`](../../Canteen/ITA/S66/SuccessorRules.lean#L129), [`Canteen.ITA.SuccessorRules.reclassify`](../../Canteen/ITA/S66/SuccessorRules.lean#L132), [`Canteen.ITA.SuccessorRules.portion`](../../Canteen/ITA/S66/SuccessorRules.lean#L138), [`Canteen.ITA.SuccessorRules.amalgamatedIncome`](../../Canteen/ITA/S66/SuccessorRules.lean#L142), [`Canteen.ITA.SuccessorRules.deemedNotAcquired`](../../Canteen/ITA/S66/SuccessorRules.lean#L147), [`Canteen.ITA.SuccessorRules.ownerPool`](../../Canteen/ITA/S66/SuccessorRules.lean#L152), [`Canteen.ITA.SuccessorRules.specified`](../../Canteen/ITA/S66/SuccessorRules.lean#L156), [`Canteen.ITA.SuccessorRules.deemedClaimed`](../../Canteen/ITA/S66/SuccessorRules.lean#L161), [`Canteen.ITA.SuccessorRules.successorBase`](../../Canteen/ITA/S66/SuccessorRules.lean#L167), [`Canteen.ITA.SuccessorRules.Kind`](../../Canteen/ITA/S66/SuccessorRules.lean#L170), [`Canteen.ITA.SuccessorRules.predecessorKeeps`](../../Canteen/ITA/S66/SuccessorRules.lean#L186), [`Canteen.ITA.SuccessorRules.recognized`](../../Canteen/ITA/S66/SuccessorRules.lean#L194), [`Canteen.ITA.SuccessorRules.barred`](../../Canteen/ITA/S66/SuccessorRules.lean#L198), [`Canteen.ITA.SuccessorRules.cede_le_remaining`](../../Canteen/ITA/S66/SuccessorRules.lean#L203), [`Canteen.ITA.SuccessorRules.cede_le_income`](../../Canteen/ITA/S66/SuccessorRules.lean#L204), [`Canteen.ITA.SuccessorRules.fede_le_pool`](../../Canteen/ITA/S66/SuccessorRules.lean#L207), [`Canteen.ITA.SuccessorRules.fre_le_pool`](../../Canteen/ITA/S66/SuccessorRules.lean#L213), [`Canteen.ITA.SuccessorRules.fre_non_arms_length`](../../Canteen/ITA/S66/SuccessorRules.lean#L216), [`Canteen.ITA.SuccessorRules.designated_le`](../../Canteen/ITA/S66/SuccessorRules.lean#L220), [`Canteen.ITA.SuccessorRules.vertical_excluded`](../../Canteen/ITA/S66/SuccessorRules.lean#L224), [`Canteen.ITA.SuccessorRules.reclassify_total`](../../Canteen/ITA/S66/SuccessorRules.lean#L232), [`Canteen.ITA.SuccessorRules.amalgamated_le`](../../Canteen/ITA/S66/SuccessorRules.lean#L234), [`Canteen.ITA.SuccessorRules.deemedClaimed_le`](../../Canteen/ITA/S66/SuccessorRules.lean#L240), [`Canteen.ITA.SuccessorRules.fede_predecessor`](../../Canteen/ITA/S66/SuccessorRules.lean#L246), [`Canteen.ITA.SuccessorRules.recognized_le`](../../Canteen/ITA/S66/SuccessorRules.lean#L248), [`Canteen.ITA.SuccessorRules.break_resets`](../../Canteen/ITA/S66/SuccessorRules.lean#L252), [`Canteen.ITA.SuccessorRules.explain`](../../Canteen/ITA/S66/SuccessorRules.lean#L254)

### R291. Foreign affiliate shares through partnerships: elections, stop-loss variants, exchanges, late elections

**Status:** proven · **Citation:** ITA 93(1.1)-(1.3), (2.02)-(7); 93.1 · **Uses:** R181, R290

Elections under 93(1) are deemed made at the prescribed amount on an affiliate's gain or a 90(3) deemed gain; a member of a partnership disposing of affiliate shares may designate up to its share of the partnership's taxable gain, twice which is a dividend, its own taxable gain reduced by it. The stop-loss applies to allowable capital losses on a partnership's disposition of the shares, to losses on interests in partnerships holding them, and to a partnership's disposition of such interests, with dividends and hedge gains halved for allowable capital losses and earlier reductions converted between the measures; hedges that were themselves hedged do not count. Share-for-share exchanges among affiliates deny the loss and bump the new shares' cost by class value per share. Late elections carry a penalty of the lesser of 1/4% a month and $100 a month up to $8,000. Partnership members own and receive by the value of their interests, through tiers; a partnership of affiliates is a non-resident corporation; a related partnership shares a member's affiliates. Proven: the designation within the cap, the gain only reduced, the loss within itself when the currency part is, no hedge relief without a currency part, a conversion round trip never growing, specified gains excluded, the $8,000 cap, and value shares within the whole.

**Lean:** [`Canteen.ITA.PartnershipAffiliates.deemedElection`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L50), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L53), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale.disposed`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L70), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale.cap`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L72), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale.amount`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L76), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale.dividend`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L79), [`Canteen.ITA.PartnershipAffiliates.PartnershipSale.gainAfter`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L82), [`Canteen.ITA.PartnershipAffiliates.Route`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L87), [`Canteen.ITA.PartnershipAffiliates.Route.halved`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L99), [`Canteen.ITA.PartnershipAffiliates.Prior`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L103), [`Canteen.ITA.PartnershipAffiliates.convert`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L109), [`Canteen.ITA.PartnershipAffiliates.Hedge`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L117), [`Canteen.ITA.PartnershipAffiliates.Hedge.counts`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L131), [`Canteen.ITA.PartnershipAffiliates.hedgeTotal`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L133), [`Canteen.ITA.PartnershipAffiliates.Loss`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L135), [`Canteen.ITA.PartnershipAffiliates.Loss.b`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L149), [`Canteen.ITA.PartnershipAffiliates.Loss.c`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L150), [`Canteen.ITA.PartnershipAffiliates.Loss.formula`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L151), [`Canteen.ITA.PartnershipAffiliates.Loss.hedgeAmount`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L152), [`Canteen.ITA.PartnershipAffiliates.Loss.reduced`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L155), [`Canteen.ITA.PartnershipAffiliates.Loss.reduction`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L158), [`Canteen.ITA.PartnershipAffiliates.exemptBetweenAffiliates`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L161), [`Canteen.ITA.PartnershipAffiliates.exchangeApplies`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L166), [`Canteen.ITA.PartnershipAffiliates.bump`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L171), [`Canteen.ITA.PartnershipAffiliates.lateValid`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L178), [`Canteen.ITA.PartnershipAffiliates.penalty`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L181), [`Canteen.ITA.PartnershipAffiliates.penaltyOwing`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L185), [`Canteen.ITA.PartnershipAffiliates.byValue`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L190), [`Canteen.ITA.PartnershipAffiliates.perShare`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L193), [`Canteen.ITA.PartnershipAffiliates.indirect`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L196), [`Canteen.ITA.PartnershipAffiliates.deemedCorporation`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L201), [`Canteen.ITA.PartnershipAffiliates.deemedResident`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L204), [`Canteen.ITA.PartnershipAffiliates.assumedShares`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L207), [`Canteen.ITA.PartnershipAffiliates.sharesAffiliates`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L209), [`Canteen.ITA.PartnershipAffiliates.amount_le_cap`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L213), [`Canteen.ITA.PartnershipAffiliates.gainAfter_le`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L217), [`Canteen.ITA.PartnershipAffiliates.reduced_no_currency`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L219), [`Canteen.ITA.PartnershipAffiliates.reduced_le`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L222), [`Canteen.ITA.PartnershipAffiliates.convert_round`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L229), [`Canteen.ITA.PartnershipAffiliates.specified_excluded`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L232), [`Canteen.ITA.PartnershipAffiliates.penalty_cap`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L235), [`Canteen.ITA.PartnershipAffiliates.byValue_le`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L238), [`Canteen.ITA.PartnershipAffiliates.indirect_nil`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L244), [`Canteen.ITA.PartnershipAffiliates.explain`](../../Canteen/ITA/S93/PartnershipAffiliates.lean#L246)

### R292. Foreign affiliate status: equity percentages, controlled foreign affiliates, qualifying interests, tracking interests

**Status:** proven · **Citation:** ITA 95(1) "controlled foreign affiliate", "foreign affiliate"; 95(2)(m), (2.01)-(2.21), (4)-(7), (9)-(13) · **Uses:** R173, R230, R291

Equity percentages run through chains of corporations (the largest class proportion at each tier, multiplied down). A foreign affiliate is a non-resident corporation with a 1% equity percentage and 10% with related persons (not counting paths through them). A controlled foreign affiliate is controlled by the taxpayer, or would be with the shares of non-arm's length persons, any set of up to four other Canadian-resident shareholders and persons not at arm's length with them, looking through corporations, partnerships and fixed trusts by value and discretionary trusts in full. A qualifying interest is 10% of votes and value. Status gained or lost in a year by a share trade holds all year if held at either end. Foreign income bonds are shares unless deductible abroad; rights and trades to relate corporations or avoid tax are ignored or treated as exercised; stock dividends are nil; eligible controlled foreign affiliates may elect relevant cost base up to value; tracking interests make separate businesses, separate corporations or controlled foreign affiliates where avoiding FAPI is a purpose. Proven: direct within equity percentage, a foreign affiliate at least 1%, none of a non-resident-owned investment corporation, control by the taxpayer alone sufficing, look-through within the shares held, the relevant cost base at least the surplus-neutral value, and the tracking rules exclusive.

**Lean:** [`Canteen.ITA.AffiliateStatus.ppm`](../../Canteen/ITA/S95/AffiliateStatus.lean#L49), [`Canteen.ITA.AffiliateStatus.directEquity`](../../Canteen/ITA/S95/AffiliateStatus.lean#L52), [`Canteen.ITA.AffiliateStatus.World`](../../Canteen/ITA/S95/AffiliateStatus.lean#L56), [`Canteen.ITA.AffiliateStatus.World.equityVia`](../../Canteen/ITA/S95/AffiliateStatus.lean#L61), [`Canteen.ITA.AffiliateStatus.World.equity`](../../Canteen/ITA/S95/AffiliateStatus.lean#L68), [`Canteen.ITA.AffiliateStatus.foreignAffiliate`](../../Canteen/ITA/S95/AffiliateStatus.lean#L70), [`Canteen.ITA.AffiliateStatus.qualifyingInterest`](../../Canteen/ITA/S95/AffiliateStatus.lean#L77), [`Canteen.ITA.AffiliateStatus.throughPartnership`](../../Canteen/ITA/S95/AffiliateStatus.lean#L81), [`Canteen.ITA.AffiliateStatus.Holder`](../../Canteen/ITA/S95/AffiliateStatus.lean#L86), [`Canteen.ITA.AffiliateStatus.lookThrough`](../../Canteen/ITA/S95/AffiliateStatus.lean#L94), [`Canteen.ITA.AffiliateStatus.Shareholder`](../../Canteen/ITA/S95/AffiliateStatus.lean#L101), [`Canteen.ITA.AffiliateStatus.subsets`](../../Canteen/ITA/S95/AffiliateStatus.lean#L113), [`Canteen.ITA.AffiliateStatus.votesOf`](../../Canteen/ITA/S95/AffiliateStatus.lean#L118), [`Canteen.ITA.AffiliateStatus.countedVotes`](../../Canteen/ITA/S95/AffiliateStatus.lean#L120), [`Canteen.ITA.AffiliateStatus.candidates`](../../Canteen/ITA/S95/AffiliateStatus.lean#L126), [`Canteen.ITA.AffiliateStatus.controlled`](../../Canteen/ITA/S95/AffiliateStatus.lean#L130), [`Canteen.ITA.AffiliateStatus.deemedThroughout`](../../Canteen/ITA/S95/AffiliateStatus.lean#L137), [`Canteen.ITA.AffiliateStatus.countedIncome`](../../Canteen/ITA/S95/AffiliateStatus.lean#L140), [`Canteen.ITA.AffiliateStatus.incomeBondIsShare`](../../Canteen/ITA/S95/AffiliateStatus.lean#L145), [`Canteen.ITA.AffiliateStatus.relatedFor95_2a`](../../Canteen/ITA/S95/AffiliateStatus.lean#L148), [`Canteen.ITA.AffiliateStatus.deemedOwned`](../../Canteen/ITA/S95/AffiliateStatus.lean#L151), [`Canteen.ITA.AffiliateStatus.afterTrade`](../../Canteen/ITA/S95/AffiliateStatus.lean#L155), [`Canteen.ITA.AffiliateStatus.stockDividend`](../../Canteen/ITA/S95/AffiliateStatus.lean#L158), [`Canteen.ITA.AffiliateStatus.eligibleCfa`](../../Canteen/ITA/S95/AffiliateStatus.lean#L161), [`Canteen.ITA.AffiliateStatus.relevantCostBase`](../../Canteen/ITA/S95/AffiliateStatus.lean#L165), [`Canteen.ITA.AffiliateStatus.separateBusiness`](../../Canteen/ITA/S95/AffiliateStatus.lean#L169), [`Canteen.ITA.AffiliateStatus.separateCorporation`](../../Canteen/ITA/S95/AffiliateStatus.lean#L172), [`Canteen.ITA.AffiliateStatus.trackingCfa`](../../Canteen/ITA/S95/AffiliateStatus.lean#L176), [`Canteen.ITA.AffiliateStatus.equity_zero`](../../Canteen/ITA/S95/AffiliateStatus.lean#L183), [`Canteen.ITA.AffiliateStatus.direct_le_equity`](../../Canteen/ITA/S95/AffiliateStatus.lean#L185), [`Canteen.ITA.AffiliateStatus.affiliate_one_percent`](../../Canteen/ITA/S95/AffiliateStatus.lean#L190), [`Canteen.ITA.AffiliateStatus.nroic_none`](../../Canteen/ITA/S95/AffiliateStatus.lean#L196), [`Canteen.ITA.AffiliateStatus.controlled_by_taxpayer`](../../Canteen/ITA/S95/AffiliateStatus.lean#L199), [`Canteen.ITA.AffiliateStatus.lookThrough_le`](../../Canteen/ITA/S95/AffiliateStatus.lean#L204), [`Canteen.ITA.AffiliateStatus.relevantCostBase_ge`](../../Canteen/ITA/S95/AffiliateStatus.lean#L212), [`Canteen.ITA.AffiliateStatus.not_eligible_rcb`](../../Canteen/ITA/S95/AffiliateStatus.lean#L215), [`Canteen.ITA.AffiliateStatus.tracking_exclusive`](../../Canteen/ITA/S95/AffiliateStatus.lean#L218), [`Canteen.ITA.AffiliateStatus.stock_dividend_nil`](../../Canteen/ITA/S95/AffiliateStatus.lean#L220), [`Canteen.ITA.AffiliateStatus.explain`](../../Canteen/ITA/S95/AffiliateStatus.lean#L222)

### R293. FAPI financial institution rules, base erosion details and the eligible bank affiliate election

**Status:** proven · **Citation:** ITA 95(2.1), (2.11), (2.3)-(2.5), (3)-(3.2) · **Uses:** R183, R226, R292

Regulated Canadian financial institutions and their affiliates deal at arm's length for currency derivatives in regulated arm's length foreign businesses; the regulated foreign financial institution exception to investment business is open only to regulated Canadian groups with $2 billion of equity or mostly regulated Canadian capital. Currency sales, a bank affiliate's securities trading for customers (other than Canadian shares, debt or Canada-only listings held over 10 days) and the related services, debt trading by a regulated affiliate with market presence and competitors, and a life insurer's affiliate's Canadian debt funding a mostly non-resident foreign life business are outside the base erosion rules; certain income is excluded income. An eligible Canadian bank may elect to move an eligible bank affiliate's net income from upstream deposits and Canadian government debt, beyond the part funded by excess liquidity, from FAPI to active business income, with arm's length treatment at 90% excess liquidity and the debts' value split for excluded property. Services exclude transport, goods trading, foreign transmission and toll manufacturing; designated property and contract manufacturing are defined. Proven: the exception needs a qualifying group, specified property is never excepted, debt trading relief within the debt income, D within E, the election within FAPI and the income, nil without excess liquidity, and the debts' value split exactly.

**Lean:** [`Canteen.ITA.FapiInstitutions.Regulation`](../../Canteen/ITA/S95/FapiInstitutions.lean#L54), [`Canteen.ITA.FapiInstitutions.Regulation.ok`](../../Canteen/ITA/S95/FapiInstitutions.lean#L63), [`Canteen.ITA.FapiInstitutions.canadianInstitution`](../../Canteen/ITA/S95/FapiInstitutions.lean#L65), [`Canteen.ITA.FapiInstitutions.currencyArmsLength`](../../Canteen/ITA/S95/FapiInstitutions.lean#L71), [`Canteen.ITA.FapiInstitutions.Group`](../../Canteen/ITA/S95/FapiInstitutions.lean#L75), [`Canteen.ITA.FapiInstitutions.Group.mayEstablish`](../../Canteen/ITA/S95/FapiInstitutions.lean#L88), [`Canteen.ITA.FapiInstitutions.currencySaleExcepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L93), [`Canteen.ITA.FapiInstitutions.Security`](../../Canteen/ITA/S95/FapiInstitutions.lean#L97), [`Canteen.ITA.FapiInstitutions.specified`](../../Canteen/ITA/S95/FapiInstitutions.lean#L106), [`Canteen.ITA.FapiInstitutions.Trade`](../../Canteen/ITA/S95/FapiInstitutions.lean#L109), [`Canteen.ITA.FapiInstitutions.Trade.excepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L124), [`Canteen.ITA.FapiInstitutions.Trade.servicesExcepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L128), [`Canteen.ITA.FapiInstitutions.DebtTrading`](../../Canteen/ITA/S95/FapiInstitutions.lean#L132), [`Canteen.ITA.FapiInstitutions.DebtTrading.excepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L143), [`Canteen.ITA.FapiInstitutions.lifeExcepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L147), [`Canteen.ITA.FapiInstitutions.canadianPart`](../../Canteen/ITA/S95/FapiInstitutions.lean#L153), [`Canteen.ITA.FapiInstitutions.Source`](../../Canteen/ITA/S95/FapiInstitutions.lean#L156), [`Canteen.ITA.FapiInstitutions.excluded`](../../Canteen/ITA/S95/FapiInstitutions.lean#L167), [`Canteen.ITA.FapiInstitutions.average`](../../Canteen/ITA/S95/FapiInstitutions.lean#L171), [`Canteen.ITA.FapiInstitutions.excessLiquidity`](../../Canteen/ITA/S95/FapiInstitutions.lean#L173), [`Canteen.ITA.FapiInstitutions.aboveBenchmark`](../../Canteen/ITA/S95/FapiInstitutions.lean#L176), [`Canteen.ITA.FapiInstitutions.Election`](../../Canteen/ITA/S95/FapiInstitutions.lean#L179), [`Canteen.ITA.FapiInstitutions.Election.e`](../../Canteen/ITA/S95/FapiInstitutions.lean#L192), [`Canteen.ITA.FapiInstitutions.Election.d`](../../Canteen/ITA/S95/FapiInstitutions.lean#L193), [`Canteen.ITA.FapiInstitutions.Election.formula`](../../Canteen/ITA/S95/FapiInstitutions.lean#L195), [`Canteen.ITA.FapiInstitutions.Election.deduction`](../../Canteen/ITA/S95/FapiInstitutions.lean#L197), [`Canteen.ITA.FapiInstitutions.Election.active`](../../Canteen/ITA/S95/FapiInstitutions.lean#L200), [`Canteen.ITA.FapiInstitutions.Election.armsLength`](../../Canteen/ITA/S95/FapiInstitutions.lean#L204), [`Canteen.ITA.FapiInstitutions.excludedValue`](../../Canteen/ITA/S95/FapiInstitutions.lean#L207), [`Canteen.ITA.FapiInstitutions.otherValue`](../../Canteen/ITA/S95/FapiInstitutions.lean#L209), [`Canteen.ITA.FapiInstitutions.Service`](../../Canteen/ITA/S95/FapiInstitutions.lean#L213), [`Canteen.ITA.FapiInstitutions.Service.counts`](../../Canteen/ITA/S95/FapiInstitutions.lean#L222), [`Canteen.ITA.FapiInstitutions.relevantPerson`](../../Canteen/ITA/S95/FapiInstitutions.lean#L227), [`Canteen.ITA.FapiInstitutions.Origin`](../../Canteen/ITA/S95/FapiInstitutions.lean#L231), [`Canteen.ITA.FapiInstitutions.designated`](../../Canteen/ITA/S95/FapiInstitutions.lean#L246), [`Canteen.ITA.FapiInstitutions.deemedManufactured`](../../Canteen/ITA/S95/FapiInstitutions.lean#L252), [`Canteen.ITA.FapiInstitutions.establish_needs_member`](../../Canteen/ITA/S95/FapiInstitutions.lean#L258), [`Canteen.ITA.FapiInstitutions.specified_short`](../../Canteen/ITA/S95/FapiInstitutions.lean#L261), [`Canteen.ITA.FapiInstitutions.specified_not_excepted`](../../Canteen/ITA/S95/FapiInstitutions.lean#L263), [`Canteen.ITA.FapiInstitutions.debt_excepted_le`](../../Canteen/ITA/S95/FapiInstitutions.lean#L267), [`Canteen.ITA.FapiInstitutions.d_le_e`](../../Canteen/ITA/S95/FapiInstitutions.lean#L273), [`Canteen.ITA.FapiInstitutions.deduction_le_fapi`](../../Canteen/ITA/S95/FapiInstitutions.lean#L281), [`Canteen.ITA.FapiInstitutions.deduction_le_income`](../../Canteen/ITA/S95/FapiInstitutions.lean#L283), [`Canteen.ITA.FapiInstitutions.no_liquidity`](../../Canteen/ITA/S95/FapiInstitutions.lean#L286), [`Canteen.ITA.FapiInstitutions.value_split`](../../Canteen/ITA/S95/FapiInstitutions.lean#L297), [`Canteen.ITA.FapiInstitutions.transport_not_service`](../../Canteen/ITA/S95/FapiInstitutions.lean#L300), [`Canteen.ITA.FapiInstitutions.explain`](../../Canteen/ITA/S95/FapiInstitutions.lean#L302)

### R294. Deemed acquisitions, fixed-place franchises, misclassified property and the class 14.1 transition

**Status:** proven · **Citation:** ITA 13(3), (4.2), (4.3), (6), (7.3), (7.41)-(7.6), (8), (9), (25), (33), (40)-(43) · **Uses:** R109, R122, R196, R293

An individual's off-calendar business computes recapture and terminal loss by fiscal period, unless the property was disposed of after the business ceased. A fixed-place franchise, concession or licence transferred under a written agreement with a joint election keeps its remaining life and draws the goodwill amounts out of class 14.1. Misclassified property can be put back in its class; estate-controlled corporations of unrelated testators are not related. Government payments for prescribed property (and capital costs otherwise outside the classes) are deemed capital costs, intangibles taking A x B / C; class 59 and 60 expenditures are deemed property; transferred-property cost is capped at its value. Assistance repaid after 2016 joins class 14.1 from the year of repayment; class 14.1 property reacquired in a series after a (39) disposition carries deemed allowances of the lesser of the (39) cost and a quarter of its own; former eligible capital property's cost for gains is grossed up 4/3; and pre-2016 earn-out amounts can be elected business income, still counting for the capital dividend account. Proven: the franchise amount split exactly, the transferee's own life without an election, the intangible share within the payment, the transfer cost within value, repaid assistance not grossed above itself, deemed allowances within a quarter, the earn-out split exactly, and estates of unrelated testators unrelated.

**Lean:** [`Canteen.ITA.CcaAcquisitions.byFiscalPeriod`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L49), [`Canteen.ITA.CcaAcquisitions.Franchise`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L55), [`Canteen.ITA.CcaAcquisitions.Franchise.applies`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L68), [`Canteen.ITA.CcaAcquisitions.Franchise.remainingLife`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L70), [`Canteen.ITA.CcaAcquisitions.Franchise.toFormerProperty`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L74), [`Canteen.ITA.CcaAcquisitions.Franchise.toClass14_1`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L76), [`Canteen.ITA.CcaAcquisitions.classBefore`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L80), [`Canteen.ITA.CcaAcquisitions.relatedThroughEstate`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L83), [`Canteen.ITA.CcaAcquisitions.paymentCost`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L90), [`Canteen.ITA.CcaAcquisitions.acquisitionDay`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L92), [`Canteen.ITA.CcaAcquisitions.intangibleShare`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L94), [`Canteen.ITA.CcaAcquisitions.owned`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L98), [`Canteen.ITA.CcaAcquisitions.deemedProperty`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L101), [`Canteen.ITA.CcaAcquisitions.transferCost`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L105), [`Canteen.ITA.CcaAcquisitions.existedThroughout`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L110), [`Canteen.ITA.CcaAcquisitions.repaidToClass`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L115), [`Canteen.ITA.CcaAcquisitions.deductibleIn`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L118), [`Canteen.ITA.CcaAcquisitions.deemedAllowed`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L121), [`Canteen.ITA.CcaAcquisitions.costForGains`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L125), [`Canteen.ITA.CcaAcquisitions.Contingent`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L128), [`Canteen.ITA.CcaAcquisitions.Contingent.businessIncome`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L139), [`Canteen.ITA.CcaAcquisitions.Contingent.capitalGain`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L141), [`Canteen.ITA.CcaAcquisitions.Contingent.forCda`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L142), [`Canteen.ITA.CcaAcquisitions.franchise_split`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L149), [`Canteen.ITA.CcaAcquisitions.no_election_life`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L157), [`Canteen.ITA.CcaAcquisitions.intangible_le`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L160), [`Canteen.ITA.CcaAcquisitions.transferCost_le`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L169), [`Canteen.ITA.CcaAcquisitions.repaid_le`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L173), [`Canteen.ITA.CcaAcquisitions.deemed_le_quarter`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L175), [`Canteen.ITA.CcaAcquisitions.contingent_split`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L181), [`Canteen.ITA.CcaAcquisitions.estate_unrelated`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L189), [`Canteen.ITA.CcaAcquisitions.explain`](../../Canteen/ITA/S13/CcaAcquisitions.lean#L192)

### R295. Investment tax credits through trusts and partnerships, and the limited partner cap

**Status:** proven · **Citation:** ITA 127(7), (8)-(8.5), (12)-(12.3) · **Uses:** R101, R205, R237, R286, R294

Graduated rate estates designate credits to beneficiaries, deducting them; partnerships compute credits as if persons and members add their shares, specified members without the (a.1) and (e.1)(ii)-(iv) credits. A limited partner's share is capped at the credit on its expenditure base (at-risk amount at entry, contributions and net income, less distributions and earlier spending, limited to its proportion of the spending) and at its at-risk amount less clean economy credits; what is left goes to full-period non-specified members by investment; members may renounce part. Allocated credits are assistance reducing capital cost, current SR&ED pools and exploration pools, and deductions for later property are made in the later year. Proven: valid designations account for all the credits, a member's share within the credits and a specified member's within an ordinary one's, reallocation within what is left, the expenditure base within (a), the limited partner's credit within its at-risk amount and its (8) amount, and the deduction year never before the property's.

**Lean:** [`Canteen.ITA.PartnershipCredits.designationsValid`](../../Canteen/ITA/S127/PartnershipCredits.lean#L37), [`Canteen.ITA.PartnershipCredits.trustAfter`](../../Canteen/ITA/S127/PartnershipCredits.lean#L39), [`Canteen.ITA.PartnershipCredits.Credits`](../../Canteen/ITA/S127/PartnershipCredits.lean#L43), [`Canteen.ITA.PartnershipCredits.Credits.total`](../../Canteen/ITA/S127/PartnershipCredits.lean#L51), [`Canteen.ITA.PartnershipCredits.memberShare`](../../Canteen/ITA/S127/PartnershipCredits.lean#L53), [`Canteen.ITA.PartnershipCredits.unallocated`](../../Canteen/ITA/S127/PartnershipCredits.lean#L57), [`Canteen.ITA.PartnershipCredits.reallocated`](../../Canteen/ITA/S127/PartnershipCredits.lean#L60), [`Canteen.ITA.PartnershipCredits.afterElection`](../../Canteen/ITA/S127/PartnershipCredits.lean#L64), [`Canteen.ITA.PartnershipCredits.LimitedPartner`](../../Canteen/ITA/S127/PartnershipCredits.lean#L69), [`Canteen.ITA.PartnershipCredits.LimitedPartner.paraA`](../../Canteen/ITA/S127/PartnershipCredits.lean#L87), [`Canteen.ITA.PartnershipCredits.LimitedPartner.base`](../../Canteen/ITA/S127/PartnershipCredits.lean#L91), [`Canteen.ITA.PartnershipCredits.LimitedPartner.credit`](../../Canteen/ITA/S127/PartnershipCredits.lean#L97), [`Canteen.ITA.PartnershipCredits.reduced`](../../Canteen/ITA/S127/PartnershipCredits.lean#L106), [`Canteen.ITA.PartnershipCredits.deductionYear`](../../Canteen/ITA/S127/PartnershipCredits.lean#L110), [`Canteen.ITA.PartnershipCredits.designations_total`](../../Canteen/ITA/S127/PartnershipCredits.lean#L117), [`Canteen.ITA.PartnershipCredits.share_le_total`](../../Canteen/ITA/S127/PartnershipCredits.lean#L125), [`Canteen.ITA.PartnershipCredits.specified_le`](../../Canteen/ITA/S127/PartnershipCredits.lean#L132), [`Canteen.ITA.PartnershipCredits.reallocated_le`](../../Canteen/ITA/S127/PartnershipCredits.lean#L137), [`Canteen.ITA.PartnershipCredits.base_le`](../../Canteen/ITA/S127/PartnershipCredits.lean#L143), [`Canteen.ITA.PartnershipCredits.lp_credit_le_at_risk`](../../Canteen/ITA/S127/PartnershipCredits.lean#L145), [`Canteen.ITA.PartnershipCredits.lp_credit_le`](../../Canteen/ITA/S127/PartnershipCredits.lean#L148), [`Canteen.ITA.PartnershipCredits.deduction_not_before`](../../Canteen/ITA/S127/PartnershipCredits.lean#L150), [`Canteen.ITA.PartnershipCredits.explain`](../../Canteen/ITA/S127/PartnershipCredits.lean#L152)

### R296. SR&ED expenditure limits across groups, transfers of qualified expenditures, and anti-avoidance

**Status:** proven · **Citation:** ITA 127(10.4), (10.5), (10.61)-(10.64), (13)-(17), (21), (22), (24), (25) · **Uses:** R166, R240, R245, R295

Associated CCPCs and consolidated groups of eligible Canadian public corporations share one expenditure limit by agreement, or by the Minister's allocation if they do not agree within 30 days of notice; a public corporation in a group has none otherwise. A second year ending in a calendar year keeps the first's limit; short years prorate it, short fiscal years' revenue is annualized, and fewer than three years are averaged over those there are. Non-arm's length taxpayers may transfer the least of the specified amount, the transferor's pool and the would-be contract payments for the non-arm's length work, nil if all agreements overcommit the pool, not filed if late, informal or amended, and not received if the relationship was arranged for it; identified amounts keep their nature. Assistance for work a non-arm's length person did is that person's assistance; routed payments are not qualified expenditures, and receipts arranged away from being contract payments are. Proven: prorated limits within the limit, transfers within the pool and the contract payments, overcommitted, unfiled or arranged agreements transferring or receiving nothing, receipts within transfers, and deemed assistance within the performer's expenditures.

**Lean:** [`Canteen.ITA.ResearchTransfers.memberLimit`](../../Canteen/ITA/S127/ResearchTransfers.lean#L42), [`Canteen.ITA.ResearchTransfers.ministerValid`](../../Canteen/ITA/S127/ResearchTransfers.lean#L49), [`Canteen.ITA.ResearchTransfers.shortYearDays`](../../Canteen/ITA/S127/ResearchTransfers.lean#L52), [`Canteen.ITA.ResearchTransfers.prorated`](../../Canteen/ITA/S127/ResearchTransfers.lean#L55), [`Canteen.ITA.ResearchTransfers.sameCalendarYear`](../../Canteen/ITA/S127/ResearchTransfers.lean#L58), [`Canteen.ITA.ResearchTransfers.annualized`](../../Canteen/ITA/S127/ResearchTransfers.lean#L62), [`Canteen.ITA.ResearchTransfers.averageRevenue`](../../Canteen/ITA/S127/ResearchTransfers.lean#L66), [`Canteen.ITA.ResearchTransfers.Agreement`](../../Canteen/ITA/S127/ResearchTransfers.lean#L73), [`Canteen.ITA.ResearchTransfers.Agreement.filed`](../../Canteen/ITA/S127/ResearchTransfers.lean#L90), [`Canteen.ITA.ResearchTransfers.Agreement.transferred`](../../Canteen/ITA/S127/ResearchTransfers.lean#L93), [`Canteen.ITA.ResearchTransfers.Agreement.received`](../../Canteen/ITA/S127/ResearchTransfers.lean#L98), [`Canteen.ITA.ResearchTransfers.identificationsValid`](../../Canteen/ITA/S127/ResearchTransfers.lean#L102), [`Canteen.ITA.ResearchTransfers.transferorCurrent`](../../Canteen/ITA/S127/ResearchTransfers.lean#L105), [`Canteen.ITA.ResearchTransfers.deemedAssistance`](../../Canteen/ITA/S127/ResearchTransfers.lean#L110), [`Canteen.ITA.ResearchTransfers.qualifiedExpenditure`](../../Canteen/ITA/S127/ResearchTransfers.lean#L114), [`Canteen.ITA.ResearchTransfers.contractPayment`](../../Canteen/ITA/S127/ResearchTransfers.lean#L117), [`Canteen.ITA.ResearchTransfers.minister_fallback`](../../Canteen/ITA/S127/ResearchTransfers.lean#L122), [`Canteen.ITA.ResearchTransfers.prorated_le`](../../Canteen/ITA/S127/ResearchTransfers.lean#L124), [`Canteen.ITA.ResearchTransfers.transferred_le_pool`](../../Canteen/ITA/S127/ResearchTransfers.lean#L133), [`Canteen.ITA.ResearchTransfers.transferred_le_payments`](../../Canteen/ITA/S127/ResearchTransfers.lean#L139), [`Canteen.ITA.ResearchTransfers.overcommitted`](../../Canteen/ITA/S127/ResearchTransfers.lean#L145), [`Canteen.ITA.ResearchTransfers.unfiled_nothing`](../../Canteen/ITA/S127/ResearchTransfers.lean#L149), [`Canteen.ITA.ResearchTransfers.arranged_nothing`](../../Canteen/ITA/S127/ResearchTransfers.lean#L152), [`Canteen.ITA.ResearchTransfers.received_le`](../../Canteen/ITA/S127/ResearchTransfers.lean#L155), [`Canteen.ITA.ResearchTransfers.assistance_le`](../../Canteen/ITA/S127/ResearchTransfers.lean#L161), [`Canteen.ITA.ResearchTransfers.explain`](../../Canteen/ITA/S127/ResearchTransfers.lean#L167)

### R297. Hybrid mismatch extensions and deductible foreign affiliate dividends

**Status:** proven · **Citation:** ITA 18.4(8), (9), (14)-(21); 113(2)-(7) · **Uses:** R186, R221, R291, R296

Ordinary income counts once per payment. A notional interest deduction abroad is a deemed payment whose mismatch is deemed hybrid. A substitute payment arrangement (a lent or transferred instrument, a related or structured payment reflecting its return, a hybrid underlying return, a non-resident party) has a mismatch of the lesser of the mismatch and the reflecting part. Specified entities count deemed-exercised rights, except to safeguard a loan; partnership tiers look through; several recipients get several payments; avoidance of the primary, secondary or dividend rule is recharacterized away. A foreign affiliate dividend deductible abroad is not a dividend for section 113, but the corporation deducts the lesser of it and the non-business-income tax on it times the relevant tax factor; 1975 holdings keep an adjusted cost base deduction and 1972-1975 dividends are exempt surplus. Proven: deduplicated inclusions within their total, notional mismatches within the deduction, the substitute payment mismatch within the reflecting part, safeguarding lenders not specified, the dividend split exactly, the foreign tax deduction within the non-dividend amount, and the 1975 deduction within the 1975 cost.

**Lean:** [`Canteen.ITA.HybridExtensions.counted`](../../Canteen/ITA/S18/HybridExtensions.lean#L43), [`Canteen.ITA.HybridExtensions.notionalMismatch`](../../Canteen/ITA/S18/HybridExtensions.lean#L48), [`Canteen.ITA.HybridExtensions.Substitute`](../../Canteen/ITA/S18/HybridExtensions.lean#L55), [`Canteen.ITA.HybridExtensions.Substitute.applies`](../../Canteen/ITA/S18/HybridExtensions.lean#L72), [`Canteen.ITA.HybridExtensions.Substitute.amount`](../../Canteen/ITA/S18/HybridExtensions.lean#L75), [`Canteen.ITA.HybridExtensions.specifiedEntity`](../../Canteen/ITA/S18/HybridExtensions.lean#L80), [`Canteen.ITA.HybridExtensions.throughTiers`](../../Canteen/ITA/S18/HybridExtensions.lean#L85), [`Canteen.ITA.HybridExtensions.separatePayments`](../../Canteen/ITA/S18/HybridExtensions.lean#L90), [`Canteen.ITA.HybridExtensions.antiAvoidance`](../../Canteen/ITA/S18/HybridExtensions.lean#L93), [`Canteen.ITA.HybridExtensions.formRequired`](../../Canteen/ITA/S18/HybridExtensions.lean#L97), [`Canteen.ITA.HybridExtensions.nonDividend`](../../Canteen/ITA/S18/HybridExtensions.lean#L102), [`Canteen.ITA.HybridExtensions.dividendPart`](../../Canteen/ITA/S18/HybridExtensions.lean#L104), [`Canteen.ITA.HybridExtensions.foreignTaxDeduction`](../../Canteen/ITA/S18/HybridExtensions.lean#L106), [`Canteen.ITA.HybridExtensions.deduction1975`](../../Canteen/ITA/S18/HybridExtensions.lean#L111), [`Canteen.ITA.HybridExtensions.exemptFrom1972`](../../Canteen/ITA/S18/HybridExtensions.lean#L115), [`Canteen.ITA.HybridExtensions.counted_nil`](../../Canteen/ITA/S18/HybridExtensions.lean#L120), [`Canteen.ITA.HybridExtensions.counted_le`](../../Canteen/ITA/S18/HybridExtensions.lean#L122), [`Canteen.ITA.HybridExtensions.notional_le`](../../Canteen/ITA/S18/HybridExtensions.lean#L130), [`Canteen.ITA.HybridExtensions.substitute_le`](../../Canteen/ITA/S18/HybridExtensions.lean#L136), [`Canteen.ITA.HybridExtensions.safeguard_not_specified`](../../Canteen/ITA/S18/HybridExtensions.lean#L142), [`Canteen.ITA.HybridExtensions.dividend_split`](../../Canteen/ITA/S18/HybridExtensions.lean#L148), [`Canteen.ITA.HybridExtensions.foreign_tax_le`](../../Canteen/ITA/S18/HybridExtensions.lean#L150), [`Canteen.ITA.HybridExtensions.deduction1975_le`](../../Canteen/ITA/S18/HybridExtensions.lean#L152), [`Canteen.ITA.HybridExtensions.explain`](../../Canteen/ITA/S18/HybridExtensions.lean#L155)

### R298. EIFEL details: denied capitalized interest, capacity transfers, exclusions, groups and inter-affiliate interest

**Status:** proven · **Citation:** ITA 18.2(3), (5)-(8), (10)-(19) · **Uses:** R144, R165, R292, R297

Capitalized interest denied under the EIFEL rule is deemed deducted for the capital cost and resource pools. Capacity-transfer elections may be extended or amended where reasonable and equitable, are reported in an information return (or a designated group filer's), confer no benefit, and consideration for them is a disposition at value with no income to the transferor. Interest from non-controlled affiliates' FAPI deductions, from related excluded entities, individuals and (for others) financial entities, or arranged to be included, is not interest and financing revenue; interposed parties are tax-indifferent investors; eligible group entities of a common third are each other's; government and charity links do not count. Interest between controlled foreign affiliates is counted as the payer's expense only to the ownership-difference part plus its net-revenue part, and as the recipient's revenue in proportion. Proven: pools never increase, no transferor income, interest from related individuals always excluded, both inter-affiliate inclusions within the interest, no ownership-difference part with equal ownership, and government-only links not counting.

**Lean:** [`Canteen.ITA.EifelRules.poolAfter`](../../Canteen/ITA/S18/EifelRules.lean#L41), [`Canteen.ITA.EifelRules.extensionAllowed`](../../Canteen/ITA/S18/EifelRules.lean#L44), [`Canteen.ITA.EifelRules.returnFiled`](../../Canteen/ITA/S18/EifelRules.lean#L48), [`Canteen.ITA.EifelRules.transfereeGain`](../../Canteen/ITA/S18/EifelRules.lean#L52), [`Canteen.ITA.EifelRules.transferorCost`](../../Canteen/ITA/S18/EifelRules.lean#L54), [`Canteen.ITA.EifelRules.transferorIncome`](../../Canteen/ITA/S18/EifelRules.lean#L55), [`Canteen.ITA.EifelRules.throughTiers`](../../Canteen/ITA/S18/EifelRules.lean#L57), [`Canteen.ITA.EifelRules.Counterparty`](../../Canteen/ITA/S18/EifelRules.lean#L62), [`Canteen.ITA.EifelRules.excludedFromRevenue`](../../Canteen/ITA/S18/EifelRules.lean#L72), [`Canteen.ITA.EifelRules.taxIndifferent`](../../Canteen/ITA/S18/EifelRules.lean#L82), [`Canteen.ITA.EifelRules.eligibleGroup`](../../Canteen/ITA/S18/EifelRules.lean#L85), [`Canteen.ITA.EifelRules.countsForGroup`](../../Canteen/ITA/S18/EifelRules.lean#L88), [`Canteen.ITA.EifelRules.InterAffiliate`](../../Canteen/ITA/S18/EifelRules.lean#L95), [`Canteen.ITA.EifelRules.InterAffiliate.a`](../../Canteen/ITA/S18/EifelRules.lean#L109), [`Canteen.ITA.EifelRules.InterAffiliate.b`](../../Canteen/ITA/S18/EifelRules.lean#L112), [`Canteen.ITA.EifelRules.InterAffiliate.payerExpense`](../../Canteen/ITA/S18/EifelRules.lean#L116), [`Canteen.ITA.EifelRules.InterAffiliate.recipientRevenue`](../../Canteen/ITA/S18/EifelRules.lean#L119), [`Canteen.ITA.EifelRules.poolAfter_le`](../../Canteen/ITA/S18/EifelRules.lean#L125), [`Canteen.ITA.EifelRules.transferor_no_income`](../../Canteen/ITA/S18/EifelRules.lean#L127), [`Canteen.ITA.EifelRules.individual_excluded`](../../Canteen/ITA/S18/EifelRules.lean#L129), [`Canteen.ITA.EifelRules.payer_le`](../../Canteen/ITA/S18/EifelRules.lean#L132), [`Canteen.ITA.EifelRules.recipient_le`](../../Canteen/ITA/S18/EifelRules.lean#L134), [`Canteen.ITA.EifelRules.same_ownership`](../../Canteen/ITA/S18/EifelRules.lean#L136), [`Canteen.ITA.EifelRules.government_only`](../../Canteen/ITA/S18/EifelRules.lean#L140), [`Canteen.ITA.EifelRules.explain`](../../Canteen/ITA/S18/EifelRules.lean#L142)

### R299. Partnerships: leaving members, income rights, inclusion rates, at-risk anti-avoidance, elections, becoming Canadian

**Status:** proven · **Citation:** ITA 96(1.01), (1.2)-(1.8), (2), (2.01), (2.11), (2.6), (2.7), (3), (5)-(9) · **Uses:** R101, R298

A leaving member shares the period's income but its at-risk and cost computations end just before it left. A retired partner selling its income right includes the proceeds, deducting the right's undeducted cost; the right is not capital property. Partnership capital gains are rescaled from the partnership's inclusion fraction to the member's. Specified members' shares on transferred interests are attributed. For the at-risk amount, debts repaid and contributions returned in a series of loans do not count. Partnership elections bind only if made for all members with authority. Late 97(2) and 98(3) elections cost the lesser of 1/4% a month of the excess and $100 a month up to $8,000. A foreign partnership gaining a Canadian member resets foreign property to the lesser of cost and value and forgets earlier losses on it. Proven: the leaving member's period never later, the right deduction within the inclusion, the same fraction leaving gains unchanged, contributions never increased, the $8,000 cap, reset cost within cost, and avoidance residents ignored.

**Lean:** [`Canteen.ITA.PartnershipRules.periodEndFor`](../../Canteen/ITA/S96/PartnershipRules.lean#L40), [`Canteen.ITA.PartnershipRules.rightDeduction`](../../Canteen/ITA/S96/PartnershipRules.lean#L46), [`Canteen.ITA.PartnershipRules.rightIncome`](../../Canteen/ITA/S96/PartnershipRules.lean#L49), [`Canteen.ITA.PartnershipRules.rescale`](../../Canteen/ITA/S96/PartnershipRules.lean#L55), [`Canteen.ITA.PartnershipRules.Era`](../../Canteen/ITA/S96/PartnershipRules.lean#L59), [`Canteen.ITA.PartnershipRules.Era.fraction`](../../Canteen/ITA/S96/PartnershipRules.lean#L68), [`Canteen.ITA.PartnershipRules.attributed`](../../Canteen/ITA/S96/PartnershipRules.lean#L75), [`Canteen.ITA.PartnershipRules.costAddBack`](../../Canteen/ITA/S96/PartnershipRules.lean#L79), [`Canteen.ITA.PartnershipRules.effectiveContribution`](../../Canteen/ITA/S96/PartnershipRules.lean#L84), [`Canteen.ITA.PartnershipRules.stillOwing`](../../Canteen/ITA/S96/PartnershipRules.lean#L88), [`Canteen.ITA.PartnershipRules.electionValid`](../../Canteen/ITA/S96/PartnershipRules.lean#L93), [`Canteen.ITA.PartnershipRules.lateValid`](../../Canteen/ITA/S96/PartnershipRules.lean#L98), [`Canteen.ITA.PartnershipRules.penalty`](../../Canteen/ITA/S96/PartnershipRules.lean#L101), [`Canteen.ITA.PartnershipRules.excess97`](../../Canteen/ITA/S96/PartnershipRules.lean#L103), [`Canteen.ITA.PartnershipRules.excess98`](../../Canteen/ITA/S96/PartnershipRules.lean#L104), [`Canteen.ITA.PartnershipRules.resetCost`](../../Canteen/ITA/S96/PartnershipRules.lean#L108), [`Canteen.ITA.PartnershipRules.earlierLoss`](../../Canteen/ITA/S96/PartnershipRules.lean#L111), [`Canteen.ITA.PartnershipRules.becomesCanadian`](../../Canteen/ITA/S96/PartnershipRules.lean#L114), [`Canteen.ITA.PartnershipRules.period_not_later`](../../Canteen/ITA/S96/PartnershipRules.lean#L120), [`Canteen.ITA.PartnershipRules.rightDeduction_le`](../../Canteen/ITA/S96/PartnershipRules.lean#L126), [`Canteen.ITA.PartnershipRules.rescale_same`](../../Canteen/ITA/S96/PartnershipRules.lean#L132), [`Canteen.ITA.PartnershipRules.contribution_le`](../../Canteen/ITA/S96/PartnershipRules.lean#L138), [`Canteen.ITA.PartnershipRules.penalty_cap`](../../Canteen/ITA/S96/PartnershipRules.lean#L144), [`Canteen.ITA.PartnershipRules.reset_le`](../../Canteen/ITA/S96/PartnershipRules.lean#L147), [`Canteen.ITA.PartnershipRules.avoidance_ignored`](../../Canteen/ITA/S96/PartnershipRules.lean#L149), [`Canteen.ITA.PartnershipRules.explain`](../../Canteen/ITA/S96/PartnershipRules.lean#L151)

### R300. SR&ED: related businesses, availability for use, foreign salary, foreign SR&ED, filing, non-arm's length work

**Status:** proven · **Citation:** ITA 37(1.1)-(7), (10)-(13) · **Uses:** R166, R233, R296

SR&ED for a related, actively engaged corporation's business is related to the taxpayer's; capital expenditures are made when the property is available for use; SR&ED in Canada's exclusive economic zone in a Canadian business is in Canada; Canadian-resident employees' salary for supporting SR&ED abroad counts as Canadian up to 10% of the Canadian SR&ED salary. Other current foreign SR&ED, and payments to approved institutions with rights to the results, are deductible against business income. Rights bought are not deductible, gifts deductible here get no charitable relief, capital claims are capital cost allowance on a separate class, and expenditures need a prescribed form with claim-preparer information within 12 months after the filing-due date or they are not SR&ED. Work for a non-arm's length person that would be SR&ED for it is SR&ED. Proven: the foreign salary within 10% of the Canadian salary, capital expenditures never made before availability, late forms claiming nothing, purchased rights not deductible, and the economic zone needing a Canadian business.

**Lean:** [`Canteen.ITA.ResearchRules.relatedToBusiness`](../../Canteen/ITA/S37/ResearchRules.lean#L33), [`Canteen.ITA.ResearchRules.madeOn`](../../Canteen/ITA/S37/ResearchRules.lean#L37), [`Canteen.ITA.ResearchRules.Place`](../../Canteen/ITA/S37/ResearchRules.lean#L40), [`Canteen.ITA.ResearchRules.inCanada`](../../Canteen/ITA/S37/ResearchRules.lean#L48), [`Canteen.ITA.ResearchRules.ForeignSalary`](../../Canteen/ITA/S37/ResearchRules.lean#L54), [`Canteen.ITA.ResearchRules.ForeignSalary.qualifies`](../../Canteen/ITA/S37/ResearchRules.lean#L63), [`Canteen.ITA.ResearchRules.deemedCanadian`](../../Canteen/ITA/S37/ResearchRules.lean#L66), [`Canteen.ITA.ResearchRules.foreignDeduction`](../../Canteen/ITA/S37/ResearchRules.lean#L71), [`Canteen.ITA.ResearchRules.deductible`](../../Canteen/ITA/S37/ResearchRules.lean#L77), [`Canteen.ITA.ResearchRules.giftClaim`](../../Canteen/ITA/S37/ResearchRules.lean#L80), [`Canteen.ITA.ResearchRules.formTimely`](../../Canteen/ITA/S37/ResearchRules.lean#L83), [`Canteen.ITA.ResearchRules.claimable`](../../Canteen/ITA/S37/ResearchRules.lean#L86), [`Canteen.ITA.ResearchRules.isResearch`](../../Canteen/ITA/S37/ResearchRules.lean#L89), [`Canteen.ITA.ResearchRules.deemed_le_tenth`](../../Canteen/ITA/S37/ResearchRules.lean#L94), [`Canteen.ITA.ResearchRules.not_before_available`](../../Canteen/ITA/S37/ResearchRules.lean#L96), [`Canteen.ITA.ResearchRules.late_form_nil`](../../Canteen/ITA/S37/ResearchRules.lean#L98), [`Canteen.ITA.ResearchRules.rights_nil`](../../Canteen/ITA/S37/ResearchRules.lean#L103), [`Canteen.ITA.ResearchRules.zone_needs_business`](../../Canteen/ITA/S37/ResearchRules.lean#L105), [`Canteen.ITA.ResearchRules.explain`](../../Canteen/ITA/S37/ResearchRules.lean#L107)

### R301. Dividend refunds: set-off, interest, the 1981 relief and the opening eligible and non-eligible accounts

**Status:** proven · **Citation:** ITA 129(2)-(2.2), (3.1), (5), (5.1), (7), (8) · **Uses:** R45, R47, R155, R300

The Minister may apply a dividend refund to another liability instead of paying it; interest runs from the later of 120 days after the year end and, for a late return, 30 days after filing, to payment, and interest paid on a refund later reduced becomes payable back. A private non-CCPC with pre-November 13, 1981 dispositions computes its refundable amount as a CCPC, capped at the disposition alone. In the first year of the eligible and non-eligible refundable dividend tax accounts, a CCPC throughout both years with no 89(11) election opens its eligible account at the lesser of RDTOH less the dividend refund and (GRIP less net eligible dividends) × 38⅓%, the rest non-eligible; any other corporation opens it at RDTOH less the refund; (5.1) extends this to amalgamations; capital gains dividends are not taxable dividends here. Proven: the amount applied and paid out add up to the refund; interest never starts before 120 days, and at 120 days for an on-time return; the two opening balances add up to RDTOH less the refund; the eligible balance never exceeds it; the 1981 relief is capped; and capital gains dividends add nothing.

**Lean:** [`Canteen.ITA.RefundTiming.applied`](../../Canteen/ITA/S129/RefundTiming.lean#L45), [`Canteen.ITA.RefundTiming.paidOut`](../../Canteen/ITA/S129/RefundTiming.lean#L49), [`Canteen.ITA.RefundTiming.interestStart`](../../Canteen/ITA/S129/RefundTiming.lean#L53), [`Canteen.ITA.RefundTiming.interestDays`](../../Canteen/ITA/S129/RefundTiming.lean#L58), [`Canteen.ITA.RefundTiming.interestOverpaid`](../../Canteen/ITA/S129/RefundTiming.lean#L62), [`Canteen.ITA.RefundTiming.Transitional`](../../Canteen/ITA/S129/RefundTiming.lean#L66), [`Canteen.ITA.RefundTiming.Transitional.applies`](../../Canteen/ITA/S129/RefundTiming.lean#L80), [`Canteen.ITA.RefundTiming.refundable`](../../Canteen/ITA/S129/RefundTiming.lean#L84), [`Canteen.ITA.RefundTiming.Prior`](../../Canteen/ITA/S129/RefundTiming.lean#L89), [`Canteen.ITA.RefundTiming.Prior.clauseA`](../../Canteen/ITA/S129/RefundTiming.lean#L107), [`Canteen.ITA.RefundTiming.Prior.clauseB`](../../Canteen/ITA/S129/RefundTiming.lean#L110), [`Canteen.ITA.RefundTiming.Prior.paraA`](../../Canteen/ITA/S129/RefundTiming.lean#L113), [`Canteen.ITA.RefundTiming.openingEligible`](../../Canteen/ITA/S129/RefundTiming.lean#L116), [`Canteen.ITA.RefundTiming.openingNonEligible`](../../Canteen/ITA/S129/RefundTiming.lean#L119), [`Canteen.ITA.RefundTiming.amalgamationApplies`](../../Canteen/ITA/S129/RefundTiming.lean#L124), [`Canteen.ITA.RefundTiming.Dividend`](../../Canteen/ITA/S129/RefundTiming.lean#L128), [`Canteen.ITA.RefundTiming.counted`](../../Canteen/ITA/S129/RefundTiming.lean#L136), [`Canteen.ITA.RefundTiming.applied_add_paid`](../../Canteen/ITA/S129/RefundTiming.lean#L142), [`Canteen.ITA.RefundTiming.start_after_120`](../../Canteen/ITA/S129/RefundTiming.lean#L147), [`Canteen.ITA.RefundTiming.on_time_120`](../../Canteen/ITA/S129/RefundTiming.lean#L151), [`Canteen.ITA.RefundTiming.opening_split`](../../Canteen/ITA/S129/RefundTiming.lean#L155), [`Canteen.ITA.RefundTiming.eligible_le`](../../Canteen/ITA/S129/RefundTiming.lean#L161), [`Canteen.ITA.RefundTiming.relief_capped`](../../Canteen/ITA/S129/RefundTiming.lean#L167), [`Canteen.ITA.RefundTiming.capital_gains_nil`](../../Canteen/ITA/S129/RefundTiming.lean#L171), [`Canteen.ITA.RefundTiming.explain`](../../Canteen/ITA/S129/RefundTiming.lean#L176)

### R302. Capital dividend account resets, simultaneous dividends, the 2006 opening pool, and 89(11) revocations

**Status:** proven · **Citation:** ITA 89(1.01)-(3), (7), (12), (13), (14.1)-(15) · **Uses:** R26, R47, R159, R301

A formerly non-resident-controlled private corporation becoming a CCPC (other than by a shareholder's move) and a corporation ceasing to be exempt each have their capital dividend account reset; 1982 life insurance grandfathering is lost on a prescribed premium or increase, and passes to an amalgamated or parent corporation; dividends payable at once on several classes are ordered by the corporation's timely designation or else the Minister's; a CCPC throughout its first 2006 year opens its general rate income pool at 63% of its 2001-2005 full rate taxable income plus attributable connected dividends, less taxable dividends paid, not below nil; an 89(11) election is revoked by a timely notice, after which later changes need the Minister's written consent; late 89(14) designations may be accepted within three years (six for the ERDTOH (a)(iii) case); and (15) reads the deposit insurance corporation test. Proven: the (1.1) and (1.2) resets, the opening pool never above A, invalidity of later changes without consent and of late revocations, and the three-year limit.

**Lean:** [`Canteen.ITA.AccountResets.Reset`](../../Canteen/ITA/S89/AccountResets.lean#L44), [`Canteen.ITA.AccountResets.afterReset`](../../Canteen/ITA/S89/AccountResets.lean#L52), [`Canteen.ITA.AccountResets.grandfathered`](../../Canteen/ITA/S89/AccountResets.lean#L60), [`Canteen.ITA.AccountResets.beneficiarySince`](../../Canteen/ITA/S89/AccountResets.lean#L64), [`Canteen.ITA.AccountResets.payableOrder`](../../Canteen/ITA/S89/AccountResets.lean#L68), [`Canteen.ITA.AccountResets.Opening2006`](../../Canteen/ITA/S89/AccountResets.lean#L75), [`Canteen.ITA.AccountResets.Opening2006.a`](../../Canteen/ITA/S89/AccountResets.lean#L89), [`Canteen.ITA.AccountResets.Opening2006.pool`](../../Canteen/ITA/S89/AccountResets.lean#L92), [`Canteen.ITA.AccountResets.Change`](../../Canteen/ITA/S89/AccountResets.lean#L96), [`Canteen.ITA.AccountResets.validity`](../../Canteen/ITA/S89/AccountResets.lean#L106), [`Canteen.ITA.AccountResets.lateDesignationOk`](../../Canteen/ITA/S89/AccountResets.lean#L114), [`Canteen.ITA.AccountResets.depositInsurance`](../../Canteen/ITA/S89/AccountResets.lean#L118), [`Canteen.ITA.AccountResets.ccpc_reset`](../../Canteen/ITA/S89/AccountResets.lean#L121), [`Canteen.ITA.AccountResets.exempt_nil`](../../Canteen/ITA/S89/AccountResets.lean#L124), [`Canteen.ITA.AccountResets.pool_le_a`](../../Canteen/ITA/S89/AccountResets.lean#L127), [`Canteen.ITA.AccountResets.no_consent_invalid`](../../Canteen/ITA/S89/AccountResets.lean#L133), [`Canteen.ITA.AccountResets.late_revocation`](../../Canteen/ITA/S89/AccountResets.lean#L138), [`Canteen.ITA.AccountResets.three_years`](../../Canteen/ITA/S89/AccountResets.lean#L144), [`Canteen.ITA.AccountResets.explain`](../../Canteen/ITA/S89/AccountResets.lean#L151)

### R303. Transfer pricing: order of operations, the documentation exemption, gross revenue, and affiliate carve-outs

**Status:** proven · **Citation:** ITA 247(1.1), (1.2), (2.03), (2.04), (2.1), (4.1), (5)-(7.1), (9), (11), (14), (15) · **Uses:** R101, R171, R175, R302

Transactions are analyzed by their economically relevant characteristics, consistently with the Transfer Pricing Guidelines and their most appropriate method; the (2.02) adjustments are made before the other provisions (245 included) apply to the adjusted amounts. (4) does not apply where prescribed conditions and documentation are met. For the penalty threshold, a member's gross revenue includes its income-share of a partnership's gross revenue (a deemed $1,000,000 income when nil), through tiers, and ignores transactions meant to inflate it. Interest on, and guarantee fees for, 17(8)(a) or (b) amounts owed by a controlled foreign affiliate are not adjusted. The Minister may reduce (13)(b) interest; and sections 15, 56(2), 212.3(2) and 246 do not reach amounts deemed a (12) dividend. Proven: a member's share never exceeds the partnership's revenue; inflating transactions add nothing; carved-out transactions are not adjusted; the Minister can only reduce interest; and tiers never raise a share.

**Lean:** [`Canteen.ITA.TransferPricingRules.adjustedAmounts`](../../Canteen/ITA/S247/TransferPricingRules.lean#L48), [`Canteen.ITA.TransferPricingRules.documentationRequired`](../../Canteen/ITA/S247/TransferPricingRules.lean#L52), [`Canteen.ITA.TransferPricingRules.Interest`](../../Canteen/ITA/S247/TransferPricingRules.lean#L56), [`Canteen.ITA.TransferPricingRules.Interest.grossRevenue`](../../Canteen/ITA/S247/TransferPricingRules.lean#L70), [`Canteen.ITA.TransferPricingRules.throughTiers`](../../Canteen/ITA/S247/TransferPricingRules.lean#L75), [`Canteen.ITA.TransferPricingRules.Revenue`](../../Canteen/ITA/S247/TransferPricingRules.lean#L80), [`Canteen.ITA.TransferPricingRules.grossRevenue`](../../Canteen/ITA/S247/TransferPricingRules.lean#L87), [`Canteen.ITA.TransferPricingRules.Carveout`](../../Canteen/ITA/S247/TransferPricingRules.lean#L91), [`Canteen.ITA.TransferPricingRules.Carveout.applies`](../../Canteen/ITA/S247/TransferPricingRules.lean#L99), [`Canteen.ITA.TransferPricingRules.withCarveouts`](../../Canteen/ITA/S247/TransferPricingRules.lean#L101), [`Canteen.ITA.TransferPricingRules.interestAfter`](../../Canteen/ITA/S247/TransferPricingRules.lean#L105), [`Canteen.ITA.TransferPricingRules.stillReached`](../../Canteen/ITA/S247/TransferPricingRules.lean#L111), [`Canteen.ITA.TransferPricingRules.share_le`](../../Canteen/ITA/S247/TransferPricingRules.lean#L119), [`Canteen.ITA.TransferPricingRules.inflate_nil`](../../Canteen/ITA/S247/TransferPricingRules.lean#L127), [`Canteen.ITA.TransferPricingRules.carveout_nil`](../../Canteen/ITA/S247/TransferPricingRules.lean#L132), [`Canteen.ITA.TransferPricingRules.interest_le`](../../Canteen/ITA/S247/TransferPricingRules.lean#L137), [`Canteen.ITA.TransferPricingRules.tiers_le`](../../Canteen/ITA/S247/TransferPricingRules.lean#L143), [`Canteen.ITA.TransferPricingRules.explain`](../../Canteen/ITA/S247/TransferPricingRules.lean#L153)

### R304. Foreign spin-offs

**Status:** proven · **Citation:** ITA 86.1 · **Uses:** R27, R65, R303

An eligible distribution is not income and 52(2) does not apply. It must be on all the taxpayer's common shares and consist solely of common shares of another corporation the distributor owned; for a non-prescribed distribution both corporations are US-resident, never Canadian, the class widely held and US-listed or SEC-registered, and US shareholders untaxed under the Code; for a prescribed one, the same in another treaty country; the distributor informs the Minister within six months and the taxpayer elects with its return. The original share's cost is split by value immediately after, the spin-off share taking the part moved; a dealer's spin-off share is not an inventory acquisition; and the Minister may reassess at any time if foreign tax-free status fails. Proven: the reduction never exceeds the cost, cost is conserved, an eligible distribution adds no income, and a once-Canadian corporation or a missing election rules it out.

**Lean:** [`Canteen.ITA.ForeignSpinOff.Distribution`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L41), [`Canteen.ITA.ForeignSpinOff.Distribution.paraC`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L68), [`Canteen.ITA.ForeignSpinOff.Distribution.paraD`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L72), [`Canteen.ITA.ForeignSpinOff.Distribution.informed`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L76), [`Canteen.ITA.ForeignSpinOff.Distribution.eligible`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L82), [`Canteen.ITA.ForeignSpinOff.included`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L86), [`Canteen.ITA.ForeignSpinOff.reduction`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L89), [`Canteen.ITA.ForeignSpinOff.allocate`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L93), [`Canteen.ITA.ForeignSpinOff.inventoryAcquisitions`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L98), [`Canteen.ITA.ForeignSpinOff.openReassessment`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L102), [`Canteen.ITA.ForeignSpinOff.reduction_le`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L112), [`Canteen.ITA.ForeignSpinOff.cost_conserved`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L118), [`Canteen.ITA.ForeignSpinOff.eligible_nil`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L122), [`Canteen.ITA.ForeignSpinOff.once_canadian`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L126), [`Canteen.ITA.ForeignSpinOff.no_election`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L130), [`Canteen.ITA.ForeignSpinOff.explain`](../../Canteen/ITA/S86_1/ForeignSpinOff.lean#L134)

### R305. Interest accrual, investment contracts, strip bonds, NISA Fund No. 2 and flipped property

**Status:** proven · **Citation:** ITA 12(2)-(4.1), (9.1), (10.1), (10.3), (10.4), (11) "anniversary day", "investment contract", (12)-(14) · **Uses:** R49, R151, R304

Corporations, partnerships and similar holders include interest on a debt obligation (other than income bonds and debentures, NISA and indexed debt obligations) as it accrues, or earlier when received or receivable, to the extent not included before; other holders include interest accrued on investment contracts to each anniversary day; neither applies to the part of a year an obligation is impaired with a 20(1)(l)(ii) deduction. The cost-recovery part of a strip bond's proceeds is not income; inducements paid to a member for a partnership's activities are the partnership's; NISA Fund No. 2 balances are deemed paid out before an acquisition of control; and a Canadian housing unit held under 365 days, absent a listed life event, is business inventory whose loss is nil. Proven: impaired obligations accrue nothing; received interest is always included by an annual accrual holder; income bonds never accrue; a year's holding is never a flip; and a flip's loss is nil.

**Lean:** [`Canteen.ITA.AccrualRules.Holder`](../../Canteen/ITA/S12/AccrualRules.lean#L48), [`Canteen.ITA.AccrualRules.Kind`](../../Canteen/ITA/S12/AccrualRules.lean#L56), [`Canteen.ITA.AccrualRules.excludedFrom3`](../../Canteen/ITA/S12/AccrualRules.lean#L68), [`Canteen.ITA.AccrualRules.investmentContract`](../../Canteen/ITA/S12/AccrualRules.lean#L73), [`Canteen.ITA.AccrualRules.anniversaries`](../../Canteen/ITA/S12/AccrualRules.lean#L78), [`Canteen.ITA.AccrualRules.Obligation`](../../Canteen/ITA/S12/AccrualRules.lean#L89), [`Canteen.ITA.AccrualRules.Obligation.inclusion`](../../Canteen/ITA/S12/AccrualRules.lean#L108), [`Canteen.ITA.AccrualRules.stripIncome`](../../Canteen/ITA/S12/AccrualRules.lean#L118), [`Canteen.ITA.AccrualRules.inducementRecipient`](../../Canteen/ITA/S12/AccrualRules.lean#L121), [`Canteen.ITA.AccrualRules.nisaPaidOut`](../../Canteen/ITA/S12/AccrualRules.lean#L125), [`Canteen.ITA.AccrualRules.LifeEvent`](../../Canteen/ITA/S12/AccrualRules.lean#L129), [`Canteen.ITA.AccrualRules.Flip`](../../Canteen/ITA/S12/AccrualRules.lean#L134), [`Canteen.ITA.AccrualRules.Flip.excused`](../../Canteen/ITA/S12/AccrualRules.lean#L147), [`Canteen.ITA.AccrualRules.Flip.flipped`](../../Canteen/ITA/S12/AccrualRules.lean#L154), [`Canteen.ITA.AccrualRules.Flip.businessResult`](../../Canteen/ITA/S12/AccrualRules.lean#L158), [`Canteen.ITA.AccrualRules.impaired_nil`](../../Canteen/ITA/S12/AccrualRules.lean#L163), [`Canteen.ITA.AccrualRules.received_included`](../../Canteen/ITA/S12/AccrualRules.lean#L167), [`Canteen.ITA.AccrualRules.income_bond`](../../Canteen/ITA/S12/AccrualRules.lean#L174), [`Canteen.ITA.AccrualRules.year_not_flip`](../../Canteen/ITA/S12/AccrualRules.lean#L178), [`Canteen.ITA.AccrualRules.flip_loss_nil`](../../Canteen/ITA/S12/AccrualRules.lean#L183), [`Canteen.ITA.AccrualRules.explain`](../../Canteen/ITA/S12/AccrualRules.lean#L189)

### R306. Lenders' reserves and bad debts

**Status:** proven · **Citation:** ITA 20(1)(l)(ii), (l.1), (p)(ii); 12(1)(d.1); 20(2.3), (2.4), (27), (30) · **Uses:** R77, R241, R305

A financial institution or lender deducts a reserve for impaired loans (its specified debt obligations, or loans made in the ordinary course of lending), not mark-to-market, of the percentage claimed of its prescribed reserve amount plus its specified percentage of the lesser of the reasonable non-sectoral reserves for the other impaired loans and 0.9 × its GAAP impairment allowance less the cumulative specified reserve adjustments (0.1 × carrying amount × effective rate × days impaired / 365). Insurers and lenders also deduct a credit risk reserve on guarantees and similar instruments of the lesser of a reasonable amount and 90% of GAAP, included back next year, and write off the uncollectible part of qualifying loans. A loan bought at fair market value from a related lender that made it in the ordinary course is deemed in the ordinary course. Proven: (D) never exceeds 90% of the GAAP allowance; mark-to-market property never counts; the credit risk reserve never exceeds 90% of GAAP; and a non-lender has no reserve.

**Lean:** [`Canteen.ITA.LendingReserves.Lender`](../../Canteen/ITA/S20/LendingReserves.lean#L41), [`Canteen.ITA.LendingReserves.Lender.qualifies`](../../Canteen/ITA/S20/LendingReserves.lean#L49), [`Canteen.ITA.LendingReserves.Loan`](../../Canteen/ITA/S20/LendingReserves.lean#L51), [`Canteen.ITA.LendingReserves.Loan.inOrdinaryCourse`](../../Canteen/ITA/S20/LendingReserves.lean#L75), [`Canteen.ITA.LendingReserves.eligible`](../../Canteen/ITA/S20/LendingReserves.lean#L78), [`Canteen.ITA.LendingReserves.Loan.adjustment`](../../Canteen/ITA/S20/LendingReserves.lean#L82), [`Canteen.ITA.LendingReserves.Year`](../../Canteen/ITA/S20/LendingReserves.lean#L87), [`Canteen.ITA.LendingReserves.Year.specifiedPct`](../../Canteen/ITA/S20/LendingReserves.lean#L101), [`Canteen.ITA.LendingReserves.Year.paraC`](../../Canteen/ITA/S20/LendingReserves.lean#L106), [`Canteen.ITA.LendingReserves.Year.impaired`](../../Canteen/ITA/S20/LendingReserves.lean#L111), [`Canteen.ITA.LendingReserves.Year.n`](../../Canteen/ITA/S20/LendingReserves.lean#L114), [`Canteen.ITA.LendingReserves.Year.capII`](../../Canteen/ITA/S20/LendingReserves.lean#L117), [`Canteen.ITA.LendingReserves.Year.paraD`](../../Canteen/ITA/S20/LendingReserves.lean#L120), [`Canteen.ITA.LendingReserves.Year.reserve`](../../Canteen/ITA/S20/LendingReserves.lean#L124), [`Canteen.ITA.LendingReserves.Year.uncollectible`](../../Canteen/ITA/S20/LendingReserves.lean#L127), [`Canteen.ITA.LendingReserves.creditRisk`](../../Canteen/ITA/S20/LendingReserves.lean#L131), [`Canteen.ITA.LendingReserves.reversal`](../../Canteen/ITA/S20/LendingReserves.lean#L139), [`Canteen.ITA.LendingReserves.paraD_le`](../../Canteen/ITA/S20/LendingReserves.lean#L142), [`Canteen.ITA.LendingReserves.mtm_out`](../../Canteen/ITA/S20/LendingReserves.lean#L155), [`Canteen.ITA.LendingReserves.creditRisk_le`](../../Canteen/ITA/S20/LendingReserves.lean#L159), [`Canteen.ITA.LendingReserves.nonlender_nil`](../../Canteen/ITA/S20/LendingReserves.lean#L169), [`Canteen.ITA.LendingReserves.explain`](../../Canteen/ITA/S20/LendingReserves.lean#L173)

### R307. Special bad debts, land mortgages, conventions, foreign taxes, terminal loss limits and assumed undertakings

**Status:** proven · **Citation:** ITA 20(1.1), (1.2), (4.1), (4.11), (5), (5.1), (9), (10), (12), (12.1), (13), (14.2), (16.1)-(16.3), (19), (20), (24), (25), (27.1), (28) · **Uses:** R24, R151, R174, R306

Bad debts for timber resource property proceeds are deductible, and for zero-emission vehicles to the lesser of the 13(7)(i)(ii) share of the amount owing and the capital cost less that share of what was realized. A seller of depreciable property who took a land mortgage and sells it at a loss deducts the shortfall, less any gain over capital cost (all of it for timber). 20(1)(cc) amounts may be spread over ten years; two conventions a year are deductible; foreign non-business-income tax and 126(4.1) foreign tax may be deducted within limits; the accrued interest on a transferred discounted obligation is computed; 20(16) terminal losses are barred for expensive cars, replaced 13(4.3) property and continuing Class 14.1, with fiscal-period timing for individuals; life insurance dispositions give a loss up to amounts included; a reasonable payment to assume an undertaking is deductible on a timely joint election, with no reserve; and rental income from a building not yet in use can be sheltered by CCA. Proven: the vehicle deduction never exceeds its capital cost; the mortgage deduction never exceeds the shortfall; the spread ends after ten years; expensive cars have no terminal loss; an elected assumption ends the reserve; and the building CCA never exceeds the rent.

**Lean:** [`Canteen.ITA.DeductionRules.timberBadDebt`](../../Canteen/ITA/S20/DeductionRules.lean#L58), [`Canteen.ITA.DeductionRules.zevProceeds`](../../Canteen/ITA/S20/DeductionRules.lean#L61), [`Canteen.ITA.DeductionRules.zevBadDebt`](../../Canteen/ITA/S20/DeductionRules.lean#L65), [`Canteen.ITA.DeductionRules.Mortgage`](../../Canteen/ITA/S20/DeductionRules.lean#L69), [`Canteen.ITA.DeductionRules.Mortgage.shortfall`](../../Canteen/ITA/S20/DeductionRules.lean#L81), [`Canteen.ITA.DeductionRules.Mortgage.deduction`](../../Canteen/ITA/S20/DeductionRules.lean#L84), [`Canteen.ITA.DeductionRules.spread`](../../Canteen/ITA/S20/DeductionRules.lean#L90), [`Canteen.ITA.DeductionRules.Convention`](../../Canteen/ITA/S20/DeductionRules.lean#L93), [`Canteen.ITA.DeductionRules.conventions`](../../Canteen/ITA/S20/DeductionRules.lean#L105), [`Canteen.ITA.DeductionRules.foreignTax12`](../../Canteen/ITA/S20/DeductionRules.lean#L109), [`Canteen.ITA.DeductionRules.foreignTax12_1`](../../Canteen/ITA/S20/DeductionRules.lean#L112), [`Canteen.ITA.DeductionRules.accruedOnTransfer`](../../Canteen/ITA/S20/DeductionRules.lean#L115), [`Canteen.ITA.DeductionRules.TerminalFacts`](../../Canteen/ITA/S20/DeductionRules.lean#L118), [`Canteen.ITA.DeductionRules.TerminalFacts.allowed`](../../Canteen/ITA/S20/DeductionRules.lean#L127), [`Canteen.ITA.DeductionRules.fiscalPeriodBasis`](../../Canteen/ITA/S20/DeductionRules.lean#L131), [`Canteen.ITA.DeductionRules.lifePolicyLoss`](../../Canteen/ITA/S20/DeductionRules.lean#L135), [`Canteen.ITA.DeductionRules.Assumption`](../../Canteen/ITA/S20/DeductionRules.lean#L138), [`Canteen.ITA.DeductionRules.Assumption.valid`](../../Canteen/ITA/S20/DeductionRules.lean#L147), [`Canteen.ITA.DeductionRules.Assumption.deduction`](../../Canteen/ITA/S20/DeductionRules.lean#L150), [`Canteen.ITA.DeductionRules.Assumption.reserveAllowed`](../../Canteen/ITA/S20/DeductionRules.lean#L153), [`Canteen.ITA.DeductionRules.buildingCca`](../../Canteen/ITA/S20/DeductionRules.lean#L156), [`Canteen.ITA.DeductionRules.zev_le`](../../Canteen/ITA/S20/DeductionRules.lean#L159), [`Canteen.ITA.DeductionRules.mortgage_le`](../../Canteen/ITA/S20/DeductionRules.lean#L163), [`Canteen.ITA.DeductionRules.spread_ends`](../../Canteen/ITA/S20/DeductionRules.lean#L171), [`Canteen.ITA.DeductionRules.car_no_loss`](../../Canteen/ITA/S20/DeductionRules.lean#L176), [`Canteen.ITA.DeductionRules.elected_no_reserve`](../../Canteen/ITA/S20/DeductionRules.lean#L180), [`Canteen.ITA.DeductionRules.building_le`](../../Canteen/ITA/S20/DeductionRules.lean#L184), [`Canteen.ITA.DeductionRules.explain`](../../Canteen/ITA/S20/DeductionRules.lean#L188)

### R308. Flow-through shares: the 36-month window, development expenses as exploration, prohibited relationships, filings and penalties

**Status:** proven · **Citation:** ITA 66(12.6001)-(12.602), (12.63), (12.67)-(12.702), (12.731)-(12.75) · **Uses:** R169, R170, R197, R307

Agreements from March 2018 through 2020 have 36 months to incur renounceable expenses. A corporation with at most $15,000,000 of taxable capital (its own and its associated corporations', for their last years ended more than 30 days before, with the allowance and amalgamation adjustments) could renounce qualifying development expenses as exploration expenses, net of assistance, overhead and prior renunciations, within the consideration, its cumulative development expense, and $1,000,000 a year for the associated group. Renunciations do not stand for expenses from an unrelated corporation, for (12.601) amounts to a trust, corporation or partnership with a prohibited relationship, or for re-renounced (12.62) development expenses. The selling instrument, renunciation, partnership allocation and assistance forms each have deadlines, and a missed one denies the expense or the flow-through; late filings and renunciations within 90 days (or with the Minister's leave) are saved by a penalty of ¼% of the amount, between $100 and $15,000. Proven: the penalty is at least $100 and at most $15,000; (12.601) renunciations never exceed $1,000,000 and are nil above $15,000,000 of taxable capital; unrelated corporations' expenses never pass on; and filings within 90 days with the penalty are saved.

**Lean:** [`Canteen.ITA.FlowThroughRules.windowMonths`](../../Canteen/ITA/S66/FlowThroughRules.lean#L58), [`Canteen.ITA.FlowThroughRules.Capital`](../../Canteen/ITA/S66/FlowThroughRules.lean#L63), [`Canteen.ITA.FlowThroughRules.Capital.amount`](../../Canteen/ITA/S66/FlowThroughRules.lean#L73), [`Canteen.ITA.FlowThroughRules.taxableCapitalAmount`](../../Canteen/ITA/S66/FlowThroughRules.lean#L79), [`Canteen.ITA.FlowThroughRules.CdeRenunciation`](../../Canteen/ITA/S66/FlowThroughRules.lean#L83), [`Canteen.ITA.FlowThroughRules.CdeRenunciation.effective`](../../Canteen/ITA/S66/FlowThroughRules.lean#L102), [`Canteen.ITA.FlowThroughRules.Investor`](../../Canteen/ITA/S66/FlowThroughRules.lean#L109), [`Canteen.ITA.FlowThroughRules.Investor.prohibited`](../../Canteen/ITA/S66/FlowThroughRules.lean#L120), [`Canteen.ITA.FlowThroughRules.Source`](../../Canteen/ITA/S66/FlowThroughRules.lean#L125), [`Canteen.ITA.FlowThroughRules.standing`](../../Canteen/ITA/S66/FlowThroughRules.lean#L137), [`Canteen.ITA.FlowThroughRules.Document`](../../Canteen/ITA/S66/FlowThroughRules.lean#L145), [`Canteen.ITA.FlowThroughRules.Document.dueMonth`](../../Canteen/ITA/S66/FlowThroughRules.lean#L157), [`Canteen.ITA.FlowThroughRules.penalty`](../../Canteen/ITA/S66/FlowThroughRules.lean#L164), [`Canteen.ITA.FlowThroughRules.lateOk`](../../Canteen/ITA/S66/FlowThroughRules.lean#L167), [`Canteen.ITA.FlowThroughRules.afterFiling`](../../Canteen/ITA/S66/FlowThroughRules.lean#L171), [`Canteen.ITA.FlowThroughRules.lookbackTestYear`](../../Canteen/ITA/S66/FlowThroughRules.lean#L175), [`Canteen.ITA.FlowThroughRules.penalty_ge`](../../Canteen/ITA/S66/FlowThroughRules.lean#L181), [`Canteen.ITA.FlowThroughRules.penalty_le`](../../Canteen/ITA/S66/FlowThroughRules.lean#L183), [`Canteen.ITA.FlowThroughRules.cde_le_million`](../../Canteen/ITA/S66/FlowThroughRules.lean#L185), [`Canteen.ITA.FlowThroughRules.large_nil`](../../Canteen/ITA/S66/FlowThroughRules.lean#L192), [`Canteen.ITA.FlowThroughRules.unrelated_out`](../../Canteen/ITA/S66/FlowThroughRules.lean#L197), [`Canteen.ITA.FlowThroughRules.within_90`](../../Canteen/ITA/S66/FlowThroughRules.lean#L200), [`Canteen.ITA.FlowThroughRules.explain`](../../Canteen/ITA/S66/FlowThroughRules.lean#L204)

### R309. Resource pool adjustments: receivables, unitizations, foreign recoveries, short years, the offset designation and partnership timing

**Status:** proven · **Citation:** ITA 66(12.1)-(12.5), (13), (13.1), (14.2)-(14.6), (16)-(21) · **Uses:** R169, R170, R308

Amounts receivable for property or services whose cost was primarily exploration or development expense reduce the matching pool; unitization payments reduce the recipient's pool and are the payer's expense; foreign recoveries reduce foreign exploration and development expenses, any excess (less amounts designated to a country's pools) being income; a partnership's receivables are its members'. An outlay is deducted under one provision only; rate-based limits are prorated in short years; a corporation may designate up to 30% of its prescribed development expense into its cumulative offset account; late or amended designations cost the lesser of ¼% per month and $100 per month, at most $8,000. A partnership is a person for flow-through purposes, is not at arm's length with a corporation whose look-back expense returns to it, and its members incur their shares at the fiscal period end; renunciations must also work on real timing; and lithium brine wells are mines. Proven: share consideration moves nothing; the designation never exceeds 30% of prescribed development expense; the penalty never exceeds $8,000; short years never raise a limit; and income clears the foreign pool.

**Lean:** [`Canteen.ITA.ResourceAdjustments.Pool`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L50), [`Canteen.ITA.ResourceAdjustments.Receivable`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L58), [`Canteen.ITA.ResourceAdjustments.Receivable.toPool`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L69), [`Canteen.ITA.ResourceAdjustments.payerExpense`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L77), [`Canteen.ITA.ResourceAdjustments.ForeignRecovery`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L81), [`Canteen.ITA.ResourceAdjustments.ForeignRecovery.income`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L90), [`Canteen.ITA.ResourceAdjustments.ForeignRecovery.remaining`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L93), [`Canteen.ITA.ResourceAdjustments.ForeignRecovery.toCountry`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L97), [`Canteen.ITA.ResourceAdjustments.memberShare`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L100), [`Canteen.ITA.ResourceAdjustments.shortYear`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L103), [`Canteen.ITA.ResourceAdjustments.Offset`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L106), [`Canteen.ITA.ResourceAdjustments.Offset.room`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L116), [`Canteen.ITA.ResourceAdjustments.Offset.designate`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L121), [`Canteen.ITA.ResourceAdjustments.designationPenalty`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L124), [`Canteen.ITA.ResourceAdjustments.armsLength17`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L128), [`Canteen.ITA.ResourceAdjustments.incurredOn`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L132), [`Canteen.ITA.ResourceAdjustments.mayRenounce`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L135), [`Canteen.ITA.ResourceAdjustments.mines`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L138), [`Canteen.ITA.ResourceAdjustments.share_none`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L142), [`Canteen.ITA.ResourceAdjustments.designate_le`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L146), [`Canteen.ITA.ResourceAdjustments.penalty_le`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L153), [`Canteen.ITA.ResourceAdjustments.short_le`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L157), [`Canteen.ITA.ResourceAdjustments.income_clears`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L163), [`Canteen.ITA.ResourceAdjustments.explain`](../../Canteen/ITA/S66/ResourceAdjustments.lean#L167)

### R310. Wells reclassified, partners' pool amounts, and shares issued for resource expenses: cost and paid-up capital

**Status:** proven · **Citation:** ITA 66.1(6.1)-(10), 66.2(5.1)-(8), 66.21(2), (5), 66.3, 66.4(5.1)-(7), 66.5 · **Uses:** R169, R170, R309

On a first discovery, 24 months without production, or abandonment of a dry well, the well's renounced, unitized and earlier own development expenses (not restricted, nor, for a discovery, recent ones) less assistance become exploration expense; a well certificate is void on early production or misinformation. A partner's share of the partnership's pool amounts is its own for its year containing the partnership's year end (or a 115(4) deemed year end). Shares acquired for resource expenses, and flow-through shares, cost nil; the issuer's paid-up capital is ground by the increase less the excess of the consideration over half the expenses, with an add-back for the extra deemed dividends the grind causes. The pre-1995 cumulative offset account deduction is limited after an acquisition of control. Proven: the grind never exceeds the increase; a share sold for at most half the expenses is fully ground; flow-through shares cost nil; restricted expenses never move; and the offset deduction never exceeds the claim.

**Lean:** [`Canteen.ITA.ResourcePoolRules.WellEvent`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L44), [`Canteen.ITA.ResourcePoolRules.WellExpense`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L54), [`Canteen.ITA.ResourcePoolRules.WellExpense.late`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L63), [`Canteen.ITA.ResourcePoolRules.reclassified`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L67), [`Canteen.ITA.ResourcePoolRules.certificateStands`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L73), [`Canteen.ITA.ResourcePoolRules.attributedYear`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L76), [`Canteen.ITA.ResourcePoolRules.memberShare`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L80), [`Canteen.ITA.ResourcePoolRules.pre1980Arrangement`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L83), [`Canteen.ITA.ResourcePoolRules.ShareTreatment`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L86), [`Canteen.ITA.ResourcePoolRules.acquired`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L92), [`Canteen.ITA.ResourcePoolRules.grind`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L94), [`Canteen.ITA.ResourcePoolRules.addBack`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L97), [`Canteen.ITA.ResourcePoolRules.pucAfter`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L100), [`Canteen.ITA.ResourcePoolRules.offsetDeduction`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L105), [`Canteen.ITA.ResourcePoolRules.grind_le`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L113), [`Canteen.ITA.ResourcePoolRules.full_grind`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L116), [`Canteen.ITA.ResourcePoolRules.nil_cost`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L122), [`Canteen.ITA.ResourcePoolRules.restricted_out`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L125), [`Canteen.ITA.ResourcePoolRules.offset_le`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L130), [`Canteen.ITA.ResourcePoolRules.explain`](../../Canteen/ITA/S66/ResourcePoolRules.lean#L136)

### R311. The logging tax credit, the 20-year carry-forward, expenditure limit association, and qualified property rules

**Status:** proven · **Citation:** ITA 127(1), (2), (9.01), (9.02), (10), (10.22), (10.23), (10.31), (11), (11.2)-(11.4), (36) · **Uses:** R166, R206, R310

A taxpayer deducts, for each province, the lesser of 2/3 of the provincial logging tax and 6⅔% of its logging income there, in total at most 6⅔% of its adjusted taxable income. Investment tax credits carry forward 10 years, plus one for each year beyond 11 ended after 1997, up to 20. CCPCs associated only through 256(1.2)(a) with differing shareholders are unassociated for the expenditure limit if the Minister is satisfied; a standalone CCPC may elect the revenue-based limit. Qualified property excludes non-manufacturing activities and counts only once available for use; and an apprentice working for related employers counts only for the one they designate. Proven: the logging credit is capped; the carry-forward never exceeds 20 years and is 10 for taxpayers with at most 11 post-1997 years; the Minister's satisfaction is required; and undesignated apprentice wages are nil.

**Lean:** [`Canteen.ITA.CreditRules.Logging`](../../Canteen/ITA/S127/CreditRules.lean#L43), [`Canteen.ITA.CreditRules.Logging.credit`](../../Canteen/ITA/S127/CreditRules.lean#L50), [`Canteen.ITA.CreditRules.loggingCredit`](../../Canteen/ITA/S127/CreditRules.lean#L53), [`Canteen.ITA.CreditRules.carryForward`](../../Canteen/ITA/S127/CreditRules.lean#L57), [`Canteen.ITA.CreditRules.Pair`](../../Canteen/ITA/S127/CreditRules.lean#L60), [`Canteen.ITA.CreditRules.Pair.unassociated`](../../Canteen/ITA/S127/CreditRules.lean#L74), [`Canteen.ITA.CreditRules.revenueElection`](../../Canteen/ITA/S127/CreditRules.lean#L77), [`Canteen.ITA.CreditRules.Activity`](../../Canteen/ITA/S127/CreditRules.lean#L81), [`Canteen.ITA.CreditRules.Activity.qualifies`](../../Canteen/ITA/S127/CreditRules.lean#L96), [`Canteen.ITA.CreditRules.acquiredFor127`](../../Canteen/ITA/S127/CreditRules.lean#L100), [`Canteen.ITA.CreditRules.apprenticeWages`](../../Canteen/ITA/S127/CreditRules.lean#L103), [`Canteen.ITA.CreditRules.logging_le`](../../Canteen/ITA/S127/CreditRules.lean#L112), [`Canteen.ITA.CreditRules.carry_le`](../../Canteen/ITA/S127/CreditRules.lean#L115), [`Canteen.ITA.CreditRules.carry_ten`](../../Canteen/ITA/S127/CreditRules.lean#L118), [`Canteen.ITA.CreditRules.minister_needed`](../../Canteen/ITA/S127/CreditRules.lean#L122), [`Canteen.ITA.CreditRules.undesignated_nil`](../../Canteen/ITA/S127/CreditRules.lean#L126), [`Canteen.ITA.CreditRules.explain`](../../Canteen/ITA/S127/CreditRules.lean#L130)

### R312. Carrying debt-forgiveness reductions of adjusted cost base over to a transferee

**Status:** proven · **Citation:** ITA 53(1.1), (1.2), (4)-(6) · **Uses:** R137, R311

A pre-1974 section 85 transfer for non-share consideration is a contribution of capital of the agreed amount less the consideration's value; flow-through entity interests all worth nil are worth $1 each. Where a specified property whose adjusted cost base was reduced under 53(2)(g.1) passes by a listed rollover, to a non-arm's length transferee, or on an amalgamation, the reductions (less the vendor's gain) are carried over to the transferee, deducted and added back so its base keeps the record. Proven: the carry-over never exceeds the vendor's reductions; arm's length sales carry nothing; a vendor gain at least the reductions absorbs them; and nil values become $1 each.

**Lean:** [`Canteen.ITA.ForgivenBaseCarryover.contribution`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L32), [`Canteen.ITA.ForgivenBaseCarryover.valueEach`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L36), [`Canteen.ITA.ForgivenBaseCarryover.Route`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L40), [`Canteen.ITA.ForgivenBaseCarryover.Transfer`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L51), [`Canteen.ITA.ForgivenBaseCarryover.Transfer.carried`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L62), [`Canteen.ITA.ForgivenBaseCarryover.Transfer.transfereeBase`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L71), [`Canteen.ITA.ForgivenBaseCarryover.carried_le`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L75), [`Canteen.ITA.ForgivenBaseCarryover.arms_length_nil`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L79), [`Canteen.ITA.ForgivenBaseCarryover.gain_absorbs`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L83), [`Canteen.ITA.ForgivenBaseCarryover.nil_to_dollar`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L87), [`Canteen.ITA.ForgivenBaseCarryover.explain`](../../Canteen/ITA/S53/ForgivenBaseCarryover.lean#L96)

### R313. The branch interest tax on authorized foreign banks

**Status:** proven · **Citation:** ITA 218.2 · **Uses:** R49, R82, R312

An authorized foreign bank pays 25% (or the treaty's rate for this Part, or else its rate on related-party interest) on 15% of the interest it deducted under 20.2 beyond interest on its liabilities to others, unless its treaty country imposes nothing similar on Canadian banks. Proven: a branch funded only by outside borrowing has no taxable interest expense; reciprocity exempts; and without a treaty the rate is 25%.

**Lean:** [`Canteen.ITA.BranchInterestTax.Treaty`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L24), [`Canteen.ITA.BranchInterestTax.Bank`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L34), [`Canteen.ITA.BranchInterestTax.Bank.taxableInterestExpense`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L42), [`Canteen.ITA.BranchInterestTax.Bank.rateBp`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L45), [`Canteen.ITA.BranchInterestTax.Bank.tax`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L54), [`Canteen.ITA.BranchInterestTax.external_nil`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L60), [`Canteen.ITA.BranchInterestTax.reciprocal_nil`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L65), [`Canteen.ITA.BranchInterestTax.no_treaty_25`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L69), [`Canteen.ITA.BranchInterestTax.explain`](../../Canteen/ITA/S218_2/BranchInterestTax.lean#L73)

### R314. Foreign affiliate dumping, the rest: investments, pertinent loans, cross-border classes, paid-up capital reinstatement and the exceptions' limits

**Status:** proven · **Citation:** ITA 212.3(4)-(6), (7.1)-(15), (18.1)-(26) · **Uses:** R171, R172, R292, R313

An investment is a share acquisition, capital contribution, non-ordinary-course loan or debt purchase (not a pertinent loan), an extension, an indirect acquisition through a Canadian corporation more than 75% in foreign affiliate shares, or an option on any of these. A pertinent loan needs a timely joint election (late within three years with a $100-a-month penalty). Cross-border classes are those a parent-side non-resident holds with at most 30% held by non-arm's length Canadians, absent stuffing; the dividend time is when the parent controls, at most a year later. Paid-up capital ground under (2)(b) and (7) is reinstated for extra deemed dividends and for later returns. The (16) and (18) exceptions are lost for non-participating shares, pertinent loan repayments and engineered relationships; (16) and (24) do not protect property used in dumping; and partnerships and trusts are looked through. Proven: ordinary course amounts and indirect acquisitions at most 75% in affiliates are not investments; elections over three years late are never saved; both reinstatements are bounded by the grinds not yet reinstated; repaying a pertinent loan removes (18); the amount caught never exceeds the investment; and a class more than 30% Canadian-held is not cross-border.

**Lean:** [`Canteen.ITA.DumpingRules.Transaction`](../../Canteen/ITA/S212_3/DumpingRules.lean#L71), [`Canteen.ITA.DumpingRules.Transaction.isInvestment`](../../Canteen/ITA/S212_3/DumpingRules.lean#L88), [`Canteen.ITA.DumpingRules.Pertinent`](../../Canteen/ITA/S212_3/DumpingRules.lean#L97), [`Canteen.ITA.DumpingRules.lateElectionOk`](../../Canteen/ITA/S212_3/DumpingRules.lean#L107), [`Canteen.ITA.DumpingRules.electionPenalty`](../../Canteen/ITA/S212_3/DumpingRules.lean#L111), [`Canteen.ITA.DumpingRules.Pertinent.holds`](../../Canteen/ITA/S212_3/DumpingRules.lean#L114), [`Canteen.ITA.DumpingRules.extensionAmount`](../../Canteen/ITA/S212_3/DumpingRules.lean#L120), [`Canteen.ITA.DumpingRules.secondInvestmentA`](../../Canteen/ITA/S212_3/DumpingRules.lean#L123), [`Canteen.ITA.DumpingRules.dividendTime`](../../Canteen/ITA/S212_3/DumpingRules.lean#L127), [`Canteen.ITA.DumpingRules.ShareClass`](../../Canteen/ITA/S212_3/DumpingRules.lean#L134), [`Canteen.ITA.DumpingRules.ShareClass.crossBorder`](../../Canteen/ITA/S212_3/DumpingRules.lean#L145), [`Canteen.ITA.DumpingRules.qualifyingSubstitute`](../../Canteen/ITA/S212_3/DumpingRules.lean#L147), [`Canteen.ITA.DumpingRules.sevenOff`](../../Canteen/ITA/S212_3/DumpingRules.lean#L151), [`Canteen.ITA.DumpingRules.reinstate8`](../../Canteen/ITA/S212_3/DumpingRules.lean#L155), [`Canteen.ITA.DumpingRules.reinstate9`](../../Canteen/ITA/S212_3/DumpingRules.lean#L158), [`Canteen.ITA.DumpingRules.distributionShare`](../../Canteen/ITA/S212_3/DumpingRules.lean#L162), [`Canteen.ITA.DumpingRules.shareOfReturn`](../../Canteen/ITA/S212_3/DumpingRules.lean#L165), [`Canteen.ITA.DumpingRules.Exceptions`](../../Canteen/ITA/S212_3/DumpingRules.lean#L168), [`Canteen.ITA.DumpingRules.Exceptions.sixteen`](../../Canteen/ITA/S212_3/DumpingRules.lean#L187), [`Canteen.ITA.DumpingRules.Exceptions.eighteen`](../../Canteen/ITA/S212_3/DumpingRules.lean#L190), [`Canteen.ITA.DumpingRules.dumpedAmount`](../../Canteen/ITA/S212_3/DumpingRules.lean#L194), [`Canteen.ITA.DumpingRules.assumedDebtAmount`](../../Canteen/ITA/S212_3/DumpingRules.lean#L200), [`Canteen.ITA.DumpingRules.memberShare`](../../Canteen/ITA/S212_3/DumpingRules.lean#L203), [`Canteen.ITA.DumpingRules.trustShares`](../../Canteen/ITA/S212_3/DumpingRules.lean#L206), [`Canteen.ITA.DumpingRules.ordinary_course_out`](../../Canteen/ITA/S212_3/DumpingRules.lean#L212), [`Canteen.ITA.DumpingRules.below_75`](../../Canteen/ITA/S212_3/DumpingRules.lean#L216), [`Canteen.ITA.DumpingRules.too_late`](../../Canteen/ITA/S212_3/DumpingRules.lean#L221), [`Canteen.ITA.DumpingRules.reinstate8_le`](../../Canteen/ITA/S212_3/DumpingRules.lean#L227), [`Canteen.ITA.DumpingRules.reinstate9_le`](../../Canteen/ITA/S212_3/DumpingRules.lean#L230), [`Canteen.ITA.DumpingRules.repayment_no18`](../../Canteen/ITA/S212_3/DumpingRules.lean#L233), [`Canteen.ITA.DumpingRules.caught_le`](../../Canteen/ITA/S212_3/DumpingRules.lean#L237), [`Canteen.ITA.DumpingRules.over_30`](../../Canteen/ITA/S212_3/DumpingRules.lean#L245), [`Canteen.ITA.DumpingRules.explain`](../../Canteen/ITA/S212_3/DumpingRules.lean#L250)

### R315. Straddle losses deferred

**Status:** proven · **Citation:** ITA 18(17)-(23) · **Uses:** R194, R250, R314

A loss on disposing of a position (shares, interests, commodities, currency, derivatives, qualifying debts and related obligations) held on income account, by a taxpayer other than a financial institution or mutual fund, is deferred to the extent of the unrecognized profit at the year end on its offsetting and successor positions (less their unrecognized losses and earlier chain losses), and released as that profit is recognized, unless the position hedges the holder's own production, the offsetting position is kept 30 days unhedged, or there is no tax purpose; correlated positions held for tax are offsetting; and a connected person's later-year profit stays unrecognized for its days after the transferor's year. Proven: the deferral never exceeds the loss; in the year of disposition the deduction and deferral add up to the loss; with no unrecognized profit the whole loss is deducted; and positions without a tax purpose, or on capital account, are outside.

**Lean:** [`Canteen.ITA.StraddleLosses.Kind`](../../Canteen/ITA/S18/StraddleLosses.lean#L44), [`Canteen.ITA.StraddleLosses.Kind.counts`](../../Canteen/ITA/S18/StraddleLosses.lean#L59), [`Canteen.ITA.StraddleLosses.isPosition`](../../Canteen/ITA/S18/StraddleLosses.lean#L63), [`Canteen.ITA.StraddleLosses.Offset`](../../Canteen/ITA/S18/StraddleLosses.lean#L66), [`Canteen.ITA.StraddleLosses.Offset.holds`](../../Canteen/ITA/S18/StraddleLosses.lean#L78), [`Canteen.ITA.StraddleLosses.successor`](../../Canteen/ITA/S18/StraddleLosses.lean#L81), [`Canteen.ITA.StraddleLosses.Disposition`](../../Canteen/ITA/S18/StraddleLosses.lean#L85), [`Canteen.ITA.StraddleLosses.Disposition.deferred`](../../Canteen/ITA/S18/StraddleLosses.lean#L99), [`Canteen.ITA.StraddleLosses.YearEnd`](../../Canteen/ITA/S18/StraddleLosses.lean#L103), [`Canteen.ITA.StraddleLosses.deferredAt`](../../Canteen/ITA/S18/StraddleLosses.lean#L113), [`Canteen.ITA.StraddleLosses.schedule`](../../Canteen/ITA/S18/StraddleLosses.lean#L116), [`Canteen.ITA.StraddleLosses.stillUnrecognized`](../../Canteen/ITA/S18/StraddleLosses.lean#L127), [`Canteen.ITA.StraddleLosses.deferred_le`](../../Canteen/ITA/S18/StraddleLosses.lean#L131), [`Canteen.ITA.StraddleLosses.first_year`](../../Canteen/ITA/S18/StraddleLosses.lean#L136), [`Canteen.ITA.StraddleLosses.no_profit`](../../Canteen/ITA/S18/StraddleLosses.lean#L141), [`Canteen.ITA.StraddleLosses.no_purpose`](../../Canteen/ITA/S18/StraddleLosses.lean#L146), [`Canteen.ITA.StraddleLosses.capital_out`](../../Canteen/ITA/S18/StraddleLosses.lean#L150), [`Canteen.ITA.StraddleLosses.explain`](../../Canteen/ITA/S18/StraddleLosses.lean#L154)

### R316. Prepaid interest of corporations, partnerships and trusts

**Status:** proven · **Citation:** ITA 18(9.2)-(9.8) · **Uses:** R49, R137, R315

A corporation's, partnership's or trust's interest for a year is the lesser of reasonable interest on the principal reduced by interest prepaid for later periods and by earlier years' undeducted interest, and the cumulative interest payable not yet deemed; prepayments and rate-reduction payments are interest of the periods they cover; on a settlement the undeducted excess reduces the principal for section 79 and the forgiven amount; and a prepayment beyond the present value of the interest it covers is a prepayment penalty. Proven: total deemed interest never exceeds total interest payable, and a prepayment at no more than present value has no penalty part.

**Lean:** [`Canteen.ITA.PrepaidInterest.Year`](../../Canteen/ITA/S18/PrepaidInterest.lean#L31), [`Canteen.ITA.PrepaidInterest.paraA`](../../Canteen/ITA/S18/PrepaidInterest.lean#L42), [`Canteen.ITA.PrepaidInterest.run`](../../Canteen/ITA/S18/PrepaidInterest.lean#L46), [`Canteen.ITA.PrepaidInterest.deemed`](../../Canteen/ITA/S18/PrepaidInterest.lean#L53), [`Canteen.ITA.PrepaidInterest.excessAmount`](../../Canteen/ITA/S18/PrepaidInterest.lean#L56), [`Canteen.ITA.PrepaidInterest.principalFor79`](../../Canteen/ITA/S18/PrepaidInterest.lean#L61), [`Canteen.ITA.PrepaidInterest.presentValue`](../../Canteen/ITA/S18/PrepaidInterest.lean#L64), [`Canteen.ITA.PrepaidInterest.overpayment`](../../Canteen/ITA/S18/PrepaidInterest.lean#L67), [`Canteen.ITA.PrepaidInterest.total_le`](../../Canteen/ITA/S18/PrepaidInterest.lean#L72), [`Canteen.ITA.PrepaidInterest.deemed_le`](../../Canteen/ITA/S18/PrepaidInterest.lean#L83), [`Canteen.ITA.PrepaidInterest.fair_prepayment`](../../Canteen/ITA/S18/PrepaidInterest.lean#L89), [`Canteen.ITA.PrepaidInterest.explain`](../../Canteen/ITA/S18/PrepaidInterest.lean#L93)

### R317. Foreign share-for-share exchanges and SIFT wind-up exchanges

**Status:** proven · **Citation:** ITA 85.1(2.2), (4.1), (4.2), (5)-(8) · **Uses:** R184, R316

A resident's exchange of foreign-affiliate-eligible capital property shares of one foreign corporation for shares of another foreign corporation is at the vendor's cost, unless the vendor and the acquirer do not deal at arm's length, the vendor controls the acquirer afterwards, other consideration is received, or the vendor elects out; taxable Canadian property status carries for 60 months; partnership members and trusts in a plan of arrangement are looked through; and on a SIFT wind-up exchange of units for shares of a taxable Canadian corporation the unitholder disposes at cost amount, the corporation's cost is the contributions net of returns, and paid-up capital is ground by the excess of its increase over that amount. Proven: an exchange with no particulars rolls, boot breaks the roll, and the grind never exceeds the class's paid-up capital increase.

**Lean:** [`Canteen.ITA.ForeignShareExchange.throughTrust`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L39), [`Canteen.ITA.ForeignShareExchange.armsLengthMembers`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L43), [`Canteen.ITA.ForeignShareExchange.nonArmsNonResident`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L46), [`Canteen.ITA.ForeignShareExchange.Particular`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L51), [`Canteen.ITA.ForeignShareExchange.Exchange`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L61), [`Canteen.ITA.ForeignShareExchange.SiftUnit`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L91), [`Canteen.ITA.ForeignShareExchange.siftGrind`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L114), [`Canteen.ITA.ForeignShareExchange.siftApplies`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L117), [`Canteen.ITA.ForeignShareExchange.rolls_nil`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L121), [`Canteen.ITA.ForeignShareExchange.boot_breaks`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L124), [`Canteen.ITA.ForeignShareExchange.grind_le`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L127), [`Canteen.ITA.ForeignShareExchange.cost_le`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L133), [`Canteen.ITA.ForeignShareExchange.explain`](../../Canteen/ITA/S85_1/ForeignShareExchange.lean#L136)

### R318. Corporations becoming resident: immigration dividends and paid-up capital

**Status:** proven · **Citation:** ITA 128.1(1)(a), (c.1)-(c.3), (1.1)-(3) · **Uses:** R86, R216, R317

A corporation becoming resident in Canada has a year-end, is deemed to receive a dividend on shares of Canadian corporations equal to their value over paid-up capital (and the accrued gain on unprotected taxable Canadian property), looking through trusts and partnerships; each class's paid-up capital is brought down to, or on election up to, its share by value of the net cost of the corporation's property, an increase being a dividend to its holders, and later corrected for 84(3) dividends; and, when controlled by a non-resident parent, its paid-up capital is ground by the value of foreign affiliates it brings in, any excess being a Part XIII dividend to the parents. Proven: a negative adjustment, or any adjustment with the election, leaves the class at its share of net cost; and the affiliates' value is exactly split between the grind and the dividend.

**Lean:** [`Canteen.ITA.CorporateImmigration.yearEnds`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L42), [`Canteen.ITA.CorporateImmigration.trustDisposes`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L45), [`Canteen.ITA.CorporateImmigration.CanadianShare`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L51), [`Canteen.ITA.CorporateImmigration.throughConduit`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L66), [`Canteen.ITA.CorporateImmigration.ShareClass`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L72), [`Canteen.ITA.CorporateImmigration.Immigrant`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L78), [`Canteen.ITA.CorporateImmigration.Correction`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L130), [`Canteen.ITA.CorporateImmigration.Pushdown`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L160), [`Canteen.ITA.CorporateImmigration.down_to_target`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L118), [`Canteen.ITA.CorporateImmigration.elected_target`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L124), [`Canteen.ITA.CorporateImmigration.grind_plus_dividend`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L185), [`Canteen.ITA.CorporateImmigration.grind_le_puc`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L191), [`Canteen.ITA.CorporateImmigration.explain`](../../Canteen/ITA/S128_1/CorporateImmigration.lean#L196)

### R319. Thin capitalization of non-residents and trusts; benefit plans abroad; borrowing for registered plans

**Status:** proven · **Citation:** ITA 18(5.2)-(5.4), (10), (11) · **Uses:** R288, R318

A non-resident is a specified shareholder or beneficiary of itself; its equity amount counts property partly used in its Canadian business in proportion to that use and a partner's share of partnership property by its share of the partnership's debts; a resident trust may designate interest to a non-resident, to the extent denied by 18(4) or included under 12(1)(l.1), as trust income paid to a beneficiary; contributions to employee benefit plans for non-resident employees working abroad or for recent arrivals with non-resident custodians escape 18(1)(o); and interest on money borrowed for registered plans and similar accounts is not deductible. Proven: the counted cost never exceeds the cost, and the designation never exceeds the denied and included interest.

**Lean:** [`Canteen.ITA.ThinCapAttribution.specified`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L34), [`Canteen.ITA.ThinCapAttribution.Property`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L39), [`Canteen.ITA.ThinCapAttribution.partnershipShare`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L50), [`Canteen.ITA.ThinCapAttribution.equityAmount`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L54), [`Canteen.ITA.ThinCapAttribution.businessCost_le`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L61), [`Canteen.ITA.ThinCapAttribution.share_le`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L66), [`Canteen.ITA.ThinCapAttribution.designable`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L73), [`Canteen.ITA.ThinCapAttribution.designate`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L77), [`Canteen.ITA.ThinCapAttribution.designate_le`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L79), [`Canteen.ITA.ThinCapAttribution.Contribution`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L84), [`Canteen.ITA.ThinCapAttribution.Use`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L105), [`Canteen.ITA.ThinCapAttribution.interestAllowed`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L117), [`Canteen.ITA.ThinCapAttribution.tfsa_blocked`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L124), [`Canteen.ITA.ThinCapAttribution.explain`](../../Canteen/ITA/S18/ThinCapAttribution.lean#L126)

### R320. Excess capacity after a loss restriction event, farm losses used elsewhere, non-residents' losses

**Status:** proven · **Citation:** ITA 111(5.01), (6), (7), (9), (11) · **Uses:** R71, R109, R144, R319

After a loss restriction event, any taxpayer's cumulative unused excess capacity ignores the subject's excess, absorbed and transferred capacity of years ending before; a farm loss added to land's cost on its sale or used under section 101 is not a loss; a non-resident's losses are computed from its Canadian employment, non-treaty-protected Canadian businesses and taxable Canadian property, and 115(1)(a) income only (for the non-resident part of a section 114 year); and a partner shares a partnership's fuel tax rebate by income. Proven: the subject's own earlier capacity is wiped out, a farm loss never grows, and foreign losses never count.

**Lean:** [`Canteen.ITA.LossRules.Capacity`](../../Canteen/ITA/S111/LossRules.lean#L34), [`Canteen.ITA.LossRules.cumulative`](../../Canteen/ITA/S111/LossRules.lean#L47), [`Canteen.ITA.LossRules.plain`](../../Canteen/ITA/S111/LossRules.lean#L52), [`Canteen.ITA.LossRules.wiped`](../../Canteen/ITA/S111/LossRules.lean#L55), [`Canteen.ITA.LossRules.farmLossRemaining`](../../Canteen/ITA/S111/LossRules.lean#L62), [`Canteen.ITA.LossRules.farm_le`](../../Canteen/ITA/S111/LossRules.lean#L65), [`Canteen.ITA.LossRules.Source`](../../Canteen/ITA/S111/LossRules.lean#L70), [`Canteen.ITA.LossRules.Item`](../../Canteen/ITA/S111/LossRules.lean#L87), [`Canteen.ITA.LossRules.nonResidentLoss`](../../Canteen/ITA/S111/LossRules.lean#L98), [`Canteen.ITA.LossRules.foreign_ignored`](../../Canteen/ITA/S111/LossRules.lean#L103), [`Canteen.ITA.LossRules.rebateShare`](../../Canteen/ITA/S111/LossRules.lean#L108), [`Canteen.ITA.LossRules.explain`](../../Canteen/ITA/S111/LossRules.lean#L112)

### R321. Tax on repurchases of equity

**Status:** proven · **Citation:** ITA 183.3, 183.4 · **Uses:** R263, R270, R320

A covered entity (a listed resident corporation other than a mutual fund corporation, a REIT, or a SIFT or SIFT-like trust or partnership) pays 2% of the fair market value of equity, other than substantive debt, it (or a specified affiliate, other than a dealer acting as agent or an employee plan) redeems, acquires or cancels in the year outside reorganization transactions, plus the non-equity part of share-exchange and amalgamation reorganizations, less equity issued in qualifying issuances for cash, to employees or for active business property; nothing if the gross is under $1,000,000 (prorated for short years); transactions whose primary purpose is to reduce the base are counted anyway. Proven: below the threshold or not covered, no tax; never more than 2% of the gross; a buyback matched by qualifying issuances is untaxed.

**Lean:** [`Canteen.ITA.RepurchaseTax.Kind`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L48), [`Canteen.ITA.RepurchaseTax.covered`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L58), [`Canteen.ITA.RepurchaseTax.substantiveDebt`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L61), [`Canteen.ITA.RepurchaseTax.specifiedAffiliate`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L65), [`Canteen.ITA.RepurchaseTax.Reorg`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L70), [`Canteen.ITA.RepurchaseTax.Acquirer`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L77), [`Canteen.ITA.RepurchaseTax.Buyback`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L91), [`Canteen.ITA.RepurchaseTax.Issue`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L115), [`Canteen.ITA.RepurchaseTax.Issuance`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L128), [`Canteen.ITA.RepurchaseTax.Year`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L140), [`Canteen.ITA.RepurchaseTax.below_threshold`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L161), [`Canteen.ITA.RepurchaseTax.not_covered`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L164), [`Canteen.ITA.RepurchaseTax.tax_le`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L170), [`Canteen.ITA.RepurchaseTax.matched`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L176), [`Canteen.ITA.RepurchaseTax.returnDays`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L187), [`Canteen.ITA.RepurchaseTax.explain`](../../Canteen/ITA/S183_3/RepurchaseTax.lean#L195)

### R322. Additional tax on banks and life insurers; the Canada Recovery Dividend

**Status:** proven · **Citation:** ITA 123.6, 191.5 · **Uses:** R44, R231, R321

A bank, a life insurer carrying on business in Canada, or a financial institution related to one adds 1.5% of its taxable income above $100 million (prorated for a short year, or its least allocation within a related group, nil without one) to its Part I tax, with deductions for payments to related non-members made to reduce it added back; and, for 2022, pays 15% of its average 2020 and 2021 taxable income (prorated where several years exceed 365 days) above $1 billion (or its allocation), in five equal annual instalments. Proven: a stand-alone member at or under $100 million pays no additional tax, a related member without an allocation pays on all its income, and the five instalments add up to the tax.

**Lean:** [`Canteen.ITA.BankSurtax.member`](../../Canteen/ITA/S123_6/BankSurtax.lean#L29), [`Canteen.ITA.BankSurtax.deduction`](../../Canteen/ITA/S123_6/BankSurtax.lean#L35), [`Canteen.ITA.BankSurtax.surtaxBase`](../../Canteen/ITA/S123_6/BankSurtax.lean#L41), [`Canteen.ITA.BankSurtax.surtax`](../../Canteen/ITA/S123_6/BankSurtax.lean#L44), [`Canteen.ITA.BankSurtax.validAllocation`](../../Canteen/ITA/S123_6/BankSurtax.lean#L48), [`Canteen.ITA.BankSurtax.unrelated_small`](../../Canteen/ITA/S123_6/BankSurtax.lean#L51), [`Canteen.ITA.BankSurtax.related_unallocated`](../../Canteen/ITA/S123_6/BankSurtax.lean#L55), [`Canteen.ITA.BankSurtax.Year`](../../Canteen/ITA/S123_6/BankSurtax.lean#L60), [`Canteen.ITA.BankSurtax.yearIncome`](../../Canteen/ITA/S123_6/BankSurtax.lean#L65), [`Canteen.ITA.BankSurtax.recoveryDividend`](../../Canteen/ITA/S123_6/BankSurtax.lean#L71), [`Canteen.ITA.BankSurtax.instalment`](../../Canteen/ITA/S123_6/BankSurtax.lean#L76), [`Canteen.ITA.BankSurtax.instalments_sum`](../../Canteen/ITA/S123_6/BankSurtax.lean#L81), [`Canteen.ITA.BankSurtax.explain`](../../Canteen/ITA/S123_6/BankSurtax.lean#L85)

### R323. Clean hydrogen credit: modelling, revised plans, capital cost, tolerance and recapture

**Status:** proven · **Citation:** ITA 127.48(4)-(15), (16.1), (19)-(32) · **Uses:** R201, R322

The clean hydrogen credit needs its form within a year of the filing-due date (or by 2026); property is acquired when available for use; carbon intensity is modelled with own generation and power purchase agreements consumed first and deemed above 4.5 on other sources or sold attributes; a revised plan is required on material changes, disqualifying the project if not filed or confirmed; capital cost is net of other credits, assistance, preliminary work and unpaid amounts, shared by expected use and split between hydrogen and ammonia; no recovery within 0.5 of expected intensity; and a property converted, exported or disposed of within 20 years recaptures the unrecovered credit in proportion to proceeds or value over cost, except on a joint project-sale election. Proven: the electricity mix adds up, the shared cost never exceeds cost, the recapture never exceeds the unrecovered credit and is all of it on a sale at cost or more.

**Lean:** [`Canteen.ITA.HydrogenRules.formTimely`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L49), [`Canteen.ITA.HydrogenRules.acquiredAt`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L52), [`Canteen.ITA.HydrogenRules.Triggers`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L57), [`Canteen.ITA.HydrogenRules.intensity`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L64), [`Canteen.ITA.HydrogenRules.electricityMix`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L68), [`Canteen.ITA.HydrogenRules.prorated20`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L74), [`Canteen.ITA.HydrogenRules.mix_total`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L80), [`Canteen.ITA.HydrogenRules.Revision`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L85), [`Canteen.ITA.HydrogenRules.revised`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L93), [`Canteen.ITA.HydrogenRules.Cost`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L101), [`Canteen.ITA.HydrogenRules.shared_le`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L131), [`Canteen.ITA.HydrogenRules.laterCost`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L136), [`Canteen.ITA.HydrogenRules.memberShare`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L142), [`Canteen.ITA.HydrogenRules.creditAllowed`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L145), [`Canteen.ITA.HydrogenRules.recovery`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L149), [`Canteen.ITA.HydrogenRules.within_tolerance`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L152), [`Canteen.ITA.HydrogenRules.laterExpected`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L155), [`Canteen.ITA.HydrogenRules.Disposal`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L160), [`Canteen.ITA.HydrogenRules.recapture_le`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L187), [`Canteen.ITA.HydrogenRules.full_recapture`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L192), [`Canteen.ITA.HydrogenRules.formerMemberLimit`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L199), [`Canteen.ITA.HydrogenRules.explain`](../../Canteen/ITA/S127_48/HydrogenRules.lean#L202)

### R324. Clean electricity credit: leaseholds, capital cost, compliance, related transfers and temporary failures

**Status:** proven · **Citation:** ITA 127.491(4)-(14), (19)-(36) · **Uses:** R203, R323

A nuclear leasehold is the property for the clean electricity credit; a late form counts within a year (or by 2026); property is acquired when available for use; capital cost excludes other clean credits, section 21 interest, preliminary work, and property sharing a CCUS or hydrogen credit, and is net of assistance and unpaid amounts; property in substantial environmental non-compliance does not qualify; natural gas systems report for 20 years with a 4%-a-year penalty for late reports; and there is no recapture on a transfer to a related qualifying entity or for unabated running caused by a system failure beyond control. Proven: the net cost never exceeds cost, the penalty never exceeds the credits, and a related transfer recaptures nothing.

**Lean:** [`Canteen.ITA.ElectricityRules.Leasehold`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L42), [`Canteen.ITA.ElectricityRules.formTimely`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L56), [`Canteen.ITA.ElectricityRules.acquiredAt`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L59), [`Canteen.ITA.ElectricityRules.Cost`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L64), [`Canteen.ITA.ElectricityRules.net_le`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L83), [`Canteen.ITA.ElectricityRules.laterCost`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L88), [`Canteen.ITA.ElectricityRules.memberShare`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L92), [`Canteen.ITA.ElectricityRules.reportPenalty`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L98), [`Canteen.ITA.ElectricityRules.penalty_le`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L101), [`Canteen.ITA.ElectricityRules.reportDue`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L103), [`Canteen.ITA.ElectricityRules.Event`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L108), [`Canteen.ITA.ElectricityRules.related_none`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L124), [`Canteen.ITA.ElectricityRules.formerMemberLimit`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L127), [`Canteen.ITA.ElectricityRules.explain`](../../Canteen/ITA/S127_491/ElectricityRules.lean#L130)

### R325. Clean technology credit: leaseholds, filing, non-compliance, failures, timing and partnership recapture

**Status:** proven · **Citation:** ITA 127.45(1.1), (3), (5.1), (5.2), (7)-(9), (14)-(20) · **Uses:** R200, R324

A small nuclear leasehold is the property for the clean technology credit; the form is due within a year of the filing-due date (or by 2026); property in substantial environmental non-compliance does not qualify; unabated running caused by a failure beyond the taxpayer's control is not a non-clean use; repaid assistance and cost paid more than 180 days after year-end are new property; and on a partnership's disposition, conversion or export within 10 years each member adds its share of the lesser of the credit included and the credit percentage of proceeds or value, a former member's joint liability limited to its credits. Proven: the partnership amount never exceeds the credit included.

**Lean:** [`Canteen.ITA.TechnologyRules.leaseholdCost`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L34), [`Canteen.ITA.TechnologyRules.leaseholdProceeds`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L36), [`Canteen.ITA.TechnologyRules.formTimely`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L38), [`Canteen.ITA.TechnologyRules.qualifies`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L43), [`Canteen.ITA.TechnologyRules.nonCleanUse`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L46), [`Canteen.ITA.TechnologyRules.costNow`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L52), [`Canteen.ITA.TechnologyRules.laterCost`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L55), [`Canteen.ITA.TechnologyRules.memberShare`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L60), [`Canteen.ITA.TechnologyRules.PartnershipEvent`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L63), [`Canteen.ITA.TechnologyRules.amount_le`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L79), [`Canteen.ITA.TechnologyRules.formerMemberLimit`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L84), [`Canteen.ITA.TechnologyRules.explain`](../../Canteen/ITA/S127_45/TechnologyRules.lean#L87)

### R326. CCUS credit: development and refurbishment credits, qualified expenditures, storage jurisdictions

**Status:** proven · **Citation:** ITA 127.44(3)-(11), (13)-(17) · **Uses:** R202, R325

The cumulative CCUS development credit is the specified percentage of qualified expenditures before commercial operations, and the refurbishment credit that of later ones, capped at 10% of the earlier; qualified expenditures exclude amounts before 2022 or after 2040, used, already-credited or otherwise-credited property, preliminary work, section 21 interest and property flipped in the year, are net of non-government assistance, and are incurred in the later of the expense and acquisition (or import) years; a revised plan is required on a fall of more than five points or a ministerial request, the projected percentage nil while overdue; British Columbia, Saskatchewan and Alberta are designated storage jurisdictions, others from designation until a revocation at least 30 days out, with storage grandfathered from earlier expenditures. Proven: post-commercial expenditures never exceed 10% of pre-commercial ones, and an overdue plan yields no credit.

**Lean:** [`Canteen.ITA.CcusRules.Spend`](../../Canteen/ITA/S127_44/CcusRules.lean#L45), [`Canteen.ITA.CcusRules.postCommercialAllowed`](../../Canteen/ITA/S127_44/CcusRules.lean#L71), [`Canteen.ITA.CcusRules.post_capped`](../../Canteen/ITA/S127_44/CcusRules.lean#L77), [`Canteen.ITA.CcusRules.development`](../../Canteen/ITA/S127_44/CcusRules.lean#L85), [`Canteen.ITA.CcusRules.refurbishment`](../../Canteen/ITA/S127_44/CcusRules.lean#L90), [`Canteen.ITA.CcusRules.revisionRequired`](../../Canteen/ITA/S127_44/CcusRules.lean#L97), [`Canteen.ITA.CcusRules.projected`](../../Canteen/ITA/S127_44/CcusRules.lean#L101), [`Canteen.ITA.CcusRules.overdue_no_credit`](../../Canteen/ITA/S127_44/CcusRules.lean#L104), [`Canteen.ITA.CcusRules.Jurisdiction`](../../Canteen/ITA/S127_44/CcusRules.lean#L109), [`Canteen.ITA.CcusRules.revocationEffective`](../../Canteen/ITA/S127_44/CcusRules.lean#L121), [`Canteen.ITA.CcusRules.storageCounts`](../../Canteen/ITA/S127_44/CcusRules.lean#L124), [`Canteen.ITA.CcusRules.memberShare`](../../Canteen/ITA/S127_44/CcusRules.lean#L131), [`Canteen.ITA.CcusRules.creditAllowed`](../../Canteen/ITA/S127_44/CcusRules.lean#L135), [`Canteen.ITA.CcusRules.formAccepted`](../../Canteen/ITA/S127_44/CcusRules.lean#L137), [`Canteen.ITA.CcusRules.explain`](../../Canteen/ITA/S127_44/CcusRules.lean#L139)

### R327. Clean technology manufacturing credit: critical mineral certification, cost, transfers and partnerships

**Status:** proven · **Citation:** ITA 127.49(2.1)-(8), (13)-(19) · **Uses:** R204, R326

The clean technology manufacturing credit on critical mineral extraction property is nil without an independent certification that it serves a particular site under a plan primarily targeting qualifying materials by the value of expected outputs, valued by the elected fair market value or safe harbour price method; the form is due within a year of the filing-due date (or by 2026); capital cost excludes other credited amounts and section 21 interest and is net of assistance; there is no recapture on a related transfer for a CTM use; and a partnership's members add their shares of the lesser of the credit included and the credit percentage of proceeds or value. Proven: the capital cost never exceeds cost and the partnership amount never exceeds the credit included.

**Lean:** [`Canteen.ITA.ManufacturingRules.Method`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L35), [`Canteen.ITA.ManufacturingRules.Output`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L38), [`Canteen.ITA.ManufacturingRules.qualifyingValue`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L51), [`Canteen.ITA.ManufacturingRules.totalValue`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L52), [`Canteen.ITA.ManufacturingRules.primarilyTargets`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L54), [`Canteen.ITA.ManufacturingRules.miningCredit`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L57), [`Canteen.ITA.ManufacturingRules.formTimely`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L63), [`Canteen.ITA.ManufacturingRules.acquiredAt`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L65), [`Canteen.ITA.ManufacturingRules.capitalCost`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L67), [`Canteen.ITA.ManufacturingRules.cost_le`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L73), [`Canteen.ITA.ManufacturingRules.laterCost`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L78), [`Canteen.ITA.ManufacturingRules.memberShare`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L82), [`Canteen.ITA.ManufacturingRules.recaptureApplies`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L85), [`Canteen.ITA.ManufacturingRules.partnershipAmount`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L88), [`Canteen.ITA.ManufacturingRules.partnership_le`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L93), [`Canteen.ITA.ManufacturingRules.formerMemberLimit`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L99), [`Canteen.ITA.ManufacturingRules.explain`](../../Canteen/ITA/S127_49/ManufacturingRules.lean#L101)

### R328. FAPI stub periods, blocked currency, foreign tax credit generators and carried-over cost adjustments

**Status:** proven · **Citation:** ITA 91(1.1)-(1.4), (2), (3), (4.1)-(4.7), (6), (7) · **Uses:** R173, R327

A foreign affiliate's year ends just before an acquisition of control (where 95(2)(f.1) excludes its accrued FAPI from the acquirer) or a change in the taxpayer's aggregate participating percentage not matched by related Canadian taxpayers, or on an elected disposition by the taxpayer or a controlled affiliate, if a FAPI inclusion would arise; a reserve may be allowed for blocked currency and is added back the next year; foreign accrual tax is denied where any specified owner is treated abroad as owning less of a pertinent entity or a lesser partnership share, or its shares pay deductible dividends, except for differences only of entity classification or partnership income computation; and section 92 adjustments carry over to non-arm's-length and partnership transferees for 91(5). Proven: no inclusion means no stub period, the reserve never exceeds the inclusion, and without a mismatch the foreign accrual tax stands.

**Lean:** [`Canteen.ITA.FapiTiming.Event`](../../Canteen/ITA/S91/FapiTiming.lean#L45), [`Canteen.ITA.FapiTiming.stubPeriod`](../../Canteen/ITA/S91/FapiTiming.lean#L56), [`Canteen.ITA.FapiTiming.needs_inclusion`](../../Canteen/ITA/S91/FapiTiming.lean#L64), [`Canteen.ITA.FapiTiming.Years`](../../Canteen/ITA/S91/FapiTiming.lean#L66), [`Canteen.ITA.FapiTiming.years`](../../Canteen/ITA/S91/FapiTiming.lean#L71), [`Canteen.ITA.FapiTiming.aggregatePercentage`](../../Canteen/ITA/S91/FapiTiming.lean#L74), [`Canteen.ITA.FapiTiming.connected`](../../Canteen/ITA/S91/FapiTiming.lean#L78), [`Canteen.ITA.FapiTiming.reserve`](../../Canteen/ITA/S91/FapiTiming.lean#L84), [`Canteen.ITA.FapiTiming.netInclusion`](../../Canteen/ITA/S91/FapiTiming.lean#L87), [`Canteen.ITA.FapiTiming.reserve_le`](../../Canteen/ITA/S91/FapiTiming.lean#L90), [`Canteen.ITA.FapiTiming.Holding`](../../Canteen/ITA/S91/FapiTiming.lean#L94), [`Canteen.ITA.FapiTiming.foreignAccrualTax`](../../Canteen/ITA/S91/FapiTiming.lean#L112), [`Canteen.ITA.FapiTiming.no_mismatch`](../../Canteen/ITA/S91/FapiTiming.lean#L115), [`Canteen.ITA.FapiTiming.inherited`](../../Canteen/ITA/S91/FapiTiming.lean#L120), [`Canteen.ITA.FapiTiming.fromPartnership`](../../Canteen/ITA/S91/FapiTiming.lean#L124), [`Canteen.ITA.FapiTiming.explain`](../../Canteen/ITA/S91/FapiTiming.lean#L127)

### R329. Foreign affiliate dividends, returns of capital, upstream loan continuity, bank deposits and cost reductions

**Status:** proven · **Citation:** ITA 90(1)-(5), (6.1), (6.11), (8.01), (8.1), 92(1.1)-(6) · **Uses:** R173, R213, R328

Dividends from non-resident corporations are income; a foreign affiliate's distribution is a dividend only if pro rata on a class and not on a liquidation, redemption or elected qualifying return of capital; upstream loans carry through amalgamations and wind-ups; arm's length with partnerships requires every member; a bank affiliate's upstream deposits are deemed loans of 90% of average peaks less excess liquidity and last year's cushion, negative amounts repaying earlier deemed loans oldest first; and affiliate shares' cost is reduced by pre-acquisition surplus dividends net of foreign tax and 113(2) deductions, with partnership members adding them to proceeds or gains. Proven: an elected return of capital is not a dividend, and the partnership proceeds addition never exceeds the net deductions.

**Lean:** [`Canteen.ITA.AffiliateDistributions.Occasion`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L40), [`Canteen.ITA.AffiliateDistributions.Distribution`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L46), [`Canteen.ITA.AffiliateDistributions.inclusion`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L58), [`Canteen.ITA.AffiliateDistributions.electionValid`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L61), [`Canteen.ITA.AffiliateDistributions.return_of_capital`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L64), [`Canteen.ITA.AffiliateDistributions.successorShare`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L69), [`Canteen.ITA.AffiliateDistributions.armsLength`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L72), [`Canteen.ITA.AffiliateDistributions.bankDeemedLoan`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L75), [`Canteen.ITA.AffiliateDistributions.repay`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L81), [`Canteen.ITA.AffiliateDistributions.Share`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L88), [`Canteen.ITA.AffiliateDistributions.interestAddition`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L105), [`Canteen.ITA.AffiliateDistributions.shareGain`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L109), [`Canteen.ITA.AffiliateDistributions.addition_le`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L112), [`Canteen.ITA.AffiliateDistributions.explain`](../../Canteen/ITA/S90/AffiliateDistributions.lean#L117)

### R330. Foreign tax credit restrictions: soak-up taxes, no-profit and short holdings, hybrids, oil and gas

**Status:** proven · **Citation:** ITA 126(1.1), (4)-(5), (6), (8), (9) · **Uses:** R174, R329

Foreign tax imposed only because of the Canadian credit, on property bought with no expectation of economic profit, or on partnership income allocated less to the member abroad (other than through computation, allocation or classification differences) does not count; on shares and debts held a year or less, withholding-type tax counts only up to the Canadian rate on the economic gain, prorated, with synthetic dispositions restarting the holding period; a foreign oil and gas business is deemed to pay its production tax up to the Canadian rate on its income less income tax paid; each country and certain taxed portions are separate sources; and authorized foreign banks, partnership dividends and resource deductions are adjusted. Proven: counted tax never exceeds the tax, and the short-holding cap never exceeds the year's tax.

**Lean:** [`Canteen.ITA.ForeignTaxRestrictions.ForeignTax`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L41), [`Canteen.ITA.ForeignTaxRestrictions.counted_le`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L57), [`Canteen.ITA.ForeignTaxRestrictions.Kind`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L64), [`Canteen.ITA.ForeignTaxRestrictions.rateA`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L67), [`Canteen.ITA.ForeignTaxRestrictions.Holding`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L74), [`Canteen.ITA.ForeignTaxRestrictions.allowed_le`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L98), [`Canteen.ITA.ForeignTaxRestrictions.periodStart`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L103), [`Canteen.ITA.ForeignTaxRestrictions.oilAndGas`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L111), [`Canteen.ITA.ForeignTaxRestrictions.separateSource`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L117), [`Canteen.ITA.ForeignTaxRestrictions.partnershipDividendSource`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L120), [`Canteen.ITA.ForeignTaxRestrictions.bankDenominator`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L126), [`Canteen.ITA.ForeignTaxRestrictions.resourceDeduction`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L131), [`Canteen.ITA.ForeignTaxRestrictions.explain`](../../Canteen/ITA/S126/ForeignTaxRestrictions.lean#L133)

### R331. The mark-to-market election for derivatives

**Status:** proven · **Citation:** ITA 10.1 · **Uses:** R148, R241, R330

A taxpayer may elect to mark its eligible derivatives (income-account swaps, forwards, futures, options and the like with audited GAAP statements or a readily ascertainable value) to market at each year-end, as mark-to-market property for a financial institution; revocation needs the Minister, and a later election applies from the next year; on the first election year, unmarked derivatives are marked but the transition profit or loss is deferred to actual disposition; without the election, no similar method may be used. Proven: successive marks add up to the total change in value, and the deferred transition plus the later gain equal the whole gain.

**Lean:** [`Canteen.ITA.DerivativesMarkToMarket.Election`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L30), [`Canteen.ITA.DerivativesMarkToMarket.Agreement`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L45), [`Canteen.ITA.DerivativesMarkToMarket.Position`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L59), [`Canteen.ITA.DerivativesMarkToMarket.Transition`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L69), [`Canteen.ITA.DerivativesMarkToMarket.transition_total`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L85), [`Canteen.ITA.DerivativesMarkToMarket.marks_add`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L89), [`Canteen.ITA.DerivativesMarkToMarket.methodAllowed`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L95), [`Canteen.ITA.DerivativesMarkToMarket.explain`](../../Canteen/ITA/S10_1/DerivativesMarkToMarket.lean#L97)

### R332. Part XIII: foreign share lending, films, actors' corporations, the dealers' tax and coupon stripping

**Status:** proven · **Citation:** ITA 212(2.1), (5), (5.2), (5.3), (19)-(23) · **Uses:** R82, R331

Compensation payments on loans of foreign shares that are fully collateralized or at arm's length bear no dividend withholding; film and television rights used in Canada bear 25%; an actor's corporation's payment to the actor is taxed only on its excess; the Minister may reduce withholding for hardship; a registered securities dealer pays a daily tax of 25% of the prescribed rate on non-residents' cash under designated government-securities lending arrangements beyond its offsets and capital cushion; and interest stripped to a lower-taxed coupon holder from a debt to a non-arm's-length non-resident is partly deemed paid to the creditor. Proven: a fully covered day bears no tax, and the deemed interest restores the creditor-level tax.

**Lean:** [`Canteen.ITA.WithholdingRest.dividendExempt`](../../Canteen/ITA/S212/WithholdingRest.lean#L38), [`Canteen.ITA.WithholdingRest.filmTax`](../../Canteen/ITA/S212/WithholdingRest.lean#L43), [`Canteen.ITA.WithholdingRest.actorTaxable`](../../Canteen/ITA/S212/WithholdingRest.lean#L47), [`Canteen.ITA.WithholdingRest.withholding`](../../Canteen/ITA/S212/WithholdingRest.lean#L50), [`Canteen.ITA.WithholdingRest.designated`](../../Canteen/ITA/S212/WithholdingRest.lean#L58), [`Canteen.ITA.WithholdingRest.Day`](../../Canteen/ITA/S212/WithholdingRest.lean#L62), [`Canteen.ITA.WithholdingRest.monthTax`](../../Canteen/ITA/S212/WithholdingRest.lean#L78), [`Canteen.ITA.WithholdingRest.covered_no_tax`](../../Canteen/ITA/S212/WithholdingRest.lean#L81), [`Canteen.ITA.WithholdingRest.publiclyOffered`](../../Canteen/ITA/S212/WithholdingRest.lean#L86), [`Canteen.ITA.WithholdingRest.strippedInterest`](../../Canteen/ITA/S212/WithholdingRest.lean#L89), [`Canteen.ITA.WithholdingRest.restores`](../../Canteen/ITA/S212/WithholdingRest.lean#L94), [`Canteen.ITA.WithholdingRest.explain`](../../Canteen/ITA/S212/WithholdingRest.lean#L100)

### R333. Patronage dividends: non-arm's-length customers, allocations, member income, payments, marketing boards

**Status:** proven · **Citation:** ITA 135(1.1), (4), (6), (8) · **Uses:** R227, R332

Payments to non-arm's-length customers are deductible only by cooperatives, credit unions or as prescribed; an allocation in proportion to patronage is credited in time, at the same rate to all members (or all customers) by quantity, quality or value, and held out; income from business with members is income times their share of business by value; payments include shares or certificates matched by redemptions, amounts applied to members' liabilities and 56(2) transfers, measured before withholding; and sales through marketing boards count as the member's. Proven: member income never exceeds income.

**Lean:** [`Canteen.ITA.PatronageRules.nonArmsCounts`](../../Canteen/ITA/S135/PatronageRules.lean#L28), [`Canteen.ITA.PatronageRules.Credit`](../../Canteen/ITA/S135/PatronageRules.lean#L33), [`Canteen.ITA.PatronageRules.sameRate`](../../Canteen/ITA/S135/PatronageRules.lean#L42), [`Canteen.ITA.PatronageRules.allocations`](../../Canteen/ITA/S135/PatronageRules.lean#L47), [`Canteen.ITA.PatronageRules.memberIncome`](../../Canteen/ITA/S135/PatronageRules.lean#L50), [`Canteen.ITA.PatronageRules.memberIncome_le`](../../Canteen/ITA/S135/PatronageRules.lean#L54), [`Canteen.ITA.PatronageRules.Form`](../../Canteen/ITA/S135/PatronageRules.lean#L61), [`Canteen.ITA.PatronageRules.paid`](../../Canteen/ITA/S135/PatronageRules.lean#L71), [`Canteen.ITA.PatronageRules.gross`](../../Canteen/ITA/S135/PatronageRules.lean#L77), [`Canteen.ITA.PatronageRules.throughBoard`](../../Canteen/ITA/S135/PatronageRules.lean#L82), [`Canteen.ITA.PatronageRules.explain`](../../Canteen/ITA/S135/PatronageRules.lean#L85)

### R334. Mortgage investment corporations

**Status:** proven · **Citation:** ITA 130.1 · **Uses:** R254, R333

A mortgage investment corporation, a widely held Canadian corporation only investing its funds, without foreign property, with at least half its property in residential mortgages, insured deposits and cash, at most a quarter in real property, and leverage within three (or, with two thirds in such property, five) times equity, deducts ordinary dividends paid in the year or 90 days after and half its capital gains dividends; its shareholders receive interest, or capital gains on elected capital gains dividends up to twice its taxed capital gains. Proven: paying out all income and gains as dividends deducts all its taxable income.

**Lean:** [`Canteen.ITA.MortgageInvestment.Shareholder`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L34), [`Canteen.ITA.MortgageInvestment.Corp`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L41), [`Canteen.ITA.MortgageInvestment.capitalGainsRoom`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L77), [`Canteen.ITA.MortgageInvestment.deduction`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L80), [`Canteen.ITA.MortgageInvestment.Character`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L84), [`Canteen.ITA.MortgageInvestment.character`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L88), [`Canteen.ITA.MortgageInvestment.flow_through`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L90), [`Canteen.ITA.MortgageInvestment.explain`](../../Canteen/ITA/S130_1/MortgageInvestment.lean#L95)

### R335. Pre-1972 exploration expenses, foreign allocations, dealers, joint exploration corporations, trust LREs

**Status:** proven · **Citation:** ITA 66(1), (3), (4.1)-(4.3), (5), (10.4), (11.5), (11.6), (15.1) · **Uses:** R169, R290, R334

A principal-business corporation deducts pre-1972 Canadian exploration and development expenses up to its income net of intercorporate dividend deductions, others as they choose; foreign exploration deductions are allocated among countries reasonably; dealers in resource rights get no resource deductions; expenses renounced by a joint exploration corporation reduce the cost of what the payer received, any excess being a capital gain or entering 59(3.2); and a trust subject to a loss restriction event becomes a successor of its own resource pools, its partnership property and production income measured by its wind-up share. Proven: the deduction never exceeds the pool, and a renunciation is split exactly between cost reduction and gain.

**Lean:** [`Canteen.ITA.ExplorationRules.principalBusiness`](../../Canteen/ITA/S66/ExplorationRules.lean#L36), [`Canteen.ITA.ExplorationRules.other`](../../Canteen/ITA/S66/ExplorationRules.lean#L40), [`Canteen.ITA.ExplorationRules.resourceDeductionsAllowed`](../../Canteen/ITA/S66/ExplorationRules.lean#L43), [`Canteen.ITA.ExplorationRules.pbc_le`](../../Canteen/ITA/S66/ExplorationRules.lean#L46), [`Canteen.ITA.ExplorationRules.allocate`](../../Canteen/ITA/S66/ExplorationRules.lean#L50), [`Canteen.ITA.ExplorationRules.Consideration`](../../Canteen/ITA/S66/ExplorationRules.lean#L61), [`Canteen.ITA.ExplorationRules.Renunciation`](../../Canteen/ITA/S66/ExplorationRules.lean#L67), [`Canteen.ITA.ExplorationRules.renounce`](../../Canteen/ITA/S66/ExplorationRules.lean#L74), [`Canteen.ITA.ExplorationRules.capital_split`](../../Canteen/ITA/S66/ExplorationRules.lean#L83), [`Canteen.ITA.ExplorationRules.affiliatedThroughout`](../../Canteen/ITA/S66/ExplorationRules.lean#L90), [`Canteen.ITA.ExplorationRules.deemedHolding`](../../Canteen/ITA/S66/ExplorationRules.lean#L93), [`Canteen.ITA.ExplorationRules.productionIncome`](../../Canteen/ITA/S66/ExplorationRules.lean#L97), [`Canteen.ITA.ExplorationRules.laterSuccessor`](../../Canteen/ITA/S66/ExplorationRules.lean#L101), [`Canteen.ITA.ExplorationRules.counted`](../../Canteen/ITA/S66/ExplorationRules.lean#L104), [`Canteen.ITA.ExplorationRules.explain`](../../Canteen/ITA/S66/ExplorationRules.lean#L107)

### R336. Foreign bank affiliates converting to branches

**Status:** proven · **Citation:** ITA 142.7 · **Uses:** R17, R109, R178, R335

A Canadian affiliate of an entrant bank may, by valid joint election within the window after the 534(1) order, roll eligible property into the branch under section 85 (without 85(1)(e.2)), the agreed amount being its value for the benefit rules; pass its reserves, specified debt obligations and mark-to-market positions to the bank; have assumed debts valued at principal (foreign currency at historical rates, the affiliate realizing no exchange result); pay dividends that are not taxable dividends but enter the bank's branch-tax base, less the value over the agreed amount of property transferred; and on dissolution hand over its undeducted Canadian business losses and net capital losses, streamed or lost after an acquisition of control. Proven: no benefit is added to the rolled amount, which never exceeds value, and the reserve add-back moves whole.

**Lean:** [`Canteen.ITA.ForeignBankBranch.Affiliate`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L76), [`Canteen.ITA.ForeignBankBranch.Affiliate.canadianAffiliate`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L88), [`Canteen.ITA.ForeignBankBranch.Election.valid`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L140), [`Canteen.ITA.ForeignBankBranch.entrantBank`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L93), [`Canteen.ITA.ForeignBankBranch.windowEnd`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L114), [`Canteen.ITA.ForeignBankBranch.Election`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L127), [`Canteen.ITA.ForeignBankBranch.compliedOn`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L150), [`Canteen.ITA.ForeignBankBranch.rolloverApplies`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L158), [`Canteen.ITA.ForeignBankBranch.proceeds`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L162), [`Canteen.ITA.ForeignBankBranch.shortfall`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L170), [`Canteen.ITA.ForeignBankBranch.no_benefit`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L174), [`Canteen.ITA.ForeignBankBranch.rolled_le`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L179), [`Canteen.ITA.ForeignBankBranch.debtContinuity`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L183), [`Canteen.ITA.ForeignBankBranch.mtmTransfer`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L198), [`Canteen.ITA.ForeignBankBranch.toBank`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L221), [`Canteen.ITA.ForeignBankBranch.reserves_whole`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L231), [`Canteen.ITA.ForeignBankBranch.assumptionValue`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L263), [`Canteen.ITA.ForeignBankBranch.affiliateFx`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L268), [`Canteen.ITA.ForeignBankBranch.bankFx`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L273), [`Canteen.ITA.ForeignBankBranch.dividendApplies`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L297), [`Canteen.ITA.ForeignBankBranch.branchAddition`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L303), [`Canteen.ITA.ForeignBankBranch.unrestricted`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L338), [`Canteen.ITA.ForeignBankBranch.restrictedDeductible`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L341), [`Canteen.ITA.ForeignBankBranch.netCapital`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L348), [`Canteen.ITA.ForeignBankBranch.lossYear`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L352), [`Canteen.ITA.ForeignBankBranch.disregarded`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L361), [`Canteen.ITA.ForeignBankBranch.debtLossContinuity`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L365), [`Canteen.ITA.ForeignBankBranch.explain`](../../Canteen/ITA/S142_7/ForeignBankBranch.lean#L369)

### R337. Qualifying environmental trusts

**Status:** proven · **Citation:** ITA 211.6, 107.3, 127.41, 12(1)(z.1), (z.2), 20(1)(ss), (tt) · **Uses:** R44, R336

A reclamation trust for a mine, pit, waste site or (after 2011) pipeline, with Crown or licensed trustees and required by a timely contract, law or order, qualifies unless excluded (wells, borrowing, unsecured obligations, investments outside 204 as the rules for its vintage allow, prohibited investments, opting out, or a past lapse); it pays Part XII.4 tax at the 123(1)(a) rate less the general rate reduction and abatement (15%) on its income, which its beneficiaries include by reasonable share, with distributions and cessation at value; contributions and interest purchases are deductible and receipts and interest sales income; and each beneficiary gets the trust's tax in proportion as a credit against Part I tax, the excess refunded. Proven: a beneficiary's credit never exceeds the trust's tax, and the credit is deducted and refunded at most once.

**Lean:** [`Canteen.ITA.EnvironmentalTrust.Site.qualifying`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L49), [`Canteen.ITA.EnvironmentalTrust.Holding.prohibited`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L63), [`Canteen.ITA.EnvironmentalTrust.Trust`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L74), [`Canteen.ITA.EnvironmentalTrust.Trust.timelyRequirement`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L98), [`Canteen.ITA.EnvironmentalTrust.Trust.excluded`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L107), [`Canteen.ITA.EnvironmentalTrust.Trust.qualifies`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L113), [`Canteen.ITA.EnvironmentalTrust.qetRateBp`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L119), [`Canteen.ITA.EnvironmentalTrust.tax`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L125), [`Canteen.ITA.EnvironmentalTrust.shares`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L131), [`Canteen.ITA.EnvironmentalTrust.distribute`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L142), [`Canteen.ITA.EnvironmentalTrust.ceaseReceipt`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L145), [`Canteen.ITA.EnvironmentalTrust.Beneficiary.inclusions`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L170), [`Canteen.ITA.EnvironmentalTrust.Beneficiary.deductions`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L173), [`Canteen.ITA.EnvironmentalTrust.creditFrom`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L178), [`Canteen.ITA.EnvironmentalTrust.credit`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L182), [`Canteen.ITA.EnvironmentalTrust.deduction`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L186), [`Canteen.ITA.EnvironmentalTrust.refund`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L189), [`Canteen.ITA.EnvironmentalTrust.creditFrom_le`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L193), [`Canteen.ITA.EnvironmentalTrust.used_once`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L201), [`Canteen.ITA.EnvironmentalTrust.explain`](../../Canteen/ITA/S211_6/EnvironmentalTrust.lean#L210)

### R338. Emissions allowances and emissions obligations

**Status:** proven · **Citation:** ITA 27.1; 248(1) emissions allowance, emissions obligation · **Uses:** R109, R337

Emissions allowances held in a business are valued at cost, identical allowances averaged on each acquisition; an allowance surrendered to settle an obligation is disposed of at cost; the deduction for an obligation is capped at the cost of the allowances used or held for it plus the shortfall at year-end value, and comes back into income the next year if the obligation is unsettled; and before a loss restriction event the allowances are written down to the lower of cost and value. Proven: averaging never creates cost, surrender gives no gain, the write-down only lowers cost, the deduction never exceeds the cap, and an unsettled deduction reverses whole.

**Lean:** [`Canteen.ITA.EmissionsAllowances.Pool`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L31), [`Canteen.ITA.EmissionsAllowances.Pool.acquire`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L39), [`Canteen.ITA.EmissionsAllowances.surrenderProceeds`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L48), [`Canteen.ITA.EmissionsAllowances.sale`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L51), [`Canteen.ITA.EmissionsAllowances.yearEndValue`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L56), [`Canteen.ITA.EmissionsAllowances.lossRestriction`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L59), [`Canteen.ITA.EmissionsAllowances.acquire_le`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L62), [`Canteen.ITA.EmissionsAllowances.surrender_no_gain`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L70), [`Canteen.ITA.EmissionsAllowances.lossRestriction_le`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L73), [`Canteen.ITA.EmissionsAllowances.Obligation`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L78), [`Canteen.ITA.EmissionsAllowances.Obligation.cap`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L98), [`Canteen.ITA.EmissionsAllowances.Obligation.deduction`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L101), [`Canteen.ITA.EmissionsAllowances.Obligation.reversal`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L104), [`Canteen.ITA.EmissionsAllowances.deduction_le_cap`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L107), [`Canteen.ITA.EmissionsAllowances.unsettled_reverses`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L109), [`Canteen.ITA.EmissionsAllowances.explain`](../../Canteen/ITA/S27_1/EmissionsAllowances.lean#L113)

### R339. Insurers' property and business transfers

**Status:** proven · **Citation:** ITA 138(11.1), (11.3) to (11.94) · **Uses:** R17, R252, R253, R338

Insurers' properties are identical only within the same kind of designated insurance property; property moving into or out of designated insurance property is disposed of at value at the start of the year, losses on non-debt property waiting for an actual disposition; an insurer transferring a Canadian insurance business to a qualified related corporation by timely joint election rolls it over at cost amount (or under 85(1) where the non-share consideration, counting assumed obligations at their reserves, exceeds that), its share costs allocated, the transferee's paid-up capital ground and contributed surplus restricted, depreciable property keeping its capital cost, and reserves passing to the transferee; a non-resident starting a Canadian business takes its maximum reserves into income and steps up its property; a business sale has a deemed year-end; and a foreclosing insurer takes the property at value, realizes on the claim and claims no reserve. Proven: the rollover is at cost and a preferred class never costs more than its value.

**Lean:** [`Canteen.ITA.InsuranceTransfers.identical`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L61), [`Canteen.ITA.InsuranceTransfers.Change`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L66), [`Canteen.ITA.InsuranceTransfers.change`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L87), [`Canteen.ITA.InsuranceTransfers.Transfer`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L103), [`Canteen.ITA.InsuranceTransfers.Transfer.timely`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L135), [`Canteen.ITA.InsuranceTransfers.Transfer.applies`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L141), [`Canteen.ITA.InsuranceTransfers.Transfer.boot`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L146), [`Canteen.ITA.InsuranceTransfers.Transfer.uses85`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L149), [`Canteen.ITA.InsuranceTransfers.Transfer.proceeds`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L159), [`Canteen.ITA.InsuranceTransfers.preferredCost`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L166), [`Canteen.ITA.InsuranceTransfers.commonCost`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L170), [`Canteen.ITA.InsuranceTransfers.pucGrind`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L175), [`Canteen.ITA.InsuranceTransfers.pucAddBack`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L183), [`Canteen.ITA.InsuranceTransfers.depreciable`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L186), [`Canteen.ITA.InsuranceTransfers.contributedSurplus`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L191), [`Canteen.ITA.InsuranceTransfers.atCost`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L197), [`Canteen.ITA.InsuranceTransfers.preferredCost_le`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L201), [`Canteen.ITA.InsuranceTransfers.transfereeInclusion`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L209), [`Canteen.ITA.InsuranceTransfers.start`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L225), [`Canteen.ITA.InsuranceTransfers.sale`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L231), [`Canteen.ITA.InsuranceTransfers.foreclose`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L244), [`Canteen.ITA.InsuranceTransfers.reserveAllowed`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L249), [`Canteen.ITA.InsuranceTransfers.explain`](../../Canteen/ITA/S138/InsuranceTransfers.lean#L251)

### R340. Insurers carrying on business in and outside Canada

**Status:** proven · **Citation:** ITA 138(1), (2)-(2.6), (4.01), (4.4)-(4.6), (5), (5.1), (8), (10), (15); 138(12) designated foreign insurance business · **Uses:** R252, R339

Anyone undertaking insurance risks carries on an insurance business; a multinational Canadian life insurer or a non-resident insurer counts only its Canadian business and the revenue and gains of designated insurance property; a foreign business not more than 90% arm's length foreign risk is designated, bringing its specified Canadian risks (including those deemed by 95(2)(a.21) or an avoidance purpose, and ceding income) into the Canadian business and its affiliates' arrangements into non-active income; carrying costs of idle land and construction are capitalized, also through affiliates; interest is deductible only for designated property and policy deposits; and foreign tax on a life insurer's insurance business gets no relief. Proven: undesignated property changes nothing in the Canadian computation, and the interest allowed never exceeds the interest paid.

**Lean:** [`Canteen.ITA.MultinationalInsurers.insuranceBusiness`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L53), [`Canteen.ITA.MultinationalInsurers.Insurer.split`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L66), [`Canteen.ITA.MultinationalInsurers.investmentRevenue`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L79), [`Canteen.ITA.MultinationalInsurers.gains`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L82), [`Canteen.ITA.MultinationalInsurers.markToMarketRules`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L86), [`Canteen.ITA.MultinationalInsurers.undesignated_ignored`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L89), [`Canteen.ITA.MultinationalInsurers.designatedForeign`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L96), [`Canteen.ITA.MultinationalInsurers.InsuredRisk.specifiedCanadian`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L110), [`Canteen.ITA.MultinationalInsurers.treatment`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L122), [`Canteen.ITA.MultinationalInsurers.addedToCanada`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L140), [`Canteen.ITA.MultinationalInsurers.Period.included`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L170), [`Canteen.ITA.MultinationalInsurers.Period.addedTo`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L172), [`Canteen.ITA.MultinationalInsurers.completed`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L179), [`Canteen.ITA.MultinationalInsurers.interestDeductible`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L193), [`Canteen.ITA.MultinationalInsurers.premiumReserveAllowed`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L197), [`Canteen.ITA.MultinationalInsurers.foreignTaxRelief`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L200), [`Canteen.ITA.MultinationalInsurers.interest_le`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L203), [`Canteen.ITA.MultinationalInsurers.explain`](../../Canteen/ITA/S138/MultinationalInsurers.lean#L214)

### R341. The IFRS 17 transition: signs, reporting, excluded policies and continuity

**Status:** proven · **Citation:** ITA 138(12.1)-(12.3), (17.1), (20)-(25) · **Uses:** R249, R339, R340

Insurance contract balances are signed by how they are reported (reversed for reinsurance held); reported amounts come from IFRS statements, the accepted or a consistent non-consolidated balance sheet, or are nil; the IFRS reserve transition amount is computed without excluded policies, net of acquisition costs 18(9.02) denied; a parent on a wind-up, a new corporation on an amalgamation and a related transferee of an insurance business continue the five-year reversal; and otherwise a discontinued business takes the unreversed balance into its last year, an insurer ceasing to exist being treated as ceasing the business at the latest just before its last year-end. Proven: the insurer's and successor's reversals together are exactly the original schedule, and discontinuance completes the reversal.

**Lean:** [`Canteen.ITA.TransitionContinuity.signed`](../../Canteen/ITA/S138/TransitionContinuity.lean#L38), [`Canteen.ITA.TransitionContinuity.source`](../../Canteen/ITA/S138/TransitionContinuity.lean#L46), [`Canteen.ITA.TransitionContinuity.ifrsTransition`](../../Canteen/ITA/S138/TransitionContinuity.lean#L55), [`Canteen.ITA.TransitionContinuity.continued`](../../Canteen/ITA/S138/TransitionContinuity.lean#L65), [`Canteen.ITA.TransitionContinuity.continued_whole`](../../Canteen/ITA/S138/TransitionContinuity.lean#L71), [`Canteen.ITA.TransitionContinuity.transferApplies`](../../Canteen/ITA/S138/TransitionContinuity.lean#L75), [`Canteen.ITA.TransitionContinuity.transferred`](../../Canteen/ITA/S138/TransitionContinuity.lean#L79), [`Canteen.ITA.TransitionContinuity.discontinue`](../../Canteen/ITA/S138/TransitionContinuity.lean#L87), [`Canteen.ITA.TransitionContinuity.discontinue_completes`](../../Canteen/ITA/S138/TransitionContinuity.lean#L94), [`Canteen.ITA.TransitionContinuity.ceasedAt`](../../Canteen/ITA/S138/TransitionContinuity.lean#L98), [`Canteen.ITA.TransitionContinuity.explain`](../../Canteen/ITA/S138/TransitionContinuity.lean#L102)

### R342. Mutual fund corporations: refund interest, section 84, fund switches and start-ups

**Status:** proven · **Citation:** ITA 131(3)-(4.1), (8.01), (11) · **Uses:** R254, R341

A capital gains refund may be applied to other liabilities and carries interest from the later of 120 days after the year-end and 30 days after a late return, overpaid interest being clawed back; section 84 deems no dividends from a mutual fund corporation (unless an electing labour-sponsored corporation); a switch between investment-fund classes of a mutual fund corporation gets no 51, 85, 85.1, 86 or 87 rollover unless it is a bona fide whole-class reorganization, a same-class switch within one fund, or a Desjardins same-fund exchange, all backed by the same property; corporations incorporated in 2015 to March 21, 2016 could elect to be mutual fund corporations until 2017; and a prescribed labour-sponsored corporation loses its capital dividend account. Proven: a refund applied and paid adds up to the refund.

**Lean:** [`Canteen.ITA.FundSwitches.interestStart`](../../Canteen/ITA/S131/FundSwitches.lean#L43), [`Canteen.ITA.FundSwitches.interestDays`](../../Canteen/ITA/S131/FundSwitches.lean#L51), [`Canteen.ITA.FundSwitches.overpaidInterest`](../../Canteen/ITA/S131/FundSwitches.lean#L54), [`Canteen.ITA.FundSwitches.applyRefund`](../../Canteen/ITA/S131/FundSwitches.lean#L57), [`Canteen.ITA.FundSwitches.applied_whole`](../../Canteen/ITA/S131/FundSwitches.lean#L62), [`Canteen.ITA.FundSwitches.section84Applies`](../../Canteen/ITA/S131/FundSwitches.lean#L66), [`Canteen.ITA.FundSwitches.Exchange`](../../Canteen/ITA/S131/FundSwitches.lean#L72), [`Canteen.ITA.FundSwitches.Exchange.rolloverAvailable`](../../Canteen/ITA/S131/FundSwitches.lean#L90), [`Canteen.ITA.FundSwitches.switch`](../../Canteen/ITA/S131/FundSwitches.lean#L97), [`Canteen.ITA.FundSwitches.deemedMutualFund`](../../Canteen/ITA/S131/FundSwitches.lean#L103), [`Canteen.ITA.FundSwitches.lsvcc`](../../Canteen/ITA/S131/FundSwitches.lean#L123), [`Canteen.ITA.FundSwitches.explain`](../../Canteen/ITA/S131/FundSwitches.lean#L128)

### R343. Foreign accrual business income of CCPCs

**Status:** proven · **Citation:** ITA 93.4 · **Uses:** R173, R342

A CCPC or substantive CCPC may elect to treat the part of its controlled foreign affiliates' FAPI that would not be aggregate investment income of a CCPC (and is not derived from deductible related payments), its foreign accrual business income, separately: its 91(4) deduction for that part uses the general relevant tax factor of 4, and the rest its own factor of 1.9; taxable surplus dividends are treated as paid first from FABI surplus pro rata, with 113(1)(b) and (c) at 4 against the underlying FABI surplus tax; elections for years before 2026 may be made by the due date for the first year after 2025; and the tax-free surplus balance is computed on the same split. Proven: FABI never exceeds the qualifying income, and the split deduction never exceeds the inclusion.

**Lean:** [`Canteen.ITA.ForeignAccrualBusinessIncome.Component`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L40), [`Canteen.ITA.ForeignAccrualBusinessIncome.Component.qualifies`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L51), [`Canteen.ITA.ForeignAccrualBusinessIncome.fabi`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L53), [`Canteen.ITA.ForeignAccrualBusinessIncome.fabi_le`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L60), [`Canteen.ITA.ForeignAccrualBusinessIncome.Inclusion`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L67), [`Canteen.ITA.ForeignAccrualBusinessIncome.fabiDeduction`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L80), [`Canteen.ITA.ForeignAccrualBusinessIncome.excessDeduction`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L84), [`Canteen.ITA.ForeignAccrualBusinessIncome.deduction`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L87), [`Canteen.ITA.ForeignAccrualBusinessIncome.deduction_le`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L94), [`Canteen.ITA.ForeignAccrualBusinessIncome.SurplusDividend`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L104), [`Canteen.ITA.ForeignAccrualBusinessIncome.fabiSurplusDividend`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L117), [`Canteen.ITA.ForeignAccrualBusinessIncome.dividendDeduction`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L121), [`Canteen.ITA.ForeignAccrualBusinessIncome.timely`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L140), [`Canteen.ITA.ForeignAccrualBusinessIncome.taxFreeSurplus`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L148), [`Canteen.ITA.ForeignAccrualBusinessIncome.explain`](../../Canteen/ITA/S93_4/ForeignAccrualBusinessIncome.lean#L153)

### R344. Non-share foreign corporations and specified unit trusts

**Status:** proven · **Citation:** ITA 93.2, 93.3 · **Uses:** R173, R343

Equity interests in a non-resident corporation without share capital are classes of 100 shares each, held by value, and a contribution of affiliate shares or debt that increases a class's value is an exchange for new shares unless elected out; and an Australian or Indian unit trust in which a Canadian taxpayer's foreign affiliate and its non-arm's length persons hold at least 10% of a class is, for the taxpayer's affiliate results, 233.4 and 212.3, a non-resident corporation with classes of 100 shares, controlled by the Canadian taxpayer with the greatest equity percentage, with 94.2 switched off. Proven: no holder is deemed to own more than the 100 shares of a class.

**Lean:** [`Canteen.ITA.ForeignEntityShares.deemedShares`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L43), [`Canteen.ITA.ForeignEntityShares.classes`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L48), [`Canteen.ITA.ForeignEntityShares.deemed_le_100`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L60), [`Canteen.ITA.ForeignEntityShares.equityInterest`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L70), [`Canteen.ITA.ForeignEntityShares.newSharesIssued`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L75), [`Canteen.ITA.ForeignEntityShares.Trust.specified`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L90), [`Canteen.ITA.ForeignEntityShares.Situation.applies`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L107), [`Canteen.ITA.ForeignEntityShares.controller`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L112), [`Canteen.ITA.ForeignEntityShares.deemedControlled`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L118), [`Canteen.ITA.ForeignEntityShares.section94_2Applies`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L123), [`Canteen.ITA.ForeignEntityShares.purposes`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L126), [`Canteen.ITA.ForeignEntityShares.explain`](../../Canteen/ITA/S93_2/ForeignEntityShares.lean#L130)

### R345. Tax on carved-out income

**Status:** proven · **Citation:** ITA 209 (Part XII.1) · **Uses:** R169, R344

Resource interests carved out to transfer deductions (capped production payments, interests expected to end or shrink within 10 years or a head lease's remaining term, those others may acquire, or flow-through interests, held to reduce this tax) are carved-out property unless earned by farming in, retained by the farmor, taken on a sale, retained on a disposition or acquired from a non-arm's length person without an avoidance purpose, held by an exempt person or prescribed; their income without section 20, Subdivision E and 104 deductions, less attributable COGPE and oil sands CDE, is taxed at 45%, paid in monthly instalments. Proven: the tax never exceeds the carved-out income, and the instalments and balance add up to it.

**Lean:** [`Canteen.ITA.CarvedOutIncome.Property`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L45), [`Canteen.ITA.CarvedOutIncome.Property.horizon`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L62), [`Canteen.ITA.CarvedOutIncome.Property.shortLived`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L65), [`Canteen.ITA.CarvedOutIncome.Exclusion.survives`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L69), [`Canteen.ITA.CarvedOutIncome.Property.carvedOut`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L74), [`Canteen.ITA.CarvedOutIncome.headLease`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L81), [`Canteen.ITA.CarvedOutIncome.Income.carvedOut`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L94), [`Canteen.ITA.CarvedOutIncome.tax`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L96), [`Canteen.ITA.CarvedOutIncome.instalments`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L100), [`Canteen.ITA.CarvedOutIncome.tax_le`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L105), [`Canteen.ITA.CarvedOutIncome.instalments_whole`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L110), [`Canteen.ITA.CarvedOutIncome.explain`](../../Canteen/ITA/S209/CarvedOutIncome.lean#L112)

### R346. Taxation years and a ceasing partnership's fiscal period

**Status:** proven · **Citation:** ITA 249(1)-(3), 99 · **Uses:** R215, R345

A corporation's or resident partnership's taxation year is its fiscal period, a graduated rate estate's its accounting period, and anyone else's the calendar year; a year referred to by a calendar year is each one ending in it; a corporation whose long fiscal period leaves a calendar year without a year-end is deemed to have one on December 31; and a partnership that would cease to exist but for 98(1) ends its fiscal period just before, unless a resident individual member validly elects to keep its normal year-end. Proven: inserting the deemed year-ends keeps every actual one.

**Lean:** [`Canteen.ITA.TaxationYear.period`](../../Canteen/ITA/S249/TaxationYear.lean#L38), [`Canteen.ITA.TaxationYear.referredTo`](../../Canteen/ITA/S249/TaxationYear.lean#L44), [`Canteen.ITA.TaxationYear.withDeemedEnds`](../../Canteen/ITA/S249/TaxationYear.lean#L49), [`Canteen.ITA.TaxationYear.kept`](../../Canteen/ITA/S249/TaxationYear.lean#L55), [`Canteen.ITA.TaxationYear.endsOn`](../../Canteen/ITA/S249/TaxationYear.lean#L67), [`Canteen.ITA.TaxationYear.Member.validElection`](../../Canteen/ITA/S249/TaxationYear.lean#L80), [`Canteen.ITA.TaxationYear.memberPeriodEnd`](../../Canteen/ITA/S249/TaxationYear.lean#L82), [`Canteen.ITA.TaxationYear.explain`](../../Canteen/ITA/S249/TaxationYear.lean#L86)

### R347. Surrenders and seizures: definitions, foreign-currency debts and reserves

**Status:** proven · **Citation:** ITA 79(1), (5)-(7), 79.1(1), (2.1), (3), (4) · **Uses:** R187, R346

Creditors include mortgagees and conditional sellers, property excludes money and government debt, and a debt's specified amount is its principal and accrued interest; a shareholder or employee benefit for paying a debt counted on a surrender is a repayment of assistance; the creditor's acquisition is no payment by the debtor; foreign-currency debts count at the rate when issued; a debt's specified cost is its adjusted cost base or its cost amount net of the bad-debt part; foreign resource property is not seized from non-residents; and the creditor's reserves for the earlier sale are reduced by the cost adjustments on seizure. Proven: the reduced reserve never exceeds the reserve claimed, and a non-capital debt's specified cost never exceeds its cost amount.

**Lean:** [`Canteen.ITA.SurrenderDefinitions.isProperty`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L37), [`Canteen.ITA.SurrenderDefinitions.specifiedAmount`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L42), [`Canteen.ITA.SurrenderDefinitions.creditor`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L45), [`Canteen.ITA.SurrenderDefinitions.specifiedCost`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L48), [`Canteen.ITA.SurrenderDefinitions.atIssueRate`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L54), [`Canteen.ITA.SurrenderDefinitions.repaymentOfAssistance`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L57), [`Canteen.ITA.SurrenderDefinitions.paidByAcquisition`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L62), [`Canteen.ITA.SurrenderDefinitions.seized`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L67), [`Canteen.ITA.SurrenderDefinitions.reserveAfterSeizure`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L71), [`Canteen.ITA.SurrenderDefinitions.reserve_le`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L74), [`Canteen.ITA.SurrenderDefinitions.specified_le`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L76), [`Canteen.ITA.SurrenderDefinitions.explain`](../../Canteen/ITA/S79/SurrenderDefinitions.lean#L79)

### R348. Non-resident businesses: investment services, resource cessation, actors and agreements

**Status:** proven · **Citation:** ITA 115.2, 115(2.1), (2.2), (4)-(6), 115.1 · **Uses:** R169, R347

A non-resident fund or investor does not carry on business in Canada merely because a Canadian service provider manages, trades, administers or markets qualified investments for it, if an individual is unaffiliated, a fund has not courted Canadian investors or filed a prospectus and (after a year) is no more than 25% owned by the provider's affiliates, or a partnership is new, mostly unaffiliated or its member unaffiliated; a non-resident actor's Part XIII amounts stay out of taxable income earned in Canada without a 216.1 election, the loan-out corporation's later payment being neither deductible nor taxable; a non-resident leaving its Canadian resource businesses has a year-end and a deemed disposition of its resource property at value; and competent-authority agreements bind.

**Lean:** [`Canteen.ITA.InvestmentServices.Investment.qualified`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L50), [`Canteen.ITA.InvestmentServices.Service.designated`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L59), [`Canteen.ITA.InvestmentServices.designatedEntity`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L77), [`Canteen.ITA.InvestmentServices.safeHarbour`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L80), [`Canteen.ITA.InvestmentServices.armsLengthFor247`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L89), [`Canteen.ITA.InvestmentServices.actorIncluded`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L94), [`Canteen.ITA.InvestmentServices.actorPayment`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L97), [`Canteen.ITA.InvestmentServices.Cessation.applies`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L114), [`Canteen.ITA.InvestmentServices.Cessation.gains`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L116), [`Canteen.ITA.InvestmentServices.Cessation.newCosts`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L118), [`Canteen.ITA.InvestmentServices.binding`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L123), [`Canteen.ITA.InvestmentServices.no_provider`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L126), [`Canteen.ITA.InvestmentServices.newCosts_length`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L129), [`Canteen.ITA.InvestmentServices.explain`](../../Canteen/ITA/S115_2/InvestmentServices.lean#L132)

### R349. Advertising in foreign newspapers, periodicals and broadcasters

**Status:** proven · **Citation:** ITA 19, 19.01, 19.1 · **Uses:** R348

An outlay for newspaper advertising directed primarily to a market in Canada is deductible only in a Canadian issue (set, printed, edited and published in Canada, or set or printed partly in the United States) of a Canadian newspaper, one whose publishing right is held by citizens, 3/4-Canadian partnerships, associations or corporations (looking through holding corporations by value and partnerships by their least share of income), not held in trust for others nor controlled in fact by others, with a 12-month grace on ceasing, or in a twice-yearly special Canada edition; periodical advertising directed at Canada is fully deductible at 80% original editorial content and half deductible below; and advertising directed to Canada on a foreign broadcaster is not deductible.

**Lean:** [`Canteen.ITA.Advertising.throughHolding`](../../Canteen/ITA/S19/Advertising.lean#L40), [`Canteen.ITA.Advertising.throughPartnership`](../../Canteen/ITA/S19/Advertising.lean#L45), [`Canteen.ITA.Advertising.Capital.qualifies`](../../Canteen/ITA/S19/Advertising.lean#L78), [`Canteen.ITA.Advertising.Holder.qualifies`](../../Canteen/ITA/S19/Advertising.lean#L83), [`Canteen.ITA.Advertising.Newspaper.qualifiesNow`](../../Canteen/ITA/S19/Advertising.lean#L102), [`Canteen.ITA.Advertising.Newspaper.canadian`](../../Canteen/ITA/S19/Advertising.lean#L106), [`Canteen.ITA.Advertising.Issue.canadian`](../../Canteen/ITA/S19/Advertising.lean#L126), [`Canteen.ITA.Advertising.Issue.usExcepted`](../../Canteen/ITA/S19/Advertising.lean#L134), [`Canteen.ITA.Advertising.newspaperDeductible`](../../Canteen/ITA/S19/Advertising.lean#L138), [`Canteen.ITA.Advertising.periodicalDeductible`](../../Canteen/ITA/S19/Advertising.lean#L147), [`Canteen.ITA.Advertising.Station.foreign`](../../Canteen/ITA/S19/Advertising.lean#L161), [`Canteen.ITA.Advertising.broadcastDeductible`](../../Canteen/ITA/S19/Advertising.lean#L167), [`Canteen.ITA.Advertising.newspaper_le`](../../Canteen/ITA/S19/Advertising.lean#L175), [`Canteen.ITA.Advertising.periodical_half`](../../Canteen/ITA/S19/Advertising.lean#L185), [`Canteen.ITA.Advertising.canadian_issue_excepted`](../../Canteen/ITA/S19/Advertising.lean#L194), [`Canteen.ITA.Advertising.explain`](../../Canteen/ITA/S19/Advertising.lean#L199)

### R350. Expropriation assets received for a business or affiliate taken abroad

**Status:** proven · **Citation:** ITA 80.1 · **Uses:** R173, R221, R349

Foreign government bonds received for a foreign business or affiliate expropriated may, on election, cost their principal or a lower designated amount, which is also the proceeds for the property but not below its cost amount; on a further election, the foreign tax on each interest receipt is added to the ACB (up to the tax times the ACB over the net interest), interest is deductible up to that addition plus the greater of the ACB and the adjusted principal amount, interest comes before a simultaneous capital receipt, capital received above that greater amount is income, and the added tax is not creditable; bonds received from an affiliate as a dividend or in settlement of its debt cost their principal, the dividend net of 91 and 113 is deductible against the class's ACB, and later losses on the shares or debt are nil.

**Lean:** [`Canteen.ITA.ExpropriationAssets.Asset.cost`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L44), [`Canteen.ITA.ExpropriationAssets.proceeds`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L50), [`Canteen.ITA.ExpropriationAssets.validDesignations`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L53), [`Canteen.ITA.ExpropriationAssets.consolidate`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L56), [`Canteen.ITA.ExpropriationAssets.taxAddition`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L75), [`Canteen.ITA.ExpropriationAssets.interestDeduction`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L80), [`Canteen.ITA.ExpropriationAssets.Position.afterInterest`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L84), [`Canteen.ITA.ExpropriationAssets.capitalIncome`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L89), [`Canteen.ITA.ExpropriationAssets.Position.afterCapital`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L93), [`Canteen.ITA.ExpropriationAssets.Position.receive`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L97), [`Canteen.ITA.ExpropriationAssets.Position.run`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L103), [`Canteen.ITA.ExpropriationAssets.creditableTax`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L111), [`Canteen.ITA.ExpropriationAssets.affiliateDeduction`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L116), [`Canteen.ITA.ExpropriationAssets.perShareReduction`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L119), [`Canteen.ITA.ExpropriationAssets.nilAfterElection`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L122), [`Canteen.ITA.ExpropriationAssets.settlementDividend`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L126), [`Canteen.ITA.ExpropriationAssets.addition_le_tax`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L130), [`Canteen.ITA.ExpropriationAssets.deduction_le`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L135), [`Canteen.ITA.ExpropriationAssets.cost_le`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L137), [`Canteen.ITA.ExpropriationAssets.explain`](../../Canteen/ITA/S80_1/ExpropriationAssets.lean#L142)

### R351. Securities taken for an income debt, grain tickets, and debts moved into or out of a Canadian business

**Status:** proven · **Citation:** ITA 76, 76.1 · **Uses:** R167, R225, R350

A security or evidence of indebtedness taken in satisfaction of a payable debt that would be income is income at its value when received (or when the debt becomes payable, if received earlier and not payable before then); a cash purchase ticket for Canadian grain delivered to an elevator and payable without interest after the year-end is income in the next year; and a non-resident's foreign-currency debt leaving its Canadian business is deemed settled at its principal then, one entering it being measured from its Canadian dollar amount then.

**Lean:** [`Canteen.ITA.PaymentInKind.included`](../../Canteen/ITA/S76/PaymentInKind.lean#L30), [`Canteen.ITA.PaymentInKind.receivedOn`](../../Canteen/ITA/S76/PaymentInKind.lean#L34), [`Canteen.ITA.PaymentInKind.Grain.listed`](../../Canteen/ITA/S76/PaymentInKind.lean#L44), [`Canteen.ITA.PaymentInKind.Ticket.deferred`](../../Canteen/ITA/S76/PaymentInKind.lean#L57), [`Canteen.ITA.PaymentInKind.Ticket.yearIncluded`](../../Canteen/ITA/S76/PaymentInKind.lean#L60), [`Canteen.ITA.PaymentInKind.fx`](../../Canteen/ITA/S76/PaymentInKind.lean#L65), [`Canteen.ITA.PaymentInKind.Debt.leave`](../../Canteen/ITA/S76/PaymentInKind.lean#L77), [`Canteen.ITA.PaymentInKind.Debt.enter`](../../Canteen/ITA/S76/PaymentInKind.lean#L82), [`Canteen.ITA.PaymentInKind.Debt.repay`](../../Canteen/ITA/S76/PaymentInKind.lean#L86), [`Canteen.ITA.PaymentInKind.fx_one_sided`](../../Canteen/ITA/S76/PaymentInKind.lean#L92), [`Canteen.ITA.PaymentInKind.enter_measured`](../../Canteen/ITA/S76/PaymentInKind.lean#L95), [`Canteen.ITA.PaymentInKind.ticket_next`](../../Canteen/ITA/S76/PaymentInKind.lean#L98), [`Canteen.ITA.PaymentInKind.explain`](../../Canteen/ITA/S76/PaymentInKind.lean#L101)

### R352. Outlays denied: bribes and non-compliant short-term rentals

**Status:** proven · **Citation:** ITA 67.5, 67.7 · **Uses:** R210, R351

No deduction is allowed for an outlay made to commit (or conspire to commit) foreign bribery or a listed Criminal Code corruption offence, and any year may be reassessed for it; and the expenses of a residential property rented or offered for under 90 consecutive days are denied in the proportion of its short-term rental days on which the province or municipality prohibited it or it lacked a required registration, licence or permit.

**Lean:** [`Canteen.ITA.DeniedOutlays.Offence.listed`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L39), [`Canteen.ITA.DeniedOutlays.bribeDeductible`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L43), [`Canteen.ITA.DeniedOutlays.reassessable`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L49), [`Canteen.ITA.DeniedOutlays.LocalRule.compliant`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L70), [`Canteen.ITA.DeniedOutlays.Day.nonCompliant`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L75), [`Canteen.ITA.DeniedOutlays.shortTerm`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L78), [`Canteen.ITA.DeniedOutlays.shortTermDays`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L84), [`Canteen.ITA.DeniedOutlays.nonCompliantDays`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L87), [`Canteen.ITA.DeniedOutlays.nonCompliantAmount`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L90), [`Canteen.ITA.DeniedOutlays.rentalDeductible`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L95), [`Canteen.ITA.DeniedOutlays.nonCompliant_days_le`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L101), [`Canteen.ITA.DeniedOutlays.nonCompliant_le`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L109), [`Canteen.ITA.DeniedOutlays.compliant_all`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L116), [`Canteen.ITA.DeniedOutlays.explain`](../../Canteen/ITA/S67_7/DeniedOutlays.lean#L119)

### R353. Income and loss from a business or property, and a proprietor's fiscal periods

**Status:** proven · **Citation:** ITA 9, 11, 13(5.5), (12), (18.1), 18(9.02) · **Uses:** R96, R143, R352

Income from a business or property is its profit for the year and a loss is computed by the same rules, capital gains and losses on disposing of a property being no part of its income or loss; a proprietor's business income for a year is that of the fiscal periods ending in it (plus 34.1 additional income); a 20(1)(cc) amount on account of capital cost is capital cost allowance in the later of the year and the year of acquisition; a lease cancellation payment is not for the use of the property; the Class 43.1 Technical Guide is conclusive on engineering matters; and an insurer's acquisition outlay is for services in the year the policy is issued.

**Lean:** [`Canteen.ITA.BusinessIncome.counted`](../../Canteen/ITA/S9/BusinessIncome.lean#L43), [`Canteen.ITA.BusinessIncome.profit`](../../Canteen/ITA/S9/BusinessIncome.lean#L45), [`Canteen.ITA.BusinessIncome.proprietorIncome`](../../Canteen/ITA/S9/BusinessIncome.lean#L59), [`Canteen.ITA.BusinessIncome.forUseOfProperty`](../../Canteen/ITA/S9/BusinessIncome.lean#L66), [`Canteen.ITA.BusinessIncome.deemedCcaYear`](../../Canteen/ITA/S9/BusinessIncome.lean#L69), [`Canteen.ITA.BusinessIncome.meetsCriteria`](../../Canteen/ITA/S9/BusinessIncome.lean#L72), [`Canteen.ITA.BusinessIncome.servicesYear`](../../Canteen/ITA/S9/BusinessIncome.lean#L76), [`Canteen.ITA.BusinessIncome.profit_one_sided`](../../Canteen/ITA/S9/BusinessIncome.lean#L81), [`Canteen.ITA.BusinessIncome.single_period`](../../Canteen/ITA/S9/BusinessIncome.lean#L84), [`Canteen.ITA.BusinessIncome.deemed_after_acquired`](../../Canteen/ITA/S9/BusinessIncome.lean#L87), [`Canteen.ITA.BusinessIncome.explain`](../../Canteen/ITA/S9/BusinessIncome.lean#L89)

### R354. Mandatory disclosure: who files, when, exclusions and voluntary filing; GAAR assessments of others

**Status:** proven · **Citation:** ITA 237.3(3)-(17), 237.4(2)-(18), 237.5(2)-(9), 245(5.3)-(8) · **Uses:** R177, R182, R353

A notifiable transaction (or one substantially similar, read broadly) is reported by each person expecting a benefit and one entering into it for them, unless they took prudent care, within 90 days of the earliest of becoming obliged and entering into it, and by each advisor, promoter and related fee earner who knew or should have known, by the earliest of those days, an employer's or partnership's return covering its people and clerical help never obliged; one return covers a series; a reported tax shelter or flow-through share takes a series out of 237.3 unless used to avoid it; voluntary returns filed on time, or up to a year late with a 1-year extension, are deemed filed for 245(5.1); reporting corporations file each uncertain tax treatment by the filing-due date; and anyone may ask within 180 days of another's GAAR reassessment to be assessed on the same transaction.

**Lean:** [`Canteen.ITA.DisclosureFiling.Person.mustFile`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L66), [`Canteen.ITA.DisclosureFiling.earliest`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L83), [`Canteen.ITA.DisclosureFiling.Dates.first`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L90), [`Canteen.ITA.DisclosureFiling.deadlineAB`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L92), [`Canteen.ITA.DisclosureFiling.deadlineCD`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L95), [`Canteen.ITA.DisclosureFiling.substantiallySimilar`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L100), [`Canteen.ITA.DisclosureFiling.stillReportable`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L104), [`Canteen.ITA.DisclosureFiling.covered`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L109), [`Canteen.ITA.DisclosureFiling.voluntary`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L114), [`Canteen.ITA.DisclosureFiling.uncertainReturns`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L123), [`Canteen.ITA.DisclosureFiling.requestValid`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L128), [`Canteen.ITA.DisclosureFiling.permittedAdjustments`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L132), [`Canteen.ITA.DisclosureFiling.clerical_never`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L137), [`Canteen.ITA.DisclosureFiling.earliest_le`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L140), [`Canteen.ITA.DisclosureFiling.deadlineCD_none`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L144), [`Canteen.ITA.DisclosureFiling.explain`](../../Canteen/ITA/S237_4/DisclosureFiling.lean#L146)

### R355. Tax shelters: the definition, identification numbers, promoters, investors' claims and penalties

**Status:** proven · **Citation:** ITA 237.1 · **Uses:** R260, R354

A leveraged gifting arrangement is a tax shelter, and so is a gift-of-property arrangement or a property (not a flow-through share or prescribed property) for which the deductions, losses and other tax amounts represented for the years ending within four years at some year-end equal or exceed its cost less expected prescribed benefits; promoters must obtain an identification number, sell only in its designated year, display it with the legend and file information returns by the end of February (or 30 days after discontinuing); investors claim nothing without the form or while a promoter penalty is unpaid; and early sales or false applications cost the greater of $500 and 25% of the consideration or represented donation value, unreported investors 25%.

**Lean:** [`Canteen.ITA.TaxShelters.testYears`](../../Canteen/ITA/S237_1/TaxShelters.lean#L59), [`Canteen.ITA.TaxShelters.taxShelter`](../../Canteen/ITA/S237_1/TaxShelters.lean#L66), [`Canteen.ITA.TaxShelters.promoter`](../../Canteen/ITA/S237_1/TaxShelters.lean#L74), [`Canteen.ITA.TaxShelters.salePermitted`](../../Canteen/ITA/S237_1/TaxShelters.lean#L80), [`Canteen.ITA.TaxShelters.legends`](../../Canteen/ITA/S237_1/TaxShelters.lean#L87), [`Canteen.ITA.TaxShelters.claimable`](../../Canteen/ITA/S237_1/TaxShelters.lean#L95), [`Canteen.ITA.TaxShelters.returnDue`](../../Canteen/ITA/S237_1/TaxShelters.lean#L101), [`Canteen.ITA.TaxShelters.earlySalePenalty`](../../Canteen/ITA/S237_1/TaxShelters.lean#L110), [`Canteen.ITA.TaxShelters.unreportedPenalty`](../../Canteen/ITA/S237_1/TaxShelters.lean#L114), [`Canteen.ITA.TaxShelters.limitedRecourse_always`](../../Canteen/ITA/S237_1/TaxShelters.lean#L118), [`Canteen.ITA.TaxShelters.flowThrough_never`](../../Canteen/ITA/S237_1/TaxShelters.lean#L120), [`Canteen.ITA.TaxShelters.penalty_floor`](../../Canteen/ITA/S237_1/TaxShelters.lean#L123), [`Canteen.ITA.TaxShelters.due_le`](../../Canteen/ITA/S237_1/TaxShelters.lean#L125), [`Canteen.ITA.TaxShelters.explain`](../../Canteen/ITA/S237_1/TaxShelters.lean#L130)

### R356. Partnerships: transfers without election, the bump denial, preserved capital cost, dilutions and Canadian partnerships

**Status:** proven · **Citation:** ITA 97(1), (3)-(5), 100(1.3)-(1.5), 102 · **Uses:** R102, R103, R355

A member's transfer to a partnership without election is at fair market value; the 97(2) election is denied for bump-ineligible property dropped in after an acquisition of control ahead of an 88(1)(d) partnership bump; depreciable property rolled in below its capital cost keeps that capital cost with the difference deemed claimed; a sale of an interest to a non-resident is excepted from 100(1) where 90% of the property is used in Canadian permanent establishments; a dilution to avoid 100(1) is a deemed gain of the value lost; and a Canadian partnership has only resident members, member partnerships included.

**Lean:** [`Canteen.ITA.PartnershipTransfers.withoutElection`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L37), [`Canteen.ITA.PartnershipTransfers.BumpSeries.blocks`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L55), [`Canteen.ITA.PartnershipTransfers.Depreciable.ucc`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L69), [`Canteen.ITA.PartnershipTransfers.preserved`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L71), [`Canteen.ITA.PartnershipTransfers.peException`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L77), [`Canteen.ITA.PartnershipTransfers.dilutionGain`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L82), [`Canteen.ITA.PartnershipTransfers.Member.resident`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L94), [`Canteen.ITA.PartnershipTransfers.canadianPartnership`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L98), [`Canteen.ITA.PartnershipTransfers.preserved_ucc`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L103), [`Canteen.ITA.PartnershipTransfers.no_dilution_gain`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L111), [`Canteen.ITA.PartnershipTransfers.explain`](../../Canteen/ITA/S97/PartnershipTransfers.lean#L114)

### R357. Non-residents disposing of taxable Canadian property: notices, payments, certificates and excluded property

**Status:** proven · **Citation:** ITA 116(1)-(4), (5.02), (5.1), (5.2), (5.4), (6)-(8) · **Uses:** R84, R356

A non-resident disposing of taxable Canadian property that is not excluded (listed shares, debt, fund units, ordinary inventory, regulated insurers' and banks' property, property taxable only by deeming, options and interests in them, and treaty-exempt property unless sold to a related buyer who gave no notice) may notify in advance and, paying 25% of the estimated gain, obtain a certificate limited to the estimate, and must otherwise notify within 10 days of disposing unless the advance notice covered the buyer, proceeds and ACB; gifts and non-arm's length sales use value; (5.2) property follows its own certificate; and certificates for residential property may be refused while Underused Housing Tax obligations are outstanding.

**Lean:** [`Canteen.ITA.ClearanceCertificates.Property.treatyExempt`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L57), [`Canteen.ITA.ClearanceCertificates.Property.excluded`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L60), [`Canteen.ITA.ClearanceCertificates.Property.inRegime`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L68), [`Canteen.ITA.ClearanceCertificates.measure`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L73), [`Canteen.ITA.ClearanceCertificates.payment`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L77), [`Canteen.ITA.ClearanceCertificates.afterNoticeRequired`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L87), [`Canteen.ITA.ClearanceCertificates.afterNoticeDue`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L93), [`Canteen.ITA.ClearanceCertificates.purchaserNoticeTimely`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L96), [`Canteen.ITA.ClearanceCertificates.certificateIssued`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L101), [`Canteen.ITA.ClearanceCertificates.certificateLimit`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L106), [`Canteen.ITA.ClearanceCertificates.payment_le`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L109), [`Canteen.ITA.ClearanceCertificates.excluded_listed`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L112), [`Canteen.ITA.ClearanceCertificates.explain`](../../Canteen/ITA/S116/ClearanceCertificates.lean#L115)

### R358. Part XIII withholding: who withholds, exceptions and liability; the rental election's mechanics

**Status:** proven · **Citation:** ITA 215, 216(1)-(8) · **Uses:** R83, R357

The payer of an amount subject to Part XIII tax withholds and remits it (a paying agent or a receiving agent instead where one is involved), except an emigrating corporation's deemed dividend to an arm's length non-resident corporation and an individual's residential rent (which the non-resident remits itself), and a payer that fails is liable for the shortfall and may recover it; a 216 return is due within 24 months, or 6 with an undertaking under which the agent remits 25% of the net rent available and tops up to 25% of the gross if the non-resident defaults; the tax withheld over the 216 tax is refunded; and a later disposition producing recapture of CCA claimed under 216 requires a return including it.

**Lean:** [`Canteen.ITA.PartXIIIRemittance.remitter`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L60), [`Canteen.ITA.PartXIIIRemittance.tax`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L68), [`Canteen.ITA.PartXIIIRemittance.failureLiability`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L71), [`Canteen.ITA.PartXIIIRemittance.electionDeadlineMonths`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L76), [`Canteen.ITA.PartXIIIRemittance.refund`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L79), [`Canteen.ITA.PartXIIIRemittance.nr6Remittance`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L82), [`Canteen.ITA.PartXIIIRemittance.nr6Shortfall`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L85), [`Canteen.ITA.PartXIIIRemittance.laterReturnRequired`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L90), [`Canteen.ITA.PartXIIIRemittance.laterInclusion`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L94), [`Canteen.ITA.PartXIIIRemittance.shortfall_tops_up`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L99), [`Canteen.ITA.PartXIIIRemittance.nr6_le_gross`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L102), [`Canteen.ITA.PartXIIIRemittance.explain`](../../Canteen/ITA/S215/PartXIIIRemittance.lean#L104)

### R359. Mutual fund mergers: qualifying exchanges

**Status:** proven · **Citation:** ITA 132.2 · **Uses:** R254, R342, R358

A mutual fund corporation (not a SIFT wind-up corporation) or trust transferring substantially all its property to mutual fund trusts for units, its shares redeemed for those units within 60 days class by class, on a joint election due six months later, makes a qualifying exchange: each fund's retained property is reset at the lesser of value and the greater of cost amount and a designated amount, with a terminal deduction for excess UCC; transferred property moves at the lesser of value and the greatest of cost amount, agreed amount and non-unit consideration, depreciable property keeping its capital cost; investors roll over at their cost amount, affiliated investors' later losses being denied; the transferee takes a proportionate share of the net refundable capital gains tax on hand; and pre-merger losses expire.

**Lean:** [`Canteen.ITA.MutualFundMergers.Exchange.qualifying`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L68), [`Canteen.ITA.MutualFundMergers.dueMonth`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L76), [`Canteen.ITA.MutualFundMergers.retainedAmount`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L82), [`Canteen.ITA.MutualFundMergers.retainedDepreciable`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L85), [`Canteen.ITA.MutualFundMergers.classDeduction`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L89), [`Canteen.ITA.MutualFundMergers.transferAmount`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L94), [`Canteen.ITA.MutualFundMergers.transfereeCapital`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L99), [`Canteen.ITA.MutualFundMergers.considerationCost`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L105), [`Canteen.ITA.MutualFundMergers.investorRollover`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L108), [`Canteen.ITA.MutualFundMergers.affiliatedProceeds`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L111), [`Canteen.ITA.MutualFundMergers.rcgtohAddition`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L117), [`Canteen.ITA.MutualFundMergers.lossesAfter`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L121), [`Canteen.ITA.MutualFundMergers.rcgtoh_le`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L127), [`Canteen.ITA.MutualFundMergers.transfer_le_value`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L132), [`Canteen.ITA.MutualFundMergers.affiliated_no_loss`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L134), [`Canteen.ITA.MutualFundMergers.explain`](../../Canteen/ITA/S132_2/MutualFundMergers.lean#L139)

### R360. Mutual fund trusts' December 15 year-end

**Status:** proven · **Citation:** ITA 132.11 · **Uses:** R254, R359

A mutual fund trust (on the 74th day after the year, not prescribed) may elect a December 15 year-end, reversible with the Minister's concurrence; its share of partnership and trust income for periods ending December 16 to 31 is pulled into the year ending December 15; distributions paid December 16 to 31 are deemed paid on December 15; and an amount it designates and allocates is added to that year's income and deducted the next year up to the allocations, unless part of a series changing its beneficiaries.

**Lean:** [`Canteen.ITA.FundYearEnd.validElection`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L30), [`Canteen.ITA.FundYearEnd.yearEnd`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L34), [`Canteen.ITA.FundYearEnd.inWindow`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L38), [`Canteen.ITA.FundYearEnd.ordinaryYear`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L43), [`Canteen.ITA.FundYearEnd.includedYear`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L49), [`Canteen.ITA.FundYearEnd.deemedPaidOn`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L53), [`Canteen.ITA.FundYearEnd.incomeWithDesignation`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L58), [`Canteen.ITA.FundYearEnd.followingDeduction`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L61), [`Canteen.ITA.FundYearEnd.deduction_le`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L65), [`Canteen.ITA.FundYearEnd.window_paid_dec15`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L70), [`Canteen.ITA.FundYearEnd.included_same_year`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L73), [`Canteen.ITA.FundYearEnd.reverted_calendar`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L76), [`Canteen.ITA.FundYearEnd.explain`](../../Canteen/ITA/S132_11/FundYearEnd.lean#L78)

### R361. Deposit insurance corporations and their members; demutualized life insurers

**Status:** proven · **Citation:** ITA 137.1, 141 · **Uses:** R136, R235, R360

A credit union stabilization fund holding at least half its property (by cost) in investment property, its qualifying wholly-owned subsidiaries and the CDIC are deposit insurance corporations: they exclude members' premiums, include debt gains and discount, deduct non-member debt losses, premium, collection, curator and supervision costs and interest on assistance borrowings but not grants or overpayments, are never private corporations or credit unions, and (the CDIC aside) pay (38% less the small business deduction rate) of taxable income; members include assistance kept, payments to their depositors and obligations forgiven, and deduct premiums and repayments not excluded by amendment; resident life insurers and their demutualization holding companies are public corporations, their unlisted shares listed for six months for taxable Canadian property.

**Lean:** [`Canteen.ITA.DepositInsurers.Corporation.qualifies`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L53), [`Canteen.ITA.DepositInsurers.subsidiaryDeemed`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L57), [`Canteen.ITA.DepositInsurers.Year.income`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L82), [`Canteen.ITA.DepositInsurers.tax`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L87), [`Canteen.ITA.DepositInsurers.privateCorporation`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L91), [`Canteen.ITA.DepositInsurers.Member.inclusion`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L112), [`Canteen.ITA.DepositInsurers.Member.deduction`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L115), [`Canteen.ITA.DepositInsurers.publicCorporation`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L119), [`Canteen.ITA.DepositInsurers.deemedListed`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L124), [`Canteen.ITA.DepositInsurers.tax_sbd_19`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L129), [`Canteen.ITA.DepositInsurers.cdic_qualifies`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L131), [`Canteen.ITA.DepositInsurers.member_amended`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L134), [`Canteen.ITA.DepositInsurers.explain`](../../Canteen/ITA/S137_1/DepositInsurers.lean#L137)

### R362. Part XII.2: a trust's designated income where it has designated beneficiaries

**Status:** proven · **Citation:** ITA 210, 210.2, 210.3 · **Uses:** R91, R361

A trust (other than a graduated rate estate, mutual fund trust, exempt, 108(1) excluded or non-resident trust) with a designated beneficiary (a non-resident, an exempt person that bought in, or a trust or partnership tainted by one) that deducts income paid to beneficiaries pays 40% of the least of its designated income (from Canadian real, timber and resource property, Canadian businesses and taxable Canadian property gains, net of their losses), its income, and 100/60 of the deduction; and 2/3 of a designated beneficiary's amateur athlete trust amount; other beneficiaries, and non-residents taxed under Part I, may be credited their proportionate share of the tax, shared through partnerships; the return is due in 90 days; and trustees are liable.

**Lean:** [`Canteen.ITA.DesignatedBeneficiaries.Beneficiary.designated`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L55), [`Canteen.ITA.DesignatedBeneficiaries.Beneficiary.designatedFor210_3`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L62), [`Canteen.ITA.DesignatedBeneficiaries.Source.counted`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L77), [`Canteen.ITA.DesignatedBeneficiaries.designatedIncome`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L81), [`Canteen.ITA.DesignatedBeneficiaries.TrustKind.liable`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L92), [`Canteen.ITA.DesignatedBeneficiaries.partXII2Tax`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L96), [`Canteen.ITA.DesignatedBeneficiaries.amateurTrustTax`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L103), [`Canteen.ITA.DesignatedBeneficiaries.credit`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L109), [`Canteen.ITA.DesignatedBeneficiaries.memberCredit`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L113), [`Canteen.ITA.DesignatedBeneficiaries.returnDue`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L116), [`Canteen.ITA.DesignatedBeneficiaries.credit_le`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L122), [`Canteen.ITA.DesignatedBeneficiaries.mft_none`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L127), [`Canteen.ITA.DesignatedBeneficiaries.residents_none`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L129), [`Canteen.ITA.DesignatedBeneficiaries.explain`](../../Canteen/ITA/S210_2/DesignatedBeneficiaries.lean#L132)

### R363. Amounts withheld: the deemed trust, receivers, refunds, interest and the $500 threshold

**Status:** proven · **Citation:** ITA 227(1)-(7.1), (8.1)-(8.6), (9.1)-(16) · **Uses:** R222, R358, R362

Amounts withheld are held in trust for the Crown and, if unremitted, an equal value of the payer's property is the Crown's with its proceeds paid ahead of secured creditors; receivers, trustees, secured creditors and similar persons causing payments are jointly liable; excess Part XIII tax is refunded on application within two years (less other Crown debts), and tax on a repaid shareholder loan up to the tax on an equal dividend; interest on unwithheld employee amounts runs from the 15th of the next month (to April 30 for residents); payers owe the whole unwithheld tax of non-residents; qualifying non-resident employers escape the penalty after reasonable inquiry; the late-remittance penalty applies only above $500 unless knowing; and each establishment is a separate person for repeated failures.

**Lean:** [`Canteen.ITA.WithholdingTrust.distribute`](../../Canteen/ITA/S227/WithholdingTrust.lean#L42), [`Canteen.ITA.WithholdingTrust.Role.specified`](../../Canteen/ITA/S227/WithholdingTrust.lean#L57), [`Canteen.ITA.WithholdingTrust.jointlyLiable`](../../Canteen/ITA/S227/WithholdingTrust.lean#L61), [`Canteen.ITA.WithholdingTrust.excessRefund`](../../Canteen/ITA/S227/WithholdingTrust.lean#L66), [`Canteen.ITA.WithholdingTrust.loanRefund`](../../Canteen/ITA/S227/WithholdingTrust.lean#L71), [`Canteen.ITA.WithholdingTrust.claimAmount`](../../Canteen/ITA/S227/WithholdingTrust.lean#L78), [`Canteen.ITA.WithholdingTrust.interestDays`](../../Canteen/ITA/S227/WithholdingTrust.lean#L81), [`Canteen.ITA.WithholdingTrust.interest`](../../Canteen/ITA/S227/WithholdingTrust.lean#L86), [`Canteen.ITA.WithholdingTrust.taxLiability`](../../Canteen/ITA/S227/WithholdingTrust.lean#L89), [`Canteen.ITA.WithholdingTrust.penaltyApplies`](../../Canteen/ITA/S227/WithholdingTrust.lean#L93), [`Canteen.ITA.WithholdingTrust.penaltyBase`](../../Canteen/ITA/S227/WithholdingTrust.lean#L100), [`Canteen.ITA.WithholdingTrust.repeatFailure`](../../Canteen/ITA/S227/WithholdingTrust.lean#L104), [`Canteen.ITA.WithholdingTrust.dueDespiteAgreement`](../../Canteen/ITA/S227/WithholdingTrust.lean#L107), [`Canteen.ITA.WithholdingTrust.crown_first`](../../Canteen/ITA/S227/WithholdingTrust.lean#L110), [`Canteen.ITA.WithholdingTrust.distribute_sums`](../../Canteen/ITA/S227/WithholdingTrust.lean#L116), [`Canteen.ITA.WithholdingTrust.small_remittance`](../../Canteen/ITA/S227/WithholdingTrust.lean#L121), [`Canteen.ITA.WithholdingTrust.explain`](../../Canteen/ITA/S227/WithholdingTrust.lean#L124)

### R364. Withholding at source: payments covered, option bonuses, adjustments, overpayments, unknown owners and non-resident employers

**Status:** proven · **Citation:** ITA 153 · **Uses:** R222, R363

Payers of remuneration, pensions, retiring allowances, fees for services and the other listed amounts withhold and remit the prescribed amount, except actor amounts, certified treaty-resident employers' pay to short-stay treaty-exempt employees and waived fees; stock option benefits are bonuses net of the 110(1)(d) deduction and deferred amounts; the Minister may reduce withholding for hardship and payees may elect more; withholding on an error overpayment is undone if elected within three years with the net repaid; and holders of income for unknown owners remit a third of dividends and half of interest and net proceeds within 60 days.

**Lean:** [`Canteen.ITA.SourceWithholding.Facts.withholds`](../../Canteen/ITA/S153/SourceWithholding.lean#L54), [`Canteen.ITA.SourceWithholding.optionBonus`](../../Canteen/ITA/S153/SourceWithholding.lean#L63), [`Canteen.ITA.SourceWithholding.withheld`](../../Canteen/ITA/S153/SourceWithholding.lean#L69), [`Canteen.ITA.SourceWithholding.throughInstitution`](../../Canteen/ITA/S153/SourceWithholding.lean#L76), [`Canteen.ITA.SourceWithholding.overpaymentRepayable`](../../Canteen/ITA/S153/SourceWithholding.lean#L81), [`Canteen.ITA.SourceWithholding.unknownOwner`](../../Canteen/ITA/S153/SourceWithholding.lean#L88), [`Canteen.ITA.SourceWithholding.qualifyingEmployee`](../../Canteen/ITA/S153/SourceWithholding.lean#L95), [`Canteen.ITA.SourceWithholding.qualifyingEmployer`](../../Canteen/ITA/S153/SourceWithholding.lean#L99), [`Canteen.ITA.SourceWithholding.withheld_hardship_le`](../../Canteen/ITA/S153/SourceWithholding.lean#L106), [`Canteen.ITA.SourceWithholding.actor_not_withheld`](../../Canteen/ITA/S153/SourceWithholding.lean#L109), [`Canteen.ITA.SourceWithholding.qualifying_needs_cert`](../../Canteen/ITA/S153/SourceWithholding.lean#L111), [`Canteen.ITA.SourceWithholding.explain`](../../Canteen/ITA/S153/SourceWithholding.lean#L114)

### R365. Instalments net of refunds and credits, interest relief, carrybacks, penalty interest and corporate interest offset

**Status:** proven · **Citation:** ITA 157(2)-(4), 161(4), (4.01), (6)-(11), 161.1 · **Uses:** R220, R364

A corporation's monthly (or quarterly) instalments are reduced by a twelfth (or quarter) of its dividend refund and refundable credits; an individual's instalments for interest are the least of the methods; interest stops while tax on blocked foreign income is postponed and starts 90 days after notice of a foreign tax adjustment; interest runs on tax before carrybacks until 30 days after the latest of the later year's end, its return and the request; penalty interest runs from the return's due date, the balance-due day, liability or assessment; and a corporation may offset an accumulated overpayment against an accumulated underpayment, up to the lesser, effective once both accrue, on application within 90 days of the latest notice.

**Lean:** [`Canteen.ITA.InstalmentInterest.monthly`](../../Canteen/ITA/S161/InstalmentInterest.lean#L39), [`Canteen.ITA.InstalmentInterest.quarterly`](../../Canteen/ITA/S161/InstalmentInterest.lean#L42), [`Canteen.ITA.InstalmentInterest.leastMethod`](../../Canteen/ITA/S161/InstalmentInterest.lean#L47), [`Canteen.ITA.InstalmentInterest.interestDays`](../../Canteen/ITA/S161/InstalmentInterest.lean#L54), [`Canteen.ITA.InstalmentInterest.foreignAdjustmentStart`](../../Canteen/ITA/S161/InstalmentInterest.lean#L58), [`Canteen.ITA.InstalmentInterest.taxForInterest`](../../Canteen/ITA/S161/InstalmentInterest.lean#L61), [`Canteen.ITA.InstalmentInterest.carrybackPaidOn`](../../Canteen/ITA/S161/InstalmentInterest.lean#L64), [`Canteen.ITA.InstalmentInterest.penaltyInterestFrom`](../../Canteen/ITA/S161/InstalmentInterest.lean#L81), [`Canteen.ITA.InstalmentInterest.Reallocation.valid`](../../Canteen/ITA/S161/InstalmentInterest.lean#L106), [`Canteen.ITA.InstalmentInterest.Reallocation.after`](../../Canteen/ITA/S161/InstalmentInterest.lean#L112), [`Canteen.ITA.InstalmentInterest.repayable`](../../Canteen/ITA/S161/InstalmentInterest.lean#L116), [`Canteen.ITA.InstalmentInterest.monthly_le`](../../Canteen/ITA/S161/InstalmentInterest.lean#L119), [`Canteen.ITA.InstalmentInterest.least_le_head`](../../Canteen/ITA/S161/InstalmentInterest.lean#L122), [`Canteen.ITA.InstalmentInterest.carryback_after`](../../Canteen/ITA/S161/InstalmentInterest.lean#L130), [`Canteen.ITA.InstalmentInterest.explain`](../../Canteen/ITA/S161/InstalmentInterest.lean#L134)

### R366. Penalties: repeated failure to report, gross negligence, flow-through renunciations, foreign reporting and trust returns

**Status:** proven · **Citation:** ITA 163 · **Uses:** R246, R365

A second failure within four years to report $500 or more costs the lesser of 10% of it and half the gross-negligence base net of withholding; a knowing or grossly negligent false statement costs the greater of $100 and half the tax on the understatement (unreported income net of its deductions, and deductions claimed beyond those allowed, carrybacks ignored) plus refundable credits overclaimed; false flow-through renunciations cost 25% of the excess known; false foreign reporting costs $24,000 or 5% of contributions, foreign property cost, or the affiliate's shares and debt (20% of what controlled affiliates hold, trusts as 100-share corporations), or $2,500 or 5% of trust distributions and loans; and a false or missing trust return costs the greater of $2,500 and 5% of its property; the Minister bears the burden of proof.

**Lean:** [`Canteen.ITA.FalseStatements.Understatement.total`](../../Canteen/ITA/S163/FalseStatements.lean#L49), [`Canteen.ITA.FalseStatements.taxAttributable`](../../Canteen/ITA/S163/FalseStatements.lean#L55), [`Canteen.ITA.FalseStatements.creditsOverclaimed`](../../Canteen/ITA/S163/FalseStatements.lean#L59), [`Canteen.ITA.FalseStatements.grossNegligencePenalty`](../../Canteen/ITA/S163/FalseStatements.lean#L62), [`Canteen.ITA.FalseStatements.repeatedLiable`](../../Canteen/ITA/S163/FalseStatements.lean#L67), [`Canteen.ITA.FalseStatements.repeatedPenalty`](../../Canteen/ITA/S163/FalseStatements.lean#L71), [`Canteen.ITA.FalseStatements.flowThroughPenalty`](../../Canteen/ITA/S163/FalseStatements.lean#L76), [`Canteen.ITA.FalseStatements.foreignPenalty`](../../Canteen/ITA/S163/FalseStatements.lean#L95), [`Canteen.ITA.FalseStatements.trustShares`](../../Canteen/ITA/S163/FalseStatements.lean#L103), [`Canteen.ITA.FalseStatements.trustReturnPenalty`](../../Canteen/ITA/S163/FalseStatements.lean#L112), [`Canteen.ITA.FalseStatements.gn_floor`](../../Canteen/ITA/S163/FalseStatements.lean#L115), [`Canteen.ITA.FalseStatements.repeated_le_tenth`](../../Canteen/ITA/S163/FalseStatements.lean#L117), [`Canteen.ITA.FalseStatements.foreign_floor`](../../Canteen/ITA/S163/FalseStatements.lean#L121), [`Canteen.ITA.FalseStatements.explain`](../../Canteen/ITA/S163/FalseStatements.lean#L129)

### R367. Penalties: information returns, missing identifiers, SR&ED claim preparers, partnership returns and non-resident corporations

**Status:** proven · **Citation:** ITA 162(2.1), (3) to (6), (7.01) to (8.1), (10.4), (11) · **Uses:** R246, R247, R366

A non-resident corporation filing late pays at least the greater of $100 and $25 a day up to 100; each missing item on a prescribed form or identifier not provided on request costs $100 unless excused; a false or missing SR&ED claim preparer disclosure costs $1,000, shared by the claimant and any preparer lacking due diligence; late information returns cost the greater of $100 and $10 to $75 a day (by volume) up to 100 days, and paper returns $125 to $2,500 by volume; a partnership return costs the greater of $100 and $25 a day, and on a repeated failure after a demand $100 a member a month up to 24; tax preparers and corporations not filing electronically pay $25, $100 or $1,000; partnership penalties are assessed as for a corporation; a non-resident trust is a 100-share corporation for 162(10.1); and carrybacks do not reduce the late-filing penalty.

**Lean:** [`Canteen.ITA.InformationReturnPenalties.nonResidentLate`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L46), [`Canteen.ITA.InformationReturnPenalties.representativeReturn`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L49), [`Canteen.ITA.InformationReturnPenalties.ownershipCertificate`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L52), [`Canteen.ITA.InformationReturnPenalties.Omission.excused`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L65), [`Canteen.ITA.InformationReturnPenalties.missingInformation`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L67), [`Canteen.ITA.InformationReturnPenalties.Request.excused`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L79), [`Canteen.ITA.InformationReturnPenalties.missingNumber`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L84), [`Canteen.ITA.InformationReturnPenalties.claimPreparer`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L89), [`Canteen.ITA.InformationReturnPenalties.preparerInformation`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L92), [`Canteen.ITA.InformationReturnPenalties.Party.liable`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L103), [`Canteen.ITA.InformationReturnPenalties.dailyRate`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L110), [`Canteen.ITA.InformationReturnPenalties.lateReturns`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L115), [`Canteen.ITA.InformationReturnPenalties.wrongManner`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L119), [`Canteen.ITA.InformationReturnPenalties.partnershipReturn`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L124), [`Canteen.ITA.InformationReturnPenalties.corporateElectronic`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L128), [`Canteen.ITA.InformationReturnPenalties.taxPreparer`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L131), [`Canteen.ITA.InformationReturnPenalties.underSection160_5`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L134), [`Canteen.ITA.InformationReturnPenalties.repeatedPartnership`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L137), [`Canteen.ITA.InformationReturnPenalties.assessedAsCorporation`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L146), [`Canteen.ITA.InformationReturnPenalties.trustShares`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L152), [`Canteen.ITA.InformationReturnPenalties.shareCost`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L155), [`Canteen.ITA.InformationReturnPenalties.penaltyBase`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L158), [`Canteen.ITA.InformationReturnPenalties.nonResident_ge`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L161), [`Canteen.ITA.InformationReturnPenalties.representative_le`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L163), [`Canteen.ITA.InformationReturnPenalties.wrongManner_small`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L165), [`Canteen.ITA.InformationReturnPenalties.charity_exempt`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L168), [`Canteen.ITA.InformationReturnPenalties.lateReturns_floor`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L171), [`Canteen.ITA.InformationReturnPenalties.repeated_le`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L176), [`Canteen.ITA.InformationReturnPenalties.diligent_preparer`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L182), [`Canteen.ITA.InformationReturnPenalties.explain`](../../Canteen/ITA/S162/InformationReturnPenalties.lean#L184)

### R368. Options: granting, expiry of treasury options, exercise of calls and puts, amended returns and extensions

**Status:** proven · **Citation:** ITA 49 · **Uses:** R8, R312, R367

Granting an option (other than on a principal residence or a corporation's or trust's own securities to be issued) is a disposition at a nil cost; a treasury option expiring is one too, unless held by and granted to arm's length persons (corporations) or for flow-through expenses; on a call's exercise the premium is added to the vendor's proceeds and the option's cost to the purchaser's cost, and on a put's the option's cost is deducted from the vendor's proceeds and the premium from the grantor's cost; the grantor may amend each earlier grant year to exclude the premium; and extensions are new grants but the same option.

**Lean:** [`Canteen.ITA.Options.Kind`](../../Canteen/ITA/S49/Options.lean#L34), [`Canteen.ITA.Options.grantGain`](../../Canteen/ITA/S49/Options.lean#L44), [`Canteen.ITA.Options.Holder`](../../Canteen/ITA/S49/Options.lean#L50), [`Canteen.ITA.Options.expiryGain`](../../Canteen/ITA/S49/Options.lean#L58), [`Canteen.ITA.Options.callProceeds`](../../Canteen/ITA/S49/Options.lean#L68), [`Canteen.ITA.Options.callCost`](../../Canteen/ITA/S49/Options.lean#L71), [`Canteen.ITA.Options.specifiedAdjustments`](../../Canteen/ITA/S49/Options.lean#L75), [`Canteen.ITA.Options.adjustedBase`](../../Canteen/ITA/S49/Options.lean#L78), [`Canteen.ITA.Options.putProceeds`](../../Canteen/ITA/S49/Options.lean#L82), [`Canteen.ITA.Options.putCost`](../../Canteen/ITA/S49/Options.lean#L85), [`Canteen.ITA.Options.initialYearIncome`](../../Canteen/ITA/S49/Options.lean#L90), [`Canteen.ITA.Options.Written.total`](../../Canteen/ITA/S49/Options.lean#L104), [`Canteen.ITA.Options.Written.proceeds`](../../Canteen/ITA/S49/Options.lean#L106), [`Canteen.ITA.Options.treasury_no_grant`](../../Canteen/ITA/S49/Options.lean#L112), [`Canteen.ITA.Options.armsLength_expiry`](../../Canteen/ITA/S49/Options.lean#L115), [`Canteen.ITA.Options.call_ge`](../../Canteen/ITA/S49/Options.lean#L118), [`Canteen.ITA.Options.put_le`](../../Canteen/ITA/S49/Options.lean#L120), [`Canteen.ITA.Options.initial_le`](../../Canteen/ITA/S49/Options.lean#L122), [`Canteen.ITA.Options.adjusted_same`](../../Canteen/ITA/S49/Options.lean#L127), [`Canteen.ITA.Options.explain`](../../Canteen/ITA/S49/Options.lean#L131)

### R369. Country-by-country reporting: multinational groups, who files in Canada, surrogate parents and the due date

**Status:** proven · **Citation:** ITA 233.8 · **Uses:** R247, R368

A group that consolidates, spans two or more jurisdictions and had at least 750 million euros of revenue last year must file a country-by-country report: its ultimate parent if resident in Canada, otherwise each Canadian constituent entity (or one designated) if the parent's jurisdiction requires no report, has no exchange agreement with Canada, or is in a notified systemic failure, unless a surrogate parent files in a jurisdiction that exchanges with Canada; the report is due 12 months after the year's end or, if later, 30 days after a systemic-failure notice.

**Lean:** [`Canteen.ITA.CountryByCountry.Group.excluded`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L47), [`Canteen.ITA.CountryByCountry.multiJurisdiction`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L50), [`Canteen.ITA.CountryByCountry.Group.mne`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L55), [`Canteen.ITA.CountryByCountry.partnershipResidence`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L58), [`Canteen.ITA.CountryByCountry.Facts.localTrigger`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L89), [`Canteen.ITA.CountryByCountry.Surrogate.relieves`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L93), [`Canteen.ITA.CountryByCountry.Facts.filer`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L106), [`Canteen.ITA.CountryByCountry.twelveMonthsAfter`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L116), [`Canteen.ITA.CountryByCountry.dueDate`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L120), [`Canteen.ITA.CountryByCountry.excluded_not_mne`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L126), [`Canteen.ITA.CountryByCountry.domestic_not_mne`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L129), [`Canteen.ITA.CountryByCountry.parent_files`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L132), [`Canteen.ITA.CountryByCountry.due_no_notice`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L135), [`Canteen.ITA.CountryByCountry.explain`](../../Canteen/ITA/S233_8/CountryByCountry.lean#L137)

### R370. Employees profit sharing plans: the plan, the employer's deduction, allocations, receipts, distributions and leaving

**Status:** proven · **Citation:** ITA 144 · **Uses:** R91, R272, R369

An arrangement requiring profit-based payments to a trustee who allocates all contributions, income, gains and losses each year is an employees profit sharing plan, whose trust pays no tax; the employer deducts payments made in the year or within 120 days after; employees include allocations other than their own payments, capital gains (which are theirs) and Canadian dividends (which may be allocated as deemed taxable dividends), with designated foreign income and tax; receipts are taxed only beyond what is shown to come from amounts already taxed or exempt; property distributed passes at the trust's cost amount, apportioned; and an employee who leaves deducts the contingent allocations taxed but never received.

**Lean:** [`Canteen.ITA.ProfitSharing.Plan.qualifies`](../../Canteen/ITA/S144/ProfitSharing.lean#L49), [`Canteen.ITA.ProfitSharing.trustTax`](../../Canteen/ITA/S144/ProfitSharing.lean#L52), [`Canteen.ITA.ProfitSharing.yearEndsOnRegistration`](../../Canteen/ITA/S144/ProfitSharing.lean#L55), [`Canteen.ITA.ProfitSharing.employerDeduction`](../../Canteen/ITA/S144/ProfitSharing.lean#L67), [`Canteen.ITA.ProfitSharing.Allocation.included`](../../Canteen/ITA/S144/ProfitSharing.lean#L86), [`Canteen.ITA.ProfitSharing.Allocation.gainsAndLosses`](../../Canteen/ITA/S144/ProfitSharing.lean#L89), [`Canteen.ITA.ProfitSharing.Allocation.deemedDividend`](../../Canteen/ITA/S144/ProfitSharing.lean#L92), [`Canteen.ITA.ProfitSharing.validFor8`](../../Canteen/ITA/S144/ProfitSharing.lean#L95), [`Canteen.ITA.ProfitSharing.foreignTaxShare`](../../Canteen/ITA/S144/ProfitSharing.lean#L99), [`Canteen.ITA.ProfitSharing.electedProceeds`](../../Canteen/ITA/S144/ProfitSharing.lean#L103), [`Canteen.ITA.ProfitSharing.Shown.total`](../../Canteen/ITA/S144/ProfitSharing.lean#L117), [`Canteen.ITA.ProfitSharing.receiptIncluded`](../../Canteen/ITA/S144/ProfitSharing.lean#L121), [`Canteen.ITA.ProfitSharing.distributedCosts`](../../Canteen/ITA/S144/ProfitSharing.lean#L124), [`Canteen.ITA.ProfitSharing.trustProceeds`](../../Canteen/ITA/S144/ProfitSharing.lean#L129), [`Canteen.ITA.ProfitSharing.ceasingDeduction`](../../Canteen/ITA/S144/ProfitSharing.lean#L134), [`Canteen.ITA.ProfitSharing.nonQualifying_taxed`](../../Canteen/ITA/S144/ProfitSharing.lean#L138), [`Canteen.ITA.ProfitSharing.deemed_le`](../../Canteen/ITA/S144/ProfitSharing.lean#L140), [`Canteen.ITA.ProfitSharing.receipt_le`](../../Canteen/ITA/S144/ProfitSharing.lean#L142), [`Canteen.ITA.ProfitSharing.ceasing_le`](../../Canteen/ITA/S144/ProfitSharing.lean#L144), [`Canteen.ITA.ProfitSharing.distributed_length`](../../Canteen/ITA/S144/ProfitSharing.lean#L148), [`Canteen.ITA.ProfitSharing.late_payment`](../../Canteen/ITA/S144/ProfitSharing.lean#L151), [`Canteen.ITA.ProfitSharing.explain`](../../Canteen/ITA/S144/ProfitSharing.lean#L154)

### R371. Information returns for transactions with non-arm's length non-residents and transfers to foreign trusts

**Status:** proven · **Citation:** ITA 233.1, 233.2 · **Uses:** R247, R370

A Canadian resident, a non-resident carrying on business in Canada, or a partnership with a resident member or a Canadian business files a return for each non-arm's length non-resident (or its partnership) with which it had reportable transactions relating to its business (for non-residents, its Canadian business), if those transactions total more than $1,000,000; and a Canadian resident contributor to a non-resident trust (other than an exempt or excluded trust, and unless itself an excluded kind) files a return for the trust's year, non-arm's length transfers to foreign arrangements and entities being treated alike, with an election to rely on another contributor's return.

**Lean:** [`Canteen.ITA.RelatedNonResidents.Reporter.reporting`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L48), [`Canteen.ITA.RelatedNonResidents.Reporter.canadianBusinessOnly`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L54), [`Canteen.ITA.RelatedNonResidents.Transaction.reportable`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L71), [`Canteen.ITA.RelatedNonResidents.reportableValue`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L74), [`Canteen.ITA.RelatedNonResidents.returnsFor`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L78), [`Canteen.ITA.RelatedNonResidents.memberOf`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L83), [`Canteen.ITA.RelatedNonResidents.ForeignTrust.excluded`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L99), [`Canteen.ITA.RelatedNonResidents.mustFile`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L118), [`Canteen.ITA.RelatedNonResidents.Transfer.reportable`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L133), [`Canteen.ITA.RelatedNonResidents.electedDue`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L136), [`Canteen.ITA.RelatedNonResidents.threshold`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L139), [`Canteen.ITA.RelatedNonResidents.nonResident_not_reporting`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L143), [`Canteen.ITA.RelatedNonResidents.exempt_no_return`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L146), [`Canteen.ITA.RelatedNonResidents.elected_ge`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L149), [`Canteen.ITA.RelatedNonResidents.explain`](../../Canteen/ITA/S233_1/RelatedNonResidents.lean#L151)

### R372. A business owner's private health services plan premiums, and an employer's employee benefit plan contributions

**Status:** proven · **Citation:** ITA 20.01, 32.1 · **Uses:** R353, R371

An individual mainly earning business income deducts private health services plan premiums for their family under a qualifying contract, limited, where at least half of the covered people are arm's length full-time employees, to the cost of equivalent coverage for them, and otherwise to $1,500 a covered adult and $750 a covered minor a year (and to that equivalent cost if there are such employees); and an employer deducts what an employee benefit plan's custodian allocates to it (payments to employees and heirs beyond the plan's income), up to its unrecovered contributions, and the rest once the plan's obligations are met.

**Lean:** [`Canteen.ITA.PlanDeductions.eligibleIn`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L38), [`Canteen.ITA.PlanDeductions.Insurer.qualifies`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L46), [`Canteen.ITA.PlanDeductions.Employee.equivalentCost`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L62), [`Canteen.ITA.PlanDeductions.Period.qualifyingArmsLength`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L76), [`Canteen.ITA.PlanDeductions.Period.halfTest`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L80), [`Canteen.ITA.PlanDeductions.leastEquivalent`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L85), [`Canteen.ITA.PlanDeductions.Period.formula`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L90), [`Canteen.ITA.PlanDeductions.Period.limit`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L93), [`Canteen.ITA.PlanDeductions.phspDeduction`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L99), [`Canteen.ITA.PlanDeductions.custodianAllocation`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L105), [`Canteen.ITA.PlanDeductions.planIncome`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L108), [`Canteen.ITA.PlanDeductions.allocatedDeduction`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L111), [`Canteen.ITA.PlanDeductions.terminalDeduction`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L115), [`Canteen.ITA.PlanDeductions.phsp_le`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L119), [`Canteen.ITA.PlanDeductions.allocated_le`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L127), [`Canteen.ITA.PlanDeductions.no_completion`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L129), [`Canteen.ITA.PlanDeductions.explain`](../../Canteen/ITA/S20_01/PlanDeductions.lean#L131)

### R373. Segregated funds: the deemed trust, policyholders' interests, transfers, acquisition fees, gains and losses, and cost bases

**Status:** proven · **Citation:** ITA 138.1 · **Uses:** R249, R372

A life insurer's segregated fund is a trust it administers, whose property and income are not the insurer's; the insurer's seed money and the policyholders' net premiums are interests in it; transfers into and out of the fund are payments and premiums of the insurer and proceeds and cost to the policyholder; the acquisition fee is a capital loss of the trust as interests are disposed of, pro rata; the trust's gains and losses are the policyholders'; the trustee may elect deemed dispositions on withdrawals; property cost bases fall by policyholders' losses on redemptions; and policies in registered plans are excluded.

**Lean:** [`Canteen.ITA.SegregatedFunds.applies`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L38), [`Canteen.ITA.SegregatedFunds.residentFor`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L41), [`Canteen.ITA.SegregatedFunds.insurerInterestCost`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L44), [`Canteen.ITA.SegregatedFunds.acquisitionFee`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L47), [`Canteen.ITA.SegregatedFunds.policyholderCost`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L52), [`Canteen.ITA.SegregatedFunds.transferIn`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L64), [`Canteen.ITA.SegregatedFunds.transferOutPremium`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L67), [`Canteen.ITA.SegregatedFunds.feeLoss`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L72), [`Canteen.ITA.SegregatedFunds.feeLosses`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L76), [`Canteen.ITA.SegregatedFunds.flowThrough`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L81), [`Canteen.ITA.SegregatedFunds.electedProceeds`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L86), [`Canteen.ITA.SegregatedFunds.unallocatedLossSuperficial`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L90), [`Canteen.ITA.SegregatedFunds.lossAvailable`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L93), [`Canteen.ITA.SegregatedFunds.baseAfter`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L98), [`Canteen.ITA.SegregatedFunds.registered_excluded`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L102), [`Canteen.ITA.SegregatedFunds.feeLoss_le`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L107), [`Canteen.ITA.SegregatedFunds.baseAfter_le`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L112), [`Canteen.ITA.SegregatedFunds.gain_no_loss`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L117), [`Canteen.ITA.SegregatedFunds.explain`](../../Canteen/ITA/S138_1/SegregatedFunds.lean#L120)

### R374. Authorized foreign banks: interest on the Canadian branch's liabilities and branch advances

**Status:** proven · **Citation:** ITA 20.2 · **Uses:** R313, R373

For each calculation period of at most 31 days, an authorized foreign bank deducts, if its liabilities to others and branch advances are at least 95% of its Canadian assets, its interest on those liabilities plus a proportion of the notional interest on its advances (or, if the liabilities alone reach 95%, a proportion of their interest), and otherwise that interest and the notional interest, plus the bank rate on any shortfall it claims up to 95% of its assets; only amounts recorded consistently with the branch financial statements count.

**Lean:** [`Canteen.ITA.ForeignBankInterest.branchAdvance`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L29), [`Canteen.ITA.ForeignBankInterest.validPeriods`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L32), [`Canteen.ITA.ForeignBankInterest.Period.fullyFunded`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L50), [`Canteen.ITA.ForeignBankInterest.Period.liabilitiesSuffice`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L53), [`Canteen.ITA.ForeignBankInterest.Period.caseAi`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L56), [`Canteen.ITA.ForeignBankInterest.Period.caseAii`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L61), [`Canteen.ITA.ForeignBankInterest.Period.caseB`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L65), [`Canteen.ITA.ForeignBankInterest.Period.deduction`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L70), [`Canteen.ITA.ForeignBankInterest.yearDeduction`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L74), [`Canteen.ITA.ForeignBankInterest.counts`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L77), [`Canteen.ITA.ForeignBankInterest.caseAii_le`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L83), [`Canteen.ITA.ForeignBankInterest.caseAi_le`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L88), [`Canteen.ITA.ForeignBankInterest.caseB_ge`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L99), [`Canteen.ITA.ForeignBankInterest.explain`](../../Canteen/ITA/S20_2/ForeignBankInterest.lean#L101)

### R375. Taxable capital of financial institutions and insurers, and partnership interests and loans through trusts in the investment allowance

**Status:** proven · **Citation:** ITA 181.3, 181.2(5), (6) · **Uses:** R197, R373, R374

A financial institution's capital is its long-term debt, equity and undeducted reserves less deferred tax debits and deficits; a resident insurer's adds 90% of its contractual service margins net of reinsurance (with undeducted reserves for non-life insurers); a non-resident insurer's is its surplus (or attributed surplus), Canadian debt and undeducted reserves; a foreign bank's is 10% of its risk-weighted assets and its capital deductions; less related taxable Canadian financial institutions' shares and debt; and the amount employed in Canada is its tangible Canadian property and partnership share plus its taxable capital apportioned by assets, reserve liabilities or premiums (all of it for a non-resident insurer). For other corporations, partnership interests are carried at a share of the partnership's allowance, and loans through related trusts are looked through.

**Lean:** [`Canteen.ITA.FinancialInstitutionCapital.General.capital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L56), [`Canteen.ITA.FinancialInstitutionCapital.Insurer.lifeCapital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L75), [`Canteen.ITA.FinancialInstitutionCapital.Insurer.nonLifeCapital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L79), [`Canteen.ITA.FinancialInstitutionCapital.Branch.capital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L99), [`Canteen.ITA.FinancialInstitutionCapital.foreignBankCapital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L104), [`Canteen.ITA.FinancialInstitutionCapital.Kind.capital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L115), [`Canteen.ITA.FinancialInstitutionCapital.Investment.eligible`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L136), [`Canteen.ITA.FinancialInstitutionCapital.investmentAllowance`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L138), [`Canteen.ITA.FinancialInstitutionCapital.taxableCapital`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L145), [`Canteen.ITA.FinancialInstitutionCapital.Proportion.apply`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L164), [`Canteen.ITA.FinancialInstitutionCapital.partnershipShare`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L170), [`Canteen.ITA.FinancialInstitutionCapital.employedInCanada`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L174), [`Canteen.ITA.FinancialInstitutionCapital.partnershipCarryingValue`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L180), [`Canteen.ITA.FinancialInstitutionCapital.throughTrust`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L185), [`Canteen.ITA.FinancialInstitutionCapital.taxable_le`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L189), [`Canteen.ITA.FinancialInstitutionCapital.unrelated_ineligible`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L191), [`Canteen.ITA.FinancialInstitutionCapital.nonResident_all`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L194), [`Canteen.ITA.FinancialInstitutionCapital.throughTrust_le`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L197), [`Canteen.ITA.FinancialInstitutionCapital.explain`](../../Canteen/ITA/S181_3/FinancialInstitutionCapital.lean#L199)

### R376. Communal organizations: the congregation's deemed trust, the allocation election and gifts

**Status:** proven · **Citation:** ITA 143 · **Uses:** R91, R372, R375

A congregation whose members live and work together, own nothing and devote their lives to it, and which carries on businesses partly to support them, is taxed as a trust owning its and its wholly owned agencies' property, with no deduction for members' wages; on its election specifying one designated adult per family, its taxable income is allocated 80% by family units (designated members a full share, others half) and 20% equally, less additional allocations, the business part remaining business income; the election binds only if earlier resulting taxes are paid; and its gifts may be passed to the members in proportion.

**Lean:** [`Canteen.ITA.Congregations.congregation`](../../Canteen/ITA/S143/Congregations.lean#L38), [`Canteen.ITA.Congregations.businessAgency`](../../Canteen/ITA/S143/Congregations.lean#L42), [`Canteen.ITA.Congregations.trustDeemed`](../../Canteen/ITA/S143/Congregations.lean#L45), [`Canteen.ITA.Congregations.trustDeductions`](../../Canteen/ITA/S143/Congregations.lean#L49), [`Canteen.ITA.Congregations.allocation`](../../Canteen/ITA/S143/Congregations.lean#L64), [`Canteen.ITA.Congregations.allocations`](../../Canteen/ITA/S143/Congregations.lean#L74), [`Canteen.ITA.Congregations.Family.valid`](../../Canteen/ITA/S143/Congregations.lean#L83), [`Canteen.ITA.Congregations.electionBinds`](../../Canteen/ITA/S143/Congregations.lean#L86), [`Canteen.ITA.Congregations.businessPart`](../../Canteen/ITA/S143/Congregations.lean#L90), [`Canteen.ITA.Congregations.memberGift`](../../Canteen/ITA/S143/Congregations.lean#L96), [`Canteen.ITA.Congregations.no_congregation`](../../Canteen/ITA/S143/Congregations.lean#L100), [`Canteen.ITA.Congregations.salaries_ignored`](../../Canteen/ITA/S143/Congregations.lean#L102), [`Canteen.ITA.Congregations.two_designated`](../../Canteen/ITA/S143/Congregations.lean#L104), [`Canteen.ITA.Congregations.gift_le`](../../Canteen/ITA/S143/Congregations.lean#L107), [`Canteen.ITA.Congregations.explain`](../../Canteen/ITA/S143/Congregations.lean#L112)

### R377. Functional currency: pre-transition debts, instalments, carrybacks, wind-ups and amalgamations, and related-party rules

**Status:** proven · **Citation:** ITA 261(10) to (22) · **Uses:** R223, R376

Each payment of a pre-transition or pre-reversion debt recognizes, pro rata, the currency gain or loss frozen at the change of regime; functional currency instalments and balances are converted on their due dates; losses and credits carried back across regimes are converted at the last day of the earlier regime; on a wind-up or amalgamation the subsidiary or predecessor reports in the parent's or new corporation's currency, and predecessors with the same functional currency pass it on; the Minister may direct the currency for related transfers meant to change it; and a fluctuation between related parties' currencies that would reduce income is ignored.

**Lean:** [`Canteen.ITA.CurrencyTransitions.paymentResult`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L46), [`Canteen.ITA.CurrencyTransitions.reversionaryA`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L50), [`Canteen.ITA.CurrencyTransitions.paymentResults`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L54), [`Canteen.ITA.CurrencyTransitions.parkedPayment`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L58), [`Canteen.ITA.CurrencyTransitions.instalmentsCad`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L64), [`Canteen.ITA.CurrencyTransitions.balanceCad`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L67), [`Canteen.ITA.CurrencyTransitions.deemedTaxPayable`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L72), [`Canteen.ITA.CurrencyTransitions.convertBack`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L82), [`Canteen.ITA.CurrencyTransitions.carriedBack`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L85), [`Canteen.ITA.CurrencyTransitions.Combination.reportingAfter`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L102), [`Canteen.ITA.CurrencyTransitions.Combination.deemedRevocation`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L105), [`Canteen.ITA.CurrencyTransitions.Combination.instantReversion`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L108), [`Canteen.ITA.CurrencyTransitions.amalgamatedCurrency`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L111), [`Canteen.ITA.CurrencyTransitions.ministerMayDirect`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L119), [`Canteen.ITA.CurrencyTransitions.specifiedResult`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L123), [`Canteen.ITA.CurrencyTransitions.membersParty`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L128), [`Canteen.ITA.CurrencyTransitions.full_repayment`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L131), [`Canteen.ITA.CurrencyTransitions.same_regime`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L136), [`Canteen.ITA.CurrencyTransitions.fluctuation_never_hurts`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L139), [`Canteen.ITA.CurrencyTransitions.windup_adopts`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L144), [`Canteen.ITA.CurrencyTransitions.explain`](../../Canteen/ITA/S261/CurrencyTransitions.lean#L146)

### R378. Reassessment periods: the normal period, extended periods, waivers, carrybacks and consequential reassessments

**Status:** proven · **Citation:** ITA 152(3.1) to (6.3) · **Uses:** R354, R377

A year may be reassessed within three years of the original assessment (four for mutual fund trusts and corporations other than CCPCs), and after that only on a listed ground and only as to the matter it concerns: at any time for misrepresentation or under a waiver (until six months after its revocation); three more years for carrybacks, transactions with non-arm's length non-residents and foreign affiliates and other listed matters; six for reduced carried-back losses, ten for 84.1(2.32) transfers; three or four years after late tax shelter, disclosure or EIFEL returns; unreported real property dispositions until three years after they are reported; a year after provincial reallocations; consequential years until a year after appeals end; and carrybacks claimed in time must be reassessed.

**Lean:** [`Canteen.ITA.Reassessment.addYears`](../../Canteen/ITA/S152/Reassessment.lean#L39), [`Canteen.ITA.Reassessment.addMonths`](../../Canteen/ITA/S152/Reassessment.lean#L43), [`Canteen.ITA.Reassessment.fourYear`](../../Canteen/ITA/S152/Reassessment.lean#L52), [`Canteen.ITA.Reassessment.normalEnd`](../../Canteen/ITA/S152/Reassessment.lean#L55), [`Canteen.ITA.Reassessment.Ground.deadline`](../../Canteen/ITA/S152/Reassessment.lean#L82), [`Canteen.ITA.Reassessment.allowed`](../../Canteen/ITA/S152/Reassessment.lean#L98), [`Canteen.ITA.Reassessment.consequentialDeadline`](../../Canteen/ITA/S152/Reassessment.lean#L111), [`Canteen.ITA.Reassessment.partIVDeadline`](../../Canteen/ITA/S152/Reassessment.lean#L116), [`Canteen.ITA.Reassessment.carrybackRequired`](../../Canteen/ITA/S152/Reassessment.lean#L119), [`Canteen.ITA.Reassessment.within_normal`](../../Canteen/ITA/S152/Reassessment.lean#L123), [`Canteen.ITA.Reassessment.unrelated_barred`](../../Canteen/ITA/S152/Reassessment.lean#L127), [`Canteen.ITA.Reassessment.fraud_unlimited`](../../Canteen/ITA/S152/Reassessment.lean#L133), [`Canteen.ITA.Reassessment.explain`](../../Canteen/ITA/S152/Reassessment.lean#L135)

### R379. Objections and the restrictions on collection while disputed, with the large-corporation rules

**Status:** proven · **Citation:** ITA 165, 225.1 · **Uses:** R197, R378

An objection is due 90 days after the assessment (individuals: or a year after their filing-due date); a large corporation's must describe each issue with the relief sought and its reasons (curable within 60 days of a request), and limits its later objections to those issues and that relief; collection waits 90 days after the assessment, and for disputed amounts until 90 days after the objection is decided or the appeal ends, except for withholdings and similar amounts; but a large corporation, with more than $10 million of taxable capital employed in Canada with related corporations, may have half the disputed amount collected.

**Lean:** [`Canteen.ITA.Objections.objectionDue`](../../Canteen/ITA/S165/Objections.lean#L36), [`Canteen.ITA.Objections.objectable`](../../Canteen/ITA/S165/Objections.lean#L41), [`Canteen.ITA.Objections.Issue.complies`](../../Canteen/ITA/S165/Objections.lean#L54), [`Canteen.ITA.Objections.furtherRelief`](../../Canteen/ITA/S165/Objections.lean#L59), [`Canteen.ITA.Objections.partnershipObjector`](../../Canteen/ITA/S165/Objections.lean#L64), [`Canteen.ITA.Objections.largeCorporation`](../../Canteen/ITA/S165/Objections.lean#L69), [`Canteen.ITA.Objections.commencement`](../../Canteen/ITA/S165/Objections.lean#L81), [`Canteen.ITA.Objections.mayCollect`](../../Canteen/ITA/S165/Objections.lean#L97), [`Canteen.ITA.Objections.largeCollectible`](../../Canteen/ITA/S165/Objections.lean#L110), [`Canteen.ITA.Objections.excluded_always`](../../Canteen/ITA/S165/Objections.lean#L115), [`Canteen.ITA.Objections.small_not_large`](../../Canteen/ITA/S165/Objections.lean#L117), [`Canteen.ITA.Objections.pending_objection`](../../Canteen/ITA/S165/Objections.lean#L120), [`Canteen.ITA.Objections.further_le`](../../Canteen/ITA/S165/Objections.lean#L126), [`Canteen.ITA.Objections.explain`](../../Canteen/ITA/S165/Objections.lean#L133)

### R380. Blended payments, deep-discount obligations of exempt, non-resident and government issuers, and indexed debt

**Status:** proven · **Citation:** ITA 16 · **Uses:** R305, R379

A payment that is partly interest or other income and partly capital is split, the interest being interest on a debt obligation and other income included when received (not for annuities or discount obligations); the discount on an obligation of an exempt, non-resident or government issuer yielding more than 4/3 of its stated rate is income of its first resident, taxable owner holding it as capital property; and the prescribed inflation adjustment on indexed debt is interest received or paid, the holder's being suspended while it is impaired and reserved.

**Lean:** [`Canteen.ITA.BlendedPayments.Payment.split`](../../Canteen/ITA/S16/BlendedPayments.lean#L41), [`Canteen.ITA.BlendedPayments.Obligation.deepDiscount`](../../Canteen/ITA/S16/BlendedPayments.lean#L65), [`Canteen.ITA.BlendedPayments.discountIncluded`](../../Canteen/ITA/S16/BlendedPayments.lean#L69), [`Canteen.ITA.BlendedPayments.indexedInterest`](../../Canteen/ITA/S16/BlendedPayments.lean#L76), [`Canteen.ITA.BlendedPayments.split_total`](../../Canteen/ITA/S16/BlendedPayments.lean#L85), [`Canteen.ITA.BlendedPayments.market_rate_no_discount`](../../Canteen/ITA/S16/BlendedPayments.lean#L94), [`Canteen.ITA.BlendedPayments.impaired_nothing`](../../Canteen/ITA/S16/BlendedPayments.lean#L97), [`Canteen.ITA.BlendedPayments.explain`](../../Canteen/ITA/S16/BlendedPayments.lean#L99)

### R381. Dispositions of foreign resource property, through partnerships, and negative resource pool inclusions

**Status:** proven · **Citation:** ITA 59(1), (1.1), (3.2), (5), (6) · **Uses:** R207, R169, R380

On disposing of a foreign resource property, the proceeds receivable in the year, less non-deductible disposal costs and the amount designated against the country's pool, are income; a partner's share of a partnership's such proceeds (without designation) are its own proceeds at the fiscal period's end, against which it may designate; and negative exploration, development and foreign resource pools and the 66(10.4) and (12.4) amounts are income.

**Lean:** [`Canteen.ITA.ResourceDisposals.inclusion`](../../Canteen/ITA/S59/ResourceDisposals.lean#L27), [`Canteen.ITA.ResourceDisposals.partnerProceeds`](../../Canteen/ITA/S59/ResourceDisposals.lean#L31), [`Canteen.ITA.ResourceDisposals.partnerInclusion`](../../Canteen/ITA/S59/ResourceDisposals.lean#L35), [`Canteen.ITA.ResourceDisposals.Negative.total`](../../Canteen/ITA/S59/ResourceDisposals.lean#L49), [`Canteen.ITA.ResourceDisposals.designation_reduces`](../../Canteen/ITA/S59/ResourceDisposals.lean#L51), [`Canteen.ITA.ResourceDisposals.inclusion_le`](../../Canteen/ITA/S59/ResourceDisposals.lean#L54), [`Canteen.ITA.ResourceDisposals.explain`](../../Canteen/ITA/S59/ResourceDisposals.lean#L56)

### R382. Mutual fund trusts: status, the capital gains refund, allocations to redeeming unitholders and TCP gains distributions

**Status:** proven · **Citation:** ITA 132 · **Uses:** R254, R91, R381

A Canadian unit trust investing in property or holding capital real property and meeting the prescribed conditions is a mutual fund trust (not if maintained for non-residents, with exceptions); it accumulates refundable capital gains tax at the highest individual rate on the lesser of its taxable income and taxed capital gains, and is refunded 16.5% of its capital gains redemptions (its redemptions' share of that account grossed up and its unrealized gains, less gains already allocated to redeemers), with interest; it cannot deduct allocations to redeeming unitholders beyond half their gains (for ETFs, beyond its gains pro rated to redemptions); and gains on taxable Canadian property distributed to non-residents are partly taxed under Part XIII.

**Lean:** [`Canteen.ITA.MutualFundTrusts.Trust.mutualFund`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L54), [`Canteen.ITA.MutualFundTrusts.fromStart`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L59), [`Canteen.ITA.MutualFundTrusts.wholeYear`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L62), [`Canteen.ITA.MutualFundTrusts.Year.addition`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L84), [`Canteen.ITA.MutualFundTrusts.Year.capitalGainsRedemptions`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L88), [`Canteen.ITA.MutualFundTrusts.Year.refund`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L95), [`Canteen.ITA.MutualFundTrusts.run`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L99), [`Canteen.ITA.MutualFundTrusts.interestFrom`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L108), [`Canteen.ITA.MutualFundTrusts.nonDeductible`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L113), [`Canteen.ITA.MutualFundTrusts.etfNonDeductible`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L116), [`Canteen.ITA.MutualFundTrusts.tcpApplies`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L123), [`Canteen.ITA.MutualFundTrusts.tcpDistribution`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L126), [`Canteen.ITA.MutualFundTrusts.nonResidentSplit`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L130), [`Canteen.ITA.MutualFundTrusts.refund_le`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L133), [`Canteen.ITA.MutualFundTrusts.addition_le`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L135), [`Canteen.ITA.MutualFundTrusts.resident_fund`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L137), [`Canteen.ITA.MutualFundTrusts.nonDeductible_le`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L141), [`Canteen.ITA.MutualFundTrusts.explain`](../../Canteen/ITA/S132/MutualFundTrusts.lean#L143)

### R383. The Minister's discretions: waiving forms, cancelling penalties and interest, late elections, security and assigned refunds

**Status:** proven · **Citation:** ITA 220(2.1) to (4.2), (6), (7) · **Uses:** R379, R382

The Minister may waive prescribed forms (but not late SR&ED or credit forms); within ten calendar years after a year, cancel its penalties and interest, and extend, amend or revoke elections under prescribed provisions, deemed made on time, with every earlier-beginning year reassessed and a penalty of $100 a complete month late up to $8,000; must accept adequate security for amounts in controversy (beyond what a large corporation may have collected) and surrender any excess; and corporations may assign refunds without binding the Crown.

**Lean:** [`Canteen.ITA.TaxpayerRelief.mayWaiveForm`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L32), [`Canteen.ITA.TaxpayerRelief.reliefDeadline`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L37), [`Canteen.ITA.TaxpayerRelief.afterRelief`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L40), [`Canteen.ITA.TaxpayerRelief.lateElectionAvailable`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L44), [`Canteen.ITA.TaxpayerRelief.completeMonths`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L48), [`Canteen.ITA.TaxpayerRelief.lateElectionPenalty`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L53), [`Canteen.ITA.TaxpayerRelief.yearsReassessed`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L56), [`Canteen.ITA.TaxpayerRelief.securityRequired`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L62), [`Canteen.ITA.TaxpayerRelief.surrendered`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L67), [`Canteen.ITA.TaxpayerRelief.crownBound`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L70), [`Canteen.ITA.TaxpayerRelief.penalty_le`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L73), [`Canteen.ITA.TaxpayerRelief.relief_le`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L75), [`Canteen.ITA.TaxpayerRelief.security_le`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L80), [`Canteen.ITA.TaxpayerRelief.explain`](../../Canteen/ITA/S220/TaxpayerRelief.lean#L85)

### R384. Life insurance policies: dispositions, proceeds, adjusted cost basis, non-arm's length transfers and rollovers

**Status:** proven · **Citation:** ITA 148 · **Uses:** R373, R383

A policyholder includes proceeds over adjusted cost basis on disposing of an interest in a life insurance policy (other than under registered plans); policy dividends, policy loans and deaths under non-exempt policies are dispositions; a partial disposition takes A x B/C of the basis; the basis adds premiums, costs, inclusions and limited loan repayments and subtracts proceeds and the net cost of pure insurance; non-arm's length transfers are at the greatest of value, consideration and basis, grinding paid-up capital; and transfers to children and spouses roll over at basis.

**Lean:** [`Canteen.ITA.LifeInsurancePolicies.Plan.excluded`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L57), [`Canteen.ITA.LifeInsurancePolicies.income`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L61), [`Canteen.ITA.LifeInsurancePolicies.Event.disposition`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L84), [`Canteen.ITA.LifeInsurancePolicies.deathDisposition`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L93), [`Canteen.ITA.LifeInsurancePolicies.dividendProceeds`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L97), [`Canteen.ITA.LifeInsurancePolicies.atAccumulatingFund`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L100), [`Canteen.ITA.LifeInsurancePolicies.Surrender.loanCounted`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L119), [`Canteen.ITA.LifeInsurancePolicies.Surrender.proceeds`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L123), [`Canteen.ITA.LifeInsurancePolicies.Surrender.deemedRepayment`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L127), [`Canteen.ITA.LifeInsurancePolicies.loanProceeds`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L131), [`Canteen.ITA.LifeInsurancePolicies.partBase`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L138), [`Canteen.ITA.LifeInsurancePolicies.partCostBasis`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L142), [`Canteen.ITA.LifeInsurancePolicies.repaymentCounted`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L175), [`Canteen.ITA.LifeInsurancePolicies.Basis.amount`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L186), [`Canteen.ITA.LifeInsurancePolicies.terminatedCoverage`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L188), [`Canteen.ITA.LifeInsurancePolicies.transferProceeds`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L193), [`Canteen.ITA.LifeInsurancePolicies.pucGrind`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L198), [`Canteen.ITA.LifeInsurancePolicies.countedContribution`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L204), [`Canteen.ITA.LifeInsurancePolicies.Transfer.rollover`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L218), [`Canteen.ITA.LifeInsurancePolicies.transferAmount`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L223), [`Canteen.ITA.LifeInsurancePolicies.acquiredOn`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L229), [`Canteen.ITA.LifeInsurancePolicies.treatedPost2016`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L232), [`Canteen.ITA.LifeInsurancePolicies.excluded_no_income`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L237), [`Canteen.ITA.LifeInsurancePolicies.part_le`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L240), [`Canteen.ITA.LifeInsurancePolicies.transfer_ge_value`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L245), [`Canteen.ITA.LifeInsurancePolicies.counted_le`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L250), [`Canteen.ITA.LifeInsurancePolicies.explain`](../../Canteen/ITA/S148/LifeInsurancePolicies.lean#L252)

### R385. Annual accrual on non-exempt life insurance policies and annuities

**Status:** proven · **Citation:** ITA 12.2(1), (5), (8), (10) to (13) · **Uses:** R384

A holder of a post-1989 interest in a non-exempt life insurance policy (not a prescribed annuity) includes, on each anniversary day, the accumulating fund over the adjusted cost basis, which then rises by the inclusion; an annuity's year-end excess of 148(9) subtractions over additions is included; and post-1989 unfixed premiums and riders on pre-1990 contracts are separate contracts.

**Lean:** [`Canteen.ITA.PolicyAccrual.Interest.accrues`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L39), [`Canteen.ITA.PolicyAccrual.anniversary`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L44), [`Canteen.ITA.PolicyAccrual.anniversariesIn`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L47), [`Canteen.ITA.PolicyAccrual.accrue`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L53), [`Canteen.ITA.PolicyAccrual.inclusion`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L62), [`Canteen.ITA.PolicyAccrual.annuityRecapture`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L67), [`Canteen.ITA.PolicyAccrual.separateContractPremium`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L73), [`Canteen.ITA.PolicyAccrual.riderSeparate`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L77), [`Canteen.ITA.PolicyAccrual.exempt_nil`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L81), [`Canteen.ITA.PolicyAccrual.accrue_basis`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L84), [`Canteen.ITA.PolicyAccrual.explain`](../../Canteen/ITA/S12_2/PolicyAccrual.lean#L91)

### R386. Refunds: overpayments, repayments pending objection, set-off, refund interest and carrybacks

**Status:** proven · **Citation:** ITA 164(1) to (1.7), (2), (2.01), (3) to (5.1), (7) · **Uses:** R378, R379, R383, R385

A corporation's overpayment is its Parts I, I.3, VI and VI.1 payments less what is payable; it is refunded if the return was filed within 3 years (refundable credits before assessment); amounts paid and security beyond the uncontested amount (plus half the contested amount for a large corporation) are repaid once an objection is 120 days old or appealed; refunds are set off against other debts and withheld while returns are outstanding; refund interest runs from the latest of 120 days after the year-end, 30 days after a late return and the overpayment; and carryback overpayments arise 30 days after the later year's return or request.

**Lean:** [`Canteen.ITA.Refunds.overpayment`](../../Canteen/ITA/S164/Refunds.lean#L50), [`Canteen.ITA.Refunds.refundable`](../../Canteen/ITA/S164/Refunds.lean#L55), [`Canteen.ITA.Refunds.beforeAssessment`](../../Canteen/ITA/S164/Refunds.lean#L58), [`Canteen.ITA.Refunds.mustRefund`](../../Canteen/ITA/S164/Refunds.lean#L62), [`Canteen.ITA.Refunds.Late.allowed`](../../Canteen/ITA/S164/Refunds.lean#L74), [`Canteen.ITA.Refunds.Pending.eligible`](../../Canteen/ITA/S164/Refunds.lean#L99), [`Canteen.ITA.Refunds.Pending.repayment`](../../Canteen/ITA/S164/Refunds.lean#L102), [`Canteen.ITA.Refunds.jeopardyApplicationTimely`](../../Canteen/ITA/S164/Refunds.lean#L109), [`Canteen.ITA.Refunds.excessInstalments`](../../Canteen/ITA/S164/Refunds.lean#L115), [`Canteen.ITA.Refunds.instalmentsCounted`](../../Canteen/ITA/S164/Refunds.lean#L119), [`Canteen.ITA.Refunds.setOff`](../../Canteen/ITA/S164/Refunds.lean#L124), [`Canteen.ITA.Refunds.mayRefund`](../../Canteen/ITA/S164/Refunds.lean#L127), [`Canteen.ITA.Refunds.InterestFacts.start`](../../Canteen/ITA/S164/Refunds.lean#L143), [`Canteen.ITA.Refunds.reliefStart`](../../Canteen/ITA/S164/Refunds.lean#L149), [`Canteen.ITA.Refunds.carrybackArose`](../../Canteen/ITA/S164/Refunds.lean#L152), [`Canteen.ITA.Refunds.interestDays`](../../Canteen/ITA/S164/Refunds.lean#L157), [`Canteen.ITA.Refunds.interest`](../../Canteen/ITA/S164/Refunds.lean#L160), [`Canteen.ITA.Refunds.interestExcess`](../../Canteen/ITA/S164/Refunds.lean#L166), [`Canteen.ITA.Refunds.repayment_le_assessed`](../../Canteen/ITA/S164/Refunds.lean#L172), [`Canteen.ITA.Refunds.setOff_total`](../../Canteen/ITA/S164/Refunds.lean#L177), [`Canteen.ITA.Refunds.no_refund_outstanding`](../../Canteen/ITA/S164/Refunds.lean#L180), [`Canteen.ITA.Refunds.explain`](../../Canteen/ITA/S164/Refunds.lean#L183)

### R387. Books and records, audits, requirements, foreign-based information and compliance orders

**Status:** proven · **Citation:** ITA 230(1), (2.1) to (8), 231.1(1), (3), 231.2, 231.6, 231.7 · **Uses:** R378, R386

Businesses keep books and records in Canada for six years after the last year they relate to (or the prescribed period, six years after a late return, through disputes and as demanded, unless the Minister permits disposal); auditors enter dwellings only with consent or a warrant; requirements about unnamed persons need judicial authorization; foreign-based information may be required on at least 90 days' notice, with review suspending the notice and reassessment periods and non-compliance barring the evidence; and compliance orders issue after five clear days.

**Lean:** [`Canteen.ITA.BooksAndRecords.mustKeep`](../../Canteen/ITA/S230/BooksAndRecords.lean#L51), [`Canteen.ITA.BooksAndRecords.placeOk`](../../Canteen/ITA/S230/BooksAndRecords.lean#L54), [`Canteen.ITA.BooksAndRecords.Retention.until`](../../Canteen/ITA/S230/BooksAndRecords.lean#L72), [`Canteen.ITA.BooksAndRecords.Retention.mayDispose`](../../Canteen/ITA/S230/BooksAndRecords.lean#L82), [`Canteen.ITA.BooksAndRecords.readableRequired`](../../Canteen/ITA/S230/BooksAndRecords.lean#L85), [`Canteen.ITA.BooksAndRecords.mayEnter`](../../Canteen/ITA/S230/BooksAndRecords.lean#L90), [`Canteen.ITA.BooksAndRecords.warrantAvailable`](../../Canteen/ITA/S230/BooksAndRecords.lean#L93), [`Canteen.ITA.BooksAndRecords.Service.valid`](../../Canteen/ITA/S230/BooksAndRecords.lean#L100), [`Canteen.ITA.BooksAndRecords.requirementValid`](../../Canteen/ITA/S230/BooksAndRecords.lean#L104), [`Canteen.ITA.BooksAndRecords.authorizationAvailable`](../../Canteen/ITA/S230/BooksAndRecords.lean#L108), [`Canteen.ITA.BooksAndRecords.subject`](../../Canteen/ITA/S230/BooksAndRecords.lean#L112), [`Canteen.ITA.BooksAndRecords.noticeValid`](../../Canteen/ITA/S230/BooksAndRecords.lean#L115), [`Canteen.ITA.BooksAndRecords.reviewTimely`](../../Canteen/ITA/S230/BooksAndRecords.lean#L119), [`Canteen.ITA.BooksAndRecords.unreasonable`](../../Canteen/ITA/S230/BooksAndRecords.lean#L130), [`Canteen.ITA.BooksAndRecords.reviewDays`](../../Canteen/ITA/S230/BooksAndRecords.lean#L136), [`Canteen.ITA.BooksAndRecords.extended`](../../Canteen/ITA/S230/BooksAndRecords.lean#L139), [`Canteen.ITA.BooksAndRecords.evidenceBarred`](../../Canteen/ITA/S230/BooksAndRecords.lean#L141), [`Canteen.ITA.BooksAndRecords.complianceOrder`](../../Canteen/ITA/S230/BooksAndRecords.lean#L147), [`Canteen.ITA.BooksAndRecords.hearingTimely`](../../Canteen/ITA/S230/BooksAndRecords.lean#L150), [`Canteen.ITA.BooksAndRecords.stayed`](../../Canteen/ITA/S230/BooksAndRecords.lean#L153), [`Canteen.ITA.BooksAndRecords.dispose_with_permission`](../../Canteen/ITA/S230/BooksAndRecords.lean#L156), [`Canteen.ITA.BooksAndRecords.no_order_if_privileged`](../../Canteen/ITA/S230/BooksAndRecords.lean#L159), [`Canteen.ITA.BooksAndRecords.related_nonresident_reasonable`](../../Canteen/ITA/S230/BooksAndRecords.lean#L162), [`Canteen.ITA.BooksAndRecords.setAside_not_barred`](../../Canteen/ITA/S230/BooksAndRecords.lean#L164), [`Canteen.ITA.BooksAndRecords.explain`](../../Canteen/ITA/S230/BooksAndRecords.lean#L167)

### R388. Collection: the limitation period, garnishment and the super-priority for withholdings

**Status:** proven · **Citation:** ITA 222, 224 · **Uses:** R378, R379, R386

No action to collect a tax debt may begin after its limitation period, which begins 90 days after the last notice and runs 10 years, restarting on written acknowledgements, payments, actions and derivative assessments and extended by stays, security and non-residence; the Minister may garnish amounts payable within a year, advances within 90 days and periodic payments; withholding debts take money ahead of secured creditors; and a person ignoring a requirement owes the amount required.

**Lean:** [`Canteen.ITA.Collections.start`](../../Canteen/ITA/S222/Collections.lean#L42), [`Canteen.ITA.Collections.Restart.restarts`](../../Canteen/ITA/S222/Collections.lean#L59), [`Canteen.ITA.Collections.periodEnd`](../../Canteen/ITA/S222/Collections.lean#L63), [`Canteen.ITA.Collections.mayCommence`](../../Canteen/ITA/S222/Collections.lean#L70), [`Canteen.ITA.Collections.garnishable`](../../Canteen/ITA/S222/Collections.lean#L76), [`Canteen.ITA.Collections.advanceGarnishable`](../../Canteen/ITA/S222/Collections.lean#L87), [`Canteen.ITA.Collections.periodic`](../../Canteen/ITA/S222/Collections.lean#L93), [`Canteen.ITA.Collections.superPriority`](../../Canteen/ITA/S222/Collections.lean#L102), [`Canteen.ITA.Collections.failureLiability`](../../Canteen/ITA/S222/Collections.lean#L109), [`Canteen.ITA.Collections.remainingOwed`](../../Canteen/ITA/S222/Collections.lean#L113), [`Canteen.ITA.Collections.validService`](../../Canteen/ITA/S222/Collections.lean#L116), [`Canteen.ITA.Collections.oral_no_restart`](../../Canteen/ITA/S222/Collections.lean#L119), [`Canteen.ITA.Collections.superPriority_le`](../../Canteen/ITA/S222/Collections.lean#L122), [`Canteen.ITA.Collections.failure_le`](../../Canteen/ITA/S222/Collections.lean#L127), [`Canteen.ITA.Collections.explain`](../../Canteen/ITA/S222/Collections.lean#L132)

### R389. Third-party civil penalties: planners, valuators and preparers

**Status:** proven · **Citation:** ITA 163.2 · **Uses:** R366, R388

A person who knowingly or culpably makes a false statement another could use pays the greater of $1,000 and its gross entitlements from the planning or valuation (one penalty per arrangement), or for a statement to or for another, the greater of $1,000 and the lesser of the other's 163(2) penalty and $100,000 plus its gross compensation; good-faith reliance, clerical work and the client's own employees are excluded, and values outside the prescribed range are deemed culpably false.

**Lean:** [`Canteen.ITA.ThirdPartyPenalties.Conduct.culpable`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L44), [`Canteen.ITA.ThirdPartyPenalties.Role.liable`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L59), [`Canteen.ITA.ThirdPartyPenalties.liable`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L64), [`Canteen.ITA.ThirdPartyPenalties.plannerPenalty`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L69), [`Canteen.ITA.ThirdPartyPenalties.preparerPenalty`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L74), [`Canteen.ITA.ThirdPartyPenalties.otherPenalty`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L79), [`Canteen.ITA.ThirdPartyPenalties.combined`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L83), [`Canteen.ITA.ThirdPartyPenalties.laterAssessment`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L86), [`Canteen.ITA.ThirdPartyPenalties.statementCount`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L92), [`Canteen.ITA.ThirdPartyPenalties.valuationDeemedFalse`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L97), [`Canteen.ITA.ThirdPartyPenalties.planner_floor`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L102), [`Canteen.ITA.ThirdPartyPenalties.preparer_floor`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L107), [`Canteen.ITA.ThirdPartyPenalties.clerical_not_liable`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L109), [`Canteen.ITA.ThirdPartyPenalties.explain`](../../Canteen/ITA/S163_2/ThirdPartyPenalties.lean#L112)

### R390. Assessments and determinations: losses, GAAR amounts and partnerships

**Status:** proven · **Citation:** ITA 152(1), (1.1) to (3), (3.4), (3.5), (4.4), (7) to (10) · **Uses:** R378, R389

Loss determinations are made only on request and bind both sides; GAAR amounts are determined only while relevant to a year not yet ended; a partnership's income and loss may be determined within 3 years after the later of its information return's due date and filing, binding members who may be reassessed within a year after appeals; liability does not depend on assessment; and an alternative basis may support an assessment after the normal reassessment period unless lost evidence prevents it.

**Lean:** [`Canteen.ITA.Determinations.lossDetermined`](../../Canteen/ITA/S152/Determinations.lean#L44), [`Canteen.ITA.Determinations.gaarDetermination`](../../Canteen/ITA/S152/Determinations.lean#L47), [`Canteen.ITA.Determinations.gaarAmountDeterminable`](../../Canteen/ITA/S152/Determinations.lean#L50), [`Canteen.ITA.Determinations.returnDue`](../../Canteen/ITA/S152/Determinations.lean#L60), [`Canteen.ITA.Determinations.determinationDeadline`](../../Canteen/ITA/S152/Determinations.lean#L69), [`Canteen.ITA.Determinations.waiverValid`](../../Canteen/ITA/S152/Determinations.lean#L74), [`Canteen.ITA.Determinations.memberDeadline`](../../Canteen/ITA/S152/Determinations.lean#L77), [`Canteen.ITA.Determinations.nonExistenceDeadline`](../../Canteen/ITA/S152/Determinations.lean#L80), [`Canteen.ITA.Determinations.determinationValid`](../../Canteen/ITA/S152/Determinations.lean#L84), [`Canteen.ITA.Determinations.liability`](../../Canteen/ITA/S152/Determinations.lean#L89), [`Canteen.ITA.Determinations.alternativeBasis`](../../Canteen/ITA/S152/Determinations.lean#L92), [`Canteen.ITA.Determinations.assessedForAgreements`](../../Canteen/ITA/S152/Determinations.lean#L97), [`Canteen.ITA.Determinations.request_needed`](../../Canteen/ITA/S152/Determinations.lean#L102), [`Canteen.ITA.Determinations.liability_fixed`](../../Canteen/ITA/S152/Determinations.lean#L104), [`Canteen.ITA.Determinations.alt_le`](../../Canteen/ITA/S152/Determinations.lean#L106), [`Canteen.ITA.Determinations.explain`](../../Canteen/ITA/S152/Determinations.lean#L111)

### R391. Stock options: the $200,000 vesting limit, the employer's deduction, cash-outs, exchanges and ordering

**Status:** proven · **Citation:** ITA 7(1.11), (1.3) to (7), 110(0.1), (1)(e), (1.1) to (1.9), (2.1) · **Uses:** R68, R369, R390

For employees of non-CCPC employers with over $500 million of revenue, grant-date value vesting in a year beyond $200,000 is non-qualified: the employee loses the half deduction and the notifying employer deducts the benefit; employers may elect to forgo deducting cash-outs so employees keep the deduction; repricings and splits adjust the price test; option and share exchanges that do not increase value are continuations; and identical securities are disposed of ordinary shares first, then option lots by agreement, with a 30-day identification.

**Lean:** [`Canteen.ITA.OptionRules.specifiedPerson`](../../Canteen/ITA/S7/OptionRules.lean#L52), [`Canteen.ITA.OptionRules.proRataVestingYear`](../../Canteen/ITA/S7/OptionRules.lean#L56), [`Canteen.ITA.OptionRules.nonQualifiedValue`](../../Canteen/ITA/S7/OptionRules.lean#L66), [`Canteen.ITA.OptionRules.nonQualifiedCount`](../../Canteen/ITA/S7/OptionRules.lean#L70), [`Canteen.ITA.OptionRules.split`](../../Canteen/ITA/S7/OptionRules.lean#L73), [`Canteen.ITA.OptionRules.limitApplies`](../../Canteen/ITA/S7/OptionRules.lean#L79), [`Canteen.ITA.OptionRules.notified`](../../Canteen/ITA/S7/OptionRules.lean#L85), [`Canteen.ITA.OptionRules.EmployerClaim.deduction`](../../Canteen/ITA/S7/OptionRules.lean#L102), [`Canteen.ITA.OptionRules.employeeDeduction`](../../Canteen/ITA/S7/OptionRules.lean#L107), [`Canteen.ITA.OptionRules.exerciseOrder`](../../Canteen/ITA/S7/OptionRules.lean#L111), [`Canteen.ITA.OptionRules.cashOutDeduction`](../../Canteen/ITA/S7/OptionRules.lean#L118), [`Canteen.ITA.OptionRules.cashOutEmployeeDeduction`](../../Canteen/ITA/S7/OptionRules.lean#L123), [`Canteen.ITA.OptionRules.adjustedGrantValue`](../../Canteen/ITA/S7/OptionRules.lean#L129), [`Canteen.ITA.OptionRules.repricedAsNewGrant`](../../Canteen/ITA/S7/OptionRules.lean#L133), [`Canteen.ITA.OptionRules.donatedDeduction`](../../Canteen/ITA/S7/OptionRules.lean#L138), [`Canteen.ITA.OptionRules.optionExchangeRollover`](../../Canteen/ITA/S7/OptionRules.lean#L144), [`Canteen.ITA.OptionRules.shareExchangeRollover`](../../Canteen/ITA/S7/OptionRules.lean#L148), [`Canteen.ITA.OptionRules.mftNonArmsLength`](../../Canteen/ITA/S7/OptionRules.lean#L152), [`Canteen.ITA.OptionRules.dispositionOrder`](../../Canteen/ITA/S7/OptionRules.lean#L167), [`Canteen.ITA.OptionRules.identified`](../../Canteen/ITA/S7/OptionRules.lean#L177), [`Canteen.ITA.OptionRules.cancellationBenefit`](../../Canteen/ITA/S7/OptionRules.lean#L181), [`Canteen.ITA.OptionRules.section7Applies`](../../Canteen/ITA/S7/OptionRules.lean#L186), [`Canteen.ITA.OptionRules.employerIncome`](../../Canteen/ITA/S7/OptionRules.lean#L189), [`Canteen.ITA.OptionRules.nonQualified_le`](../../Canteen/ITA/S7/OptionRules.lean#L196), [`Canteen.ITA.OptionRules.under_limit`](../../Canteen/ITA/S7/OptionRules.lean#L198), [`Canteen.ITA.OptionRules.employer_only_nq`](../../Canteen/ITA/S7/OptionRules.lean#L200), [`Canteen.ITA.OptionRules.explain`](../../Canteen/ITA/S7/OptionRules.lean#L203)

### R392. International shipping: foreign-incorporated shipping corporations, holding entities and the exemptions

**Status:** proven · **Citation:** ITA 250(6) to (6.05), 81(1)(c) to (c.4), 248(1) international shipping · **Uses:** R248, R391

A foreign-formed corporation whose principal business is international shipping, or that holds eligible interests (25% of votes and value) in eligible entities making up half its property, with substantially all its revenue from shipping and those interests, not continued into Canada and electing, is resident only in its home country; service entities owned by eligible entities are treated as shipping; non-residents' shipping income is exempt on reciprocity, and qualifying Canadian corporations' shipping income, vessel gains and recapture are exempt.

**Lean:** [`Canteen.ITA.InternationalShipping.Activity.shipping`](../../Canteen/ITA/S250/InternationalShipping.lean#L52), [`Canteen.ITA.InternationalShipping.internationalTraffic`](../../Canteen/ITA/S250/InternationalShipping.lean#L61), [`Canteen.ITA.InternationalShipping.eligibleInterest`](../../Canteen/ITA/S250/InternationalShipping.lean#L73), [`Canteen.ITA.InternationalShipping.Corporation.businessTest`](../../Canteen/ITA/S250/InternationalShipping.lean#L97), [`Canteen.ITA.InternationalShipping.Corporation.revenueTest`](../../Canteen/ITA/S250/InternationalShipping.lean#L100), [`Canteen.ITA.InternationalShipping.Corporation.deemedNonResident`](../../Canteen/ITA/S250/InternationalShipping.lean#L102), [`Canteen.ITA.InternationalShipping.Corporation.eligibleEntity`](../../Canteen/ITA/S250/InternationalShipping.lean#L106), [`Canteen.ITA.InternationalShipping.ServiceEntity.deemedShipping`](../../Canteen/ITA/S250/InternationalShipping.lean#L123), [`Canteen.ITA.InternationalShipping.nonResidentExempt`](../../Canteen/ITA/S250/InternationalShipping.lean#L130), [`Canteen.ITA.InternationalShipping.residentExempt`](../../Canteen/ITA/S250/InternationalShipping.lean#L133), [`Canteen.ITA.InternationalShipping.vesselGainExempt`](../../Canteen/ITA/S250/InternationalShipping.lean#L137), [`Canteen.ITA.InternationalShipping.recaptureExempt`](../../Canteen/ITA/S250/InternationalShipping.lean#L142), [`Canteen.ITA.InternationalShipping.no_election`](../../Canteen/ITA/S250/InternationalShipping.lean#L145), [`Canteen.ITA.InternationalShipping.vessel_le`](../../Canteen/ITA/S250/InternationalShipping.lean#L148), [`Canteen.ITA.InternationalShipping.explain`](../../Canteen/ITA/S250/InternationalShipping.lean#L153)

### R393. Instalments by individuals: sole proprietors, farmers and fishers

**Status:** proven · **Citation:** ITA 155, 156, 156.1 · **Uses:** R365, R392

An individual whose net tax owing exceeds $3,000 ($1,800 in Quebec) this year and in either of the two preceding years pays quarterly a quarter of the estimate or prior base, or the no-calculation amounts from the two preceding bases; a farmer or fisher (exempt if any of the three years is within the threshold) pays two-thirds by December 31; nothing falls due after death; and the balance is due on the balance-due day.

**Lean:** [`Canteen.ITA.IndividualInstalments.threshold`](../../Canteen/ITA/S156/IndividualInstalments.lean#L35), [`Canteen.ITA.IndividualInstalments.Taxes.netTaxOwing`](../../Canteen/ITA/S156/IndividualInstalments.lean#L49), [`Canteen.ITA.IndividualInstalments.required`](../../Canteen/ITA/S156/IndividualInstalments.lean#L55), [`Canteen.ITA.IndividualInstalments.quarterDays`](../../Canteen/ITA/S156/IndividualInstalments.lean#L64), [`Canteen.ITA.IndividualInstalments.Method.payments`](../../Canteen/ITA/S156/IndividualInstalments.lean#L73), [`Canteen.ITA.IndividualInstalments.mftPayments`](../../Canteen/ITA/S156/IndividualInstalments.lean#L81), [`Canteen.ITA.IndividualInstalments.farmerPayment`](../../Canteen/ITA/S156/IndividualInstalments.lean#L84), [`Canteen.ITA.IndividualInstalments.leastTotal`](../../Canteen/ITA/S156/IndividualInstalments.lean#L87), [`Canteen.ITA.IndividualInstalments.dueBeforeDeath`](../../Canteen/ITA/S156/IndividualInstalments.lean#L94), [`Canteen.ITA.IndividualInstalments.balance`](../../Canteen/ITA/S156/IndividualInstalments.lean#L98), [`Canteen.ITA.IndividualInstalments.gre_exempt`](../../Canteen/ITA/S156/IndividualInstalments.lean#L101), [`Canteen.ITA.IndividualInstalments.estimate_four`](../../Canteen/ITA/S156/IndividualInstalments.lean#L103), [`Canteen.ITA.IndividualInstalments.explain`](../../Canteen/ITA/S156/IndividualInstalments.lean#L105)

### R394. Film credits: what labour counts, co-producers, tax shelters, revoked certificates and no doubling

**Status:** proven · **Citation:** ITA 125.4(1.1), (2), (4), (6), (7), 125.5(2), (4) to (6) · **Uses:** R199, R393

Labour expenditure for the film credits excludes profit- or revenue-based pay, (for the Canadian credit) non-resident non-citizens' services, post-production work outside the listed duties, SR&ED amounts, payments to a co-producer and (for the services credit) marketing and other productions' costs; tax shelter productions get no credit; revoked certificates are deemed never issued, episode by episode; productions with 2020 or 2021 labour get a third year to begin; and the services credit is unavailable where the Canadian credit is claimed.

**Lean:** [`Canteen.ITA.FilmCreditRules.Duty.listed`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L40), [`Canteen.ITA.FilmCreditRules.Payment.countsCanadian`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L65), [`Canteen.ITA.FilmCreditRules.Payment.countsServices`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L70), [`Canteen.ITA.FilmCreditRules.labourCanadian`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L74), [`Canteen.ITA.FilmCreditRules.labourServices`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L76), [`Canteen.ITA.FilmCreditRules.coProducerCost`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L78), [`Canteen.ITA.FilmCreditRules.commencementYears`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L83), [`Canteen.ITA.FilmCreditRules.creditAllowed`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L86), [`Canteen.ITA.FilmCreditRules.seriesCost`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L89), [`Canteen.ITA.FilmCreditRules.certified`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L92), [`Canteen.ITA.FilmCreditRules.servicesCreditAllowed`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L95), [`Canteen.ITA.FilmCreditRules.credit`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L98), [`Canteen.ITA.FilmCreditRules.profit_based_excluded`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L102), [`Canteen.ITA.FilmCreditRules.shelter_nil`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L105), [`Canteen.ITA.FilmCreditRules.explain`](../../Canteen/ITA/S125_4/FilmCreditRules.lean#L108)

### R395. Collection measures: certificates and memorials, seizure and sale, jeopardy orders and departing taxpayers

**Status:** proven · **Citation:** ITA 223, 225, 225.2, 226 · **Uses:** R379, R388, R394

Unpaid tax, CPP, EI and agreeing-province amounts may be certified as Federal Court judgments with interest and costs, and memorials charge the debtor's property behind earlier perfected interests (secured in bankruptcy); goods may be seized after 30 days' notice and auctioned after 10 days, the surplus returned; a judge must authorize immediate collection on reasonable grounds of jeopardy, served within 72 hours and reviewable within 30 days without appeal; and a departing taxpayer's taxes are payable at once.

**Lean:** [`Canteen.ITA.CollectionMeasures.Source.certifiable`](../../Canteen/ITA/S222/CollectionMeasures.lean#L44), [`Canteen.ITA.CollectionMeasures.judgmentAmount`](../../Canteen/ITA/S222/CollectionMeasures.lean#L48), [`Canteen.ITA.CollectionMeasures.ranksBehind`](../../Canteen/ITA/S222/CollectionMeasures.lean#L51), [`Canteen.ITA.CollectionMeasures.memorialRecovery`](../../Canteen/ITA/S222/CollectionMeasures.lean#L54), [`Canteen.ITA.CollectionMeasures.saleAllowed`](../../Canteen/ITA/S222/CollectionMeasures.lean#L59), [`Canteen.ITA.CollectionMeasures.seizureAllowed`](../../Canteen/ITA/S222/CollectionMeasures.lean#L64), [`Canteen.ITA.CollectionMeasures.auctionAllowed`](../../Canteen/ITA/S222/CollectionMeasures.lean#L67), [`Canteen.ITA.CollectionMeasures.surplus`](../../Canteen/ITA/S222/CollectionMeasures.lean#L70), [`Canteen.ITA.CollectionMeasures.seizable`](../../Canteen/ITA/S222/CollectionMeasures.lean#L73), [`Canteen.ITA.CollectionMeasures.authorized`](../../Canteen/ITA/S222/CollectionMeasures.lean#L78), [`Canteen.ITA.CollectionMeasures.servedInTime`](../../Canteen/ITA/S222/CollectionMeasures.lean#L81), [`Canteen.ITA.CollectionMeasures.reviewTimely`](../../Canteen/ITA/S222/CollectionMeasures.lean#L85), [`Canteen.ITA.CollectionMeasures.appealable`](../../Canteen/ITA/S222/CollectionMeasures.lean#L94), [`Canteen.ITA.CollectionMeasures.demandable`](../../Canteen/ITA/S222/CollectionMeasures.lean#L99), [`Canteen.ITA.CollectionMeasures.surplus_le`](../../Canteen/ITA/S222/CollectionMeasures.lean#L103), [`Canteen.ITA.CollectionMeasures.recovery_le`](../../Canteen/ITA/S222/CollectionMeasures.lean#L105), [`Canteen.ITA.CollectionMeasures.no_appeal`](../../Canteen/ITA/S222/CollectionMeasures.lean#L107), [`Canteen.ITA.CollectionMeasures.explain`](../../Canteen/ITA/S222/CollectionMeasures.lean#L109)

### R396. Segregated fund mergers

**Status:** proven · **Citation:** ITA 138.2 · **Uses:** R373, R395

When all of one related segregated fund's property moves to another, its beneficiaries receive only interests in the other, the trustee is resident and elects within six months, the funds' years end, earlier losses lapse, beneficiaries roll over at cost amount, each fund property is disposed of at the lesser of value and the greater of cost amount and the amount designated, and net losses on the transfer do not flow out to policyholders.

**Lean:** [`Canteen.ITA.SegregatedFundMergers.Transfer.due`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L39), [`Canteen.ITA.SegregatedFundMergers.Transfer.qualifying`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L46), [`Canteen.ITA.SegregatedFundMergers.transferAmount`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L51), [`Canteen.ITA.SegregatedFundMergers.result`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L55), [`Canteen.ITA.SegregatedFundMergers.lossesFlowingOut`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L60), [`Canteen.ITA.SegregatedFundMergers.beneficiaryRollover`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L65), [`Canteen.ITA.SegregatedFundMergers.lossesCarriedOver`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L68), [`Canteen.ITA.SegregatedFundMergers.transfer_le_value`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L71), [`Canteen.ITA.SegregatedFundMergers.flow_le_gains`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L73), [`Canteen.ITA.SegregatedFundMergers.explain`](../../Canteen/ITA/S138_1/SegregatedFundMergers.lean#L75)

### R397. Corporate migration on amalgamation, and the emigration tax's paid-up capital restoration for foreign affiliate dumping

**Status:** proven · **Citation:** ITA 128.2, 219.1(3) to (5) · **Uses:** R216, R396

A non-resident predecessor amalgamating into a Canadian corporation becomes resident just before, and a resident one merging into a foreign corporation ceases to be, but not on purchases or wind-ups; and an emigrating corporation whose paid-up capital was ground under 212.3 for a CRIC's investment has it restored, for the emigration tax, by the lesser of the grind and its subject corporation holdings.

**Lean:** [`Canteen.ITA.CorporateMigration.Reorg.covered`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L37), [`Canteen.ITA.CorporateMigration.change`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L45), [`Canteen.ITA.CorporateMigration.Restoration.applies`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L67), [`Canteen.ITA.CorporateMigration.Restoration.increase`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L69), [`Canteen.ITA.CorporateMigration.taxWithRestoration`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L73), [`Canteen.ITA.CorporateMigration.purchase_no_change`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L77), [`Canteen.ITA.CorporateMigration.increase_le`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L79), [`Canteen.ITA.CorporateMigration.explain`](../../Canteen/ITA/S128_2/CorporateMigration.lean#L84)

### R398. The capital gains exemption: the overall cap, residence, non-resident periods, reserves and NISA accounts

**Status:** proven · **Citation:** ITA 110.6(1.1), (4), (5), (13), (31) · **Uses:** R19, R397

NISA accounts count as nil in the share asset tests; the year's deduction is capped at the (2)(a) and (2.2) amounts; an individual resident during the year and throughout the year before or after is resident throughout; non-resident periods' gains are nil; and a reserve inclusion from qualifying property reduces the deduction by the excess claimed through reserves over full claims each year.

**Lean:** [`Canteen.ITA.ExemptionLimits.assetsForTests`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L26), [`Canteen.ITA.ExemptionLimits.totalDeduction`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L29), [`Canteen.ITA.ExemptionLimits.residentThroughout`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L32), [`Canteen.ITA.ExemptionLimits.gainsCounted`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L36), [`Canteen.ITA.ExemptionLimits.afterReserveRule`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L39), [`Canteen.ITA.ExemptionLimits.total_le`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L44), [`Canteen.ITA.ExemptionLimits.reserve_le`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L46), [`Canteen.ITA.ExemptionLimits.explain`](../../Canteen/ITA/S110_6/ExemptionLimits.lean#L51)

### R399. GST/HST and QST input tax credits as government assistance

**Status:** proven · **Citation:** ITA 248(15) to (18.1) · **Uses:** R378, R398

An input tax credit is government assistance received when the tax was paid or payable if claimed in that period or (for registrants over $500,000) at least 120 days before the normal reassessment period ends, else at the end of the claim's period (small registrants) or of the first later year whose reassessment period ends at least 120 days after the claim; vehicle and aircraft credits at the next year's start; recaptured credits are assistance repaid; and GST on a change of use is acquisition cost.

**Lean:** [`Canteen.ITA.SalesTaxCredits.Claim.particular`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L50), [`Canteen.ITA.SalesTaxCredits.Claim.receivedOn`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L52), [`Canteen.ITA.SalesTaxCredits.rebateReceivedOn`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L60), [`Canteen.ITA.SalesTaxCredits.vehicleReceivedOn`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L65), [`Canteen.ITA.SalesTaxCredits.deemedClaimPeriod`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L72), [`Canteen.ITA.SalesTaxCredits.netCost`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L76), [`Canteen.ITA.SalesTaxCredits.costAfterChangeOfUse`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L79), [`Canteen.ITA.SalesTaxCredits.rebate_same`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L82), [`Canteen.ITA.SalesTaxCredits.netCost_le`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L84), [`Canteen.ITA.SalesTaxCredits.explain`](../../Canteen/ITA/S248/SalesTaxCredits.lean#L86)

### R400. General rules: available for use, partitions, accounting methods, debts, no double counting, limited-recourse gift repayments, synthetic equity and the substantive CCPC anti-avoidance rule

**Status:** proven · **Citation:** ITA 248(19) to (21), (24), (26) to (28), (34), (42), (43) · **Uses:** R195, R399

A partition of co-owned property is a disposition and acquisition only to the extent a co-owner's value changes, and a continuation if every share is unchanged; equity and consolidation accounting are not used; liabilities for borrowing, property, services or deductible amounts are obligations at their amount; nothing counts twice; repaying limited-recourse gift debt is a further gift; and a non-CCPC structured to avoid the 123.3 tax is a substantive CCPC until it becomes a CCPC, has a loss restriction event or emigrates.

**Lean:** [`Canteen.ITA.GeneralRules.CoOwner.keptBp`](../../Canteen/ITA/S248/GeneralRules.lean#L43), [`Canteen.ITA.GeneralRules.CoOwner.costDisposed`](../../Canteen/ITA/S248/GeneralRules.lean#L46), [`Canteen.ITA.GeneralRules.CoOwner.proceedsDisposed`](../../Canteen/ITA/S248/GeneralRules.lean#L48), [`Canteen.ITA.GeneralRules.CoOwner.acquired`](../../Canteen/ITA/S248/GeneralRules.lean#L51), [`Canteen.ITA.GeneralRules.continuation`](../../Canteen/ITA/S248/GeneralRules.lean#L54), [`Canteen.ITA.GeneralRules.obligationPrincipal`](../../Canteen/ITA/S248/GeneralRules.lean#L62), [`Canteen.ITA.GeneralRules.partOf`](../../Canteen/ITA/S248/GeneralRules.lean#L67), [`Canteen.ITA.GeneralRules.notTwice`](../../Canteen/ITA/S248/GeneralRules.lean#L71), [`Canteen.ITA.GeneralRules.deemedGift`](../../Canteen/ITA/S248/GeneralRules.lean#L76), [`Canteen.ITA.GeneralRules.arrangements`](../../Canteen/ITA/S248/GeneralRules.lean#L83), [`Canteen.ITA.GeneralRules.deemedSubstantive`](../../Canteen/ITA/S248/GeneralRules.lean#L90), [`Canteen.ITA.GeneralRules.methodAllowed`](../../Canteen/ITA/S248/GeneralRules.lean#L95), [`Canteen.ITA.GeneralRules.kept_le`](../../Canteen/ITA/S248/GeneralRules.lean#L99), [`Canteen.ITA.GeneralRules.notTwice_le`](../../Canteen/ITA/S248/GeneralRules.lean#L104), [`Canteen.ITA.GeneralRules.explain`](../../Canteen/ITA/S248/GeneralRules.lean#L106)

### R401. Substituted property, series of transactions, identical debt obligations and beneficial interests in trusts

**Status:** proven · **Citation:** ITA 248(5), (10), (12), (25) · **Uses:** R23, R88, R177, R400

Property acquired through any chain of substitutions, and a stock dividend share, is substituted for the original; a series includes related transactions completed in contemplation of it; two obligations of a debtor are identical if all rights but principal match; and a person is beneficially interested in a trust if it has any right as a beneficiary, is a member of an interested partnership, or might become one through a discretion where the trust got property or assistance from it or a related person.

**Lean:** [`Canteen.ITA.SubstitutionAndSeries.Substitution`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L31), [`Canteen.ITA.SubstitutionAndSeries.reach`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L43), [`Canteen.ITA.SubstitutionAndSeries.substituted`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L47), [`Canteen.ITA.SubstitutionAndSeries.series`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L62), [`Canteen.ITA.SubstitutionAndSeries.identical`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L77), [`Canteen.ITA.SubstitutionAndSeries.Link.tainted`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L98), [`Canteen.ITA.SubstitutionAndSeries.Interest.deemed`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L115), [`Canteen.ITA.SubstitutionAndSeries.Interest.interested`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L119), [`Canteen.ITA.SubstitutionAndSeries.substituted_self`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L121), [`Canteen.ITA.SubstitutionAndSeries.series_length_le`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L124), [`Canteen.ITA.SubstitutionAndSeries.identical_principal`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L127), [`Canteen.ITA.SubstitutionAndSeries.right_interested`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L130), [`Canteen.ITA.SubstitutionAndSeries.explain`](../../Canteen/ITA/S248/SubstitutionAndSeries.lean#L133)

### R402. Offences: evasion, false refund claims, failure to file or comply, shelter numbers, confidentiality and designated numbers

**Status:** proven · **Citation:** ITA 237(1.1) to (3), 238, 239 · **Uses:** R366, R367, R401

Evasion and false refund claims carry fines of 50% to 200% of the tax or excess refund and up to 2 years on summary conviction, or 100% to 200% and up to 5 years on indictment; failure to file or comply, $1,000 to $25,000 and up to 12 months; a wrong shelter number, 100% to 200% of the investor's cost; misusing numbers or information, up to $5,000; a conviction displaces a civil penalty not assessed before the information was laid; and every filer gives its designated number.

**Lean:** [`Canteen.ITA.Offences.designatedNumber`](../../Canteen/ITA/S239/Offences.lean#L47), [`Canteen.ITA.Offences.mayCommunicate`](../../Canteen/ITA/S239/Offences.lean#L53), [`Canteen.ITA.Offences.Offence.base`](../../Canteen/ITA/S239/Offences.lean#L84), [`Canteen.ITA.Offences.sentence`](../../Canteen/ITA/S239/Offences.lean#L91), [`Canteen.ITA.Offences.civilPenaltyStands`](../../Canteen/ITA/S239/Offences.lean#L102), [`Canteen.ITA.Offences.appealStayed`](../../Canteen/ITA/S239/Offences.lean#L106), [`Canteen.ITA.Offences.fine_range`](../../Canteen/ITA/S239/Offences.lean#L112), [`Canteen.ITA.Offences.penalty_without_conviction`](../../Canteen/ITA/S239/Offences.lean#L117), [`Canteen.ITA.Offences.explain`](../../Canteen/ITA/S239/Offences.lean#L119)

### R403. Procedure and evidence: prosecutions, the limitation period, when notices are sent and received, and partnerships

**Status:** proven · **Citation:** ITA 244(1) to (6.1), (14) to (15), (20) to (22) · **Uses:** R390, R402

An information may be laid by an authorized person within 8 years after the matter arose, where the accused resides or carries on business; a notice of assessment is presumed sent on its date and the assessment made then; a business-number notice posted online is sent and received when posted unless mail was requested 30 days before; and a notice to a partnership's address, or a general partner, reaches every member.

**Lean:** [`Canteen.ITA.Procedure.mayLay`](../../Canteen/ITA/S244/Procedure.lean#L37), [`Canteen.ITA.Procedure.jurisdiction`](../../Canteen/ITA/S244/Procedure.lean#L42), [`Canteen.ITA.Procedure.limitationEnds`](../../Canteen/ITA/S244/Procedure.lean#L46), [`Canteen.ITA.Procedure.timely`](../../Canteen/ITA/S244/Procedure.lean#L49), [`Canteen.ITA.Procedure.presumedSent`](../../Canteen/ITA/S244/Procedure.lean#L64), [`Canteen.ITA.Procedure.assessedOn`](../../Canteen/ITA/S244/Procedure.lean#L72), [`Canteen.ITA.Procedure.givenToAllMembers`](../../Canteen/ITA/S244/Procedure.lean#L85), [`Canteen.ITA.Procedure.mail_presumed`](../../Canteen/ITA/S244/Procedure.lean#L91), [`Canteen.ITA.Procedure.limited_partner_not`](../../Canteen/ITA/S244/Procedure.lean#L93), [`Canteen.ITA.Procedure.explain`](../../Canteen/ITA/S244/Procedure.lean#L96)

### R404. Return of fuel charge proceeds to farmers, and the small business carbon rebate's remaining rules

**Status:** proven · **Citation:** ITA 127.42, 127.421(6) to (11) · **Uses:** R145, R239, R403

A farmer with $25,000 or more of farming deductions is deemed to have paid, for each designated province and calendar year, the payment rate times its eligible farming expenses allocated to the province, prorated by the days of its year in the calendar year; partners get their (tiered) specified proportion of the partnership's amount; and the small business carbon rebate is not income, ignores employees of a corporation amalgamated that year, places each employee in one province and uses the first year ending in a calendar year.

**Lean:** [`Canteen.ITA.FarmFuelCharge.relevantProportion`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L38), [`Canteen.ITA.FarmFuelCharge.eligibleExpenses`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L42), [`Canteen.ITA.FarmFuelCharge.Province.rate`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L55), [`Canteen.ITA.FarmFuelCharge.daysIn`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L57), [`Canteen.ITA.FarmFuelCharge.days`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L63), [`Canteen.ITA.FarmFuelCharge.Province.amount`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L66), [`Canteen.ITA.FarmFuelCharge.deemedPaid`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L71), [`Canteen.ITA.FarmFuelCharge.tieredProportion`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L75), [`Canteen.ITA.FarmFuelCharge.memberPaid`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L78), [`Canteen.ITA.FarmFuelCharge.assistance`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L82), [`Canteen.ITA.FarmFuelCharge.rebateIncluded`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L87), [`Canteen.ITA.FarmFuelCharge.continuesPredecessor`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L90), [`Canteen.ITA.FarmFuelCharge.employeesCounted`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L94), [`Canteen.ITA.FarmFuelCharge.provinceOf`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L98), [`Canteen.ITA.FarmFuelCharge.particularYear`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L105), [`Canteen.ITA.FarmFuelCharge.small_farm`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L114), [`Canteen.ITA.FarmFuelCharge.not_filed`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L117), [`Canteen.ITA.FarmFuelCharge.amalgamated_nil`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L119), [`Canteen.ITA.FarmFuelCharge.explain`](../../Canteen/ITA/S127/FarmFuelCharge.lean#L122)

### R405. The air quality improvement tax credit

**Status:** proven · **Citation:** ITA 127.43 · **Uses:** R136, R404

A qualifying corporation (a CCPC with under $15,000,000 of group taxable capital), an individual or a partnership is deemed to have paid 25% of its total ventilation expense: the lesser of its per-location expenses (each capped at $10,000 less prior and affiliates' claims, after unrepaid assistance) and $50,000 times its share (100%, or a filed agreement's percentage if affiliates also claim) less prior claims; partners get their (tiered) specified proportion of 25% of the partnership's.

**Lean:** [`Canteen.ITA.AirQualityCredit.qualifyingCorporation`](../../Canteen/ITA/S127/AirQualityCredit.lean#L34), [`Canteen.ITA.AirQualityCredit.Entity.eligible`](../../Canteen/ITA/S127/AirQualityCredit.lean#L45), [`Canteen.ITA.AirQualityCredit.inPeriod`](../../Canteen/ITA/S127/AirQualityCredit.lean#L50), [`Canteen.ITA.AirQualityCredit.qualifyingLocation`](../../Canteen/ITA/S127/AirQualityCredit.lean#L54), [`Canteen.ITA.AirQualityCredit.Location.expense`](../../Canteen/ITA/S127/AirQualityCredit.lean#L71), [`Canteen.ITA.AirQualityCredit.share`](../../Canteen/ITA/S127/AirQualityCredit.lean#L83), [`Canteen.ITA.AirQualityCredit.totalVentilation`](../../Canteen/ITA/S127/AirQualityCredit.lean#L89), [`Canteen.ITA.AirQualityCredit.deemedPaid`](../../Canteen/ITA/S127/AirQualityCredit.lean#L95), [`Canteen.ITA.AirQualityCredit.memberPaid`](../../Canteen/ITA/S127/AirQualityCredit.lean#L99), [`Canteen.ITA.AirQualityCredit.tieredProportion`](../../Canteen/ITA/S127/AirQualityCredit.lean#L103), [`Canteen.ITA.AirQualityCredit.affiliated`](../../Canteen/ITA/S127/AirQualityCredit.lean#L106), [`Canteen.ITA.AirQualityCredit.location_le`](../../Canteen/ITA/S127/AirQualityCredit.lean#L109), [`Canteen.ITA.AirQualityCredit.total_le`](../../Canteen/ITA/S127/AirQualityCredit.lean#L112), [`Canteen.ITA.AirQualityCredit.credit_le`](../../Canteen/ITA/S127/AirQualityCredit.lean#L115), [`Canteen.ITA.AirQualityCredit.explain`](../../Canteen/ITA/S127/AirQualityCredit.lean#L120)

### R406. Shareholders' liability for Part III and III.1 tax, and returns under Parts III to VI.1

**Status:** proven · **Citation:** ITA 183.2, 185, 185.2, 187, 191.4 · **Uses:** R112, R47, R156, R157, R405

A shareholder receiving an excessive capital dividend, or (from a CCPC, not at arm's length) an excessive eligible dividend, is jointly liable for the corporation's Part III or III.1 tax in proportion to its dividend; the corporation's payments discharge it only by (A − B) × C ÷ D once its other liabilities are covered; and Part III.1, IV, IV.1 and VI.1 returns are due with the Part I return, with interest on late Part III and IV tax.

**Lean:** [`Canteen.ITA.ShareholderLiability.shareOfTax`](../../Canteen/ITA/S185/ShareholderLiability.lean#L39), [`Canteen.ITA.ShareholderLiability.Kind.liable`](../../Canteen/ITA/S185/ShareholderLiability.lean#L50), [`Canteen.ITA.ShareholderLiability.liability`](../../Canteen/ITA/S185/ShareholderLiability.lean#L55), [`Canteen.ITA.ShareholderLiability.dischargedByCorporation`](../../Canteen/ITA/S185/ShareholderLiability.lean#L60), [`Canteen.ITA.ShareholderLiability.remaining`](../../Canteen/ITA/S185/ShareholderLiability.lean#L64), [`Canteen.ITA.ShareholderLiability.Part.returnRequired`](../../Canteen/ITA/S185/ShareholderLiability.lean#L80), [`Canteen.ITA.ShareholderLiability.returnDue`](../../Canteen/ITA/S185/ShareholderLiability.lean#L85), [`Canteen.ITA.ShareholderLiability.interestDays`](../../Canteen/ITA/S185/ShareholderLiability.lean#L88), [`Canteen.ITA.ShareholderLiability.mayAssessShareholder`](../../Canteen/ITA/S185/ShareholderLiability.lean#L91), [`Canteen.ITA.ShareholderLiability.share_le`](../../Canteen/ITA/S185/ShareholderLiability.lean#L99), [`Canteen.ITA.ShareholderLiability.arms_length_not_liable`](../../Canteen/ITA/S185/ShareholderLiability.lean#L104), [`Canteen.ITA.ShareholderLiability.remaining_le`](../../Canteen/ITA/S185/ShareholderLiability.lean#L107), [`Canteen.ITA.ShareholderLiability.explain`](../../Canteen/ITA/S185/ShareholderLiability.lean#L110)

### R407. Exempt entities: public-sector corporations, business and non-profit organizations, and research corporations

**Status:** proven · **Citation:** ITA 149(1)(c) to (e), (i) to (n), (1.1) to (4), (8), (9), (11) · **Uses:** R4, R233, R406

A corporation wholly or 90% owned by the Crown, by Crown corporations, or (with no more than 10% of its income from outside their boundaries, ignoring government agreements and regulated utilities) by municipalities is exempt, unless others hold more than 10% of the votes, control it, or have rights that would take it out; so are boards of trade, non-profit clubs and associations operated exclusively other than for profit, labour and fraternal societies (but not their life insurance income), and research corporations that carry on no business and spend 90% of their gross revenue on SR&ED.

**Lean:** [`Canteen.ITA.ExemptEntities.held`](../../Canteen/ITA/S149/ExemptEntities.lean#L75), [`Canteen.ITA.ExemptEntities.PublicCorp.outsideIncome`](../../Canteen/ITA/S149/ExemptEntities.lean#L89), [`Canteen.ITA.ExemptEntities.PublicCorp.local`](../../Canteen/ITA/S149/ExemptEntities.lean#L93), [`Canteen.ITA.ExemptEntities.paragraphs`](../../Canteen/ITA/S149/ExemptEntities.lean#L95), [`Canteen.ITA.ExemptEntities.PublicCorp.exemptUnder`](../../Canteen/ITA/S149/ExemptEntities.lean#L108), [`Canteen.ITA.ExemptEntities.incomeForTests`](../../Canteen/ITA/S149/ExemptEntities.lean#L118), [`Canteen.ITA.ExemptEntities.researchGross`](../../Canteen/ITA/S149/ExemptEntities.lean#L121), [`Canteen.ITA.ExemptEntities.acquiredControl`](../../Canteen/ITA/S149/ExemptEntities.lean#L126), [`Canteen.ITA.ExemptEntities.Organization.exempt`](../../Canteen/ITA/S149/ExemptEntities.lean#L144), [`Canteen.ITA.ExemptEntities.fraternalTaxable`](../../Canteen/ITA/S149/ExemptEntities.lean#L153), [`Canteen.ITA.ExemptEntities.private_votes_block`](../../Canteen/ITA/S149/ExemptEntities.lean#L156), [`Canteen.ITA.ExemptEntities.profit_club`](../../Canteen/ITA/S149/ExemptEntities.lean#L159), [`Canteen.ITA.ExemptEntities.gross_le`](../../Canteen/ITA/S149/ExemptEntities.lean#L162), [`Canteen.ITA.ExemptEntities.explain`](../../Canteen/ITA/S149/ExemptEntities.lean#L165)

### R408. Becoming or ceasing to be exempt, recreational clubs, part-year income, and exempt organizations' returns

**Status:** proven · **Citation:** ITA 149(5) to (7.1), (10), (12) · **Uses:** R407

A dining, recreational or sporting club is a deemed trust taxed on its property income and gains on non-facility property less $2,000; a corporation becoming or ceasing to be exempt has a year-end, claims its maximum reserves, disposes of and reacquires everything at fair market value, and starts afresh for losses and credits; a research corporation's late form costs the greater of $500 and 2% of taxable income per month (up to 12); and non-profits with over $10,000 of investment income or $200,000 of assets file an information return within 6 months.

**Lean:** [`Canteen.ITA.ExemptStatus.Club.taxable`](../../Canteen/ITA/S149/ExemptStatus.lean#L45), [`Canteen.ITA.ExemptStatus.periodTaxable`](../../Canteen/ITA/S149/ExemptStatus.lean#L50), [`Canteen.ITA.ExemptStatus.monthsLate`](../../Canteen/ITA/S149/ExemptStatus.lean#L55), [`Canteen.ITA.ExemptStatus.formPenalty`](../../Canteen/ITA/S149/ExemptStatus.lean#L62), [`Canteen.ITA.ExemptStatus.Change.gains`](../../Canteen/ITA/S149/ExemptStatus.lean#L77), [`Canteen.ITA.ExemptStatus.Change.losses`](../../Canteen/ITA/S149/ExemptStatus.lean#L79), [`Canteen.ITA.ExemptStatus.Change.newCosts`](../../Canteen/ITA/S149/ExemptStatus.lean#L80), [`Canteen.ITA.ExemptStatus.Change.carried`](../../Canteen/ITA/S149/ExemptStatus.lean#L82), [`Canteen.ITA.ExemptStatus.yearEnd`](../../Canteen/ITA/S149/ExemptStatus.lean#L85), [`Canteen.ITA.ExemptStatus.infoReturnRequired`](../../Canteen/ITA/S149/ExemptStatus.lean#L90), [`Canteen.ITA.ExemptStatus.infoReturnDue`](../../Canteen/ITA/S149/ExemptStatus.lean#L93), [`Canteen.ITA.ExemptStatus.penalty_cap`](../../Canteen/ITA/S149/ExemptStatus.lean#L97), [`Canteen.ITA.ExemptStatus.nothing_carried`](../../Canteen/ITA/S149/ExemptStatus.lean#L100), [`Canteen.ITA.ExemptStatus.newCosts_length`](../../Canteen/ITA/S149/ExemptStatus.lean#L102), [`Canteen.ITA.ExemptStatus.explain`](../../Canteen/ITA/S149/ExemptStatus.lean#L105)

### R409. Extensions of time to object and appeal, and appeals to the Tax Court

**Status:** proven · **Citation:** ITA 166.1, 166.2, 167, 169(1), (2) to (4) · **Uses:** R379, R403, R408

A late objection may be allowed by the Minister (or, after a refusal or 90 days' silence, the Tax Court) if applied for within a year, the taxpayer was unable to act or intended to object, it is just and equitable and it applied as soon as it could; an appeal lies 90 days after objecting without a decision or within 90 days after one, extendable within a year with reasonable grounds; and limited reassessments, a large corporation's undescribed issues and waived issues cannot be appealed beyond those limits.

**Lean:** [`Canteen.ITA.Appeals.lastApplicationDay`](../../Canteen/ITA/S169/Appeals.lean#L46), [`Canteen.ITA.Appeals.withinYear`](../../Canteen/ITA/S169/Appeals.lean#L49), [`Canteen.ITA.Appeals.objectionExtension`](../../Canteen/ITA/S169/Appeals.lean#L51), [`Canteen.ITA.Appeals.servedOn`](../../Canteen/ITA/S169/Appeals.lean#L55), [`Canteen.ITA.Appeals.mayApplyToCourt`](../../Canteen/ITA/S169/Appeals.lean#L58), [`Canteen.ITA.Appeals.appealExtension`](../../Canteen/ITA/S169/Appeals.lean#L65), [`Canteen.ITA.Appeals.appealDue`](../../Canteen/ITA/S169/Appeals.lean#L72), [`Canteen.ITA.Appeals.mayAppeal`](../../Canteen/ITA/S169/Appeals.lean#L75), [`Canteen.ITA.Appeals.issueAppealable`](../../Canteen/ITA/S169/Appeals.lean#L81), [`Canteen.ITA.Appeals.largeRelief`](../../Canteen/ITA/S169/Appeals.lean#L85), [`Canteen.ITA.Appeals.consentReassessment`](../../Canteen/ITA/S169/Appeals.lean#L90), [`Canteen.ITA.Appeals.relief_le`](../../Canteen/ITA/S169/Appeals.lean#L93), [`Canteen.ITA.Appeals.waived_never`](../../Canteen/ITA/S169/Appeals.lean#L100), [`Canteen.ITA.Appeals.no_grounds`](../../Canteen/ITA/S169/Appeals.lean#L102), [`Canteen.ITA.Appeals.explain`](../../Canteen/ITA/S169/Appeals.lean#L105)

### R410. Returns of income: who files, the filing-due dates, and bare trusts

**Status:** proven · **Citation:** ITA 150(1) to (3), (5) · **Uses:** R84, R378, R409

A corporation resident, carrying on business, with a taxable gain or taxable Canadian property disposition, or owing tax files within six months after its year-end; a trust within 90 days; an individual by April 30, or June 15 if it or its spouse carried on business, later if it or its spouse died after October; resident express trusts file unless an exception applies; and a bare trust is a trust for filing unless one of the (1.31) exceptions applies.

**Lean:** [`Canteen.ITA.ReturnFiling.excludedDisposition`](../../Canteen/ITA/S150/ReturnFiling.lean#L41), [`Canteen.ITA.ReturnFiling.Corporation.mustFile`](../../Canteen/ITA/S150/ReturnFiling.lean#L57), [`Canteen.ITA.ReturnFiling.individualMustFile`](../../Canteen/ITA/S150/ReturnFiling.lean#L60), [`Canteen.ITA.ReturnFiling.livingDue`](../../Canteen/ITA/S150/ReturnFiling.lean#L74), [`Canteen.ITA.ReturnFiling.afterDeath`](../../Canteen/ITA/S150/ReturnFiling.lean#L77), [`Canteen.ITA.ReturnFiling.dueDate`](../../Canteen/ITA/S150/ReturnFiling.lean#L85), [`Canteen.ITA.ReturnFiling.valueExceptions`](../../Canteen/ITA/S150/ReturnFiling.lean#L100), [`Canteen.ITA.ReturnFiling.trustMustFile`](../../Canteen/ITA/S150/ReturnFiling.lean#L107), [`Canteen.ITA.ReturnFiling.bareTrustFiles`](../../Canteen/ITA/S150/ReturnFiling.lean#L116), [`Canteen.ITA.ReturnFiling.representativeFiles`](../../Canteen/ITA/S150/ReturnFiling.lean#L120), [`Canteen.ITA.ReturnFiling.charity_not`](../../Canteen/ITA/S150/ReturnFiling.lean#L123), [`Canteen.ITA.ReturnFiling.exception_no_bare`](../../Canteen/ITA/S150/ReturnFiling.lean#L126), [`Canteen.ITA.ReturnFiling.corporation_six_months`](../../Canteen/ITA/S150/ReturnFiling.lean#L130), [`Canteen.ITA.ReturnFiling.explain`](../../Canteen/ITA/S150/ReturnFiling.lean#L132)

### R411. Transfers by a corporation denied the 61.3 deduction, and excess refunds

**Status:** proven · **Citation:** ITA 160.4, 160.1(1), (3), (4) · **Uses:** R138, R239, R410

A non-arm's length transferee of property from a corporation that thereby loses its 61.3 deduction is jointly liable for the lesser of the corporation's tax for the year and the shortfall in consideration, as is an onward transferee meant to defeat collection; the corporation's payments discharge the transferee only below the joint amount; and an excess refund is payable from the day refunded, with interest unless it came from a benefit or the carbon rebate.

**Lean:** [`Canteen.ITA.RefundsAndTransfers.Transfer.shortfall`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L39), [`Canteen.ITA.RefundsAndTransfers.firstLiability`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L41), [`Canteen.ITA.RefundsAndTransfers.onwardLiability`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L45), [`Canteen.ITA.RefundsAndTransfers.remainingJoint`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L49), [`Canteen.ITA.RefundsAndTransfers.Excess.payableFrom`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L68), [`Canteen.ITA.RefundsAndTransfers.Excess.bearsInterest`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L71), [`Canteen.ITA.RefundsAndTransfers.Excess.interestDays`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L74), [`Canteen.ITA.RefundsAndTransfers.first_le_tax`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L77), [`Canteen.ITA.RefundsAndTransfers.first_le_shortfall`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L82), [`Canteen.ITA.RefundsAndTransfers.remaining_le`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L87), [`Canteen.ITA.RefundsAndTransfers.rebate_no_interest`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L90), [`Canteen.ITA.RefundsAndTransfers.explain`](../../Canteen/ITA/S160_4/RefundsAndTransfers.lean#L93)

### R412. Electronic filing and payment

**Status:** proven · **Citation:** ITA 150.1, 160.5 · **Uses:** R367, R410, R411

A prescribed corporation must file electronically ($1,000 otherwise); a tax preparer (paid for more than five returns of a kind) must file all but five of each kind electronically ($25 per individual and $100 per corporate paper return otherwise); an electronic return is filed when acceptance is acknowledged; and payments over $10,000 must be made electronically unless that cannot reasonably be done.

**Lean:** [`Canteen.ITA.ElectronicFiling.taxPreparer`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L42), [`Canteen.ITA.ElectronicFiling.paperFailures`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L50), [`Canteen.ITA.ElectronicFiling.preparerPenalty`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L54), [`Canteen.ITA.ElectronicFiling.corporationPenalty`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L58), [`Canteen.ITA.ElectronicFiling.filedOn`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L63), [`Canteen.ITA.ElectronicFiling.noticeReceived`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L66), [`Canteen.ITA.ElectronicFiling.mustPayElectronically`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L73), [`Canteen.ITA.ElectronicFiling.five_free`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L76), [`Canteen.ITA.ElectronicFiling.employee_not_preparer`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L81), [`Canteen.ITA.ElectronicFiling.small_payment`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L83), [`Canteen.ITA.ElectronicFiling.explain`](../../Canteen/ITA/S150_1/ElectronicFiling.lean#L86)

### R413. Interpretation rules: tax payable, real property interests, share series, mailing and remittance dates, indirect interests, related financial institutions, and farming and fishing

**Status:** proven · **Citation:** ITA 248(2), (4), (4.1), (6), (7), (13), (14), (29) · **Uses:** R401, R412

Tax payable is the tax assessed as varied on objection or appeal; leaseholds are interests in real property but mortgages are not; a series of shares is a class; mail is received when mailed but withholdings and corporate payments are made when the Receiver General receives them; indirect holders are beneficiaries or members for the preferred share rules; corporations kept apart to avoid 112(2.1), (2.2) or 138(6) are related; and combined farming and fishing use counts as either.

**Lean:** [`Canteen.ITA.InterpretationRules.taxPayable`](../../Canteen/ITA/S248/InterpretationRules.lean#L30), [`Canteen.ITA.InterpretationRules.RealInterest.counts`](../../Canteen/ITA/S248/InterpretationRules.lean#L37), [`Canteen.ITA.InterpretationRules.classOf`](../../Canteen/ITA/S248/InterpretationRules.lean#L42), [`Canteen.ITA.InterpretationRules.receivedOn`](../../Canteen/ITA/S248/InterpretationRules.lean#L51), [`Canteen.ITA.InterpretationRules.deemedMember`](../../Canteen/ITA/S248/InterpretationRules.lean#L57), [`Canteen.ITA.InterpretationRules.deemedRelated`](../../Canteen/ITA/S248/InterpretationRules.lean#L60), [`Canteen.ITA.InterpretationRules.farmingOrFishing`](../../Canteen/ITA/S248/InterpretationRules.lean#L63), [`Canteen.ITA.InterpretationRules.unvaried`](../../Canteen/ITA/S248/InterpretationRules.lean#L67), [`Canteen.ITA.InterpretationRules.mortgage_not_interest`](../../Canteen/ITA/S248/InterpretationRules.lean#L69), [`Canteen.ITA.InterpretationRules.mail_when_mailed`](../../Canteen/ITA/S248/InterpretationRules.lean#L71), [`Canteen.ITA.InterpretationRules.explain`](../../Canteen/ITA/S248/InterpretationRules.lean#L73)

### R414. A trust's loss restriction event

**Status:** proven · **Citation:** ITA 251.2(1), (2)(b), (3) to (7) · **Uses:** R3, R20, R413

A trust has a loss restriction event when a person or group becomes a majority-interest beneficiary, except through affiliated acquisitions, deaths, variations leaving affiliated majorities, transfers to fresh or commonly controlled entities, grandfathered agreements or investment fund trading; one is deemed when a majority beneficiary becomes an unaffiliated acquirer's subsidiary or several persons get a majority on a distribution; avoidance value is ignored and avoidance rights treated as exercised; and the event is at the start of its day.

**Lean:** [`Canteen.ITA.TrustLossRestriction.majority`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L45), [`Canteen.ITA.TrustLossRestriction.becomes`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L48), [`Canteen.ITA.TrustLossRestriction.afterStart`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L53), [`Canteen.ITA.TrustLossRestriction.Cause.excepted`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L76), [`Canteen.ITA.TrustLossRestriction.affiliationCounts`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L85), [`Canteen.ITA.TrustLossRestriction.subsidiaryEvent`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L90), [`Canteen.ITA.TrustLossRestriction.distributionEvent`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L94), [`Canteen.ITA.TrustLossRestriction.fixedInterest`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L102), [`Canteen.ITA.TrustLossRestriction.securitiesOk`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L106), [`Canteen.ITA.TrustLossRestriction.Fund.investmentFund`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L123), [`Canteen.ITA.TrustLossRestriction.subsidiary`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L128), [`Canteen.ITA.TrustLossRestriction.specifiedRight`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L132), [`Canteen.ITA.TrustLossRestriction.testedBp`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L135), [`Canteen.ITA.TrustLossRestriction.eventAtStartOfDay`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L141), [`Canteen.ITA.TrustLossRestriction.returnDue`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L144), [`Canteen.ITA.TrustLossRestriction.event`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L147), [`Canteen.ITA.TrustLossRestriction.grandfathered_none`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L151), [`Canteen.ITA.TrustLossRestriction.no_change`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L154), [`Canteen.ITA.TrustLossRestriction.fixed_without_discretion`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L157), [`Canteen.ITA.TrustLossRestriction.explain`](../../Canteen/ITA/S251_2/TrustLossRestriction.lean#L159)

### R415. Control and association: specified shares, safeguarding arrangements, executors and trustees, control in fact, simultaneous control, and corporations without share capital

**Status:** proven · **Citation:** ITA 256(1.6), (3) to (5), (5.11), (6) to (6.2), (8.1) · **Uses:** R73, R20, R414

Specified-class and term preferred shares are ignored (and are liabilities) for the 256(1.2) tests; control held only to safeguard a debt or shares under an enforceable agreement returning it to arm's length persons is not control or association; common executors of unrelated estates and corporate trustees do not associate; control in fact weighs every factor; whoever controls a parent (or each group member) also controls the subsidiary; and members of a non-share corporation are shareholders.

**Lean:** [`Canteen.ITA.ControlExceptions.counted`](../../Canteen/ITA/S256/ControlExceptions.lean#L43), [`Canteen.ITA.ControlExceptions.deemedLiability`](../../Canteen/ITA/S256/ControlExceptions.lean#L46), [`Canteen.ITA.ControlExceptions.Safeguard.applies`](../../Canteen/ITA/S256/ControlExceptions.lean#L60), [`Canteen.ITA.ControlExceptions.controls`](../../Canteen/ITA/S256/ControlExceptions.lean#L62), [`Canteen.ITA.ControlExceptions.associatedThroughControl`](../../Canteen/ITA/S256/ControlExceptions.lean#L65), [`Canteen.ITA.ControlExceptions.executorAssociated`](../../Canteen/ITA/S256/ControlExceptions.lean#L71), [`Canteen.ITA.ControlExceptions.trusteeAssociated`](../../Canteen/ITA/S256/ControlExceptions.lean#L75), [`Canteen.ITA.ControlExceptions.influence`](../../Canteen/ITA/S256/ControlExceptions.lean#L80), [`Canteen.ITA.ControlExceptions.controllers`](../../Canteen/ITA/S256/ControlExceptions.lean#L85), [`Canteen.ITA.ControlExceptions.groups`](../../Canteen/ITA/S256/ControlExceptions.lean#L92), [`Canteen.ITA.ControlExceptions.participantShares`](../../Canteen/ITA/S256/ControlExceptions.lean#L102), [`Canteen.ITA.ControlExceptions.safeguard_not_control`](../../Canteen/ITA/S256/ControlExceptions.lean#L106), [`Canteen.ITA.ControlExceptions.counted_le`](../../Canteen/ITA/S256/ControlExceptions.lean#L109), [`Canteen.ITA.ControlExceptions.trustee_rule`](../../Canteen/ITA/S256/ControlExceptions.lean#L111), [`Canteen.ITA.ControlExceptions.explain`](../../Canteen/ITA/S256/ControlExceptions.lean#L113)

### R416. Liquidating a foreign affiliate

**Status:** proven · **Citation:** ITA 88(3) to (3.5) · **Uses:** R32, R172, R183, R415

Property a taxpayer receives on a foreign affiliate's liquidation passes at its relevant cost base on a qualifying liquidation (an elected one where the taxpayer owns 90% of each class, or gets 90% of the net distributions with 90% of the votes) or for excluded-property affiliate shares, otherwise at fair market value; the taxpayer's shares are disposed of for the net distributions per share, with any loss nil on a qualifying liquidation; and lower amounts may be elected for affiliate shares up to the capital gain, or ACB for Canadian TCP shares.

**Lean:** [`Canteen.ITA.AffiliateLiquidation.Liquidation.qualifying`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L46), [`Canteen.ITA.AffiliateLiquidation.Property.proceeds`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L68), [`Canteen.ITA.AffiliateLiquidation.electionValid`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L74), [`Canteen.ITA.AffiliateLiquidation.netDistribution`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L81), [`Canteen.ITA.AffiliateLiquidation.shareProceeds`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L84), [`Canteen.ITA.AffiliateLiquidation.shareLoss`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L88), [`Canteen.ITA.AffiliateLiquidation.qualifying_loss_nil`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L91), [`Canteen.ITA.AffiliateLiquidation.unelected`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L93), [`Canteen.ITA.AffiliateLiquidation.fmv_otherwise`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L96), [`Canteen.ITA.AffiliateLiquidation.explain`](../../Canteen/ITA/S88/AffiliateLiquidation.lean#L99)

### R417. Winding-up: a later-formed parent, resource pools, cash-method farm inventory, non-arm's length history and amended foreign affiliate designations

**Status:** proven · **Citation:** ITA 88(1.3), (1.5) to (1.9) · **Uses:** R32, R256, R416

A parent formed after a subsidiary's loss year is deemed to have existed from then, with the same year-end day and controllers; it continues the subsidiary's resource pools; a cash-method farm's inventory passes at the prorated 28(1)(c) amount plus a designation capped at value; a parent once not at arm's length with someone never was for the bump; and a foreign affiliate designation may be amended within 10 years with reasonable efforts.

**Lean:** [`Canteen.ITA.WindingUpRules.deemedStart`](../../Canteen/ITA/S88/WindingUpRules.lean#L36), [`Canteen.ITA.WindingUpRules.deemedYearEnds`](../../Canteen/ITA/S88/WindingUpRules.lean#L41), [`Canteen.ITA.WindingUpRules.inheritedPools`](../../Canteen/ITA/S88/WindingUpRules.lean#L50), [`Canteen.ITA.WindingUpRules.inventoryCost`](../../Canteen/ITA/S88/WindingUpRules.lean#L55), [`Canteen.ITA.WindingUpRules.armsLengthForBump`](../../Canteen/ITA/S88/WindingUpRules.lean#L62), [`Canteen.ITA.WindingUpRules.amendmentAllowed`](../../Canteen/ITA/S88/WindingUpRules.lean#L68), [`Canteen.ITA.WindingUpRules.designation`](../../Canteen/ITA/S88/WindingUpRules.lean#L71), [`Canteen.ITA.WindingUpRules.cost_le_value`](../../Canteen/ITA/S88/WindingUpRules.lean#L74), [`Canteen.ITA.WindingUpRules.no_history`](../../Canteen/ITA/S88/WindingUpRules.lean#L82), [`Canteen.ITA.WindingUpRules.explain`](../../Canteen/ITA/S88/WindingUpRules.lean#L84)

### R418. Wholly-owned subsidiaries, amalgamated insurers, foreign mergers followed by a sale outside the group, and same-country foreign mergers of taxable Canadian property

**Status:** proven · **Citation:** ITA 87(1.4), (2.2), (8.3) to (8.5) · **Uses:** R191, R317, R417

A subsidiary wholly-owned corporation is owned entirely by the parent and its wholly-owned subsidiaries; an amalgamated insurer continues its predecessors for the insurance provisions; the 87(8) foreign merger rollover is denied where the merged affiliate is sold in the series to an arm's length acquirer or a non-arm's length non-resident outside the exceptions; and related same-country predecessors that jointly elect roll taxable Canadian property shares and trust interests at adjusted cost base and partnership interests at cost.

**Lean:** [`Canteen.ITA.ForeignMergerRules.whollyOwned`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L53), [`Canteen.ITA.ForeignMergerRules.continuesFor`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L64), [`Canteen.ITA.ForeignMergerRules.armsLength`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L69), [`Canteen.ITA.ForeignMergerRules.nonArmsNonResident`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L73), [`Canteen.ITA.ForeignMergerRules.Sale`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L80), [`Canteen.ITA.ForeignMergerRules.Sale.deniesRollover`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L109), [`Canteen.ITA.ForeignMergerRules.gainOnMerger`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L113), [`Canteen.ITA.ForeignMergerRules.newShareCost`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L116), [`Canteen.ITA.ForeignMergerRules.SameCountry`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L125), [`Canteen.ITA.ForeignMergerRules.SameCountry.applies`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L153), [`Canteen.ITA.ForeignMergerRules.SameCountry.gain`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L164), [`Canteen.ITA.ForeignMergerRules.SameCountry.newCost`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L167), [`Canteen.ITA.ForeignMergerRules.needs_affiliate`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L178), [`Canteen.ITA.ForeignMergerRules.rollover_nil`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L182), [`Canteen.ITA.ForeignMergerRules.applies_nil`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L186), [`Canteen.ITA.ForeignMergerRules.needs_election`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L190), [`Canteen.ITA.ForeignMergerRules.explain`](../../Canteen/ITA/S87/ForeignMergerRules.lean#L194)

### R419. Financial institutions' mark-to-market shares, the 112(5.2) proceeds adjustment, share exchanges, synthetic dispositions and partnership share losses

**Status:** proven · **Citation:** ITA 112(2.01) to (2.03), (3.12), (5) to (5.4), (7) to (13) · **Uses:** R63, R142, R241, R418

A financial institution deducts no dividend on its mark-to-market shares (tracking property included, taxable preferred shares excluded, insurers' policy-backing shares excepted); on disposing of such a share with substantial or redemption dividends, or of one held under 365 days, its proceeds become A + B − (C − D); synthetic disposition periods of 30 days or more break the holding period; exchanged shares carry dividends and cap the loss reduction by cost base; and a non-capital partnership interest's cost falls by the partner's share of the partnership's share losses.

**Lean:** [`Canteen.ITA.FinancialInstitutionShares.Share.markToMarket`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L65), [`Canteen.ITA.FinancialInstitutionShares.insurerException`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L71), [`Canteen.ITA.FinancialInstitutionShares.deductionDenied`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L76), [`Canteen.ITA.FinancialInstitutionShares.held365`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L82), [`Canteen.ITA.FinancialInstitutionShares.Disposition`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L100), [`Canteen.ITA.FinancialInstitutionShares.Disposition.applies`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L130), [`Canteen.ITA.FinancialInstitutionShares.Disposition.counts`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L132), [`Canteen.ITA.FinancialInstitutionShares.Disposition.b`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L140), [`Canteen.ITA.FinancialInstitutionShares.Disposition.adjustedProceeds`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L144), [`Canteen.ITA.FinancialInstitutionShares.designationCounted`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L153), [`Canteen.ITA.FinancialInstitutionShares.dividendFollowing`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L159), [`Canteen.ITA.FinancialInstitutionShares.exchangedReduction`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L167), [`Canteen.ITA.FinancialInstitutionShares.coveredLots`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L173), [`Canteen.ITA.FinancialInstitutionShares.deemedLossShare`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L180), [`Canteen.ITA.FinancialInstitutionShares.interestCost`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L185), [`Canteen.ITA.FinancialInstitutionShares.transfereeCost`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L188), [`Canteen.ITA.FinancialInstitutionShares.preferred_not_mtm`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L193), [`Canteen.ITA.FinancialInstitutionShares.not_applies`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L201), [`Canteen.ITA.FinancialInstitutionShares.exchanged_le`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L205), [`Canteen.ITA.FinancialInstitutionShares.interest_le`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L208), [`Canteen.ITA.FinancialInstitutionShares.explain`](../../Canteen/ITA/S112/FinancialInstitutionShares.lean#L217)

### R420. Paid-up capital reductions on term preferred and guaranteed shares, contributed surplus limits, and the 84.1 arm's length, exemption and control rules

**Status:** proven · **Citation:** ITA 84(4.2), (4.3), (10), (11), 84.1(2.01), (2.1), (2.2), (3) · **Uses:** R18, R19, R31, R54, R142, R419

A paid-up capital reduction on a financial institution's term preferred share or a guaranteed share is a dividend; contributed surplus for 84(1)(c.3) is cut by public dividends paid beyond retained earnings and, on acquiring connected shares, limited to their paid-up capital over the consideration; issued, elected and chained shares are non-arm's length acquisitions; a reserve-claimed exemption is the lesser of reserve plus twice the deduction and twice the maximum; family holdings are attributed in testing a group of fewer than six; and 84.1(3) restores paid-up capital ground by 84.1(1)(a) as deemed dividends arise.

**Lean:** [`Canteen.ITA.SurplusStrippingRules.PucReduction`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L43), [`Canteen.ITA.SurplusStrippingRules.PucReduction.dividend`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L55), [`Canteen.ITA.SurplusStrippingRules.PublicDividend.deduction`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L68), [`Canteen.ITA.SurplusStrippingRules.surplusFor_c3`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L71), [`Canteen.ITA.SurplusStrippingRules.connectedSurplus`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L75), [`Canteen.ITA.SurplusStrippingRules.Acquisition.nonArms`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L91), [`Canteen.ITA.SurplusStrippingRules.deemedExemption`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L97), [`Canteen.ITA.SurplusStrippingRules.taxpayerShares`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L120), [`Canteen.ITA.SurplusStrippingRules.inControllingGroup`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L132), [`Canteen.ITA.SurplusStrippingRules.pucAddition`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L141), [`Canteen.ITA.SurplusStrippingRules.redemption_no_dividend`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L146), [`Canteen.ITA.SurplusStrippingRules.connected_le`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L149), [`Canteen.ITA.SurplusStrippingRules.addition_le`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L151), [`Canteen.ITA.SurplusStrippingRules.surplus_le`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L153), [`Canteen.ITA.SurplusStrippingRules.issued_nonArms`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L155), [`Canteen.ITA.SurplusStrippingRules.explain`](../../Canteen/ITA/S84_1/SurplusStrippingRules.lean#L158)

### R421. Part IV: assessable dividends, subject corporations, the Part IV.1 reduction and partnership dividends

**Status:** proven · **Citation:** ITA 186(1.1), (3), (6) · **Uses:** R30, R157, R420

An assessable dividend is the deductible part of a taxable dividend received while private or a subject corporation (a public corporation controlled by individuals); Part IV tax is reduced by 10% of a non-connected dividend, or 30% of a connected payer's refund share, also taxed under Part IV.1; and partnership dividends and shares are allocated to members by their share of the dividends.

**Lean:** [`Canteen.ITA.PartIVRules.subjectCorporation`](../../Canteen/ITA/S186/PartIVRules.lean#L30), [`Canteen.ITA.PartIVRules.assessable`](../../Canteen/ITA/S186/PartIVRules.lean#L34), [`Canteen.ITA.PartIVRules.Dividend.tax`](../../Canteen/ITA/S186/PartIVRules.lean#L49), [`Canteen.ITA.PartIVRules.Dividend.reduction`](../../Canteen/ITA/S186/PartIVRules.lean#L52), [`Canteen.ITA.PartIVRules.Dividend.taxPayable`](../../Canteen/ITA/S186/PartIVRules.lean#L56), [`Canteen.ITA.PartIVRules.partIVTax`](../../Canteen/ITA/S186/PartIVRules.lean#L58), [`Canteen.ITA.PartIVRules.memberDividends`](../../Canteen/ITA/S186/PartIVRules.lean#L62), [`Canteen.ITA.PartIVRules.memberShares`](../../Canteen/ITA/S186/PartIVRules.lean#L65), [`Canteen.ITA.PartIVRules.public_not_subject`](../../Canteen/ITA/S186/PartIVRules.lean#L71), [`Canteen.ITA.PartIVRules.payable_le`](../../Canteen/ITA/S186/PartIVRules.lean#L73), [`Canteen.ITA.PartIVRules.no_partIV1`](../../Canteen/ITA/S186/PartIVRules.lean#L75), [`Canteen.ITA.PartIVRules.shares_le`](../../Canteen/ITA/S186/PartIVRules.lean#L78), [`Canteen.ITA.PartIVRules.explain`](../../Canteen/ITA/S186/PartIVRules.lean#L83)

### R422. Foreign currency debts on a loss restriction event

**Status:** proven · **Citation:** ITA 111(12) · **Uses:** R109, R225, R421

On a loss restriction event a foreign currency debt is a deemed property with an adjusted cost base of the principal at the current rate (plus earlier 111(12) gains, less earlier losses) and a value of the principal at the rate when borrowed, so an accrued currency loss is realized and an accrued gain may be designated.

**Lean:** [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L24), [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt.a`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L35), [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt.acb`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L38), [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt.value`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L41), [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt.lossRealized`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L44), [`Canteen.ITA.ForeignCurrencyDebtLoss.Debt.designableGain`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L47), [`Canteen.ITA.ForeignCurrencyDebtLoss.loss_or_gain`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L50), [`Canteen.ITA.ForeignCurrencyDebtLoss.same_rate`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L56), [`Canteen.ITA.ForeignCurrencyDebtLoss.explain`](../../Canteen/ITA/S111/ForeignCurrencyDebtLoss.lean#L60)

### R423. Business limit assigned away, and corporations deemed associated for the passive income grind

**Status:** proven · **Citation:** ITA 125(3.1), (5.2) · **Uses:** R72, R136, R198, R415, R422

A corporation's business limit is reduced by what it assigns under 125(3.2); and a corporation that lends or transfers property to a related but unassociated corporation, one reason being to reduce the group's adjusted aggregate investment income, is deemed associated with it for the passive income grind.

**Lean:** [`Canteen.ITA.PassiveGrindAssociation.limitAfterAssignments`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L24), [`Canteen.ITA.PassiveGrindAssociation.Related`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L27), [`Canteen.ITA.PassiveGrindAssociation.Related.deemedAssociated`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L39), [`Canteen.ITA.PassiveGrindAssociation.e`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L44), [`Canteen.ITA.PassiveGrindAssociation.grind`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L48), [`Canteen.ITA.PassiveGrindAssociation.limit_le`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L51), [`Canteen.ITA.PassiveGrindAssociation.own_le`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L53), [`Canteen.ITA.PassiveGrindAssociation.no_purpose`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L55), [`Canteen.ITA.PassiveGrindAssociation.explain`](../../Canteen/ITA/S125/PassiveGrindAssociation.lean#L58)

### R424. Connected persons, pertinent loans, partnership lending, the employee share trust and employee ownership trust exceptions, income bonds, and the deemed interest benefit

**Status:** proven · **Citation:** ITA 15(2.1), (2.11), (2.14), (2.31), (2.5), (2.51), (2.7), (3), (4), 80.4(1), (1.1), (4), (6) to (8) · **Uses:** R46, R98, R171, R179, R423

Non-arm's length and affiliated persons other than foreign affiliates are connected with a shareholder; an upstream loan by a Canadian subsidiary to its controlling non-resident group, owing after March 28, 2012, is a pertinent loan if jointly elected in time; partnership lending is at arm's length only if every member is; employee share trusts and 15-year employee ownership trust buyouts are excepted from 15(2); non-deductible income bond payments are dividends; and a loan because of employment or personal services carries a benefit of prescribed-rate interest plus employer-paid interest, less interest paid within 30 days, home loans capped at the rate when received and reset every five years.

**Lean:** [`Canteen.ITA.LoanBenefitRules.connected`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L52), [`Canteen.ITA.LoanBenefitRules.qualifyingCanadianPartnership`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L56), [`Canteen.ITA.LoanBenefitRules.PertinentLoan.qualifies`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L71), [`Canteen.ITA.LoanBenefitRules.armsLengthLending`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L79), [`Canteen.ITA.LoanBenefitRules.employeeShareTrust`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L84), [`Canteen.ITA.LoanBenefitRules.employeeOwnershipTrust`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L87), [`Canteen.ITA.LoanBenefitRules.partnershipSpecifiedEmployee`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L90), [`Canteen.ITA.LoanBenefitRules.incomeBondDividend`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L95), [`Canteen.ITA.LoanBenefitRules.becauseOfEmployment`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L101), [`Canteen.ITA.LoanBenefitRules.Period.rate`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L113), [`Canteen.ITA.LoanBenefitRules.Period.interest`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L118), [`Canteen.ITA.LoanBenefitRules.deemedReceivedYear`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L120), [`Canteen.ITA.LoanBenefitRules.benefit`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L124), [`Canteen.ITA.LoanBenefitRules.homePurchasePart`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L128), [`Canteen.ITA.LoanBenefitRules.specifiedInterest`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L132), [`Canteen.ITA.LoanBenefitRules.fa_not_connected`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L137), [`Canteen.ITA.LoanBenefitRules.rate_capped`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L139), [`Canteen.ITA.LoanBenefitRules.benefit_le`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L142), [`Canteen.ITA.LoanBenefitRules.no_election`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L144), [`Canteen.ITA.LoanBenefitRules.explain`](../../Canteen/ITA/S15/LoanBenefitRules.lean#L147)

### R425. Bonds bought back, partnerships' Canadian securities, the business investment loss reduction, recovered debts, guarantees and repaid assistance

**Status:** proven · **Citation:** ITA 39(3), (4.1), (9), (11) to (13) · **Uses:** R8, R19, R36, R37, R424

Buying back one's own bond below its issue price gives a capital gain, above the greater of principal and issue price a capital loss; a partner's Canadian securities election covers the partnership's; an individual's business investment loss is reduced by earlier capital gains deductions grossed up by era; a recovered 20(4.2) debt gives a taxable capital gain; a guarantee payment for a small business corporation becomes its debt; and assistance repaid after a disposition is a capital loss.

**Lean:** [`Canteen.ITA.CapitalLossRules.buyBack`](../../Canteen/ITA/S39/CapitalLossRules.lean#L39), [`Canteen.ITA.CapitalLossRules.partnershipCovered`](../../Canteen/ITA/S39/CapitalLossRules.lean#L46), [`Canteen.ITA.CapitalLossRules.Era.grossUp`](../../Canteen/ITA/S39/CapitalLossRules.lean#L62), [`Canteen.ITA.CapitalLossRules.available`](../../Canteen/ITA/S39/CapitalLossRules.lean#L68), [`Canteen.ITA.CapitalLossRules.reduction`](../../Canteen/ITA/S39/CapitalLossRules.lean#L72), [`Canteen.ITA.CapitalLossRules.bilAfter`](../../Canteen/ITA/S39/CapitalLossRules.lean#L76), [`Canteen.ITA.CapitalLossRules.recoveredGain`](../../Canteen/ITA/S39/CapitalLossRules.lean#L82), [`Canteen.ITA.CapitalLossRules.guaranteeDebtSbc`](../../Canteen/ITA/S39/CapitalLossRules.lean#L85), [`Canteen.ITA.CapitalLossRules.repaymentLoss`](../../Canteen/ITA/S39/CapitalLossRules.lean#L89), [`Canteen.ITA.CapitalLossRules.reduction_le`](../../Canteen/ITA/S39/CapitalLossRules.lean#L95), [`Canteen.ITA.CapitalLossRules.no_deductions`](../../Canteen/ITA/S39/CapitalLossRules.lean#L97), [`Canteen.ITA.CapitalLossRules.not_sbc`](../../Canteen/ITA/S39/CapitalLossRules.lean#L100), [`Canteen.ITA.CapitalLossRules.explain`](../../Canteen/ITA/S39/CapitalLossRules.lean#L102)

### R426. A partner's negative cost: professional partnerships, contributions returned in a series, specified members by design, excluded interests and priority; flow-through share gifts

**Status:** proven · **Citation:** ITA 40(3.111), (3.13), (3.131), (3.15), (3.19), (3.2), (12) · **Uses:** R8, R101, R299, R425

A capital contribution returned to the member in a series by a loan, distribution or debt is ignored in its adjusted cost base; a member avoiding specified member status is deemed one; an interest in a partnership running the same business since February 22, 1994 without substantial new capital or debt is excluded; 40(3.1) displaces 40(3) and gives way to 98(1)(c); and a gift of flow-through shares gives a further capital gain up to the exemption threshold.

**Lean:** [`Canteen.ITA.NegativeCostRules.professionalPartnership`](../../Canteen/ITA/S40/NegativeCostRules.lean#L34), [`Canteen.ITA.NegativeCostRules.specifiedMember`](../../Canteen/ITA/S40/NegativeCostRules.lean#L37), [`Canteen.ITA.NegativeCostRules.excludedInterest`](../../Canteen/ITA/S40/NegativeCostRules.lean#L40), [`Canteen.ITA.NegativeCostRules.countedContributions`](../../Canteen/ITA/S40/NegativeCostRules.lean#L50), [`Canteen.ITA.NegativeCostRules.gainApplies`](../../Canteen/ITA/S40/NegativeCostRules.lean#L53), [`Canteen.ITA.NegativeCostRules.gain`](../../Canteen/ITA/S40/NegativeCostRules.lean#L58), [`Canteen.ITA.NegativeCostRules.ordinaryRuleApplies`](../../Canteen/ITA/S40/NegativeCostRules.lean#L63), [`Canteen.ITA.NegativeCostRules.flowThroughGain`](../../Canteen/ITA/S40/NegativeCostRules.lean#L66), [`Canteen.ITA.NegativeCostRules.returned_ignored`](../../Canteen/ITA/S40/NegativeCostRules.lean#L69), [`Canteen.ITA.NegativeCostRules.gain_needs_rule`](../../Canteen/ITA/S40/NegativeCostRules.lean#L76), [`Canteen.ITA.NegativeCostRules.flowThrough_le`](../../Canteen/ITA/S40/NegativeCostRules.lean#L78), [`Canteen.ITA.NegativeCostRules.explain`](../../Canteen/ITA/S40/NegativeCostRules.lean#L80)

### R427. Cost of property included in income, dividends in kind, shares for a branch's property, shares of a corporation becoming resident, and corporations formed in a series

**Status:** proven · **Citation:** ITA 52(1), (2), (7), (8), 69(14) · **Uses:** R86, R154, R178, R426

An amount in respect of a property's value included in income is added to its cost; a dividend in kind is acquired and disposed of at value; shares received in a 219(1)(l) transfer cost at most the paid-up capital increase; a non-resident's shares of a corporation becoming resident cost their value; and a corporation formed in a series is affiliated from before it began.

**Lean:** [`Canteen.ITA.CostRules.costWithInclusion`](../../Canteen/ITA/S52/CostRules.lean#L35), [`Canteen.ITA.CostRules.inKind`](../../Canteen/ITA/S52/CostRules.lean#L41), [`Canteen.ITA.CostRules.corporationGain`](../../Canteen/ITA/S52/CostRules.lean#L45), [`Canteen.ITA.CostRules.branchShareCost`](../../Canteen/ITA/S52/CostRules.lean#L50), [`Canteen.ITA.CostRules.immigrationCost`](../../Canteen/ITA/S52/CostRules.lean#L55), [`Canteen.ITA.CostRules.affiliatedBeforeSeries`](../../Canteen/ITA/S52/CostRules.lean#L61), [`Canteen.ITA.CostRules.stock_dividend`](../../Canteen/ITA/S52/CostRules.lean#L66), [`Canteen.ITA.CostRules.branch_le`](../../Canteen/ITA/S52/CostRules.lean#L68), [`Canteen.ITA.CostRules.section7_excluded`](../../Canteen/ITA/S52/CostRules.lean#L70), [`Canteen.ITA.CostRules.explain`](../../Canteen/ITA/S52/CostRules.lean#L73)

### R428. Credit ordering: business foreign tax credits claimed, a cooperative's investment tax credit against patronage withholding, and partnership years for assistance

**Status:** proven · **Citation:** ITA 126(2.3), 127(6), (23) · **Uses:** R174, R205, R227, R245, R427

A business foreign tax credit claim goes first to the year's business-income tax, then to unused credits earliest first, each only as far as not already claimed; a cooperative may keep patronage withholdings up to its unused investment tax credit, which it reduces; and a partnership's fiscal period is its year for assistance recapture.

**Lean:** [`Canteen.ITA.CreditOrdering.Unused.left`](../../Canteen/ITA/S127/CreditOrdering.lean#L34), [`Canteen.ITA.CreditOrdering.applyUnused`](../../Canteen/ITA/S127/CreditOrdering.lean#L36), [`Canteen.ITA.CreditOrdering.byYear`](../../Canteen/ITA/S127/CreditOrdering.lean#L45), [`Canteen.ITA.CreditOrdering.split`](../../Canteen/ITA/S127/CreditOrdering.lean#L50), [`Canteen.ITA.CreditOrdering.keepable`](../../Canteen/ITA/S127/CreditOrdering.lean#L57), [`Canteen.ITA.CreditOrdering.keep`](../../Canteen/ITA/S127/CreditOrdering.lean#L60), [`Canteen.ITA.CreditOrdering.itcAfter`](../../Canteen/ITA/S127/CreditOrdering.lean#L64), [`Canteen.ITA.CreditOrdering.filingDueMonths`](../../Canteen/ITA/S127/CreditOrdering.lean#L68), [`Canteen.ITA.CreditOrdering.keep_le`](../../Canteen/ITA/S127/CreditOrdering.lean#L72), [`Canteen.ITA.CreditOrdering.current_first`](../../Canteen/ITA/S127/CreditOrdering.lean#L74), [`Canteen.ITA.CreditOrdering.applyUnused_length`](../../Canteen/ITA/S127/CreditOrdering.lean#L76), [`Canteen.ITA.CreditOrdering.explain`](../../Canteen/ITA/S127/CreditOrdering.lean#L81)

### R429. Dividends on term preferred and guaranteed shares of non-residents treated as interest, and pre-1978 income bonds

**Status:** proven · **Citation:** ITA 258(2) to (6) · **Uses:** R142, R174, R419, R428

Interest on income bonds and dividends on shares grandfathered from the term preferred rules before November 17, 1978 are term preferred dividends for 112(2.1); and a non-resident corporation's dividend on a financial institution's term preferred share, a grandfathered share, or a guaranteed share held without a substantial interest, that 112(2.2) or (2.4) would deny, is interest rather than a dividend, except its return-of-capital part.

**Lean:** [`Canteen.ITA.ForeignPreferredDividends.termPreferredDividend`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L33), [`Canteen.ITA.ForeignPreferredDividends.Route`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L39), [`Canteen.ITA.ForeignPreferredDividends.Dividend.interest`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L56), [`Canteen.ITA.ForeignPreferredDividends.Dividend.dividend`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L64), [`Canteen.ITA.ForeignPreferredDividends.interest_le`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L67), [`Canteen.ITA.ForeignPreferredDividends.substantial_out`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L79), [`Canteen.ITA.ForeignPreferredDividends.explain`](../../Canteen/ITA/S258/ForeignPreferredDividends.lean#L81)

### R430. Bad debts on class 14.1 property, food and transportation reserves, soft costs against rent, the pandemic pause in replacement periods, and worthless shares revived

**Status:** proven · **Citation:** ITA 20(4.2), (6), (29), 44(1.01), 50(1.1) · **Uses:** R28, R37, R78, R257, R307, R429

A bad debt on a 13(39) disposition is three-quarters deductible; a reserve for undelivered food, drink or transportation is capped at the year's related receipts; building soft costs denied by 18(3.1) are deductible up to the building's rental income; the replacement property periods do not run from March 15, 2020 to March 12, 2022; and a share claimed worthless under 50(1)(b)(iii) is deemed sold at its old cost if the business resumes within 24 months.

**Lean:** [`Canteen.ITA.ReserveRecoveryRules.badDebt14_1`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L33), [`Canteen.ITA.ReserveRecoveryRules.foodTransportReserve`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L37), [`Canteen.ITA.ReserveRecoveryRules.softCostDeduction`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L41), [`Canteen.ITA.ReserveRecoveryRules.pausedDays`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L48), [`Canteen.ITA.ReserveRecoveryRules.extendedDeadline`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L54), [`Canteen.ITA.ReserveRecoveryRules.inTime`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L57), [`Canteen.ITA.ReserveRecoveryRules.revivalGain`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L62), [`Canteen.ITA.ReserveRecoveryRules.badDebt_le`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L67), [`Canteen.ITA.ReserveRecoveryRules.soft_le`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L72), [`Canteen.ITA.ReserveRecoveryRules.no_revival`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L74), [`Canteen.ITA.ReserveRecoveryRules.explain`](../../Canteen/ITA/S20/ReserveRecoveryRules.lean#L76)

### R431. Interest capacity and adjusted taxable income carried up on a winding-up

**Status:** proven · **Citation:** ITA 88(1.11), (1.12) · **Uses:** R32, R144, R190, R320, R430

On an 88(1.1) winding-up, the subsidiary's excess, absorbed and transferred capacity counts toward the parent's cumulative unused excess capacity in the parent year in which each subsidiary year ended; and when the parent deducts an inherited non-capital loss, the 18.2(1) adjusted taxable income addition uses the subsidiary's interest and add-back amounts for its loss year.

**Lean:** [`Canteen.ITA.WindUpInterestCapacity.Capacity`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L24), [`Canteen.ITA.WindUpInterestCapacity.Capacity.unused`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L33), [`Canteen.ITA.WindUpInterestCapacity.combined`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L35), [`Canteen.ITA.WindUpInterestCapacity.cumulative`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L38), [`Canteen.ITA.WindUpInterestCapacity.additionH`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L42), [`Canteen.ITA.WindUpInterestCapacity.parentAdditionH`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L45), [`Canteen.ITA.WindUpInterestCapacity.cumulative_mono`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L49), [`Canteen.ITA.WindUpInterestCapacity.additionH_le`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L52), [`Canteen.ITA.WindUpInterestCapacity.explain`](../../Canteen/ITA/S88/WindUpInterestCapacity.lean#L57)

### R432. Vessel conversion classes, the vessel proceeds election, and the pandemic pause in depreciable replacement periods

**Status:** proven · **Citation:** ITA 13(4.01), (14), (16), (17) · **Uses:** R96, R122, R430, R431

A vessel's conversion costs form a separate class that rejoins the vessel's class on its disposition; the owner may elect to credit a vessel's proceeds to another vessel class it owns, deferring recapture; and the 13(4) replacement period does not run from March 15, 2020 to March 12, 2022.

**Lean:** [`Canteen.ITA.VesselClasses.pausedDays`](../../Canteen/ITA/S13/VesselClasses.lean#L28), [`Canteen.ITA.VesselClasses.extendedDeadline`](../../Canteen/ITA/S13/VesselClasses.lean#L33), [`Canteen.ITA.VesselClasses.Vessel`](../../Canteen/ITA/S13/VesselClasses.lean#L38), [`Canteen.ITA.VesselClasses.Vessel.mergedUcc`](../../Canteen/ITA/S13/VesselClasses.lean#L48), [`Canteen.ITA.VesselClasses.Vessel.recapture`](../../Canteen/ITA/S13/VesselClasses.lean#L51), [`Canteen.ITA.VesselClasses.Vessel.otherClassUcc`](../../Canteen/ITA/S13/VesselClasses.lean#L57), [`Canteen.ITA.VesselClasses.election_helps`](../../Canteen/ITA/S13/VesselClasses.lean#L60), [`Canteen.ITA.VesselClasses.conversion_shelters`](../../Canteen/ITA/S13/VesselClasses.lean#L64), [`Canteen.ITA.VesselClasses.explain`](../../Canteen/ITA/S13/VesselClasses.lean#L67)

### R433. Limited partners not carrying on the partnership's business, small taints on partnership interest sales, and wholly owned corporations for 85(1)

**Status:** proven · **Citation:** ITA 253.1(1), (2), 100(1.2), 85(1.3) · **Uses:** R17, R103, R432

A trust or corporation with limited liability does not carry on a partnership's business merely by holding its interest, nor does a charity at arm's length with the general partners holding at most 20%; 100(1) does not apply to a sale to a partnership or non-discretionary trust whose exempt or non-resident taint is at most 10%; and a wholly owned corporation for 85(1) is owned by the taxpayer and its wholly owned corporations, directors' qualifying shares aside.

**Lean:** [`Canteen.ITA.LimitedPartnerRules.notCarryingOn`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L33), [`Canteen.ITA.LimitedPartnerRules.charityNotCarryingOn`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L36), [`Canteen.ITA.LimitedPartnerRules.section100Applies`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L42), [`Canteen.ITA.LimitedPartnerRules.Holder`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L49), [`Canteen.ITA.LimitedPartnerRules.whollyOwned`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L53), [`Canteen.ITA.LimitedPartnerRules.charity_cap`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L56), [`Canteen.ITA.LimitedPartnerRules.small_taint`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L59), [`Canteen.ITA.LimitedPartnerRules.explain`](../../Canteen/ITA/S253_1/LimitedPartnerRules.lean#L62)

### R434. Farm and fishing property passing from a spousal trust to the settlor's child or back to a parent, NISA accounts, and designated order of depreciable dispositions on death

**Status:** proven · **Citation:** ITA 70(9.1), (9.11), (9.3), (9.31), (9.6), (12), (14) · **Uses:** R283, R433

Farm or fishing land, depreciable property, family farm or fishing corporation shares and partnership interests passing from a spousal trust to the settlor's resident child roll over at adjusted cost base or the depreciable amount, or an elected amount up to fair market value, a non-residual partnership interest not being disposed of; the same applies to rollover property passing back to a parent on election; a NISA account counts as nil in the family farm corporation test; and depreciable properties of a class disposed of on death are taken one at a time in the designated order.

**Lean:** [`Canteen.ITA.FarmTrustRollovers.Kind`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L41), [`Canteen.ITA.FarmTrustRollovers.Recipient`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L60), [`Canteen.ITA.FarmTrustRollovers.Transfer`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L75), [`Canteen.ITA.FarmTrustRollovers.Transfer.proceeds`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L91), [`Canteen.ITA.FarmTrustRollovers.Transfer.recipientCost`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L100), [`Canteen.ITA.FarmTrustRollovers.familyFarmCorporation`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L126), [`Canteen.ITA.FarmTrustRollovers.sequentialAmounts`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L140), [`Canteen.ITA.FarmTrustRollovers.no_election_floor`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L103), [`Canteen.ITA.FarmTrustRollovers.clamp_le`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L115), [`Canteen.ITA.FarmTrustRollovers.other_no_rollover`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L121), [`Canteen.ITA.FarmTrustRollovers.nisa_ignored`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L136), [`Canteen.ITA.FarmTrustRollovers.sequential_length`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L148), [`Canteen.ITA.FarmTrustRollovers.explain`](../../Canteen/ITA/S70/FarmTrustRollovers.lean#L155)

### R435. Capital interests in trusts: adjusted cost base and cost, losses reduced by designated dividends, and losses that accrued in a trust

**Status:** proven · **Citation:** ITA 107(1), (1.1), (6) · **Uses:** R63, R89, R91, R434

A capital interest in a personal trust has an adjusted cost base for a gain of at least its cost amount less 53(2)(g.1) amounts, and a nil cost unless elected or bought; a loss on it is reduced by the dividends the trust designated to the holder (for a corporation, the 112-deductible 104(19) dividends and 104(20) amounts), net of those already used, and the same for a partner's share; and a loss on any property is reduced by the part that accrued while a non-resident trust held it outside taxable Canadian property, or a trust in which the vendor's affiliated group had no interest.

**Lean:** [`Canteen.ITA.TrustInterestLosses.acbForGain`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L37), [`Canteen.ITA.TrustInterestLosses.Holder`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L42), [`Canteen.ITA.TrustInterestLosses.Designations.counted`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L60), [`Canteen.ITA.TrustInterestLosses.reducedLoss`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L67), [`Canteen.ITA.TrustInterestLosses.inventoryCostAmount`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L75), [`Canteen.ITA.TrustInterestLosses.interestCost`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L87), [`Canteen.ITA.TrustInterestLosses.TrustPeriod.taints`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L102), [`Canteen.ITA.TrustInterestLosses.vendorLoss`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L104), [`Canteen.ITA.TrustInterestLosses.reduced_le`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L108), [`Canteen.ITA.TrustInterestLosses.mft_untouched`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L110), [`Canteen.ITA.TrustInterestLosses.vendor_le`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L113), [`Canteen.ITA.TrustInterestLosses.acb_ge`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L115), [`Canteen.ITA.TrustInterestLosses.explain`](../../Canteen/ITA/S107/TrustInterestLosses.lean#L120)

### R436. Trust distributions: depreciable property's capital cost, elections out of the rollover, spousal and alter ego trusts, non-resident beneficiaries, and the trust's income election

**Status:** proven · **Citation:** ITA 107(2)(d), (2.001), (2.002), (2.11), (4), (5), (5.1) · **Uses:** R89, R435

Depreciable property rolled out of a trust keeps the trust's capital cost, the excess deemed allowed; a resident trust (or one distributing taxable Canadian or Canadian business property) may elect out of the rollover, and a beneficiary of a non-resident trust may for other property, its interest then costing nil; distributions by life-interest trusts to others and to non-residents are at value; a resident trust may keep the gains on those distributions out of its allocable income; and its instalment base ignores the non-resident rule.

**Lean:** [`Canteen.ITA.DistributionExceptions.Distribution`](../../Canteen/ITA/S107/DistributionExceptions.lean#L46), [`Canteen.ITA.DistributionExceptions.Distribution.trustOptsOut`](../../Canteen/ITA/S107/DistributionExceptions.lean#L62), [`Canteen.ITA.DistributionExceptions.Distribution.beneficiaryOptsOut`](../../Canteen/ITA/S107/DistributionExceptions.lean#L65), [`Canteen.ITA.DistributionExceptions.Distribution.lifeTrustRule`](../../Canteen/ITA/S107/DistributionExceptions.lean#L69), [`Canteen.ITA.DistributionExceptions.Distribution.nonResidentRule`](../../Canteen/ITA/S107/DistributionExceptions.lean#L75), [`Canteen.ITA.DistributionExceptions.Distribution.atValue`](../../Canteen/ITA/S107/DistributionExceptions.lean#L78), [`Canteen.ITA.DistributionExceptions.depreciableCost`](../../Canteen/ITA/S107/DistributionExceptions.lean#L88), [`Canteen.ITA.DistributionExceptions.allocableIncome`](../../Canteen/ITA/S107/DistributionExceptions.lean#L114), [`Canteen.ITA.DistributionExceptions.instalmentTax`](../../Canteen/ITA/S107/DistributionExceptions.lean#L120), [`Canteen.ITA.DistributionExceptions.rollover_default`](../../Canteen/ITA/S107/DistributionExceptions.lean#L122), [`Canteen.ITA.DistributionExceptions.nonresident_at_value`](../../Canteen/ITA/S107/DistributionExceptions.lean#L124), [`Canteen.ITA.DistributionExceptions.depreciable_keeps`](../../Canteen/ITA/S107/DistributionExceptions.lean#L128), [`Canteen.ITA.DistributionExceptions.allocable_le`](../../Canteen/ITA/S107/DistributionExceptions.lean#L133), [`Canteen.ITA.DistributionExceptions.explain`](../../Canteen/ITA/S107/DistributionExceptions.lean#L136)

### R437. SIFT trust wind-ups: distributions of a single class of shares, and wind-ups into a corporate beneficiary as a subsidiary

**Status:** proven · **Citation:** ITA 107(3), (3.1), 88.1 · **Uses:** R32, R89, R436

A SIFT trust wind-up event distributing one class of a taxable Canadian corporation's shares within 60 days rolls out: the trust disposes at adjusted cost base, the unitholder at its interest's cost amount, taking the shares at that cost (or the trust's cost, for a sole qualifying beneficiary); and a trust whose only beneficiary is a taxable Canadian corporation may instead be wound up into it under 88(1) as a public subsidiary, with no gain on the interest and a bump.

**Lean:** [`Canteen.ITA.SiftWindUps.Distribution`](../../Canteen/ITA/S107/SiftWindUps.lean#L37), [`Canteen.ITA.SiftWindUps.Distribution.inTime`](../../Canteen/ITA/S107/SiftWindUps.lean#L53), [`Canteen.ITA.SiftWindUps.Distribution.windsUpLikeSubsidiary`](../../Canteen/ITA/S107/SiftWindUps.lean#L55), [`Canteen.ITA.SiftWindUps.Distribution.shareRollover`](../../Canteen/ITA/S107/SiftWindUps.lean#L60), [`Canteen.ITA.SiftWindUps.Amounts.shareCost`](../../Canteen/ITA/S107/SiftWindUps.lean#L76), [`Canteen.ITA.SiftWindUps.tcpMonths`](../../Canteen/ITA/S107/SiftWindUps.lean#L78), [`Canteen.ITA.SiftWindUps.CorporateWindUp.bump`](../../Canteen/ITA/S107/SiftWindUps.lean#L94), [`Canteen.ITA.SiftWindUps.not_both`](../../Canteen/ITA/S107/SiftWindUps.lean#L98), [`Canteen.ITA.SiftWindUps.cost_from`](../../Canteen/ITA/S107/SiftWindUps.lean#L101), [`Canteen.ITA.SiftWindUps.bump_le`](../../Canteen/ITA/S107/SiftWindUps.lean#L106), [`Canteen.ITA.SiftWindUps.late`](../../Canteen/ITA/S107/SiftWindUps.lean#L108), [`Canteen.ITA.SiftWindUps.explain`](../../Canteen/ITA/S107/SiftWindUps.lean#L111)

### R438. Non-resident trusts deemed resident: contributors and beneficiaries, entry, electing trusts, ceasing to be deemed resident, and the recovery limit

**Status:** proven · **Citation:** ITA 94(1), (3), (5) to (8) · **Uses:** R86, R371, R436

A non-resident trust (not an exempt foreign trust) with a resident contributor, or a resident beneficiary while there is a connected contributor, is deemed resident for the year: on entry after a non-resident year it is deemed to dispose of its non-excluded property at value; its resident contributors (other than electing ones) and beneficiaries share its liability, capped for small contributors and beneficiaries at what they received or contributed less amounts recovered; an electing trust is taxed only on its resident portion; and it ceases to be resident when it loses them or becomes an exempt foreign trust.

**Lean:** [`Canteen.ITA.NonResidentTrusts.Contribution.atNonResidentTime`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L54), [`Canteen.ITA.NonResidentTrusts.Contributor.residentContributor`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L65), [`Canteen.ITA.NonResidentTrusts.Contributor.connected`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L66), [`Canteen.ITA.NonResidentTrusts.Trust.hasResidentBeneficiary`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L80), [`Canteen.ITA.NonResidentTrusts.Trust.deemedResident`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L83), [`Canteen.ITA.NonResidentTrusts.Trust.jointlyLiable`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L87), [`Canteen.ITA.NonResidentTrusts.entryGain`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L100), [`Canteen.ITA.NonResidentTrusts.residentIncome`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L108), [`Canteen.ITA.NonResidentTrusts.ceasesToBeResident`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L114), [`Canteen.ITA.NonResidentTrusts.newYear`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L121), [`Canteen.ITA.NonResidentTrusts.Person.recoveryLimit`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L144), [`Canteen.ITA.NonResidentTrusts.Person.capped`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L147), [`Canteen.ITA.NonResidentTrusts.Person.recoverable`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L152), [`Canteen.ITA.NonResidentTrusts.exempt_not_deemed`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L156), [`Canteen.ITA.NonResidentTrusts.resident_not_deemed`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L159), [`Canteen.ITA.NonResidentTrusts.recoverable_le`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L162), [`Canteen.ITA.NonResidentTrusts.electing_le`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L167), [`Canteen.ITA.NonResidentTrusts.explain`](../../Canteen/ITA/S94/NonResidentTrusts.lean#L169)

### R70. A corporation's year, to taxable income and tax

**Status:** proven · **Citation:** ITA 2(2); 3; 110.1; 111(1), (8); 112(1); 125(7); 129(4) · **Uses:** R8, R9, R23, R26, R44, R45, R47, R69, R71, R72

A corporation's income from active business, personal services business, property and dividends received, with its net taxable capital gains (a 55(2) dividend as a gain); taxable income after gifts, the 112(1) deduction and losses (other years' non-capital losses oldest first); the year's own non-capital loss; aggregate investment income, leaving out the deducted dividends, and adjusted aggregate investment income for the business limit; then Part I, Part IV (less losses claimed) and Part III.1 tax, the dividend refund, the pool and the capital dividend account. Proven: taxable income never exceeds income; 112(1) never deducts more than income includes; a deductible dividend 55(2) does not reach is not investment income; a year with a non-capital loss has no taxable income; and a loss claimed against Part IV tax plus what carries forward is the loss.

**Lean:** [`Canteen.ITA.CorporateYear.income`](../../Canteen/ITA/S3/CorporateYear.lean#L163), [`Canteen.ITA.CorporateYear.taxableIncome`](../../Canteen/ITA/S3/CorporateYear.lean#L185), [`Canteen.ITA.CorporateYear.aggregateInvestmentIncome`](../../Canteen/ITA/S3/CorporateYear.lean#L222), [`Canteen.ITA.CorporateYear.ratesFacts`](../../Canteen/ITA/S3/CorporateYear.lean#L236), [`Canteen.ITA.CorporateYear.refundableFacts`](../../Canteen/ITA/S3/CorporateYear.lean#L244), [`Canteen.ITA.CorporateYear.gripFacts`](../../Canteen/ITA/S3/CorporateYear.lean#L252), [`Canteen.ITA.CorporateYear.cdaFacts`](../../Canteen/ITA/S3/CorporateYear.lean#L258), [`Canteen.ITA.CorporateYear.netTax`](../../Canteen/ITA/S3/CorporateYear.lean#L269), [`Canteen.ITA.CorporateYear.taxableIncome_le_income`](../../Canteen/ITA/S3/CorporateYear.lean#L309), [`Canteen.ITA.CorporateYear.dividendDeduction_le`](../../Canteen/ITA/S3/CorporateYear.lean#L333), [`Canteen.ITA.CorporateYear.deductible_dividend_not_investment_income`](../../Canteen/ITA/S3/CorporateYear.lean#L337), [`Canteen.ITA.CorporateYear.nonCapitalLossDeduction`](../../Canteen/ITA/S3/CorporateYear.lean#L181), [`Canteen.ITA.CorporateYear.nonCapitalLoss`](../../Canteen/ITA/S3/CorporateYear.lean#L195), [`Canteen.ITA.CorporateYear.nonCapitalLossesForward`](../../Canteen/ITA/S3/CorporateYear.lean#L211), [`Canteen.ITA.CorporateYear.loss_year_no_taxable_income`](../../Canteen/ITA/S3/CorporateYear.lean#L316), [`Canteen.ITA.CorporateYear.partIVOwnClaim`](../../Canteen/ITA/S3/CorporateYear.lean#L201), [`Canteen.ITA.CorporateYear.partIVCarriedClaim`](../../Canteen/ITA/S3/CorporateYear.lean#L206), [`Canteen.ITA.CorporateYear.own_loss_conserved`](../../Canteen/ITA/S3/CorporateYear.lean#L350), [`Canteen.ITA.CorporateYear.adjustedAggregateInvestmentIncome`](../../Canteen/ITA/S3/CorporateYear.lean#L226), [`Canteen.ITA.CorporateYear.businessLimit`](../../Canteen/ITA/S3/CorporateYear.lean#L233)

### R87. The student loan interest credit

**Status:** proven · **Citation:** ITA 118.62

Interest paid on government student loans in the year, or in the five years before and not yet used, gives a credit at the lowest rate; what the year's tax cannot absorb carries forward. Interest paid under a judgment does not count. Proven: never more claimed than available, claimed plus carried is what was available, and judgment interest is excluded.

**Lean:** [`Canteen.ITA.StudentLoanInterest.availableTotal`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L41), [`Canteen.ITA.StudentLoanInterest.claimed`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L43), [`Canteen.ITA.StudentLoanInterest.credit`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L45), [`Canteen.ITA.StudentLoanInterest.carriedForward`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L48), [`Canteen.ITA.StudentLoanInterest.claimed_le`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L59), [`Canteen.ITA.StudentLoanInterest.claimed_plus_carried`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L61), [`Canteen.ITA.StudentLoanInterest.judgment_excluded`](../../Canteen/ITA/S118_62/StudentLoanInterest.lean#L64)

### R94. RRSPs: the deduction, earned income, withdrawals

**Status:** proven · **Citation:** ITA 146(1), (5), (5.1), (8), (8.3), (8.6)

The RRSP deduction limit is the unused room, plus the lesser of the year's dollar limit and 18% of last year's earned income less the pension adjustment, plus the PAR, less the PSPA; premiums to one's own and to spousal plans are deducted within it as claimed, the rest carried forward. Withdrawals are income, and from a spousal plan the contributor's to the extent of three years' contributions. Proven: never more than the premiums, nor than the limit.

**Lean:** [`Canteen.ITA.RRSP.EarnedIncome.amount`](../../Canteen/ITA/S146/RRSP.lean#L98), [`Canteen.ITA.RRSP.nextRoom`](../../Canteen/ITA/S146/RRSP.lean#L101), [`Canteen.ITA.RRSP.no_earned_income`](../../Canteen/ITA/S146/RRSP.lean#L138), [`Canteen.ITA.RRSP.newRoom`](../../Canteen/ITA/S146/RRSP.lean#L55), [`Canteen.ITA.RRSP.limit`](../../Canteen/ITA/S146/RRSP.lean#L58), [`Canteen.ITA.RRSP.available`](../../Canteen/ITA/S146/RRSP.lean#L61), [`Canteen.ITA.RRSP.deduction`](../../Canteen/ITA/S146/RRSP.lean#L64), [`Canteen.ITA.RRSP.unusedAtEnd`](../../Canteen/ITA/S146/RRSP.lean#L66), [`Canteen.ITA.RRSP.undeducted`](../../Canteen/ITA/S146/RRSP.lean#L69), [`Canteen.ITA.RRSP.deduction_le_premiums`](../../Canteen/ITA/S146/RRSP.lean#L131), [`Canteen.ITA.RRSP.deduction_le_limit`](../../Canteen/ITA/S146/RRSP.lean#L134), [`Canteen.ITA.RRSP.Withdrawal.included`](../../Canteen/ITA/S146/RRSP.lean#L120), [`Canteen.ITA.RRSP.Withdrawal.attributed`](../../Canteen/ITA/S146/RRSP.lean#L123), [`Canteen.ITA.RRSP.Withdrawal.annuitant`](../../Canteen/ITA/S146/RRSP.lean#L126), [`Canteen.ITA.RRSP.Withdrawal.split`](../../Canteen/ITA/S146/RRSP.lean#L141)

### R35. An individual's year, to taxable income and tax

**Status:** proven · **Citation:** ITA 2(2); 3; 111(1)(b); 110.6; 117(2) · **Uses:** R8, R9, R19, R21, R22, R24, R40, R41, R42, R43, R49, R50, R51, R52, R53, R55, R56, R57, R58, R59, R60, R61, R62, R65, R68, R87, R94

Income from sources (employment and business, dividends with the gross-up, recapture, attributed income), net taxable capital gains, less terminal and other losses; then taxable income, after the net capital loss deduction and the capital gains deduction (which the former reduces). Proven: taxable income never exceeds income, and the capital gains deduction never exceeds the net taxable capital gains.

**Lean:** [`Canteen.ITA.IndividualYear.incomeFacts`](../../Canteen/ITA/S3/IndividualYear.lean#L286), [`Canteen.ITA.IndividualYear.taxableIncome`](../../Canteen/ITA/S3/IndividualYear.lean#L306), [`Canteen.ITA.IndividualYear.capitalGainsDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L296), [`Canteen.ITA.IndividualYear.federalTax`](../../Canteen/ITA/S3/IndividualYear.lean#L385), [`Canteen.ITA.IndividualYear.personalCredit`](../../Canteen/ITA/S3/IndividualYear.lean#L318), [`Canteen.ITA.IndividualYear.donationCredit`](../../Canteen/ITA/S3/IndividualYear.lean#L323), [`Canteen.ITA.IndividualYear.interestDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L194), [`Canteen.ITA.IndividualYear.medicalCredit`](../../Canteen/ITA/S3/IndividualYear.lean#L326), [`Canteen.ITA.IndividualYear.disabilityCredit`](../../Canteen/ITA/S3/IndividualYear.lean#L343), [`Canteen.ITA.IndividualYear.ageAndPensionCredits`](../../Canteen/ITA/S3/IndividualYear.lean#L335), [`Canteen.ITA.IndividualYear.oasRecovery`](../../Canteen/ITA/S3/IndividualYear.lean#L283), [`Canteen.ITA.IndividualYear.employmentCredits`](../../Canteen/ITA/S3/IndividualYear.lean#L207), [`Canteen.ITA.IndividualYear.amounts`](../../Canteen/ITA/S3/IndividualYear.lean#L170), [`Canteen.ITA.IndividualYear.smallCredits`](../../Canteen/ITA/S3/IndividualYear.lean#L346), [`Canteen.ITA.IndividualYear.tuitionCredits`](../../Canteen/ITA/S3/IndividualYear.lean#L374), [`Canteen.ITA.IndividualYear.supportDeducted`](../../Canteen/ITA/S3/IndividualYear.lean#L212), [`Canteen.ITA.IndividualYear.childCareDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L270), [`Canteen.ITA.IndividualYear.movingDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L235), [`Canteen.ITA.IndividualYear.standbyBenefits`](../../Canteen/ITA/S3/IndividualYear.lean#L214), [`Canteen.ITA.IndividualYear.shareholderBenefitIncome`](../../Canteen/ITA/S3/IndividualYear.lean#L226), [`Canteen.ITA.IndividualYear.stockOptionDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L223), [`Canteen.ITA.IndividualYear.studentLoanCredit`](../../Canteen/ITA/S3/IndividualYear.lean#L383), [`Canteen.ITA.IndividualYear.rrspDeduction`](../../Canteen/ITA/S3/IndividualYear.lean#L244), [`Canteen.ITA.IndividualYear.earnedIncome`](../../Canteen/ITA/S3/IndividualYear.lean#L238), [`Canteen.ITA.IndividualYear.taxable_le_income`](../../Canteen/ITA/S3/IndividualYear.lean#L424), [`Canteen.ITA.IndividualYear.capital_gains_deduction_le`](../../Canteen/ITA/S3/IndividualYear.lean#L429)

### R48. The minimum tax

**Status:** proven · **Citation:** ITA 127.5; 127.51; 127.52(1); 127.531; 120.2 · **Uses:** R35

An individual pays at least 20.5% of adjusted taxable income over the 117(2)(d) threshold, less half the personal credits and 4/5 of the donation credit; adjusted taxable income counts capital gains in full (3/10 on gifts of listed securities), drops the dividend gross-up and allows 7/5 of the capital gains deduction. Minimum tax paid is recovered over the next seven years (120.2). Proven: it never lowers tax, does not apply within the exemption, and recovery never takes tax below the minimum amount.

**Lean:** [`Canteen.ITA.MinimumTax.adjustedTaxableIncome`](../../Canteen/ITA/S127_5/MinimumTax.lean#L60), [`Canteen.ITA.MinimumTax.minimumAmount`](../../Canteen/ITA/S127_5/MinimumTax.lean#L72), [`Canteen.ITA.MinimumTax.taxPayable`](../../Canteen/ITA/S127_5/MinimumTax.lean#L76), [`Canteen.ITA.MinimumTax.recovery`](../../Canteen/ITA/S127_5/MinimumTax.lean#L92), [`Canteen.ITA.MinimumTax.regular_le`](../../Canteen/ITA/S127_5/MinimumTax.lean#L112), [`Canteen.ITA.MinimumTax.within_exemption`](../../Canteen/ITA/S127_5/MinimumTax.lean#L115), [`Canteen.ITA.MinimumTax.split`](../../Canteen/ITA/S127_5/MinimumTax.lean#L125), [`Canteen.ITA.MinimumTax.recovery_floor`](../../Canteen/ITA/S127_5/MinimumTax.lean#L131)

### R11. The principal residence exemption

**Status:** proven · **Citation:** ITA 40(2)(b); 54 "principal residence" · **Uses:** R8, R16

A home is the principal residence for a year if owned, ordinarily inhabited by the family (or covered by a 45(2) or (3) election, for at most four years: (d)), designated, and not blocked by another family-unit designation; the gain is A − A × B / C − D, so with the "plus one" a home designated for all but one of its years is fully exempt (proven).

**Lean:** [`Canteen.ITA.PrincipalResidence.principalResidence`](../../Canteen/ITA/S40/PrincipalResidence.lean#L120), [`Canteen.ITA.PrincipalResidence.gain`](../../Canteen/ITA/S40/PrincipalResidence.lean#L158), [`Canteen.ITA.PrincipalResidence.exempt_of_b_ge_c`](../../Canteen/ITA/S40/PrincipalResidence.lean#L192), [`Canteen.ITA.PrincipalResidence.exempt_le`](../../Canteen/ITA/S40/PrincipalResidence.lean#L186), [`Canteen.ITA.PrincipalResidence.paraD`](../../Canteen/ITA/S40/PrincipalResidence.lean#L108), [`Canteen.ITA.CapitalGains.ofPrincipalResidence`](../../Canteen/ITA/S38/CapitalGains.lean#L239)

### R2. Cost of the substituted property

**Status:** proven · **Citation:** ITA 53(1)(f) · **Uses:** Pa+

The superficial loss, less any amount described in subparagraph 53(1)(f)(ii), is added to the cost of the substituted property in computing its adjusted cost base.

**Lean:** [`Canteen.ITA.CostAddition.rule`](../../Canteen/ITA/S53/CostAddition.lean#L86), [`Canteen.ITA.CostAddition.addition`](../../Canteen/ITA/S53/CostAddition.lean#L49), [`Canteen.ITA.CostAddition.cost_le_adjustedCostBase`](../../Canteen/ITA/S53/CostAddition.lean#L96)

## Not yet formalized

These statements are part of the analysis but have no Lean behind them yet. Anything resting on them says so.

### N1. Inputs decided by other provisions

**Status:** not formalized · **Uses:** Pa, Pe, Pf, Ph, R1, R2, R3

Who is a contributor to a trust, a loss restriction event (section 251.2), and whether paragraph 40(2)(e.1) or subsection 40(3.4) or 69(5) applies are taken as facts. So is the amount in subparagraph 53(1)(f)(ii) (subsections 112(3) to (3.2)).

### N2. How much is "to the extent that"

**Status:** not formalized · **Citation:** ITA 40(2)(g)(i) · **Uses:** G1

Where only part of a loss is a superficial loss (for example, fewer shares acquired than sold), the amount made nil is not computed. The Act gives no formula.

### N4. Inputs for subparagraphs (ii) to (iv)

**Status:** not formalized · **Citation:** ITA 40(2)(g) · **Uses:** G2, G3, R4, R5

Whether subsection 50(2) applies to a debt (computed by R5 where its facts are given), arm's length dealing between unrelated persons (a question of fact under 251(1)(c)), and the ordinary meaning of personal-use property beyond the three categories its definition includes are taken as facts or judgment calls.

