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
    m143["ITA.S100.InterestDisposition"]
    m144["ITA.S87.AmalgamationContinuity"]
    m145["ITA.S184.ExcessiveElection"]
    m146["ITA.S83.CapitalDividendRules"]
    m147["ITA.S88.WindingUpCanadian"]
    m148["ITA.S212.NonResidentSurplusStripping"]
    m149["ITA.S3.CorporateYear"]
    m150["ITA.S50.BadDebtPersonalUse"]
    m151["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m152["Lemmas.SuperficialLoss"]
    m153["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m154["Transactions.SpouseRepurchase"]
    m155["Transactions.SiblingAndLateRepurchase"]
    m156["Transactions.TfsaContribution"]
    m157["Transactions.HoldcoRepurchase"]
    m158["Transactions.Crystallization"]
    m159["Transactions.SaleThroughHoldco"]
    m160["Transactions.PostMortemPipeline"]
    m161["Transactions.EstateFreeze"]
    m162["Transactions.DonatingShares"]
    m163["Transactions.InvestmentIncomeIntegration"]
    m164["Transactions.EligibleDesignation"]
    m165["Transactions.CrystallizationMinimumTax"]
    m166["Transactions.DebtSwap"]
    m167["Transactions.AttendantCare"]
    m168["Transactions.PensionSplit"]
    m169["Transactions.SalaryOrDividend"]
    m170["Transactions.SupportArrears"]
    m171["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m172["Blueprints.SuperficialLoss"]
    m173["Blueprints.SpouseRepurchase"]
    m174["Blueprints.SiblingAndLateRepurchase"]
    m175["Blueprints.TfsaContribution"]
    m176["Blueprints.HoldcoRepurchase"]
    m177["Blueprints.Crystallization"]
    m178["Blueprints.SaleThroughHoldco"]
    m179["Blueprints.PostMortemPipeline"]
    m180["Blueprints.EstateFreeze"]
    m181["Blueprints.DonatingShares"]
    m182["Blueprints.InvestmentIncomeIntegration"]
    m183["Blueprints.EligibleDesignation"]
    m184["Blueprints.CrystallizationMinimumTax"]
    m185["Blueprints.DebtSwap"]
    m186["Blueprints.AttendantCare"]
    m187["Blueprints.PensionSplit"]
    m188["Blueprints.SalaryOrDividend"]
    m189["Blueprints.SupportArrears"]
    m190["Blueprints.SisterCompanyRepurchase"]
    m191["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m192["Graphs.All"]
  end
  subgraph Root["Root"]
    m193["Canteen"]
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
  m2 --> m143
  m4 --> m143
  m65 --> m144
  m59 --> m145
  m2 --> m146
  m10 --> m146
  m1 --> m146
  m59 --> m147
  m2 --> m148
  m10 --> m148
  m43 --> m149
  m44 --> m149
  m56 --> m149
  m106 --> m149
  m97 --> m149
  m107 --> m149
  m99 --> m149
  m59 --> m149
  m12 --> m150
  m10 --> m150
  m2 --> m150
  m23 --> m151
  m23 --> m152
  m37 --> m153
  m24 --> m154
  m152 --> m154
  m27 --> m154
  m28 --> m154
  m24 --> m155
  m28 --> m155
  m152 --> m155
  m36 --> m156
  m28 --> m156
  m36 --> m157
  m27 --> m157
  m29 --> m157
  m51 --> m158
  m52 --> m158
  m55 --> m158
  m27 --> m158
  m56 --> m159
  m59 --> m159
  m47 --> m160
  m51 --> m160
  m55 --> m160
  m60 --> m161
  m95 --> m161
  m100 --> m162
  m91 --> m163
  m97 --> m163
  m91 --> m164
  m99 --> m164
  m100 --> m165
  m100 --> m166
  m27 --> m166
  m100 --> m167
  m100 --> m168
  m100 --> m169
  m96 --> m169
  m100 --> m170
  m37 --> m171
  m29 --> m171
  m16 --> m172
  m152 --> m172
  m26 --> m172
  m27 --> m172
  m28 --> m172
  m31 --> m172
  m46 --> m172
  m47 --> m172
  m49 --> m172
  m51 --> m172
  m53 --> m172
  m58 --> m172
  m60 --> m172
  m61 --> m172
  m62 --> m172
  m63 --> m172
  m64 --> m172
  m66 --> m172
  m67 --> m172
  m92 --> m172
  m93 --> m172
  m94 --> m172
  m95 --> m172
  m98 --> m172
  m100 --> m172
  m101 --> m172
  m102 --> m172
  m103 --> m172
  m104 --> m172
  m105 --> m172
  m108 --> m172
  m109 --> m172
  m110 --> m172
  m111 --> m172
  m112 --> m172
  m113 --> m172
  m114 --> m172
  m115 --> m172
  m116 --> m172
  m117 --> m172
  m118 --> m172
  m120 --> m172
  m121 --> m172
  m122 --> m172
  m123 --> m172
  m124 --> m172
  m125 --> m172
  m126 --> m172
  m127 --> m172
  m128 --> m172
  m129 --> m172
  m130 --> m172
  m131 --> m172
  m132 --> m172
  m133 --> m172
  m134 --> m172
  m135 --> m172
  m136 --> m172
  m139 --> m172
  m140 --> m172
  m141 --> m172
  m142 --> m172
  m143 --> m172
  m144 --> m172
  m145 --> m172
  m146 --> m172
  m147 --> m172
  m148 --> m172
  m137 --> m172
  m138 --> m172
  m149 --> m172
  m150 --> m172
  m153 --> m172
  m16 --> m173
  m154 --> m173
  m25 --> m173
  m151 --> m173
  m42 --> m173
  m16 --> m174
  m17 --> m174
  m155 --> m174
  m151 --> m174
  m16 --> m175
  m17 --> m175
  m156 --> m175
  m151 --> m175
  m16 --> m176
  m157 --> m176
  m151 --> m176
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
  m16 --> m185
  m166 --> m185
  m16 --> m186
  m167 --> m186
  m16 --> m187
  m168 --> m187
  m16 --> m188
  m169 --> m188
  m16 --> m189
  m170 --> m189
  m16 --> m190
  m171 --> m190
  m172 --> m191
  m173 --> m191
  m174 --> m191
  m175 --> m191
  m176 --> m191
  m190 --> m191
  m177 --> m191
  m178 --> m191
  m179 --> m191
  m180 --> m191
  m181 --> m191
  m182 --> m191
  m183 --> m191
  m184 --> m191
  m185 --> m191
  m186 --> m191
  m187 --> m191
  m188 --> m191
  m189 --> m191
  m22 --> m192
  m21 --> m192
  m151 --> m192
  m26 --> m192
  m154 --> m192
  m155 --> m192
  m156 --> m192
  m157 --> m192
  m31 --> m192
  m150 --> m192
  m46 --> m192
  m47 --> m192
  m49 --> m192
  m53 --> m192
  m61 --> m192
  m63 --> m192
  m98 --> m192
  m101 --> m192
  m102 --> m192
  m103 --> m192
  m104 --> m192
  m105 --> m192
  m108 --> m192
  m109 --> m192
  m110 --> m192
  m111 --> m192
  m112 --> m192
  m113 --> m192
  m114 --> m192
  m115 --> m192
  m116 --> m192
  m117 --> m192
  m118 --> m192
  m120 --> m192
  m121 --> m192
  m122 --> m192
  m123 --> m192
  m124 --> m192
  m125 --> m192
  m126 --> m192
  m127 --> m192
  m128 --> m192
  m129 --> m192
  m130 --> m192
  m131 --> m192
  m132 --> m192
  m133 --> m192
  m134 --> m192
  m135 --> m192
  m136 --> m192
  m137 --> m192
  m138 --> m192
  m139 --> m192
  m140 --> m192
  m141 --> m192
  m142 --> m192
  m143 --> m192
  m144 --> m192
  m145 --> m192
  m146 --> m192
  m147 --> m192
  m148 --> m192
  m149 --> m192
  m166 --> m192
  m66 --> m192
  m92 --> m192
  m93 --> m192
  m171 --> m192
  m158 --> m192
  m159 --> m192
  m161 --> m192
  m18 --> m193
  m20 --> m193
  m191 --> m193
  m192 --> m193
```
