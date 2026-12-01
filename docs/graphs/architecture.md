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
    m166["ITA.S118_2.MedicalExpenseList"]
    m167["ITA.S74.TrustAttribution"]
    m168["ITA.S56.LoanAttribution"]
    m169["ITA.S125.SmallBusinessDeduction"]
    m170["ITA.S80.DebtForgiveness"]
    m171["ITA.S61.DebtForgivenessRelief"]
    m172["ITA.S80.ForgivenAmountTransfers"]
    m173["ITA.S80.DeemedSettlements"]
    m174["ITA.S88.BumpDenial"]
    m175["ITA.S112.DividendDeductionDenial"]
    m176["ITA.S34_1.OffCalendarFiscalPeriod"]
    m177["ITA.S18.InterestLimitation"]
    m178["ITA.S31.RestrictedFarmLoss"]
    m179["ITA.S34_2.StubPeriodAccrual"]
    m180["ITA.S87.AmalgamationShares"]
    m181["ITA.S3.CorporateYear"]
    m182["ITA.S50.BadDebtPersonalUse"]
    m183["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m184["Lemmas.SuperficialLoss"]
    m185["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m186["Transactions.SpouseRepurchase"]
    m187["Transactions.SiblingAndLateRepurchase"]
    m188["Transactions.TfsaContribution"]
    m189["Transactions.HoldcoRepurchase"]
    m190["Transactions.Crystallization"]
    m191["Transactions.SaleThroughHoldco"]
    m192["Transactions.PostMortemPipeline"]
    m193["Transactions.EstateFreeze"]
    m194["Transactions.DonatingShares"]
    m195["Transactions.InvestmentIncomeIntegration"]
    m196["Transactions.EligibleDesignation"]
    m197["Transactions.CrystallizationMinimumTax"]
    m198["Transactions.DebtSwap"]
    m199["Transactions.AttendantCare"]
    m200["Transactions.PensionSplit"]
    m201["Transactions.SalaryOrDividend"]
    m202["Transactions.SupportArrears"]
    m203["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m204["Blueprints.SuperficialLoss"]
    m205["Blueprints.SpouseRepurchase"]
    m206["Blueprints.SiblingAndLateRepurchase"]
    m207["Blueprints.TfsaContribution"]
    m208["Blueprints.HoldcoRepurchase"]
    m209["Blueprints.Crystallization"]
    m210["Blueprints.SaleThroughHoldco"]
    m211["Blueprints.PostMortemPipeline"]
    m212["Blueprints.EstateFreeze"]
    m213["Blueprints.DonatingShares"]
    m214["Blueprints.InvestmentIncomeIntegration"]
    m215["Blueprints.EligibleDesignation"]
    m216["Blueprints.CrystallizationMinimumTax"]
    m217["Blueprints.DebtSwap"]
    m218["Blueprints.AttendantCare"]
    m219["Blueprints.PensionSplit"]
    m220["Blueprints.SalaryOrDividend"]
    m221["Blueprints.SupportArrears"]
    m222["Blueprints.SisterCompanyRepurchase"]
    m223["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m224["Graphs.All"]
  end
  subgraph Root["Root"]
    m225["Canteen"]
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
  m1 --> m83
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
  m2 --> m166
  m10 --> m166
  m2 --> m167
  m4 --> m167
  m12 --> m168
  m10 --> m168
  m2 --> m168
  m12 --> m169
  m10 --> m169
  m2 --> m169
  m2 --> m170
  m4 --> m170
  m2 --> m171
  m10 --> m171
  m170 --> m172
  m10 --> m172
  m170 --> m173
  m65 --> m174
  m12 --> m175
  m10 --> m175
  m2 --> m175
  m2 --> m176
  m4 --> m176
  m2 --> m177
  m4 --> m177
  m12 --> m178
  m10 --> m178
  m2 --> m178
  m2 --> m179
  m4 --> m179
  m2 --> m180
  m4 --> m180
  m43 --> m181
  m44 --> m181
  m56 --> m181
  m106 --> m181
  m97 --> m181
  m107 --> m181
  m99 --> m181
  m59 --> m181
  m12 --> m182
  m10 --> m182
  m2 --> m182
  m23 --> m183
  m23 --> m184
  m37 --> m185
  m24 --> m186
  m184 --> m186
  m27 --> m186
  m28 --> m186
  m24 --> m187
  m28 --> m187
  m184 --> m187
  m36 --> m188
  m28 --> m188
  m36 --> m189
  m27 --> m189
  m29 --> m189
  m51 --> m190
  m52 --> m190
  m55 --> m190
  m27 --> m190
  m56 --> m191
  m59 --> m191
  m47 --> m192
  m51 --> m192
  m55 --> m192
  m60 --> m193
  m95 --> m193
  m100 --> m194
  m91 --> m195
  m97 --> m195
  m91 --> m196
  m99 --> m196
  m100 --> m197
  m100 --> m198
  m27 --> m198
  m100 --> m199
  m100 --> m200
  m100 --> m201
  m96 --> m201
  m100 --> m202
  m37 --> m203
  m29 --> m203
  m16 --> m204
  m184 --> m204
  m26 --> m204
  m27 --> m204
  m28 --> m204
  m31 --> m204
  m46 --> m204
  m47 --> m204
  m49 --> m204
  m51 --> m204
  m53 --> m204
  m58 --> m204
  m60 --> m204
  m61 --> m204
  m62 --> m204
  m63 --> m204
  m64 --> m204
  m66 --> m204
  m67 --> m204
  m92 --> m204
  m93 --> m204
  m94 --> m204
  m95 --> m204
  m98 --> m204
  m100 --> m204
  m101 --> m204
  m102 --> m204
  m103 --> m204
  m104 --> m204
  m105 --> m204
  m108 --> m204
  m109 --> m204
  m110 --> m204
  m111 --> m204
  m112 --> m204
  m113 --> m204
  m114 --> m204
  m115 --> m204
  m116 --> m204
  m117 --> m204
  m118 --> m204
  m120 --> m204
  m121 --> m204
  m122 --> m204
  m123 --> m204
  m124 --> m204
  m125 --> m204
  m126 --> m204
  m127 --> m204
  m128 --> m204
  m129 --> m204
  m130 --> m204
  m131 --> m204
  m132 --> m204
  m133 --> m204
  m134 --> m204
  m135 --> m204
  m136 --> m204
  m139 --> m204
  m140 --> m204
  m141 --> m204
  m142 --> m204
  m143 --> m204
  m144 --> m204
  m145 --> m204
  m146 --> m204
  m147 --> m204
  m148 --> m204
  m149 --> m204
  m150 --> m204
  m151 --> m204
  m152 --> m204
  m153 --> m204
  m154 --> m204
  m155 --> m204
  m156 --> m204
  m157 --> m204
  m158 --> m204
  m159 --> m204
  m160 --> m204
  m161 --> m204
  m162 --> m204
  m163 --> m204
  m164 --> m204
  m165 --> m204
  m166 --> m204
  m167 --> m204
  m168 --> m204
  m169 --> m204
  m171 --> m204
  m172 --> m204
  m173 --> m204
  m174 --> m204
  m175 --> m204
  m176 --> m204
  m177 --> m204
  m178 --> m204
  m179 --> m204
  m180 --> m204
  m137 --> m204
  m138 --> m204
  m181 --> m204
  m182 --> m204
  m185 --> m204
  m16 --> m205
  m186 --> m205
  m25 --> m205
  m183 --> m205
  m42 --> m205
  m16 --> m206
  m17 --> m206
  m187 --> m206
  m183 --> m206
  m16 --> m207
  m17 --> m207
  m188 --> m207
  m183 --> m207
  m16 --> m208
  m189 --> m208
  m183 --> m208
  m16 --> m209
  m190 --> m209
  m16 --> m210
  m191 --> m210
  m16 --> m211
  m192 --> m211
  m16 --> m212
  m193 --> m212
  m16 --> m213
  m194 --> m213
  m16 --> m214
  m195 --> m214
  m16 --> m215
  m196 --> m215
  m16 --> m216
  m197 --> m216
  m16 --> m217
  m198 --> m217
  m16 --> m218
  m199 --> m218
  m16 --> m219
  m200 --> m219
  m16 --> m220
  m201 --> m220
  m16 --> m221
  m202 --> m221
  m16 --> m222
  m203 --> m222
  m204 --> m223
  m205 --> m223
  m206 --> m223
  m207 --> m223
  m208 --> m223
  m222 --> m223
  m209 --> m223
  m210 --> m223
  m211 --> m223
  m212 --> m223
  m213 --> m223
  m214 --> m223
  m215 --> m223
  m216 --> m223
  m217 --> m223
  m218 --> m223
  m219 --> m223
  m220 --> m223
  m221 --> m223
  m22 --> m224
  m21 --> m224
  m183 --> m224
  m26 --> m224
  m186 --> m224
  m187 --> m224
  m188 --> m224
  m189 --> m224
  m31 --> m224
  m182 --> m224
  m46 --> m224
  m47 --> m224
  m49 --> m224
  m53 --> m224
  m61 --> m224
  m63 --> m224
  m98 --> m224
  m101 --> m224
  m102 --> m224
  m103 --> m224
  m104 --> m224
  m105 --> m224
  m108 --> m224
  m109 --> m224
  m110 --> m224
  m111 --> m224
  m112 --> m224
  m113 --> m224
  m114 --> m224
  m115 --> m224
  m116 --> m224
  m117 --> m224
  m118 --> m224
  m120 --> m224
  m121 --> m224
  m122 --> m224
  m123 --> m224
  m124 --> m224
  m125 --> m224
  m126 --> m224
  m127 --> m224
  m128 --> m224
  m129 --> m224
  m130 --> m224
  m131 --> m224
  m132 --> m224
  m133 --> m224
  m134 --> m224
  m135 --> m224
  m136 --> m224
  m137 --> m224
  m138 --> m224
  m139 --> m224
  m140 --> m224
  m141 --> m224
  m142 --> m224
  m143 --> m224
  m144 --> m224
  m145 --> m224
  m146 --> m224
  m147 --> m224
  m148 --> m224
  m149 --> m224
  m150 --> m224
  m151 --> m224
  m152 --> m224
  m153 --> m224
  m154 --> m224
  m155 --> m224
  m156 --> m224
  m157 --> m224
  m158 --> m224
  m159 --> m224
  m160 --> m224
  m161 --> m224
  m162 --> m224
  m163 --> m224
  m164 --> m224
  m165 --> m224
  m166 --> m224
  m167 --> m224
  m168 --> m224
  m169 --> m224
  m171 --> m224
  m172 --> m224
  m173 --> m224
  m174 --> m224
  m175 --> m224
  m176 --> m224
  m177 --> m224
  m178 --> m224
  m179 --> m224
  m180 --> m224
  m181 --> m224
  m198 --> m224
  m66 --> m224
  m92 --> m224
  m93 --> m224
  m203 --> m224
  m190 --> m224
  m191 --> m224
  m193 --> m224
  m18 --> m225
  m20 --> m225
  m223 --> m225
  m224 --> m225
```
