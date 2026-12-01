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
    m186["ITA.S18.PersonalServicesExpenses"]
    m187["ITA.S69.ShelteredDisposition"]
    m188["ITA.S129.DividendRefundRules"]
    m189["ITA.S3.CorporateYear"]
    m190["ITA.S50.BadDebtPersonalUse"]
    m191["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m192["Lemmas.SuperficialLoss"]
    m193["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m194["Transactions.SpouseRepurchase"]
    m195["Transactions.SiblingAndLateRepurchase"]
    m196["Transactions.TfsaContribution"]
    m197["Transactions.HoldcoRepurchase"]
    m198["Transactions.Crystallization"]
    m199["Transactions.SaleThroughHoldco"]
    m200["Transactions.PostMortemPipeline"]
    m201["Transactions.EstateFreeze"]
    m202["Transactions.DonatingShares"]
    m203["Transactions.InvestmentIncomeIntegration"]
    m204["Transactions.EligibleDesignation"]
    m205["Transactions.CrystallizationMinimumTax"]
    m206["Transactions.DebtSwap"]
    m207["Transactions.AttendantCare"]
    m208["Transactions.PensionSplit"]
    m209["Transactions.SalaryOrDividend"]
    m210["Transactions.SupportArrears"]
    m211["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m212["Blueprints.SuperficialLoss"]
    m213["Blueprints.SpouseRepurchase"]
    m214["Blueprints.SiblingAndLateRepurchase"]
    m215["Blueprints.TfsaContribution"]
    m216["Blueprints.HoldcoRepurchase"]
    m217["Blueprints.Crystallization"]
    m218["Blueprints.SaleThroughHoldco"]
    m219["Blueprints.PostMortemPipeline"]
    m220["Blueprints.EstateFreeze"]
    m221["Blueprints.DonatingShares"]
    m222["Blueprints.InvestmentIncomeIntegration"]
    m223["Blueprints.EligibleDesignation"]
    m224["Blueprints.CrystallizationMinimumTax"]
    m225["Blueprints.DebtSwap"]
    m226["Blueprints.AttendantCare"]
    m227["Blueprints.PensionSplit"]
    m228["Blueprints.SalaryOrDividend"]
    m229["Blueprints.SupportArrears"]
    m230["Blueprints.SisterCompanyRepurchase"]
    m231["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m232["Graphs.All"]
  end
  subgraph Root["Root"]
    m233["Canteen"]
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
  m2 --> m186
  m4 --> m186
  m2 --> m187
  m10 --> m187
  m2 --> m188
  m10 --> m188
  m43 --> m189
  m44 --> m189
  m56 --> m189
  m106 --> m189
  m97 --> m189
  m107 --> m189
  m99 --> m189
  m59 --> m189
  m12 --> m190
  m10 --> m190
  m2 --> m190
  m23 --> m191
  m23 --> m192
  m37 --> m193
  m24 --> m194
  m192 --> m194
  m27 --> m194
  m28 --> m194
  m24 --> m195
  m28 --> m195
  m192 --> m195
  m36 --> m196
  m28 --> m196
  m36 --> m197
  m27 --> m197
  m29 --> m197
  m51 --> m198
  m52 --> m198
  m55 --> m198
  m27 --> m198
  m56 --> m199
  m59 --> m199
  m47 --> m200
  m51 --> m200
  m55 --> m200
  m60 --> m201
  m95 --> m201
  m100 --> m202
  m91 --> m203
  m97 --> m203
  m91 --> m204
  m99 --> m204
  m100 --> m205
  m100 --> m206
  m27 --> m206
  m100 --> m207
  m100 --> m208
  m100 --> m209
  m96 --> m209
  m100 --> m210
  m37 --> m211
  m29 --> m211
  m16 --> m212
  m192 --> m212
  m26 --> m212
  m27 --> m212
  m28 --> m212
  m31 --> m212
  m46 --> m212
  m47 --> m212
  m49 --> m212
  m51 --> m212
  m53 --> m212
  m58 --> m212
  m60 --> m212
  m61 --> m212
  m62 --> m212
  m63 --> m212
  m64 --> m212
  m66 --> m212
  m67 --> m212
  m92 --> m212
  m93 --> m212
  m94 --> m212
  m95 --> m212
  m98 --> m212
  m100 --> m212
  m101 --> m212
  m102 --> m212
  m103 --> m212
  m104 --> m212
  m105 --> m212
  m108 --> m212
  m109 --> m212
  m110 --> m212
  m111 --> m212
  m112 --> m212
  m113 --> m212
  m114 --> m212
  m115 --> m212
  m116 --> m212
  m117 --> m212
  m118 --> m212
  m120 --> m212
  m121 --> m212
  m122 --> m212
  m123 --> m212
  m124 --> m212
  m125 --> m212
  m126 --> m212
  m127 --> m212
  m128 --> m212
  m129 --> m212
  m130 --> m212
  m131 --> m212
  m132 --> m212
  m133 --> m212
  m134 --> m212
  m135 --> m212
  m136 --> m212
  m139 --> m212
  m140 --> m212
  m141 --> m212
  m142 --> m212
  m143 --> m212
  m144 --> m212
  m145 --> m212
  m146 --> m212
  m147 --> m212
  m148 --> m212
  m149 --> m212
  m150 --> m212
  m151 --> m212
  m152 --> m212
  m153 --> m212
  m154 --> m212
  m155 --> m212
  m156 --> m212
  m157 --> m212
  m158 --> m212
  m159 --> m212
  m160 --> m212
  m161 --> m212
  m162 --> m212
  m163 --> m212
  m164 --> m212
  m165 --> m212
  m166 --> m212
  m167 --> m212
  m168 --> m212
  m169 --> m212
  m171 --> m212
  m172 --> m212
  m173 --> m212
  m174 --> m212
  m175 --> m212
  m176 --> m212
  m177 --> m212
  m178 --> m212
  m179 --> m212
  m180 --> m212
  m181 --> m212
  m182 --> m212
  m183 --> m212
  m184 --> m212
  m185 --> m212
  m186 --> m212
  m187 --> m212
  m188 --> m212
  m137 --> m212
  m138 --> m212
  m189 --> m212
  m190 --> m212
  m193 --> m212
  m16 --> m213
  m194 --> m213
  m25 --> m213
  m191 --> m213
  m42 --> m213
  m16 --> m214
  m17 --> m214
  m195 --> m214
  m191 --> m214
  m16 --> m215
  m17 --> m215
  m196 --> m215
  m191 --> m215
  m16 --> m216
  m197 --> m216
  m191 --> m216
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
  m16 --> m228
  m209 --> m228
  m16 --> m229
  m210 --> m229
  m16 --> m230
  m211 --> m230
  m212 --> m231
  m213 --> m231
  m214 --> m231
  m215 --> m231
  m216 --> m231
  m230 --> m231
  m217 --> m231
  m218 --> m231
  m219 --> m231
  m220 --> m231
  m221 --> m231
  m222 --> m231
  m223 --> m231
  m224 --> m231
  m225 --> m231
  m226 --> m231
  m227 --> m231
  m228 --> m231
  m229 --> m231
  m22 --> m232
  m21 --> m232
  m191 --> m232
  m26 --> m232
  m194 --> m232
  m195 --> m232
  m196 --> m232
  m197 --> m232
  m31 --> m232
  m190 --> m232
  m46 --> m232
  m47 --> m232
  m49 --> m232
  m53 --> m232
  m61 --> m232
  m63 --> m232
  m98 --> m232
  m101 --> m232
  m102 --> m232
  m103 --> m232
  m104 --> m232
  m105 --> m232
  m108 --> m232
  m109 --> m232
  m110 --> m232
  m111 --> m232
  m112 --> m232
  m113 --> m232
  m114 --> m232
  m115 --> m232
  m116 --> m232
  m117 --> m232
  m118 --> m232
  m120 --> m232
  m121 --> m232
  m122 --> m232
  m123 --> m232
  m124 --> m232
  m125 --> m232
  m126 --> m232
  m127 --> m232
  m128 --> m232
  m129 --> m232
  m130 --> m232
  m131 --> m232
  m132 --> m232
  m133 --> m232
  m134 --> m232
  m135 --> m232
  m136 --> m232
  m137 --> m232
  m138 --> m232
  m139 --> m232
  m140 --> m232
  m141 --> m232
  m142 --> m232
  m143 --> m232
  m144 --> m232
  m145 --> m232
  m146 --> m232
  m147 --> m232
  m148 --> m232
  m149 --> m232
  m150 --> m232
  m151 --> m232
  m152 --> m232
  m153 --> m232
  m154 --> m232
  m155 --> m232
  m156 --> m232
  m157 --> m232
  m158 --> m232
  m159 --> m232
  m160 --> m232
  m161 --> m232
  m162 --> m232
  m163 --> m232
  m164 --> m232
  m165 --> m232
  m166 --> m232
  m167 --> m232
  m168 --> m232
  m169 --> m232
  m171 --> m232
  m172 --> m232
  m173 --> m232
  m174 --> m232
  m175 --> m232
  m176 --> m232
  m177 --> m232
  m178 --> m232
  m179 --> m232
  m180 --> m232
  m181 --> m232
  m182 --> m232
  m183 --> m232
  m184 --> m232
  m185 --> m232
  m186 --> m232
  m187 --> m232
  m188 --> m232
  m189 --> m232
  m206 --> m232
  m66 --> m232
  m92 --> m232
  m93 --> m232
  m211 --> m232
  m198 --> m232
  m199 --> m232
  m201 --> m232
  m18 --> m233
  m20 --> m233
  m231 --> m233
  m232 --> m233
```
