# Architecture

> Generated from the Lean sources by `scripts/blueprint.sh`. Do not edit by hand.

Every module of the library (tests left out), grouped by layer, with an arrow from a module to each module that builds on it. Imports already implied by others are left out. Read from the compiled modules.

```mermaid
flowchart BT
  subgraph Core["Layer 0: core language"]
    m0["Core.Risk"]
    m1["Core.Date"]
    m2["Core.Money"]
    m3["Core.Judgment"]
    m4["Core.Finding"]
    m5["Core.Rule"]
    m6["Core.Render"]
    m7["Core.Argument"]
    m8["Core.Combine"]
    m9["Core.Branch"]
    m10["Core.Answer"]
    m11["Core.Statute"]
    m12["Core.StatuteSyntax"]
    m13["Core.Series"]
    m14["Core.SeriesReport"]
    m15["Core.Audit"]
    m16["Core.Blueprint"]
    m17["Core.Graphs"]
    m18["Core.LeanGraph"]
  end
  subgraph ITA["Layer 1: statute encoding"]
    m23["ITA.S54.SuperficialLoss"]
    m24["ITA.S40.LossDenial"]
    m25["ITA.S54.SuperficialLossStatute"]
    m26["ITA.S40.LossDenialStatute"]
    m27["ITA.S53.CostAddition"]
    m28["ITA.S251_1.Affiliation"]
    m29["ITA.S251_1.AffiliatedPersons"]
    m30["ITA.S251.RelatedPersons"]
    m31["ITA.S251.Amalgamation"]
    m32["ITA.S40.Paragraph40_2_g_Facts"]
    m33["ITA.S40.DebtLoss"]
    m34["ITA.S40.PersonalUseLoss"]
    m35["ITA.S40.PlanTransferLoss"]
    m36["ITA.S40.Paragraph40_2_g"]
    m37["ITA.S40.SuspendedLoss"]
    m38["ITA.S40.ShareToAffiliate"]
    m39["ITA.S40.RelatedDebt"]
    m40["ITA.S40.PrincipalResidence"]
    m41["ITA.S38.CapitalGains"]
    m42["ITA.S3.Income"]
    m43["ITA.S111.NetCapitalLoss"]
    m44["ITA.S111.NonCapitalLoss"]
    m45["ITA.S69.NonArmsLength"]
    m46["ITA.S73.SpousalRollover"]
    m47["ITA.S70.Death"]
    m48["ITA.S74.Attribution"]
    m49["ITA.S45.ChangeInUse"]
    m50["ITA.S85.TransferToCorporation"]
    m51["ITA.S84_1.SurplusStripping"]
    m52["ITA.S110_6.CapitalGainsDeduction"]
    m53["ITA.S251_2.LossRestrictionEvent"]
    m54["ITA.S74.IncomeAttribution"]
    m55["ITA.S82.Dividends"]
    m56["ITA.S55.IntercorporateDividends"]
    m57["ITA.S13.Depreciable"]
    m58["ITA.S84.Redemption"]
    m59["ITA.S89.CapitalDividendAccount"]
    m60["ITA.S86.ShareExchange"]
    m61["ITA.S44.ReplacementProperty"]
    m62["ITA.S47.IdenticalProperties"]
    m63["ITA.S186.Connected"]
    m64["ITA.S84.ReturnOfCapital"]
    m65["ITA.S88.WindingUp"]
    m66["ITA.S87.Amalgamation"]
    m67["ITA.S51.ConvertibleProperty"]
    m68["ITA.S117.Rates"]
    m69["ITA.S118.PersonalCredits"]
    m70["ITA.S118_1.Donations"]
    m71["ITA.S120_4.SplitIncome"]
    m72["ITA.S20.InterestDeductibility"]
    m73["ITA.S118_2.MedicalExpenses"]
    m74["ITA.S118_3.Disability"]
    m75["ITA.S60_03.PensionSplitting"]
    m76["ITA.S180_2.OasRecovery"]
    m77["ITA.S118_7.EmploymentCredits"]
    m78["ITA.S117_1.Cpi"]
    m79["ITA.S117_1.Indexation"]
    m80["ITA.S117_1.YearAmounts"]
    m81["ITA.S118_01.SmallCredits"]
    m82["ITA.S118_5.Tuition"]
    m83["ITA.S56.Support"]
    m84["ITA.S63.ChildCare"]
    m85["ITA.S62.MovingExpenses"]
    m86["ITA.S6.StandbyCharge"]
    m87["ITA.S15.ShareholderBenefit"]
    m88["ITA.S7.StockOptions"]
    m89["ITA.S118_62.StudentLoanInterest"]
    m90["ITA.S146.RRSP"]
    m91["ITA.S3.IndividualYear"]
    m92["ITA.S39.CanadianSecurities"]
    m93["ITA.S50.BadDebtOrShare"]
    m94["ITA.S43.PartialDisposition"]
    m95["ITA.S74.CorporateAttribution"]
    m96["ITA.S123.CorporateRates"]
    m97["ITA.S129.RefundableTax"]
    m98["ITA.S15.ShareholderLoans"]
    m99["ITA.S89.GeneralRateIncomePool"]
    m100["ITA.S127_5.MinimumTax"]
    m101["ITA.S84.PaidUpCapitalIncrease"]
    m102["ITA.S112.StopLoss"]
    m103["ITA.S84.WindingUpDividend"]
    m104["ITA.S44_1.SmallBusinessRollover"]
    m105["ITA.S46.PersonalUse"]
    m106["ITA.S110_1.CorporateDonations"]
    m107["ITA.S125.BusinessLimit"]
    m108["ITA.S256.Associated"]
    m109["ITA.S67_1.MealsEntertainment"]
    m110["ITA.S20.FinancingExpenses"]
    m111["ITA.S18.WorkSpace"]
    m112["ITA.S20.DoubtfulDebts"]
    m113["ITA.S20.AdvancePayments"]
    m114["ITA.S20.InstalmentSales"]
    m115["ITA.S18.PrepaidExpenses"]
    m116["ITA.S18.ThinCapitalization"]
    m117["ITA.S212.Withholding"]
    m118["ITA.S216.RentalElection"]
    m119["ITA.S248.TaxableCanadianProperty"]
    m120["ITA.S116.Purchaser"]
    m121["ITA.S128_1.Emigration"]
    m122["ITA.S75.ReversionaryTrust"]
    m123["ITA.S107.TrustDistribution"]
    m124["ITA.S104.TwentyOneYear"]
    m125["ITA.S104.TrustIncome"]
    m126["ITA.S146_01.HomeBuyersPlan"]
    m127["ITA.S146_6.FirstHomeSavings"]
    m128["ITA.S146_3.RRIFMinimum"]
    m129["ITA.S13.CapitalCostAllowance"]
    m130["ITA.S13.PassengerVehicles"]
    m131["ITA.Reg4301.PrescribedRate"]
    m132["ITA.S122_7.WorkersBenefit"]
    m133["ITA.S122_5.GstCredit"]
    m134["ITA.S96.Partnership"]
    m135["ITA.S96.TransferToPartnership"]
    m136["ITA.S100.PartnershipInterestSale"]
    m137["ITA.S55.SafeIncome"]
    m138["ITA.S55.Butterfly"]
    m139["ITA.S98.PartnershipWindUp"]
    m140["ITA.S98.ResidualInterest"]
    m141["ITA.S85.PartnershipToCorporation"]
    m142["ITA.S111.LossRestriction"]
    m143["ITA.S3.CorporateYear"]
    m144["ITA.S50.BadDebtPersonalUse"]
    m145["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m146["Lemmas.SuperficialLoss"]
    m147["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m148["Transactions.SpouseRepurchase"]
    m149["Transactions.SiblingAndLateRepurchase"]
    m150["Transactions.TfsaContribution"]
    m151["Transactions.HoldcoRepurchase"]
    m152["Transactions.Crystallization"]
    m153["Transactions.SaleThroughHoldco"]
    m154["Transactions.PostMortemPipeline"]
    m155["Transactions.EstateFreeze"]
    m156["Transactions.DonatingShares"]
    m157["Transactions.InvestmentIncomeIntegration"]
    m158["Transactions.EligibleDesignation"]
    m159["Transactions.CrystallizationMinimumTax"]
    m160["Transactions.DebtSwap"]
    m161["Transactions.AttendantCare"]
    m162["Transactions.PensionSplit"]
    m163["Transactions.SalaryOrDividend"]
    m164["Transactions.SupportArrears"]
    m165["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m166["Blueprints.SuperficialLoss"]
    m167["Blueprints.SpouseRepurchase"]
    m168["Blueprints.SiblingAndLateRepurchase"]
    m169["Blueprints.TfsaContribution"]
    m170["Blueprints.HoldcoRepurchase"]
    m171["Blueprints.Crystallization"]
    m172["Blueprints.SaleThroughHoldco"]
    m173["Blueprints.PostMortemPipeline"]
    m174["Blueprints.EstateFreeze"]
    m175["Blueprints.DonatingShares"]
    m176["Blueprints.InvestmentIncomeIntegration"]
    m177["Blueprints.EligibleDesignation"]
    m178["Blueprints.CrystallizationMinimumTax"]
    m179["Blueprints.DebtSwap"]
    m180["Blueprints.AttendantCare"]
    m181["Blueprints.PensionSplit"]
    m182["Blueprints.SalaryOrDividend"]
    m183["Blueprints.SupportArrears"]
    m184["Blueprints.SisterCompanyRepurchase"]
    m185["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m186["Graphs.All"]
  end
  subgraph Root["Root"]
    m187["Canteen"]
  end
  m0 --> m3
  m3 --> m4
  m4 --> m5
  m5 --> m6
  m6 --> m7
  m5 --> m8
  m7 --> m9
  m9 --> m10
  m8 --> m11
  m11 --> m12
  m7 --> m14
  m13 --> m14
  m4 --> m16
  m15 --> m16
  m11 --> m17
  m9 --> m17
  m14 --> m17
  m17 --> m18
  m16 --> m18
  m7 --> m19
  m19 --> m20
  m8 --> m20
  m19 --> m21
  m8 --> m21
  m9 --> m21
  m14 --> m21
  m12 --> m22
  m19 --> m22
  m7 --> m23
  m1 --> m23
  m2 --> m23
  m23 --> m24
  m8 --> m24
  m12 --> m25
  m23 --> m25
  m24 --> m26
  m25 --> m26
  m23 --> m27
  m12 --> m28
  m23 --> m28
  m10 --> m28
  m10 --> m29
  m23 --> m29
  m17 --> m29
  m29 --> m30
  m30 --> m31
  m10 --> m32
  m23 --> m32
  m12 --> m33
  m32 --> m33
  m12 --> m34
  m32 --> m34
  m12 --> m35
  m32 --> m35
  m33 --> m36
  m34 --> m36
  m35 --> m36
  m24 --> m36
  m12 --> m37
  m23 --> m37
  m12 --> m38
  m29 --> m38
  m12 --> m39
  m30 --> m39
  m12 --> m40
  m10 --> m40
  m1 --> m40
  m2 --> m40
  m36 --> m41
  m37 --> m41
  m38 --> m41
  m39 --> m41
  m40 --> m41
  m41 --> m42
  m42 --> m43
  m41 --> m44
  m41 --> m45
  m45 --> m46
  m41 --> m47
  m41 --> m48
  m41 --> m49
  m41 --> m50
  m50 --> m51
  m41 --> m52
  m12 --> m53
  m30 --> m53
  m48 --> m54
  m12 --> m55
  m2 --> m55
  m12 --> m56
  m10 --> m56
  m2 --> m56
  m1 --> m56
  m41 --> m57
  m41 --> m58
  m55 --> m58
  m56 --> m58
  m41 --> m59
  m50 --> m60
  m41 --> m61
  m41 --> m62
  m12 --> m63
  m30 --> m63
  m41 --> m64
  m41 --> m65
  m50 --> m66
  m50 --> m67
  m4 --> m68
  m2 --> m68
  m68 --> m69
  m12 --> m69
  m68 --> m70
  m55 --> m71
  m10 --> m71
  m12 --> m72
  m10 --> m72
  m2 --> m72
  m10 --> m73
  m2 --> m73
  m12 --> m74
  m10 --> m74
  m2 --> m74
  m2 --> m75
  m2 --> m76
  m2 --> m77
  m78 --> m79
  m2 --> m79
  m79 --> m80
  m68 --> m80
  m2 --> m81
  m2 --> m82
  m12 --> m83
  m10 --> m83
  m2 --> m83
  m2 --> m84
  m4 --> m84
  m12 --> m85
  m2 --> m85
  m2 --> m86
  m4 --> m86
  m12 --> m87
  m10 --> m87
  m2 --> m87
  m2 --> m88
  m1 --> m88
  m4 --> m88
  m2 --> m89
  m4 --> m89
  m2 --> m90
  m4 --> m90
  m43 --> m91
  m52 --> m91
  m57 --> m91
  m54 --> m91
  m69 --> m91
  m70 --> m91
  m71 --> m91
  m72 --> m91
  m73 --> m91
  m74 --> m91
  m75 --> m91
  m76 --> m91
  m77 --> m91
  m80 --> m91
  m81 --> m91
  m82 --> m91
  m83 --> m91
  m84 --> m91
  m85 --> m91
  m86 --> m91
  m87 --> m91
  m88 --> m91
  m89 --> m91
  m90 --> m91
  m41 --> m92
  m41 --> m93
  m41 --> m94
  m55 --> m95
  m10 --> m95
  m4 --> m96
  m2 --> m96
  m96 --> m97
  m12 --> m98
  m10 --> m98
  m1 --> m98
  m2 --> m98
  m96 --> m99
  m10 --> m99
  m91 --> m100
  m55 --> m101
  m41 --> m102
  m41 --> m103
  m55 --> m103
  m12 --> m104
  m10 --> m104
  m2 --> m104
  m1 --> m104
  m41 --> m105
  m2 --> m106
  m4 --> m106
  m2 --> m107
  m4 --> m107
  m30 --> m108
  m2 --> m109
  m10 --> m109
  m2 --> m110
  m4 --> m110
  m2 --> m111
  m10 --> m111
  m2 --> m112
  m10 --> m112
  m2 --> m113
  m4 --> m113
  m2 --> m114
  m4 --> m114
  m1 --> m114
  m2 --> m115
  m4 --> m115
  m1 --> m115
  m2 --> m116
  m4 --> m116
  m2 --> m117
  m4 --> m117
  m80 --> m118
  m4 --> m119
  m2 --> m120
  m10 --> m120
  m119 --> m120
  m41 --> m121
  m119 --> m121
  m41 --> m122
  m2 --> m123
  m4 --> m123
  m41 --> m124
  m80 --> m125
  m55 --> m125
  m70 --> m125
  m2 --> m126
  m4 --> m126
  m2 --> m127
  m4 --> m127
  m2 --> m128
  m4 --> m128
  m2 --> m129
  m4 --> m129
  m2 --> m130
  m4 --> m130
  m4 --> m131
  m79 --> m132
  m4 --> m132
  m79 --> m133
  m4 --> m133
  m2 --> m134
  m4 --> m134
  m50 --> m135
  m2 --> m136
  m4 --> m136
  m56 --> m137
  m56 --> m138
  m2 --> m139
  m4 --> m139
  m1 --> m139
  m4 --> m140
  m1 --> m140
  m50 --> m141
  m2 --> m142
  m10 --> m142
  m43 --> m143
  m44 --> m143
  m56 --> m143
  m106 --> m143
  m97 --> m143
  m107 --> m143
  m99 --> m143
  m59 --> m143
  m12 --> m144
  m10 --> m144
  m2 --> m144
  m23 --> m145
  m23 --> m146
  m37 --> m147
  m24 --> m148
  m146 --> m148
  m27 --> m148
  m28 --> m148
  m24 --> m149
  m28 --> m149
  m146 --> m149
  m36 --> m150
  m28 --> m150
  m36 --> m151
  m27 --> m151
  m29 --> m151
  m51 --> m152
  m52 --> m152
  m55 --> m152
  m27 --> m152
  m56 --> m153
  m59 --> m153
  m47 --> m154
  m51 --> m154
  m55 --> m154
  m60 --> m155
  m95 --> m155
  m100 --> m156
  m91 --> m157
  m97 --> m157
  m91 --> m158
  m99 --> m158
  m100 --> m159
  m100 --> m160
  m27 --> m160
  m100 --> m161
  m100 --> m162
  m100 --> m163
  m96 --> m163
  m100 --> m164
  m37 --> m165
  m29 --> m165
  m16 --> m166
  m146 --> m166
  m26 --> m166
  m27 --> m166
  m28 --> m166
  m31 --> m166
  m46 --> m166
  m47 --> m166
  m49 --> m166
  m51 --> m166
  m53 --> m166
  m58 --> m166
  m60 --> m166
  m61 --> m166
  m62 --> m166
  m63 --> m166
  m64 --> m166
  m65 --> m166
  m66 --> m166
  m67 --> m166
  m92 --> m166
  m93 --> m166
  m94 --> m166
  m95 --> m166
  m98 --> m166
  m100 --> m166
  m101 --> m166
  m102 --> m166
  m103 --> m166
  m104 --> m166
  m105 --> m166
  m108 --> m166
  m109 --> m166
  m110 --> m166
  m111 --> m166
  m112 --> m166
  m113 --> m166
  m114 --> m166
  m115 --> m166
  m116 --> m166
  m117 --> m166
  m118 --> m166
  m120 --> m166
  m121 --> m166
  m122 --> m166
  m123 --> m166
  m124 --> m166
  m125 --> m166
  m126 --> m166
  m127 --> m166
  m128 --> m166
  m129 --> m166
  m130 --> m166
  m131 --> m166
  m132 --> m166
  m133 --> m166
  m134 --> m166
  m135 --> m166
  m136 --> m166
  m139 --> m166
  m140 --> m166
  m141 --> m166
  m142 --> m166
  m137 --> m166
  m138 --> m166
  m143 --> m166
  m144 --> m166
  m147 --> m166
  m16 --> m167
  m148 --> m167
  m25 --> m167
  m145 --> m167
  m42 --> m167
  m16 --> m168
  m17 --> m168
  m149 --> m168
  m145 --> m168
  m16 --> m169
  m17 --> m169
  m150 --> m169
  m145 --> m169
  m16 --> m170
  m151 --> m170
  m145 --> m170
  m16 --> m171
  m152 --> m171
  m16 --> m172
  m153 --> m172
  m16 --> m173
  m154 --> m173
  m16 --> m174
  m155 --> m174
  m16 --> m175
  m156 --> m175
  m16 --> m176
  m157 --> m176
  m16 --> m177
  m158 --> m177
  m16 --> m178
  m159 --> m178
  m16 --> m179
  m160 --> m179
  m16 --> m180
  m161 --> m180
  m16 --> m181
  m162 --> m181
  m16 --> m182
  m163 --> m182
  m16 --> m183
  m164 --> m183
  m16 --> m184
  m165 --> m184
  m166 --> m185
  m167 --> m185
  m168 --> m185
  m169 --> m185
  m170 --> m185
  m184 --> m185
  m171 --> m185
  m172 --> m185
  m173 --> m185
  m174 --> m185
  m175 --> m185
  m176 --> m185
  m177 --> m185
  m178 --> m185
  m179 --> m185
  m180 --> m185
  m181 --> m185
  m182 --> m185
  m183 --> m185
  m22 --> m186
  m21 --> m186
  m145 --> m186
  m26 --> m186
  m148 --> m186
  m149 --> m186
  m150 --> m186
  m151 --> m186
  m31 --> m186
  m144 --> m186
  m46 --> m186
  m47 --> m186
  m49 --> m186
  m53 --> m186
  m61 --> m186
  m63 --> m186
  m65 --> m186
  m98 --> m186
  m101 --> m186
  m102 --> m186
  m103 --> m186
  m104 --> m186
  m105 --> m186
  m108 --> m186
  m109 --> m186
  m110 --> m186
  m111 --> m186
  m112 --> m186
  m113 --> m186
  m114 --> m186
  m115 --> m186
  m116 --> m186
  m117 --> m186
  m118 --> m186
  m120 --> m186
  m121 --> m186
  m122 --> m186
  m123 --> m186
  m124 --> m186
  m125 --> m186
  m126 --> m186
  m127 --> m186
  m128 --> m186
  m129 --> m186
  m130 --> m186
  m131 --> m186
  m132 --> m186
  m133 --> m186
  m134 --> m186
  m135 --> m186
  m136 --> m186
  m137 --> m186
  m138 --> m186
  m139 --> m186
  m140 --> m186
  m141 --> m186
  m142 --> m186
  m143 --> m186
  m160 --> m186
  m66 --> m186
  m92 --> m186
  m93 --> m186
  m165 --> m186
  m152 --> m186
  m153 --> m186
  m155 --> m186
  m18 --> m187
  m20 --> m187
  m185 --> m187
  m186 --> m187
```
