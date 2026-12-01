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
    m181["ITA.S10.Inventory"]
    m182["ITA.S89.LowRateIncomePool"]
    m183["ITA.S56.RestrictiveCovenants"]
    m184["ITA.S12.Inducements"]
    m185["ITA.S13.DepreciableLossTransfer"]
    m186["ITA.S3.CorporateYear"]
    m187["ITA.S50.BadDebtPersonalUse"]
    m188["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m189["Lemmas.SuperficialLoss"]
    m190["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m191["Transactions.SpouseRepurchase"]
    m192["Transactions.SiblingAndLateRepurchase"]
    m193["Transactions.TfsaContribution"]
    m194["Transactions.HoldcoRepurchase"]
    m195["Transactions.Crystallization"]
    m196["Transactions.SaleThroughHoldco"]
    m197["Transactions.PostMortemPipeline"]
    m198["Transactions.EstateFreeze"]
    m199["Transactions.DonatingShares"]
    m200["Transactions.InvestmentIncomeIntegration"]
    m201["Transactions.EligibleDesignation"]
    m202["Transactions.CrystallizationMinimumTax"]
    m203["Transactions.DebtSwap"]
    m204["Transactions.AttendantCare"]
    m205["Transactions.PensionSplit"]
    m206["Transactions.SalaryOrDividend"]
    m207["Transactions.SupportArrears"]
    m208["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m209["Blueprints.SuperficialLoss"]
    m210["Blueprints.SpouseRepurchase"]
    m211["Blueprints.SiblingAndLateRepurchase"]
    m212["Blueprints.TfsaContribution"]
    m213["Blueprints.HoldcoRepurchase"]
    m214["Blueprints.Crystallization"]
    m215["Blueprints.SaleThroughHoldco"]
    m216["Blueprints.PostMortemPipeline"]
    m217["Blueprints.EstateFreeze"]
    m218["Blueprints.DonatingShares"]
    m219["Blueprints.InvestmentIncomeIntegration"]
    m220["Blueprints.EligibleDesignation"]
    m221["Blueprints.CrystallizationMinimumTax"]
    m222["Blueprints.DebtSwap"]
    m223["Blueprints.AttendantCare"]
    m224["Blueprints.PensionSplit"]
    m225["Blueprints.SalaryOrDividend"]
    m226["Blueprints.SupportArrears"]
    m227["Blueprints.SisterCompanyRepurchase"]
    m228["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m229["Graphs.All"]
  end
  subgraph Root["Root"]
    m230["Canteen"]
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
  m2 --> m181
  m4 --> m181
  m2 --> m182
  m10 --> m182
  m2 --> m183
  m10 --> m183
  m2 --> m184
  m10 --> m184
  m2 --> m185
  m4 --> m185
  m43 --> m186
  m44 --> m186
  m56 --> m186
  m106 --> m186
  m97 --> m186
  m107 --> m186
  m99 --> m186
  m59 --> m186
  m12 --> m187
  m10 --> m187
  m2 --> m187
  m23 --> m188
  m23 --> m189
  m37 --> m190
  m24 --> m191
  m189 --> m191
  m27 --> m191
  m28 --> m191
  m24 --> m192
  m28 --> m192
  m189 --> m192
  m36 --> m193
  m28 --> m193
  m36 --> m194
  m27 --> m194
  m29 --> m194
  m51 --> m195
  m52 --> m195
  m55 --> m195
  m27 --> m195
  m56 --> m196
  m59 --> m196
  m47 --> m197
  m51 --> m197
  m55 --> m197
  m60 --> m198
  m95 --> m198
  m100 --> m199
  m91 --> m200
  m97 --> m200
  m91 --> m201
  m99 --> m201
  m100 --> m202
  m100 --> m203
  m27 --> m203
  m100 --> m204
  m100 --> m205
  m100 --> m206
  m96 --> m206
  m100 --> m207
  m37 --> m208
  m29 --> m208
  m16 --> m209
  m189 --> m209
  m26 --> m209
  m27 --> m209
  m28 --> m209
  m31 --> m209
  m46 --> m209
  m47 --> m209
  m49 --> m209
  m51 --> m209
  m53 --> m209
  m58 --> m209
  m60 --> m209
  m61 --> m209
  m62 --> m209
  m63 --> m209
  m64 --> m209
  m66 --> m209
  m67 --> m209
  m92 --> m209
  m93 --> m209
  m94 --> m209
  m95 --> m209
  m98 --> m209
  m100 --> m209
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
  m167 --> m209
  m168 --> m209
  m169 --> m209
  m171 --> m209
  m172 --> m209
  m173 --> m209
  m174 --> m209
  m175 --> m209
  m176 --> m209
  m177 --> m209
  m178 --> m209
  m179 --> m209
  m180 --> m209
  m181 --> m209
  m182 --> m209
  m183 --> m209
  m184 --> m209
  m185 --> m209
  m137 --> m209
  m138 --> m209
  m186 --> m209
  m187 --> m209
  m190 --> m209
  m16 --> m210
  m191 --> m210
  m25 --> m210
  m188 --> m210
  m42 --> m210
  m16 --> m211
  m17 --> m211
  m192 --> m211
  m188 --> m211
  m16 --> m212
  m17 --> m212
  m193 --> m212
  m188 --> m212
  m16 --> m213
  m194 --> m213
  m188 --> m213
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
  m16 --> m223
  m204 --> m223
  m16 --> m224
  m205 --> m224
  m16 --> m225
  m206 --> m225
  m16 --> m226
  m207 --> m226
  m16 --> m227
  m208 --> m227
  m209 --> m228
  m210 --> m228
  m211 --> m228
  m212 --> m228
  m213 --> m228
  m227 --> m228
  m214 --> m228
  m215 --> m228
  m216 --> m228
  m217 --> m228
  m218 --> m228
  m219 --> m228
  m220 --> m228
  m221 --> m228
  m222 --> m228
  m223 --> m228
  m224 --> m228
  m225 --> m228
  m226 --> m228
  m22 --> m229
  m21 --> m229
  m188 --> m229
  m26 --> m229
  m191 --> m229
  m192 --> m229
  m193 --> m229
  m194 --> m229
  m31 --> m229
  m187 --> m229
  m46 --> m229
  m47 --> m229
  m49 --> m229
  m53 --> m229
  m61 --> m229
  m63 --> m229
  m98 --> m229
  m101 --> m229
  m102 --> m229
  m103 --> m229
  m104 --> m229
  m105 --> m229
  m108 --> m229
  m109 --> m229
  m110 --> m229
  m111 --> m229
  m112 --> m229
  m113 --> m229
  m114 --> m229
  m115 --> m229
  m116 --> m229
  m117 --> m229
  m118 --> m229
  m120 --> m229
  m121 --> m229
  m122 --> m229
  m123 --> m229
  m124 --> m229
  m125 --> m229
  m126 --> m229
  m127 --> m229
  m128 --> m229
  m129 --> m229
  m130 --> m229
  m131 --> m229
  m132 --> m229
  m133 --> m229
  m134 --> m229
  m135 --> m229
  m136 --> m229
  m137 --> m229
  m138 --> m229
  m139 --> m229
  m140 --> m229
  m141 --> m229
  m142 --> m229
  m143 --> m229
  m144 --> m229
  m145 --> m229
  m146 --> m229
  m147 --> m229
  m148 --> m229
  m149 --> m229
  m150 --> m229
  m151 --> m229
  m152 --> m229
  m153 --> m229
  m154 --> m229
  m155 --> m229
  m156 --> m229
  m157 --> m229
  m158 --> m229
  m159 --> m229
  m160 --> m229
  m161 --> m229
  m162 --> m229
  m163 --> m229
  m164 --> m229
  m165 --> m229
  m166 --> m229
  m167 --> m229
  m168 --> m229
  m169 --> m229
  m171 --> m229
  m172 --> m229
  m173 --> m229
  m174 --> m229
  m175 --> m229
  m176 --> m229
  m177 --> m229
  m178 --> m229
  m179 --> m229
  m180 --> m229
  m181 --> m229
  m182 --> m229
  m183 --> m229
  m184 --> m229
  m185 --> m229
  m186 --> m229
  m203 --> m229
  m66 --> m229
  m92 --> m229
  m93 --> m229
  m208 --> m229
  m195 --> m229
  m196 --> m229
  m198 --> m229
  m18 --> m230
  m20 --> m230
  m228 --> m230
  m229 --> m230
```
