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
    m164["ITA.S122_51.MedicalSupplement"]
    m165["ITA.S64.DisabilitySupports"]
    m166["ITA.S3.CorporateYear"]
    m167["ITA.S50.BadDebtPersonalUse"]
    m168["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m169["Lemmas.SuperficialLoss"]
    m170["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m171["Transactions.SpouseRepurchase"]
    m172["Transactions.SiblingAndLateRepurchase"]
    m173["Transactions.TfsaContribution"]
    m174["Transactions.HoldcoRepurchase"]
    m175["Transactions.Crystallization"]
    m176["Transactions.SaleThroughHoldco"]
    m177["Transactions.PostMortemPipeline"]
    m178["Transactions.EstateFreeze"]
    m179["Transactions.DonatingShares"]
    m180["Transactions.InvestmentIncomeIntegration"]
    m181["Transactions.EligibleDesignation"]
    m182["Transactions.CrystallizationMinimumTax"]
    m183["Transactions.DebtSwap"]
    m184["Transactions.AttendantCare"]
    m185["Transactions.PensionSplit"]
    m186["Transactions.SalaryOrDividend"]
    m187["Transactions.SupportArrears"]
    m188["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m189["Blueprints.SuperficialLoss"]
    m190["Blueprints.SpouseRepurchase"]
    m191["Blueprints.SiblingAndLateRepurchase"]
    m192["Blueprints.TfsaContribution"]
    m193["Blueprints.HoldcoRepurchase"]
    m194["Blueprints.Crystallization"]
    m195["Blueprints.SaleThroughHoldco"]
    m196["Blueprints.PostMortemPipeline"]
    m197["Blueprints.EstateFreeze"]
    m198["Blueprints.DonatingShares"]
    m199["Blueprints.InvestmentIncomeIntegration"]
    m200["Blueprints.EligibleDesignation"]
    m201["Blueprints.CrystallizationMinimumTax"]
    m202["Blueprints.DebtSwap"]
    m203["Blueprints.AttendantCare"]
    m204["Blueprints.PensionSplit"]
    m205["Blueprints.SalaryOrDividend"]
    m206["Blueprints.SupportArrears"]
    m207["Blueprints.SisterCompanyRepurchase"]
    m208["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m209["Graphs.All"]
  end
  subgraph Root["Root"]
    m210["Canteen"]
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
  m79 --> m164
  m4 --> m164
  m2 --> m165
  m4 --> m165
  m43 --> m166
  m44 --> m166
  m56 --> m166
  m106 --> m166
  m97 --> m166
  m107 --> m166
  m99 --> m166
  m59 --> m166
  m12 --> m167
  m10 --> m167
  m2 --> m167
  m23 --> m168
  m23 --> m169
  m37 --> m170
  m24 --> m171
  m169 --> m171
  m27 --> m171
  m28 --> m171
  m24 --> m172
  m28 --> m172
  m169 --> m172
  m36 --> m173
  m28 --> m173
  m36 --> m174
  m27 --> m174
  m29 --> m174
  m51 --> m175
  m52 --> m175
  m55 --> m175
  m27 --> m175
  m56 --> m176
  m59 --> m176
  m47 --> m177
  m51 --> m177
  m55 --> m177
  m60 --> m178
  m95 --> m178
  m100 --> m179
  m91 --> m180
  m97 --> m180
  m91 --> m181
  m99 --> m181
  m100 --> m182
  m100 --> m183
  m27 --> m183
  m100 --> m184
  m100 --> m185
  m100 --> m186
  m96 --> m186
  m100 --> m187
  m37 --> m188
  m29 --> m188
  m16 --> m189
  m169 --> m189
  m26 --> m189
  m27 --> m189
  m28 --> m189
  m31 --> m189
  m46 --> m189
  m47 --> m189
  m49 --> m189
  m51 --> m189
  m53 --> m189
  m58 --> m189
  m60 --> m189
  m61 --> m189
  m62 --> m189
  m63 --> m189
  m64 --> m189
  m66 --> m189
  m67 --> m189
  m92 --> m189
  m93 --> m189
  m94 --> m189
  m95 --> m189
  m98 --> m189
  m100 --> m189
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
  m139 --> m189
  m140 --> m189
  m141 --> m189
  m142 --> m189
  m143 --> m189
  m144 --> m189
  m145 --> m189
  m146 --> m189
  m147 --> m189
  m148 --> m189
  m149 --> m189
  m150 --> m189
  m151 --> m189
  m152 --> m189
  m153 --> m189
  m154 --> m189
  m155 --> m189
  m156 --> m189
  m157 --> m189
  m158 --> m189
  m159 --> m189
  m160 --> m189
  m161 --> m189
  m162 --> m189
  m163 --> m189
  m164 --> m189
  m165 --> m189
  m137 --> m189
  m138 --> m189
  m166 --> m189
  m167 --> m189
  m170 --> m189
  m16 --> m190
  m171 --> m190
  m25 --> m190
  m168 --> m190
  m42 --> m190
  m16 --> m191
  m17 --> m191
  m172 --> m191
  m168 --> m191
  m16 --> m192
  m17 --> m192
  m173 --> m192
  m168 --> m192
  m16 --> m193
  m174 --> m193
  m168 --> m193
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
  m16 --> m206
  m187 --> m206
  m16 --> m207
  m188 --> m207
  m189 --> m208
  m190 --> m208
  m191 --> m208
  m192 --> m208
  m193 --> m208
  m207 --> m208
  m194 --> m208
  m195 --> m208
  m196 --> m208
  m197 --> m208
  m198 --> m208
  m199 --> m208
  m200 --> m208
  m201 --> m208
  m202 --> m208
  m203 --> m208
  m204 --> m208
  m205 --> m208
  m206 --> m208
  m22 --> m209
  m21 --> m209
  m168 --> m209
  m26 --> m209
  m171 --> m209
  m172 --> m209
  m173 --> m209
  m174 --> m209
  m31 --> m209
  m167 --> m209
  m46 --> m209
  m47 --> m209
  m49 --> m209
  m53 --> m209
  m61 --> m209
  m63 --> m209
  m98 --> m209
  m101 --> m209
  m102 --> m209
  m103 --> m209
  m104 --> m209
  m105 --> m209
  m108 --> m209
  m109 --> m209
  m110 --> m209
  m111 --> m209
  m112 --> m209
  m113 --> m209
  m114 --> m209
  m115 --> m209
  m116 --> m209
  m117 --> m209
  m118 --> m209
  m120 --> m209
  m121 --> m209
  m122 --> m209
  m123 --> m209
  m124 --> m209
  m125 --> m209
  m126 --> m209
  m127 --> m209
  m128 --> m209
  m129 --> m209
  m130 --> m209
  m131 --> m209
  m132 --> m209
  m133 --> m209
  m134 --> m209
  m135 --> m209
  m136 --> m209
  m137 --> m209
  m138 --> m209
  m139 --> m209
  m140 --> m209
  m141 --> m209
  m142 --> m209
  m143 --> m209
  m144 --> m209
  m145 --> m209
  m146 --> m209
  m147 --> m209
  m148 --> m209
  m149 --> m209
  m150 --> m209
  m151 --> m209
  m152 --> m209
  m153 --> m209
  m154 --> m209
  m155 --> m209
  m156 --> m209
  m157 --> m209
  m158 --> m209
  m159 --> m209
  m160 --> m209
  m161 --> m209
  m162 --> m209
  m163 --> m209
  m164 --> m209
  m165 --> m209
  m166 --> m209
  m183 --> m209
  m66 --> m209
  m92 --> m209
  m93 --> m209
  m188 --> m209
  m175 --> m209
  m176 --> m209
  m178 --> m209
  m18 --> m210
  m20 --> m210
  m208 --> m210
  m209 --> m210
```
