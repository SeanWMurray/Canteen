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
    m162["ITA.S3.CorporateYear"]
    m163["ITA.S50.BadDebtPersonalUse"]
    m164["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m165["Lemmas.SuperficialLoss"]
    m166["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m167["Transactions.SpouseRepurchase"]
    m168["Transactions.SiblingAndLateRepurchase"]
    m169["Transactions.TfsaContribution"]
    m170["Transactions.HoldcoRepurchase"]
    m171["Transactions.Crystallization"]
    m172["Transactions.SaleThroughHoldco"]
    m173["Transactions.PostMortemPipeline"]
    m174["Transactions.EstateFreeze"]
    m175["Transactions.DonatingShares"]
    m176["Transactions.InvestmentIncomeIntegration"]
    m177["Transactions.EligibleDesignation"]
    m178["Transactions.CrystallizationMinimumTax"]
    m179["Transactions.DebtSwap"]
    m180["Transactions.AttendantCare"]
    m181["Transactions.PensionSplit"]
    m182["Transactions.SalaryOrDividend"]
    m183["Transactions.SupportArrears"]
    m184["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m185["Blueprints.SuperficialLoss"]
    m186["Blueprints.SpouseRepurchase"]
    m187["Blueprints.SiblingAndLateRepurchase"]
    m188["Blueprints.TfsaContribution"]
    m189["Blueprints.HoldcoRepurchase"]
    m190["Blueprints.Crystallization"]
    m191["Blueprints.SaleThroughHoldco"]
    m192["Blueprints.PostMortemPipeline"]
    m193["Blueprints.EstateFreeze"]
    m194["Blueprints.DonatingShares"]
    m195["Blueprints.InvestmentIncomeIntegration"]
    m196["Blueprints.EligibleDesignation"]
    m197["Blueprints.CrystallizationMinimumTax"]
    m198["Blueprints.DebtSwap"]
    m199["Blueprints.AttendantCare"]
    m200["Blueprints.PensionSplit"]
    m201["Blueprints.SalaryOrDividend"]
    m202["Blueprints.SupportArrears"]
    m203["Blueprints.SisterCompanyRepurchase"]
    m204["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m205["Graphs.All"]
  end
  subgraph Root["Root"]
    m206["Canteen"]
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
  m43 --> m162
  m44 --> m162
  m56 --> m162
  m106 --> m162
  m97 --> m162
  m107 --> m162
  m99 --> m162
  m59 --> m162
  m12 --> m163
  m10 --> m163
  m2 --> m163
  m23 --> m164
  m23 --> m165
  m37 --> m166
  m24 --> m167
  m165 --> m167
  m27 --> m167
  m28 --> m167
  m24 --> m168
  m28 --> m168
  m165 --> m168
  m36 --> m169
  m28 --> m169
  m36 --> m170
  m27 --> m170
  m29 --> m170
  m51 --> m171
  m52 --> m171
  m55 --> m171
  m27 --> m171
  m56 --> m172
  m59 --> m172
  m47 --> m173
  m51 --> m173
  m55 --> m173
  m60 --> m174
  m95 --> m174
  m100 --> m175
  m91 --> m176
  m97 --> m176
  m91 --> m177
  m99 --> m177
  m100 --> m178
  m100 --> m179
  m27 --> m179
  m100 --> m180
  m100 --> m181
  m100 --> m182
  m96 --> m182
  m100 --> m183
  m37 --> m184
  m29 --> m184
  m16 --> m185
  m165 --> m185
  m26 --> m185
  m27 --> m185
  m28 --> m185
  m31 --> m185
  m46 --> m185
  m47 --> m185
  m49 --> m185
  m51 --> m185
  m53 --> m185
  m58 --> m185
  m60 --> m185
  m61 --> m185
  m62 --> m185
  m63 --> m185
  m64 --> m185
  m66 --> m185
  m67 --> m185
  m92 --> m185
  m93 --> m185
  m94 --> m185
  m95 --> m185
  m98 --> m185
  m100 --> m185
  m101 --> m185
  m102 --> m185
  m103 --> m185
  m104 --> m185
  m105 --> m185
  m108 --> m185
  m109 --> m185
  m110 --> m185
  m111 --> m185
  m112 --> m185
  m113 --> m185
  m114 --> m185
  m115 --> m185
  m116 --> m185
  m117 --> m185
  m118 --> m185
  m120 --> m185
  m121 --> m185
  m122 --> m185
  m123 --> m185
  m124 --> m185
  m125 --> m185
  m126 --> m185
  m127 --> m185
  m128 --> m185
  m129 --> m185
  m130 --> m185
  m131 --> m185
  m132 --> m185
  m133 --> m185
  m134 --> m185
  m135 --> m185
  m136 --> m185
  m139 --> m185
  m140 --> m185
  m141 --> m185
  m142 --> m185
  m143 --> m185
  m144 --> m185
  m145 --> m185
  m146 --> m185
  m147 --> m185
  m148 --> m185
  m149 --> m185
  m150 --> m185
  m151 --> m185
  m152 --> m185
  m153 --> m185
  m154 --> m185
  m155 --> m185
  m156 --> m185
  m157 --> m185
  m158 --> m185
  m159 --> m185
  m160 --> m185
  m161 --> m185
  m137 --> m185
  m138 --> m185
  m162 --> m185
  m163 --> m185
  m166 --> m185
  m16 --> m186
  m167 --> m186
  m25 --> m186
  m164 --> m186
  m42 --> m186
  m16 --> m187
  m17 --> m187
  m168 --> m187
  m164 --> m187
  m16 --> m188
  m17 --> m188
  m169 --> m188
  m164 --> m188
  m16 --> m189
  m170 --> m189
  m164 --> m189
  m16 --> m190
  m171 --> m190
  m16 --> m191
  m172 --> m191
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
  m185 --> m204
  m186 --> m204
  m187 --> m204
  m188 --> m204
  m189 --> m204
  m203 --> m204
  m190 --> m204
  m191 --> m204
  m192 --> m204
  m193 --> m204
  m194 --> m204
  m195 --> m204
  m196 --> m204
  m197 --> m204
  m198 --> m204
  m199 --> m204
  m200 --> m204
  m201 --> m204
  m202 --> m204
  m22 --> m205
  m21 --> m205
  m164 --> m205
  m26 --> m205
  m167 --> m205
  m168 --> m205
  m169 --> m205
  m170 --> m205
  m31 --> m205
  m163 --> m205
  m46 --> m205
  m47 --> m205
  m49 --> m205
  m53 --> m205
  m61 --> m205
  m63 --> m205
  m98 --> m205
  m101 --> m205
  m102 --> m205
  m103 --> m205
  m104 --> m205
  m105 --> m205
  m108 --> m205
  m109 --> m205
  m110 --> m205
  m111 --> m205
  m112 --> m205
  m113 --> m205
  m114 --> m205
  m115 --> m205
  m116 --> m205
  m117 --> m205
  m118 --> m205
  m120 --> m205
  m121 --> m205
  m122 --> m205
  m123 --> m205
  m124 --> m205
  m125 --> m205
  m126 --> m205
  m127 --> m205
  m128 --> m205
  m129 --> m205
  m130 --> m205
  m131 --> m205
  m132 --> m205
  m133 --> m205
  m134 --> m205
  m135 --> m205
  m136 --> m205
  m137 --> m205
  m138 --> m205
  m139 --> m205
  m140 --> m205
  m141 --> m205
  m142 --> m205
  m143 --> m205
  m144 --> m205
  m145 --> m205
  m146 --> m205
  m147 --> m205
  m148 --> m205
  m149 --> m205
  m150 --> m205
  m151 --> m205
  m152 --> m205
  m153 --> m205
  m154 --> m205
  m155 --> m205
  m156 --> m205
  m157 --> m205
  m158 --> m205
  m159 --> m205
  m160 --> m205
  m161 --> m205
  m162 --> m205
  m179 --> m205
  m66 --> m205
  m92 --> m205
  m93 --> m205
  m184 --> m205
  m171 --> m205
  m172 --> m205
  m174 --> m205
  m18 --> m206
  m20 --> m206
  m204 --> m206
  m205 --> m206
```
