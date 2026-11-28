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
    m146["ITA.S3.CorporateYear"]
    m147["ITA.S50.BadDebtPersonalUse"]
    m148["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m149["Lemmas.SuperficialLoss"]
    m150["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m151["Transactions.SpouseRepurchase"]
    m152["Transactions.SiblingAndLateRepurchase"]
    m153["Transactions.TfsaContribution"]
    m154["Transactions.HoldcoRepurchase"]
    m155["Transactions.Crystallization"]
    m156["Transactions.SaleThroughHoldco"]
    m157["Transactions.PostMortemPipeline"]
    m158["Transactions.EstateFreeze"]
    m159["Transactions.DonatingShares"]
    m160["Transactions.InvestmentIncomeIntegration"]
    m161["Transactions.EligibleDesignation"]
    m162["Transactions.CrystallizationMinimumTax"]
    m163["Transactions.DebtSwap"]
    m164["Transactions.AttendantCare"]
    m165["Transactions.PensionSplit"]
    m166["Transactions.SalaryOrDividend"]
    m167["Transactions.SupportArrears"]
    m168["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m169["Blueprints.SuperficialLoss"]
    m170["Blueprints.SpouseRepurchase"]
    m171["Blueprints.SiblingAndLateRepurchase"]
    m172["Blueprints.TfsaContribution"]
    m173["Blueprints.HoldcoRepurchase"]
    m174["Blueprints.Crystallization"]
    m175["Blueprints.SaleThroughHoldco"]
    m176["Blueprints.PostMortemPipeline"]
    m177["Blueprints.EstateFreeze"]
    m178["Blueprints.DonatingShares"]
    m179["Blueprints.InvestmentIncomeIntegration"]
    m180["Blueprints.EligibleDesignation"]
    m181["Blueprints.CrystallizationMinimumTax"]
    m182["Blueprints.DebtSwap"]
    m183["Blueprints.AttendantCare"]
    m184["Blueprints.PensionSplit"]
    m185["Blueprints.SalaryOrDividend"]
    m186["Blueprints.SupportArrears"]
    m187["Blueprints.SisterCompanyRepurchase"]
    m188["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m189["Graphs.All"]
  end
  subgraph Root["Root"]
    m190["Canteen"]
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
  m43 --> m146
  m44 --> m146
  m56 --> m146
  m106 --> m146
  m97 --> m146
  m107 --> m146
  m99 --> m146
  m59 --> m146
  m12 --> m147
  m10 --> m147
  m2 --> m147
  m23 --> m148
  m23 --> m149
  m37 --> m150
  m24 --> m151
  m149 --> m151
  m27 --> m151
  m28 --> m151
  m24 --> m152
  m28 --> m152
  m149 --> m152
  m36 --> m153
  m28 --> m153
  m36 --> m154
  m27 --> m154
  m29 --> m154
  m51 --> m155
  m52 --> m155
  m55 --> m155
  m27 --> m155
  m56 --> m156
  m59 --> m156
  m47 --> m157
  m51 --> m157
  m55 --> m157
  m60 --> m158
  m95 --> m158
  m100 --> m159
  m91 --> m160
  m97 --> m160
  m91 --> m161
  m99 --> m161
  m100 --> m162
  m100 --> m163
  m27 --> m163
  m100 --> m164
  m100 --> m165
  m100 --> m166
  m96 --> m166
  m100 --> m167
  m37 --> m168
  m29 --> m168
  m16 --> m169
  m149 --> m169
  m26 --> m169
  m27 --> m169
  m28 --> m169
  m31 --> m169
  m46 --> m169
  m47 --> m169
  m49 --> m169
  m51 --> m169
  m53 --> m169
  m58 --> m169
  m60 --> m169
  m61 --> m169
  m62 --> m169
  m63 --> m169
  m64 --> m169
  m66 --> m169
  m67 --> m169
  m92 --> m169
  m93 --> m169
  m94 --> m169
  m95 --> m169
  m98 --> m169
  m100 --> m169
  m101 --> m169
  m102 --> m169
  m103 --> m169
  m104 --> m169
  m105 --> m169
  m108 --> m169
  m109 --> m169
  m110 --> m169
  m111 --> m169
  m112 --> m169
  m113 --> m169
  m114 --> m169
  m115 --> m169
  m116 --> m169
  m117 --> m169
  m118 --> m169
  m120 --> m169
  m121 --> m169
  m122 --> m169
  m123 --> m169
  m124 --> m169
  m125 --> m169
  m126 --> m169
  m127 --> m169
  m128 --> m169
  m129 --> m169
  m130 --> m169
  m131 --> m169
  m132 --> m169
  m133 --> m169
  m134 --> m169
  m135 --> m169
  m136 --> m169
  m139 --> m169
  m140 --> m169
  m141 --> m169
  m142 --> m169
  m143 --> m169
  m144 --> m169
  m145 --> m169
  m137 --> m169
  m138 --> m169
  m146 --> m169
  m147 --> m169
  m150 --> m169
  m16 --> m170
  m151 --> m170
  m25 --> m170
  m148 --> m170
  m42 --> m170
  m16 --> m171
  m17 --> m171
  m152 --> m171
  m148 --> m171
  m16 --> m172
  m17 --> m172
  m153 --> m172
  m148 --> m172
  m16 --> m173
  m154 --> m173
  m148 --> m173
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
  m16 --> m185
  m166 --> m185
  m16 --> m186
  m167 --> m186
  m16 --> m187
  m168 --> m187
  m169 --> m188
  m170 --> m188
  m171 --> m188
  m172 --> m188
  m173 --> m188
  m187 --> m188
  m174 --> m188
  m175 --> m188
  m176 --> m188
  m177 --> m188
  m178 --> m188
  m179 --> m188
  m180 --> m188
  m181 --> m188
  m182 --> m188
  m183 --> m188
  m184 --> m188
  m185 --> m188
  m186 --> m188
  m22 --> m189
  m21 --> m189
  m148 --> m189
  m26 --> m189
  m151 --> m189
  m152 --> m189
  m153 --> m189
  m154 --> m189
  m31 --> m189
  m147 --> m189
  m46 --> m189
  m47 --> m189
  m49 --> m189
  m53 --> m189
  m61 --> m189
  m63 --> m189
  m98 --> m189
  m101 --> m189
  m102 --> m189
  m103 --> m189
  m104 --> m189
  m105 --> m189
  m108 --> m189
  m109 --> m189
  m110 --> m189
  m111 --> m189
  m112 --> m189
  m113 --> m189
  m114 --> m189
  m115 --> m189
  m116 --> m189
  m117 --> m189
  m118 --> m189
  m120 --> m189
  m121 --> m189
  m122 --> m189
  m123 --> m189
  m124 --> m189
  m125 --> m189
  m126 --> m189
  m127 --> m189
  m128 --> m189
  m129 --> m189
  m130 --> m189
  m131 --> m189
  m132 --> m189
  m133 --> m189
  m134 --> m189
  m135 --> m189
  m136 --> m189
  m137 --> m189
  m138 --> m189
  m139 --> m189
  m140 --> m189
  m141 --> m189
  m142 --> m189
  m143 --> m189
  m144 --> m189
  m145 --> m189
  m146 --> m189
  m163 --> m189
  m66 --> m189
  m92 --> m189
  m93 --> m189
  m168 --> m189
  m155 --> m189
  m156 --> m189
  m158 --> m189
  m18 --> m190
  m20 --> m190
  m188 --> m190
  m189 --> m190
```
