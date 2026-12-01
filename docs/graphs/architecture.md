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
    m149["ITA.S20.LostSource"]
    m150["ITA.S15.BenefitRules"]
    m151["ITA.S56.IndirectBenefits"]
    m152["ITA.S56.ThirdPartySupport"]
    m153["ITA.S13.BuildingAndLand"]
    m154["ITA.S13.ChangeOfUse"]
    m155["ITA.S13.ReplacementDepreciable"]
    m156["ITA.S248.EligibleAmount"]
    m157["ITA.S118_1.GiftDesignation"]
    m158["ITA.S118_1.GiftsOnDeath"]
    m159["ITA.S118_1.NonQualifyingSecurities"]
    m160["ITA.S118_1.OptionsToDonees"]
    m161["ITA.S118_1.ReturnedProperty"]
    m162["ITA.S118_1.GiftRules"]
    m163["ITA.S118_2.MedicalExpenseRules"]
    m164["ITA.S3.CorporateYear"]
    m165["ITA.S50.BadDebtPersonalUse"]
    m166["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m167["Lemmas.SuperficialLoss"]
    m168["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m169["Transactions.SpouseRepurchase"]
    m170["Transactions.SiblingAndLateRepurchase"]
    m171["Transactions.TfsaContribution"]
    m172["Transactions.HoldcoRepurchase"]
    m173["Transactions.Crystallization"]
    m174["Transactions.SaleThroughHoldco"]
    m175["Transactions.PostMortemPipeline"]
    m176["Transactions.EstateFreeze"]
    m177["Transactions.DonatingShares"]
    m178["Transactions.InvestmentIncomeIntegration"]
    m179["Transactions.EligibleDesignation"]
    m180["Transactions.CrystallizationMinimumTax"]
    m181["Transactions.DebtSwap"]
    m182["Transactions.AttendantCare"]
    m183["Transactions.PensionSplit"]
    m184["Transactions.SalaryOrDividend"]
    m185["Transactions.SupportArrears"]
    m186["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m187["Blueprints.SuperficialLoss"]
    m188["Blueprints.SpouseRepurchase"]
    m189["Blueprints.SiblingAndLateRepurchase"]
    m190["Blueprints.TfsaContribution"]
    m191["Blueprints.HoldcoRepurchase"]
    m192["Blueprints.Crystallization"]
    m193["Blueprints.SaleThroughHoldco"]
    m194["Blueprints.PostMortemPipeline"]
    m195["Blueprints.EstateFreeze"]
    m196["Blueprints.DonatingShares"]
    m197["Blueprints.InvestmentIncomeIntegration"]
    m198["Blueprints.EligibleDesignation"]
    m199["Blueprints.CrystallizationMinimumTax"]
    m200["Blueprints.DebtSwap"]
    m201["Blueprints.AttendantCare"]
    m202["Blueprints.PensionSplit"]
    m203["Blueprints.SalaryOrDividend"]
    m204["Blueprints.SupportArrears"]
    m205["Blueprints.SisterCompanyRepurchase"]
    m206["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m207["Graphs.All"]
  end
  subgraph Root["Root"]
    m208["Canteen"]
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
  m2 --> m149
  m4 --> m149
  m87 --> m150
  m2 --> m151
  m10 --> m151
  m83 --> m152
  m1 --> m152
  m2 --> m153
  m4 --> m153
  m2 --> m154
  m4 --> m154
  m2 --> m155
  m10 --> m155
  m1 --> m155
  m2 --> m156
  m10 --> m156
  m2 --> m157
  m4 --> m157
  m2 --> m158
  m4 --> m158
  m2 --> m159
  m4 --> m159
  m2 --> m160
  m10 --> m160
  m2 --> m161
  m4 --> m161
  m2 --> m162
  m4 --> m162
  m2 --> m163
  m4 --> m163
  m43 --> m164
  m44 --> m164
  m56 --> m164
  m106 --> m164
  m97 --> m164
  m107 --> m164
  m99 --> m164
  m59 --> m164
  m12 --> m165
  m10 --> m165
  m2 --> m165
  m23 --> m166
  m23 --> m167
  m37 --> m168
  m24 --> m169
  m167 --> m169
  m27 --> m169
  m28 --> m169
  m24 --> m170
  m28 --> m170
  m167 --> m170
  m36 --> m171
  m28 --> m171
  m36 --> m172
  m27 --> m172
  m29 --> m172
  m51 --> m173
  m52 --> m173
  m55 --> m173
  m27 --> m173
  m56 --> m174
  m59 --> m174
  m47 --> m175
  m51 --> m175
  m55 --> m175
  m60 --> m176
  m95 --> m176
  m100 --> m177
  m91 --> m178
  m97 --> m178
  m91 --> m179
  m99 --> m179
  m100 --> m180
  m100 --> m181
  m27 --> m181
  m100 --> m182
  m100 --> m183
  m100 --> m184
  m96 --> m184
  m100 --> m185
  m37 --> m186
  m29 --> m186
  m16 --> m187
  m167 --> m187
  m26 --> m187
  m27 --> m187
  m28 --> m187
  m31 --> m187
  m46 --> m187
  m47 --> m187
  m49 --> m187
  m51 --> m187
  m53 --> m187
  m58 --> m187
  m60 --> m187
  m61 --> m187
  m62 --> m187
  m63 --> m187
  m64 --> m187
  m66 --> m187
  m67 --> m187
  m92 --> m187
  m93 --> m187
  m94 --> m187
  m95 --> m187
  m98 --> m187
  m100 --> m187
  m101 --> m187
  m102 --> m187
  m103 --> m187
  m104 --> m187
  m105 --> m187
  m108 --> m187
  m109 --> m187
  m110 --> m187
  m111 --> m187
  m112 --> m187
  m113 --> m187
  m114 --> m187
  m115 --> m187
  m116 --> m187
  m117 --> m187
  m118 --> m187
  m120 --> m187
  m121 --> m187
  m122 --> m187
  m123 --> m187
  m124 --> m187
  m125 --> m187
  m126 --> m187
  m127 --> m187
  m128 --> m187
  m129 --> m187
  m130 --> m187
  m131 --> m187
  m132 --> m187
  m133 --> m187
  m134 --> m187
  m135 --> m187
  m136 --> m187
  m139 --> m187
  m140 --> m187
  m141 --> m187
  m142 --> m187
  m143 --> m187
  m144 --> m187
  m145 --> m187
  m146 --> m187
  m147 --> m187
  m148 --> m187
  m149 --> m187
  m150 --> m187
  m151 --> m187
  m152 --> m187
  m153 --> m187
  m154 --> m187
  m155 --> m187
  m156 --> m187
  m157 --> m187
  m158 --> m187
  m159 --> m187
  m160 --> m187
  m161 --> m187
  m162 --> m187
  m163 --> m187
  m137 --> m187
  m138 --> m187
  m164 --> m187
  m165 --> m187
  m168 --> m187
  m16 --> m188
  m169 --> m188
  m25 --> m188
  m166 --> m188
  m42 --> m188
  m16 --> m189
  m17 --> m189
  m170 --> m189
  m166 --> m189
  m16 --> m190
  m17 --> m190
  m171 --> m190
  m166 --> m190
  m16 --> m191
  m172 --> m191
  m166 --> m191
  m16 --> m192
  m173 --> m192
  m16 --> m193
  m174 --> m193
  m16 --> m194
  m175 --> m194
  m16 --> m195
  m176 --> m195
  m16 --> m196
  m177 --> m196
  m16 --> m197
  m178 --> m197
  m16 --> m198
  m179 --> m198
  m16 --> m199
  m180 --> m199
  m16 --> m200
  m181 --> m200
  m16 --> m201
  m182 --> m201
  m16 --> m202
  m183 --> m202
  m16 --> m203
  m184 --> m203
  m16 --> m204
  m185 --> m204
  m16 --> m205
  m186 --> m205
  m187 --> m206
  m188 --> m206
  m189 --> m206
  m190 --> m206
  m191 --> m206
  m205 --> m206
  m192 --> m206
  m193 --> m206
  m194 --> m206
  m195 --> m206
  m196 --> m206
  m197 --> m206
  m198 --> m206
  m199 --> m206
  m200 --> m206
  m201 --> m206
  m202 --> m206
  m203 --> m206
  m204 --> m206
  m22 --> m207
  m21 --> m207
  m166 --> m207
  m26 --> m207
  m169 --> m207
  m170 --> m207
  m171 --> m207
  m172 --> m207
  m31 --> m207
  m165 --> m207
  m46 --> m207
  m47 --> m207
  m49 --> m207
  m53 --> m207
  m61 --> m207
  m63 --> m207
  m98 --> m207
  m101 --> m207
  m102 --> m207
  m103 --> m207
  m104 --> m207
  m105 --> m207
  m108 --> m207
  m109 --> m207
  m110 --> m207
  m111 --> m207
  m112 --> m207
  m113 --> m207
  m114 --> m207
  m115 --> m207
  m116 --> m207
  m117 --> m207
  m118 --> m207
  m120 --> m207
  m121 --> m207
  m122 --> m207
  m123 --> m207
  m124 --> m207
  m125 --> m207
  m126 --> m207
  m127 --> m207
  m128 --> m207
  m129 --> m207
  m130 --> m207
  m131 --> m207
  m132 --> m207
  m133 --> m207
  m134 --> m207
  m135 --> m207
  m136 --> m207
  m137 --> m207
  m138 --> m207
  m139 --> m207
  m140 --> m207
  m141 --> m207
  m142 --> m207
  m143 --> m207
  m144 --> m207
  m145 --> m207
  m146 --> m207
  m147 --> m207
  m148 --> m207
  m149 --> m207
  m150 --> m207
  m151 --> m207
  m152 --> m207
  m153 --> m207
  m154 --> m207
  m155 --> m207
  m156 --> m207
  m157 --> m207
  m158 --> m207
  m159 --> m207
  m160 --> m207
  m161 --> m207
  m162 --> m207
  m163 --> m207
  m164 --> m207
  m181 --> m207
  m66 --> m207
  m92 --> m207
  m93 --> m207
  m186 --> m207
  m173 --> m207
  m174 --> m207
  m176 --> m207
  m18 --> m208
  m20 --> m208
  m206 --> m208
  m207 --> m208
```
