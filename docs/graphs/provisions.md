# Provision map

> Generated from the Lean sources by `scripts/blueprint.sh`. Do not edit by hand.

Every encoded provision, with an arrow from a provision to each one whose encoding builds on it, read from the compiled modules (arrows already implied by others are left out). For example, 40(3.3) to (3.5) builds on the superficial loss definition (its period and exceptions), and section 251 on section 251.1 (its world of persons and the 251(6) connections).

```mermaid
flowchart BT
  v0["54 #quot;superficial loss#quot;"]:::prov
  v1["40(2)(g)(i) superficial losses"]:::prov
  v2["54 #quot;superficial loss#quot;, in statute form"]:::prov
  v3["53(1)(f) cost of substituted property"]:::prov
  v4["251.1(1)(a), two persons"]:::prov
  v5["251.1 affiliated persons, with 248(1) and 251(6)"]:::prov
  v6["251(1) to (6) related persons, arm's length"]:::prov
  v7["251.1(2), 251(3.1), (3.2) amalgamations"]:::prov
  v8["40(2)(g): the facts"]:::prov
  v9["40(2)(g)(ii) debts"]:::prov
  v10["40(2)(g)(iii) personal-use property, with 54 definitions"]:::prov
  v11["40(2)(g)(iv) registered plans"]:::prov
  v12["40(2)(g) as a whole"]:::prov
  v13["40(3.3) to (3.5) suspended losses"]:::prov
  v14["40(3.6), 53(1)(f.2) shares to an affiliated corporation"]:::prov
  v15["40(2)(e.1), 53(1)(f.1) debts within a related group"]:::prov
  v16["40(2)(b), 54 principal residence"]:::prov
  v17["38 to 41 capital gains and losses"]:::prov
  v18["3 income for the year"]:::prov
  v19["111 net capital losses, taxable income"]:::prov
  v20["111(1)(a), (3), (8) non-capital losses"]:::prov
  v21["69(1) not at arm's length, and gifts"]:::prov
  v22["73(1)-(1.02) the spousal rollover"]:::prov
  v23["70(5), (6) death"]:::prov
  v24["74.2(1), 74.5 attribution of capital gains"]:::prov
  v25["45(1) to (4) change in use"]:::prov
  v26["85(1), (2.1) transfer to a corporation"]:::prov
  v27["84.1 shares to a non-arm's length corporation"]:::prov
  v28["110.6 the capital gains deduction"]:::prov
  v29["251.2(2)(a), 256(7)(a) loss restriction events"]:::prov
  v30["74.1, 74.5(2), (3)(a) attribution of income"]:::prov
  v31["82(1), 121 dividends, gross-up and credit"]:::prov
  v32["112(1), 55(2) intercorporate dividends"]:::prov
  v33["13(1), (21), 20(16) recapture and terminal loss"]:::prov
  v34["84(3) redemptions"]:::prov
  v35["83(2), 89(1) capital dividends"]:::prov
  v36["86 share exchanges, estate freezes"]:::prov
  v37["44(1) replacement property"]:::prov
  v38["47 identical properties"]:::prov
  v39["186(2), (4) connected corporations"]:::prov
  v40["84(4), (4.1), 40(3) returns of capital"]:::prov
  v41["88(1) winding-up and the bump"]:::prov
  v42["87(1), (2)(e), (4) amalgamations"]:::prov
  v43["51 convertible property"]:::prov
  v44["117(2) the federal rates"]:::prov
  v45["118(1), (1.1) personal amounts"]:::prov
  v46["118.1 the donation credit"]:::prov
  v47["120.4 tax on split income"]:::prov
  v48["20(1)(c), 20(3) interest on borrowed money"]:::prov
  v49["118.2(1) the medical expense credit"]:::prov
  v50["118.3(1), (2) the disability credit"]:::prov
  v51["118(2), (3), 60.03 pension income and splitting"]:::prov
  v52["180.2, 60(w) the OAS recovery tax"]:::prov
  v53["118(10), 118.7, 60(e.1) employment, CPP and EI"]:::prov
  v54["117.1 indexation, and each year's amounts"]:::prov
  v55["118.01 to 118.07 adoption, accessibility, home buyers', volunteers"]:::prov
  v56["118.5, 118.61, 118.81, 118.9 tuition"]:::prov
  v57["56(1)(b), 56.1(4), 60(b) support"]:::prov
  v58["63 child care expenses"]:::prov
  v59["62(1)-(3), 248(1) moving expenses"]:::prov
  v60["6(1)(e), (k), 6(2), (2.1) the standby charge and operating benefit"]:::prov
  v61["15(1) shareholder benefits"]:::prov
  v62["7, 110(1)(d), (d.1) employee stock options"]:::prov
  v63["118.62 the student loan interest credit"]:::prov
  v64["146(1), (5), (5.1) the RRSP deduction"]:::prov
  v65["2(2), 3 an individual's year, to taxable income"]:::prov
  v66["39(4) to (6) the Canadian securities election"]:::prov
  v67["50(1) bad debts and worthless shares"]:::prov
  v68["43(1) part of a property"]:::prov
  v69["74.4 corporate attribution"]:::prov
  v70["123 to 125 corporate rates"]:::prov
  v71["123.3, 129, 186 refundable taxes"]:::prov
  v72["15(2), 80.4 shareholder loans"]:::prov
  v73["89(1), 185.1 the general rate income pool"]:::prov
  v74["127.5 to 127.531, 120.2 the minimum tax"]:::prov
  v75["84(1), 53(1)(b) an increase in paid-up capital"]:::prov
  v76["112(3) to (4.22), (5.5), (5.6), (6.1) the stop-loss on shares"]:::prov
  v77["84(2) a distribution on winding-up"]:::prov
  v78["44.1 the small business investment rollover"]:::prov
  v79["46 personal-use property, the $1,000 rule"]:::prov
  v80["110.1(1)(a), (c), (d) a corporation's charitable, cultural and ecological gifts"]:::prov
  v81["125(2), (3), (5)(b), (5.1) the business limit, shared and ground"]:::prov
  v82["256(1), (2) associated corporations"]:::prov
  v83["67.1 meals and entertainment"]:::prov
  v84["20(1)(e), (e.1), (f) financing expenses and discounts"]:::prov
  v85["18(12), 8(13) work space in the home"]:::prov
  v86["12(1)(d), (i), 20(1)(l), (p) doubtful and bad debts"]:::prov
  v87["12(1)(a), (e), 20(1)(m) amounts received in advance"]:::prov
  v88["20(1)(n), 20(8) the reserve for unpaid amounts on property sold"]:::prov
  v89["18(9) prepaid expenses"]:::prov
  v90["18(4), 214(16) thin capitalization and the deemed dividend"]:::prov
  v91["212(1)(a), (b), (2) Part XIII on management fees, interest and dividends"]:::prov
  v92["212(1)(d), 216(1), 120(1) a non-resident's rent and the election"]:::prov
  v93["248(1) taxable Canadian property"]:::prov
  v94["116(5), (5.3) buying from a non-resident"]:::prov
  v95["128.1(1), (4) becoming and ceasing to be resident"]:::prov
  v96["75(2), (3) reversionary trusts"]:::prov
  v97["107(2), (2.1), (4.1) distributions of trust property"]:::prov
  v98["104(4) the 21-year rule"]:::prov
  v99["104(6), (13), (19), (21), 122(1) a trust's income, paid out or taxed"]:::prov
  v100["146.01 the Home Buyers' Plan"]:::prov
  v101["146.6 the First Home Savings Account deduction"]:::prov
  v102["146.3(1), Reg. 7308 the RRIF minimum amount"]:::prov
  v103["Reg. 1100(1)(a), (2) capital cost allowance"]:::prov
  v104["13(7)(g), (i), 67.2, 67.3, Reg. 7307 passenger vehicle limits"]:::prov
  v105["Reg. 4301 the prescribed rate of interest"]:::prov
  v106["122.7 the Canada workers benefit"]:::prov
  v107["122.5 the GST/HST credit"]:::prov
  v108["96(1), 53(1)(e), 53(2)(c), 40(3.1) partnerships"]:::prov
  v109["97(2) transferring property to a partnership"]:::prov
  v110["100(1) a partnership interest sold to an exempt or non-resident person"]:::prov
  v111["55(5)(a)-(e) safe income, and who is related for section 55"]:::prov
  v112["55(3)(b), (3.1)-(3.5), (6) butterfly reorganizations"]:::prov
  v113["98(2) to (7) a partnership that ceases to exist"]:::prov
  v114["98.1 a residual interest in a partnership"]:::prov
  v115["85(2), (3) a partnership's property to a corporation, and the wind-up"]:::prov
  v116["111(4) to (5.5) losses after a loss restriction event"]:::prov
  v117["100(2) to (5) disposing of a partnership interest"]:::prov
  v118["87(2), (2.1), (2.11), (11) what an amalgamated corporation inherits"]:::prov
  v119["184(2) to (5) Part III tax on an excessive capital dividend election"]:::prov
  v120["83(2.1) to (4) capital dividends on shares bought for them, late elections"]:::prov
  v121["88(2) winding up a Canadian corporation"]:::prov
  v122["212.1 shares sold by a non-resident to a non-arm's length corporation"]:::prov
  v123["20.1 borrowed money after the source of income is lost"]:::prov
  v124["15(1.1) to (1.4) stock dividends, forgiven debts, relatives"]:::prov
  v125["56(2), 246 indirect payments and conferred benefits"]:::prov
  v126["56.1(1) to (3), 60.1(1) to (3) support paid to others, and before the order"]:::prov
  v127["13(21.1) a building sold with its land"]:::prov
  v128["13(7)(a)-(e) change of use, mixed use, non-arm's length transfers"]:::prov
  v129["13(4), 44(2), (4)-(6) replacing depreciable property, timing"]:::prov
  v130["248(30)-(33) the eligible amount of a gift"]:::prov
  v131["118.1(5.4)-(7.1) designated proceeds of gifts, and art"]:::prov
  v132["118.1(4.1)-(5.2) gifts on death"]:::prov
  v133["118.1(13)-(16) gifts of non-qualifying securities"]:::prov
  v134["118.1(19), (21)-(24) excepted gifts, options to donees"]:::prov
  v135["118.1(25)-(27) property returned to a donor"]:::prov
  v136["118.1(8)-(12), (17) partnership gifts, commuters, certified values"]:::prov
  v137["118.2(2)(b.1), (g), (h), (3), (4) attendant care, travel, reimbursements"]:::prov
  v138["122.51 the refundable medical expense supplement"]:::prov
  v139["64 the disability supports deduction"]:::prov
  v140["118.2(2) the list of medical expenses"]:::prov
  v141["74.3 property lent or transferred to a trust"]:::prov
  v142["56(4.1)-(4.3) low-interest loans"]:::prov
  v143["125(1) the small business deduction, partnerships, specified corporate income"]:::prov
  v144["80 debt forgiveness"]:::prov
  v145["61.2-61.4 relief from the debt forgiveness inclusion"]:::prov
  v146["80.03, 80.04 surrender gains and transferred forgiven amounts"]:::prov
  v147["80.01 deemed settlements"]:::prov
  v148["88(1)(c), (c.2)-(c.9) the bump denial"]:::prov
  v149["112(2)-(2.9) the dividend deduction from non-residents, and its denials"]:::prov
  v150["34.1, 249.1 a proprietor's off-calendar fiscal period"]:::prov
  v151["18.2 the excessive interest and financing expenses limitation"]:::prov
  v152["31 restricted farm losses"]:::prov
  v153["34.2 a corporation's stub period accrual"]:::prov
  v154["87(3), (5)-(7), (9) amalgamations: paid-up capital, options, obligations, triangular mergers"]:::prov
  v155["10 valuing inventory"]:::prov
  v156["89(1), (8) the low rate income pool"]:::prov
  v157["56.4 restrictive covenants"]:::prov
  v158["12(1)(x) inducements and assistance, and the elections"]:::prov
  v159["13(21.2) terminal losses on transfers to affiliates"]:::prov
  v160["18(1)(p) personal services business expenses"]:::prov
  v161["69(11)-(13) dispositions below value to use another's deductions"]:::prov
  v162["129(1)-(1.2), (4.1), (4.2), (6) dividend refund conditions, associated payments"]:::prov
  v163["191.1 the tax on taxable preferred share dividends"]:::prov
  v164["187.2, 187.3, 123.5 Part IV.1 and the personal services business tax"]:::prov
  v165["88(1)(d.1)-(d.3) when control was last acquired"]:::prov
  v166["89(4)-(6) additions to the general rate income pool"]:::prov
  v167["110.6(1) qualified small business corporation shares"]:::prov
  v168["110.6(6)-(11) capital gains deduction denials"]:::prov
  v169["110.6(2.2), (2.3) the additional 2024 deduction"]:::prov
  v170["103, 96(1.1), (2.4) partnership allocations, retired and limited partners"]:::prov
  v171["84.1(2.3)-(2.32), 40(1.2) intergenerational business transfers"]:::prov
  v172["18.21 the EIFEL group ratio"]:::prov
  v173["37(1), 127(10.1), 127.1 SR&ED: the pool, the credit and the refund"]:::prov
  v174["28 the cash method for farming and fishing"]:::prov
  v175["125.1, ITR 5200-5202 manufacturing and processing profits"]:::prov
  v176["66.1, 66.2, 66.4 resource expense pools"]:::prov
  v177["66(12.6)-(12.73), 211.91 flow-through shares"]:::prov
  v178["17 amounts owed by non-residents"]:::prov
  v179["212.3 foreign affiliate dumping"]:::prov
  v180["95(1), 91, 92(1), 113(1) FAPI and surplus dividends"]:::prov
  v181["126 foreign tax credits"]:::prov
  v182["247 transfer pricing"]:::prov
  v183["69(1) inadequate consideration"]:::prov
  v184["245 the general anti-avoidance rule"]:::prov
  v185["219 the branch tax"]:::prov
  v186["15(2.16)-(2.192), (2.2)-(2.4) back-to-back loans and exceptions"]:::prov
  v187["13(7.1), (7.2), 12(1)(t) assistance and credits reduce capital cost"]:::prov
  v188["93(1), (2.01) foreign affiliate share dispositions"]:::prov
  v189["237.3, 237.4, 237.5 mandatory disclosure"]:::prov
  v190["95(1), 95(2)(a) active and passive affiliate income"]:::prov
  v191["85.1 share-for-share exchanges"]:::prov
  v192["143.3, 143.4 options, shares and contingent amounts"]:::prov
  v193["18.4, 12.7 hybrid mismatch arrangements"]:::prov
  v194["79, 79.1 surrenders and seizures"]:::prov
  v195["21 capitalized borrowing costs"]:::prov
  v196["87(1.1), (1.2), (4.1)-(4.4) amalgamation deemings"]:::prov
  v197["88(1)(e.1)-(f) winding-up continuity"]:::prov
  v198["87(8)-(8.2), (10) foreign mergers"]:::prov
  v199["87(2)(h), (i), (l), (m), (v), (z) amalgamation pools"]:::prov
  v200["37(6.1), 127(9.1), (9.2) SR&ED after a change of control"]:::prov
  v201["18(13)-(16) suspended inventory losses"]:::prov
  v202["125(7), 248(1) CCPC and substantive CCPC"]:::prov
  v203["13(34)-(39), 20(1)(b) goodwill and class 14.1"]:::prov
  v204["181.2 taxable capital employed in Canada"]:::prov
  v205["129(4), 125(7) aggregate and adjusted aggregate investment income"]:::prov
  v206["125.4, 125.5 film and video credits"]:::prov
  v207["127.45, 127.46 clean technology credit"]:::prov
  v208["127.48 clean hydrogen credit"]:::prov
  v209["127.44, 211.92 CCUS credit and recovery"]:::prov
  v210["127.491 clean electricity credit"]:::prov
  v211["127.49, 127.47 clean manufacturing credit"]:::prov
  v212["127(5), 127(9) credit carryover"]:::prov
  v213["127(9) Atlantic and apprenticeship credits"]:::prov
  v214["66.21 foreign resource expenses"]:::prov
  v215["66.7(3)-(5), (10) successor resource pools"]:::prov
  v216["ITR 1100(0.1), 1104(3.1) immediate expensing"]:::prov
  v217["ITR 1100(11), 1101(1ac) rental property CCA"]:::prov
  v218["ITR 1100(1.1), (15) leasing property CCA"]:::prov
  v219["125(7) specified investment business and active business"]:::prov
  v220["90(6)-(15) upstream loans"]:::prov
  v221["78 unpaid amounts"]:::prov
  v222["249(3.1), (4) deemed year-ends; short years"]:::prov
  v223["128.1(4), 219.1 corporate emigration"]:::prov
  v224["13(26)-(32) available-for-use rules"]:::prov
  v225["20(14), (21), 18(9.1) debt transfers and prepayment"]:::prov
  v226["13(5)-(5.4) reclassification and leased property"]:::prov
  v227["157, 161(4.1) corporate instalments"]:::prov
  v228["ITR 5900, 5901 surplus ordering"]:::prov
  v229["227(8), (9), 227.1 source deductions and directors"]:::prov
  v230["261 functional currency reporting"]:::prov
  v231["66.8 limited partners' resource expenses"]:::prov
  v232["39(2), 40(10), (11) foreign exchange"]:::prov
  v233["95(2)(a.1)-(a.4), (b) base erosion"]:::prov
  v234["135 patronage dividends"]:::prov
  v235["39(2.1)-(2.3) upstream loan currency"]:::prov
  v236["18(1)(q), 20(1)(z), (z.1) lease cancellation"]:::prov
  v237["95(2)(c)-(e) affiliate reorganizations"]:::prov
  v238["Part VI financial institutions capital tax"]:::prov
  v239["ITR 5907(1) surplus accounts"]:::prov
  v240["37(8), 127(9), ITR 2900 SR&ED expenditures"]:::prov
  v241["135.1 tax deferred cooperative shares"]:::prov
  v242["137 credit unions"]:::prov
  v243["ITR 1101(1), 1102(14) class rules"]:::prov
  v244["127(27)-(35) SR&ED credit recapture"]:::prov
  v245["95(2)(f)-(i) affiliate gains and currency"]:::prov
  v246["127.421 carbon rebate"]:::prov
  v247["127(11.5)-(11.8) related SR&ED supplies"]:::prov
  v248["142.4, 142.5 financial institution debt"]:::prov
  v249["142.3, ITR 9102 debt accrual"]:::prov
  v250["142.2 financial institutions"]:::prov
  v251["147.2 employer RPP contributions"]:::prov
  v252["127(18)-(20), (10.7) assistance repayment"]:::prov
  v253["161, 163.1 interest and penalties"]:::prov
  v254["233.3, 233.4 foreign reporting"]:::prov
  v255["250(4) corporate residence"]:::prov
  v256["138 insurance reserves"]:::prov
  v257["142.6 mark-to-market changes"]:::prov
  v258["212(13.1) Part XIII deemed residence"]:::prov
  v259["138(9) designated insurance property"]:::prov
  v260["219(4)-(8) insurer branch tax"]:::prov
  v261["131 mutual fund corporations"]:::prov
  v262["260 securities lending"]:::prov
  v263["88(1.1), (1.2) winding-up losses"]:::prov
  v264["18(2)-(3.3) land and soft costs"]:::prov
  v265["16.1 lease election"]:::prov
  v266["18.1 matchable expenditures"]:::prov
  v267["143.2 tax shelter investments"]:::prov
  v268["80.02 distress preferred shares"]:::prov
  v269["125.6 journalism labour credit"]:::prov
  v270["183.1 dividend substitutes"]:::prov
  v271["125.2 zero-emission manufacturing"]:::prov
  v272["94.1 offshore investment funds"]:::prov
  v273["80.3 livestock deferral"]:::prov
  v274["125.7 wage subsidy"]:::prov
  v275["125.7(2.1) rent subsidy"]:::prov
  v276["125.7(2.2) recovery hiring"]:::prov
  v277["122.1 SIFT trusts and partnerships"]:::prov
  v278["20.3 weak currency debt"]:::prov
  v279["144.1 employee life and health trusts"]:::prov
  v280["94.2 commercial trusts"]:::prov
  v281["160 transferee liability"]:::prov
  v282["125.7(14) executive pay repayment"]:::prov
  v283["211.1 life investment income tax"]:::prov
  v284["139.1 demutualization"]:::prov
  v285["124/ITR 400 provincial allocation"]:::prov
  v286["120/ITR 2600 individual allocation"]:::prov
  v287["256.1 attribute trading"]:::prov
  v288["214 deemed payments to non-residents"]:::prov
  v289["191 excluded dividends"]:::prov
  v290["70(9)/73(3) farm rollover"]:::prov
  v291["212(3.1) back-to-back"]:::prov
  v292["18.3 stapled securities"]:::prov
  v293["127.46 labour requirements"]:::prov
  v294["211.92 CCUS recovery"]:::prov
  v295["18(6) thin cap extensions"]:::prov
  v296["110.6(14) QSBC rules"]:::prov
  v297["66.7 successor rules"]:::prov
  v298["93(2.11) FA partnership rules"]:::prov
  v299["95(1) affiliate status"]:::prov
  v300["95(2.44) bank affiliate rules"]:::prov
  v301["13(40) CCA acquisitions"]:::prov
  v302["127(8) partnership credits"]:::prov
  v303["127(13) SR&ED transfers"]:::prov
  v304["113(5) hybrid dividends"]:::prov
  v305["18.2(19) EIFEL details"]:::prov
  v306["96(2.7) partnership rules"]:::prov
  v307["37(1.5) SR&ED rules"]:::prov
  v308["129(5) opening ERDTOH"]:::prov
  v309["89(7) 2006 opening GRIP"]:::prov
  v310["247(5) gross revenue"]:::prov
  v311["86.1 foreign spin-offs"]:::prov
  v312["12(3) interest accrual"]:::prov
  v313["20(1)(l)(ii) lenders reserve"]:::prov
  v314["20(5) land mortgages"]:::prov
  v315["66(12.601) CDE as CEE"]:::prov
  v316["66(12.1) receivables"]:::prov
  v317["66.3 resource shares"]:::prov
  v318["127(1) logging credit"]:::prov
  v319["53(4) g.1 carry-over"]:::prov
  v320["218.2 branch interest tax"]:::prov
  v321["212.3(10) investment"]:::prov
  v322["18(19) straddle loss"]:::prov
  v323["18(9.2) prepaid interest"]:::prov
  v324["85.1(5) foreign share exchanges"]:::prov
  v325["128.1(2) corporate immigration"]:::prov
  v326["18(5.3) thin cap attribution"]:::prov
  v327["111(9) non-resident losses"]:::prov
  v328["183.3 equity repurchase tax"]:::prov
  v329["123.6 bank surtax"]:::prov
  v330["127.48(22) hydrogen recapture"]:::prov
  v331["127.491 electricity rules"]:::prov
  v332["127.45(17) partnership recapture"]:::prov
  v333["127.44(4) CCUS development credit"]:::prov
  v334["127.49(2.1) critical mineral certification"]:::prov
  v335["91(1.2) FAPI stub period"]:::prov
  v336["90(2) affiliate dividends"]:::prov
  v337["126(4.2) short holdings"]:::prov
  v338["10.1 derivatives election"]:::prov
  v339["212(19) dealers tax"]:::prov
  v340["135(4) patronage allocation"]:::prov
  v341["130.1 MICs"]:::prov
  v342["66(10.4) joint exploration"]:::prov
  v343["142.7 branch conversion"]:::prov
  v344["211.6 environmental trusts"]:::prov
  v345["27.1 emissions allowances"]:::prov
  v346["138(11.5) insurance transfers"]:::prov
  v347["138(2) multinational insurers"]:::prov
  v348["138(20) transition continuity"]:::prov
  v349["131(4.1) fund switches"]:::prov
  v350["93.4 FABI"]:::prov
  v351["93.3 specified trusts"]:::prov
  v352["209 carved-out income"]:::prov
  v353["249(1) taxation years"]:::prov
  v354["79(1) surrender definitions"]:::prov
  v355["115.2 investment services"]:::prov
  v356["19 foreign advertising"]:::prov
  v357["80.1 expropriation assets"]:::prov
  v358["76 payment in kind"]:::prov
  v359["67.7 short-term rentals"]:::prov
  v360["9 business income"]:::prov
  v361["237.4 disclosure filing"]:::prov
  v362["237.1 tax shelters"]:::prov
  v363["97 partnership transfers"]:::prov
  v364["116 clearance certificates"]:::prov
  v365["215 withholding"]:::prov
  v366["132.2 fund mergers"]:::prov
  v367["132.11 Dec 15 year-end"]:::prov
  v368["137.1 deposit insurers"]:::prov
  v369["210.2 Part XII.2"]:::prov
  v370["227 withholding trust"]:::prov
  v371["153 withholding"]:::prov
  v372["161 interest"]:::prov
  v373["163 penalties"]:::prov
  v374["162 information returns"]:::prov
  v375["49 options"]:::prov
  v376["233.8 country-by-country"]:::prov
  v377["144 EPSPs"]:::prov
  v378["233.1 233.2 returns"]:::prov
  v379["20.01 32.1 plans"]:::prov
  v380["138.1 segregated funds"]:::prov
  v381["20.2 foreign banks"]:::prov
  v382["181.3 FI capital"]:::prov
  v383["143 congregations"]:::prov
  v384["261 transitions"]:::prov
  v385["152 reassessment"]:::prov
  v386["165 225.1 objections"]:::prov
  v387["16 blended payments"]:::prov
  v388["59 resource disposals"]:::prov
  v389["132 MFTs"]:::prov
  v390["220 relief"]:::prov
  v391["148 life insurance"]:::prov
  v392["12.2 accrual"]:::prov
  v393["164 refunds"]:::prov
  v394["230 records"]:::prov
  v395["222 collection"]:::prov
  v396["163.2 advisor penalties"]:::prov
  v397["152 determinations"]:::prov
  v398["7 option limits"]:::prov
  v399["250(6) shipping"]:::prov
  v400["156 instalments"]:::prov
  v401["125.4 film rules"]:::prov
  v402["223 collection measures"]:::prov
  v403["138.2 fund mergers"]:::prov
  v404["128.2 migration"]:::prov
  v405["110.6 limits"]:::prov
  v406["248 ITCs"]:::prov
  v407["248 general rules"]:::prov
  v408["248 substitution and series"]:::prov
  v409["239 offences"]:::prov
  v410["244 procedure"]:::prov
  v411["127.42 farm fuel charge"]:::prov
  v412["127.43 air quality credit"]:::prov
  v413["185 shareholder liability"]:::prov
  v414["149 exempt entities"]:::prov
  v415["149 exempt status"]:::prov
  v416["169 appeals"]:::prov
  v417["150 returns"]:::prov
  v418["160.4 insolvent transfers"]:::prov
  v419["150.1 electronic filing"]:::prov
  v420["248 interpretation"]:::prov
  v421["251.2 trust LRE"]:::prov
  v422["256 control exceptions"]:::prov
  v423["88 affiliate liquidation"]:::prov
  v424["88 winding-up rules"]:::prov
  v425["87 foreign merger rules"]:::prov
  v426["112 financial institution shares"]:::prov
  v427["84, 84.1 surplus stripping rules"]:::prov
  v428["186 Part IV rules"]:::prov
  v429["111(12) foreign currency debts"]:::prov
  v430["125 deemed association for the grind"]:::prov
  v431["15, 80.4 loan and benefit rules"]:::prov
  v432["39 capital loss rules"]:::prov
  v433["40 negative cost rules"]:::prov
  v434["52 cost rules"]:::prov
  v435["126, 127 credit ordering"]:::prov
  v436["258 foreign preferred dividends"]:::prov
  v437["20, 44, 50 reserves and recoveries"]:::prov
  v438["88 interest capacity on a winding-up"]:::prov
  v439["13 vessel classes"]:::prov
  v440["253.1 limited partner rules"]:::prov
  v441["70(9.1)-(14) farm trust rollovers"]:::prov
  v442["107(1), (1.1), (6) trust interest losses"]:::prov
  v443["107 distribution exceptions"]:::prov
  v444["107(3), 88.1 SIFT wind-ups"]:::prov
  v445["94 non-resident trusts"]:::prov
  v446["94(2) deemed contributions"]:::prov
  v447["94(8.1)-(17) electing contributors"]:::prov
  v448["110.6(32), (33) 2025 flow-through gains"]:::prov
  v449["212(3.8)-(3.94) back-to-back links"]:::prov
  v450["218 parent lending subsidiary"]:::prov
  v451["212.1 conduits, 214(18)"]:::prov
  v452["80 forgiveness remnants"]:::prov
  v453["142.51 insurer transition"]:::prov
  v454["85(6)-(9) elections, 212.2"]:::prov
  v455["94(4)-(15) non-resident trust limits"]:::prov
  v456["15(1.5), (2.12)-(2.15) foreign divisions"]:::prov
  v457["85(5), 87(2.12), 186(5) continuity"]:::prov
  v458["80.6, 40(3.14) synthetic dispositions"]:::prov
  v459["218.3 Part XIII.2"]:::prov
  v460["48.1 going-public election"]:::prov
  v461["73(2), 70(9.8), 75.1 family farm rules"]:::prov
  v462["67.7(3), (4) 2024 rental relief"]:::prov
  v463["127.1(2.2), (2.3) refund association"]:::prov
  v464["88(1)(d)(ii.1) partnership bump"]:::prov
  v465["212(1)(d) royalty withholding"]:::prov
  v466["20(1)(m.1), (6), (7) warranty reserves"]:::prov
  v467["125(4), (5)(a) business limit allocation"]:::prov
  v468["89(1) GRIP E (b), B"]:::prov
  v469["18(9)(d), (e) prepaid research"]:::prov
  v470["7(1)(b)-(e) option dispositions"]:::prov
  v471["82(1)(e), 185.1(4) dividend adjustments"]:::prov
  v472["216(1) corporate rental election"]:::prov
  v473["68 allocation of consideration"]:::prov
  v474["34.3 income shortfall adjustment"]:::prov
  v475["67.4, 67.6 joint vehicles and fines"]:::prov
  v476["101 partnership farmland"]:::prov
  v477["256(7), (8) acquisition of control"]:::prov
  v478["96(2.1), (2.3) at-risk reductions"]:::prov
  v479["212(1)(e), (g), (i) withholding"]:::prov
  v480["97(2) with 85(1)(e.2)"]:::prov
  v481["214(16)(b) designation"]:::prov
  v482["12(1)(i.1) recoveries"]:::prov
  v483["ITR 1100(2) A.1, B.1"]:::prov
  v484["Class 10.1 disposals"]:::prov
  v485["13(7)(e)(iii), (f); 20(16.1)"]:::prov
  v486["191.3 agreements"]:::prov
  v487["66(11.4) timing"]:::prov
  v488["66(4) FEDE"]:::prov
  v489["Part VI life insurers, foreign banks"]:::prov
  v490["Participating percentage"]:::prov
  v491["Affiliate business location"]:::prov
  v492["Surplus entitlement, tax-free surplus"]:::prov
  v493["Qualifying members, shareholders"]:::prov
  v494["Intra-group currency"]:::prov
  v495["Debt trading, regulated businesses"]:::prov
  v496["93(1) elected dividend"]:::prov
  v497["Surplus reorganizations"]:::prov
  v498["Surplus on mergers"]:::prov
  v499["Affiliates through partnerships"]:::prov
  v500["Prescribed ITC property"]:::prov
  v501["Eligible trust gains"]:::prov
  v502["Derivative forward agreements"]:::prov
  v503["Remaining business items"]:::prov
  v504["Employee ownership exemption"]:::prov
  v505["Instalment bases"]:::prov
  v506["Permanent establishment"]:::prov
  v507["Preferred share definitions"]:::prov
  v508["Disposition and cost amount"]:::prov
  v509["Dividend rental arrangements"]:::prov
  v510["Resource expense kinds"]:::prov
  v511["Mining exploration credits"]:::prov
  v512["Hybrid definitions"]:::prov
  v513["Adjusted taxable income"]:::prov
  v514["Foreign investment income"]:::prov
  v515["Excluded interest"]:::prov
  v516["Specified persons"]:::prov
  v517["Accelerated expenses"]:::prov
  v518["M&P adjustments"]:::prov
  v519["Property in classes"]:::prov
  v520["Class elections"]:::prov
  v521["Qualified property"]:::prov
  v522["Flow-through share definition"]:::prov
  v523["Canadian production"]:::prov
  v524["Exempt leasing property"]:::prov
  v525["Prescribed shares 110.6"]:::prov
  v526["Pertinent loans"]:::prov
  v527["Ceasing a business"]:::prov
  v528["Agents and prospectors"]:::prov
  v529["Prescribed debt accrual"]:::prov
  v530["Investment and cooperative corporations"]:::prov
  v531["Canadian, private and public corporations"]:::prov
  v532["Provincial mining taxes"]:::prov
  v533["A life insurer's carrying cost"]:::prov
  v534["Automobile allowances"]:::prov
  v535["Survey reserves"]:::prov
  v536["Insurance swaps"]:::prov
  v537["Foreign oil and gas production taxes"]:::prov
  v538["Spreading a financial institution's residual gain or loss"]:::prov
  v539["Prescribed persons and property of the financial institution rules"]:::prov
  v540["Adjusting a financial institution's accrued return on debt"]:::prov
  v541["A bank's prescribed reserve for designated-country exposures"]:::prov
  v542["The prescribed manner of valuing inventory and livestock"]:::prov
  v543["Computing a foreign affiliate's income"]:::prov
  v544["Straddle years and transfers outside the half-year rule"]:::prov
  v545["Specified energy property"]:::prov
  v546["Leasing property, computer tax shelters, patents and sidings"]:::prov
  v547["Leaseholds, limited-life property and Class 14.1"]:::prov
  v548["Five small business rules"]:::prov
  v549["Units-of-production allowances"]:::prov
  v550["Corporate gift rules"]:::prov
  v551["Corporate bankruptcy"]:::prov
  v552["Amalgamation and control"]:::prov
  v553["Legal representatives"]:::prov
  v554["Part IV exemptions"]:::prov
  v555["Renewable and conservation expense"]:::prov
  v556["Residual corporate rules"]:::prov
  v557["Debt settlement timing and issuers"]:::prov
  v558["Amalgamation and winding-up continuity deemings"]:::prov
  v559["The adjusted cost base of a share"]:::prov
  v560["Specified corporate income"]:::prov
  v561["Refundable portion with foreign tax credits"]:::prov
  v562["EIFEL loss add-backs and excluded leases"]:::prov
  v563["Non-qualifying countries and businesses"]:::prov
  v564["Stock dividends and converted obligations"]:::prov
  v565["Amalgamation continuation purposes"]:::prov
  v566["Employer arrangements and tax under the Act"]:::prov
  v567["Obligations settled with new obligations"]:::prov
  v568["Foreign accrual losses and their carryover"]:::prov
  v569["Schedule II classes of common business property"]:::prov
  v570["Purpose-built rentals and Class 29"]:::prov
  v571["SR&ED prescribed expenditures"]:::prov
  v572["Clean energy equipment classes"]:::prov
  v573["Infrastructure property classes"]:::prov
  v574["Capital property owned before 1972"]:::prov
  v575["Reading tax treaties"]:::prov
  v576["Accredited productions"]:::prov
  v577["Mortgages ahead of the deemed trust"]:::prov
  v578["Convertible and amended debt obligations"]:::prov
  v579["Prescribed employee shares"]:::prov
  v580["Service salaries and credit unions"]:::prov
  v581["Foreign affiliate earnings"]:::prov
  v582["Reaccelerated straddle years"]:::prov
  v583["Foreign affiliate election deadlines"]:::prov
  v584["Clean energy compliance"]:::prov
  v585["Foreign affiliate liquidations"]:::prov
  v586["Foreign consolidated groups"]:::prov
  v587["Foreign affiliate earnings rules"]:::prov
  v588["Taxable surplus designations"]:::prov
  v589["Salary deferral arrangements"]:::prov
  v590["Deemed business in Canada"]:::prov
  v591["Reasonable outlays"]:::prov
  v592["Part returns, signing and officers"]:::prov
  v593["Insurer mutualization"]:::prov
  v594["Consolidated foreign accrual tax"]:::prov
  v595["Recharacterized affiliate payments"]:::prov
  v596["Book depreciation election"]:::prov
  v597["Surplus stub periods"]:::prov
  v598["Surplus tax credit generators"]:::prov
  v599["Transparent affiliates"]:::prov
  v600["Immigrating affiliate FAPI"]:::prov
  v601["Groups and transparent affiliates"]:::prov
  v602["General surplus rules"]:::prov
  v603["Designated-person exceptions"]:::prov
  v604["Fresh-start earnings"]:::prov
  v605["Pension corporations"]:::prov
  v606["Logging income"]:::prov
  v607["Prescribed proportion"]:::prov
  v608["Federal Crown corporations"]:::prov
  v609["Accessibility outlays"]:::prov
  v610["Prescribed inducements"]:::prov
  v611["Immediate expensing groups"]:::prov
  v612["The TFSA"]:::prov
  v613["The RESP"]:::prov
  v614["The RDSP"]:::prov
  v615["RRIF payments"]:::prov
  v616["RRSP over-contributions"]:::prov
  v617["Canada child benefit"]:::prov
  v618["Trust designations"]:::prov
  v619["The RRSP on death"]:::prov
  v620["Lifelong Learning Plan"]:::prov
  v621["Trust benefits"]:::prov
  v622["Northern residents"]:::prov
  v623["Canada training credit"]:::prov
  v624["Attribution limits"]:::prov
  v625["Digital news credit"]:::prov
  v626["School supply credit"]:::prov
  v627["Multigenerational renovation credit"]:::prov
  v628["Home accessibility credit"]:::prov
  v629["GST credit special rules"]:::prov
  v630["Plan investment taxes"]:::prov
  v631["Year of death income"]:::prov
  v632["Minimum tax foreign credit"]:::prov
  v633["Trust foreign income"]:::prov
  v634["RDSP rollover"]:::prov
  v635["Pension transfers"]:::prov
  v636["Deferred profit sharing plans"]:::prov
  v637["Pooled pension plans"]:::prov
  v638["Overseas employment credit"]:::prov
  v639["Lump-sum averaging"]:::prov
  v640["Credit eligibility rules"]:::prov
  v641["Estate benefit flow-throughs"]:::prov
  v642["Trust interests"]:::prov
  v643["Unit trusts"]:::prov
  v644["Top-up tax credit"]:::prov
  v645["Scholarships"]:::prov
  v646["HousingLoss"]:::prov
  v647["WageLoss"]:::prov
  v648["BenefitsInKind"]:::prov
  v649["EmploymentExpenses"]:::prov
  v650["CommissionExpenses"]:::prov
  v651["Tradespeople"]:::prov
  v652["SpecialDeductions"]:::prov
  v653["WorkSiteBenefits"]:::prov
  v654["EmploymentIncome"]:::prov
  v655["EmployeePensionContributions"]:::prov
  v656["PartYearResidents"]:::prov
  v657["PensionIncome"]:::prov
  v658["SocialAssistance"]:::prov
  v659["VolunteerAndTravel"]:::prov
  v660["SpousalTransfer"]:::prov
  v661["CreditOrder"]:::prov
  v662["DeemedResidentTrusts"]:::prov
  v663["TestamentaryTrust"]:::prov
  v664["ApprenticeMechanics"]:::prov
  v665["TransportAndDues"]:::prov
  v666["EmployeeBenefitPlans"]:::prov
  v667["GstAndForfeitures"]:::prov
  v668["LegalExpenses"]:::prov
  v669["ResearchGrants"]:::prov
  v670["RetirementCompensation"]:::prov
  v671["RcaRefundableTax"]:::prov
  v672["ExcessEpsp"]:::prov
  v673["PensionRepayments"]:::prov
  v674["OtherIncomeItems"]:::prov
  v675["DpspRegistration"]:::prov
  v676["PrppRegistration"]:::prov
  v677["PrppExemptIncome"]:::prov
  v678["PrppInvestments"]:::prov
  v679["PlanToPlanTransfers"]:::prov
  v680["GstOneTime"]:::prov
  v681["RcaAdvantage"]:::prov
  v682["ClimateActionIncentive"]:::prov
  v683["PersonalSupportWorker"]:::prov
  v684["PlanJointLiability"]:::prov
  v685["AdvancedLifeAnnuity"]:::prov
  v686["AldaExcessTax"]:::prov
  v687["NonResidentBenefits"]:::prov
  v688["AmateurAthleteTrust"]:::prov
  v689["SubPlans"]:::prov
  v690["DeathInstalments"]:::prov
  v691["JobRelocation"]:::prov
  v692["LabourSponsoredCredit"]:::prov
  v693["MinimumTaxAdjustments"]:::prov
  v694["PartXIIIExceptions"]:::prov
  v695["RrspRegistration"]:::prov
  v696["RrspOtherRules"]:::prov
  v697["RrifRules"]:::prov
  v698["FhsaAdministration"]:::prov
  v699["TfsaCessation"]:::prov
  v700["RppAnnuityContracts"]:::prov
  v701["DpspRemnants"]:::prov
  v702["RppRegistration"]:::prov
  v703["FuneralArrangements"]:::prov
  v704["GiftReceipts"]:::prov
  v705["TuitionFees"]:::prov
  v706["TrustInterpretation"]:::prov
  v707["GstCreditAdministration"]:::prov
  v708["CwbAdvances"]:::prov
  v709["2(2), 3, 129(4) a corporation's year, to taxable income and tax"]:::prov
  v710["50(2) bad personal-use debts"]:::prov
  v0 --> v1
  v0 --> v2
  v0 --> v3
  v0 --> v4
  v0 --> v5
  v5 --> v6
  v6 --> v7
  v0 --> v8
  v8 --> v9
  v8 --> v10
  v8 --> v11
  v9 --> v12
  v10 --> v12
  v11 --> v12
  v1 --> v12
  v0 --> v13
  v5 --> v14
  v6 --> v15
  v12 --> v17
  v13 --> v17
  v14 --> v17
  v15 --> v17
  v16 --> v17
  v17 --> v18
  v18 --> v19
  v17 --> v20
  v17 --> v21
  v21 --> v22
  v17 --> v23
  v17 --> v24
  v17 --> v25
  v17 --> v26
  v26 --> v27
  v17 --> v28
  v6 --> v29
  v24 --> v30
  v17 --> v33
  v17 --> v34
  v31 --> v34
  v32 --> v34
  v17 --> v35
  v26 --> v36
  v17 --> v37
  v17 --> v38
  v6 --> v39
  v17 --> v40
  v17 --> v41
  v26 --> v42
  v26 --> v43
  v44 --> v45
  v44 --> v46
  v31 --> v47
  v44 --> v54
  v19 --> v65
  v28 --> v65
  v33 --> v65
  v30 --> v65
  v45 --> v65
  v46 --> v65
  v47 --> v65
  v48 --> v65
  v49 --> v65
  v50 --> v65
  v51 --> v65
  v52 --> v65
  v53 --> v65
  v54 --> v65
  v55 --> v65
  v56 --> v65
  v57 --> v65
  v58 --> v65
  v59 --> v65
  v60 --> v65
  v61 --> v65
  v62 --> v65
  v63 --> v65
  v64 --> v65
  v17 --> v66
  v17 --> v67
  v17 --> v68
  v31 --> v69
  v70 --> v71
  v70 --> v73
  v65 --> v74
  v31 --> v75
  v17 --> v76
  v17 --> v77
  v31 --> v77
  v17 --> v79
  v6 --> v82
  v54 --> v92
  v93 --> v94
  v17 --> v95
  v93 --> v95
  v17 --> v96
  v17 --> v98
  v54 --> v99
  v31 --> v99
  v46 --> v99
  v26 --> v109
  v32 --> v111
  v32 --> v112
  v26 --> v115
  v41 --> v118
  v35 --> v119
  v35 --> v121
  v61 --> v124
  v57 --> v126
  v144 --> v146
  v144 --> v147
  v41 --> v148
  v17 --> v169
  v27 --> v171
  v151 --> v172
  v70 --> v175
  v180 --> v188
  v184 --> v189
  v81 --> v204
  v81 --> v205
  v173 --> v252
  v91 --> v258
  v144 --> v268
  v274 --> v275
  v274 --> v276
  v285 --> v286
  v91 --> v288
  v163 --> v289
  v209 --> v294
  v182 --> v310
  v208 --> v330
  v210 --> v331
  v209 --> v333
  v26 --> v343
  v116 --> v343
  v26 --> v346
  v256 --> v348
  v180 --> v350
  v230 --> v384
  v385 --> v386
  v386 --> v390
  v385 --> v392
  v385 --> v393
  v385 --> v394
  v385 --> v395
  v373 --> v396
  v385 --> v397
  v385 --> v398
  v206 --> v401
  v385 --> v403
  v223 --> v404
  v385 --> v410
  v385 --> v415
  v385 --> v416
  v385 --> v417
  v385 --> v424
  v70 --> v472
  v185 --> v472
  v104 --> v475
  v109 --> v480
  v90 --> v481
  v432 --> v482
  v437 --> v482
  v103 --> v483
  v104 --> v484
  v128 --> v485
  v116 --> v485
  v289 --> v486
  v382 --> v489
  v238 --> v489
  v299 --> v490
  v180 --> v490
  v239 --> v491
  v490 --> v492
  v239 --> v492
  v228 --> v496
  v239 --> v496
  v492 --> v497
  v492 --> v498
  v213 --> v500
  v173 --> v503
  v71 --> v514
  v176 --> v517
  v175 --> v518
  v500 --> v521
  v218 --> v524
  v385 --> v532
  v347 --> v533
  v233 --> v536
  v181 --> v537
  v385 --> v538
  v248 --> v538
  v385 --> v539
  v250 --> v539
  v249 --> v540
  v313 --> v541
  v155 --> v542
  v235 --> v543
  v483 --> v544
  v134 --> v550
  v135 --> v550
  v165 --> v552
  v338 --> v558
  v143 --> v560
  v71 --> v561
  v438 --> v562
  v180 --> v568
  v104 --> v569
  v103 --> v569
  v103 --> v573
  v385 --> v576
  v206 --> v576
  v370 --> v577
  v249 --> v578
  v62 --> v579
  v285 --> v580
  v239 --> v581
  v483 --> v582
  v385 --> v583
  v572 --> v584
  v228 --> v588
  v221 --> v589
  v417 --> v590
  v83 --> v591
  v417 --> v592
  v34 --> v593
  v180 --> v594
  v190 --> v595
  v581 --> v596
  v335 --> v597
  v335 --> v598
  v586 --> v599
  v180 --> v600
  v586 --> v601
  v491 --> v602
  v581 --> v603
  v587 --> v603
  v495 --> v604
  v581 --> v604
  v414 --> v605
  v318 --> v606
  v285 --> v607
  v204 --> v607
  v531 --> v608
  v414 --> v608
  v285 --> v608
  v503 --> v609
  v158 --> v610
  v216 --> v611
  v64 --> v616
  v615 --> v619
  v107 --> v629
  v629 --> v680
  v696 --> v697
  v19 --> v709
  v20 --> v709
  v32 --> v709
  v80 --> v709
  v71 --> v709
  v81 --> v709
  v73 --> v709
  v35 --> v709
  classDef prov fill:#bbdefb,stroke:#1565c0,color:#0d47a1
```
