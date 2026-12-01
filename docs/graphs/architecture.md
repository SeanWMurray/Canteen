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
    m189["ITA.S191.PreferredShareTax"]
    m190["ITA.S187.PartIV1"]
    m191["ITA.S88.ControlTime"]
    m192["ITA.S89.GripAdditions"]
    m193["ITA.S110_6.QualifiedShares"]
    m194["ITA.S110_6.DeductionDenials"]
    m195["ITA.S3.CorporateYear"]
    m196["ITA.S50.BadDebtPersonalUse"]
    m197["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m198["Lemmas.SuperficialLoss"]
    m199["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m200["Transactions.SpouseRepurchase"]
    m201["Transactions.SiblingAndLateRepurchase"]
    m202["Transactions.TfsaContribution"]
    m203["Transactions.HoldcoRepurchase"]
    m204["Transactions.Crystallization"]
    m205["Transactions.SaleThroughHoldco"]
    m206["Transactions.PostMortemPipeline"]
    m207["Transactions.EstateFreeze"]
    m208["Transactions.DonatingShares"]
    m209["Transactions.InvestmentIncomeIntegration"]
    m210["Transactions.EligibleDesignation"]
    m211["Transactions.CrystallizationMinimumTax"]
    m212["Transactions.DebtSwap"]
    m213["Transactions.AttendantCare"]
    m214["Transactions.PensionSplit"]
    m215["Transactions.SalaryOrDividend"]
    m216["Transactions.SupportArrears"]
    m217["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m218["Blueprints.SuperficialLoss"]
    m219["Blueprints.SpouseRepurchase"]
    m220["Blueprints.SiblingAndLateRepurchase"]
    m221["Blueprints.TfsaContribution"]
    m222["Blueprints.HoldcoRepurchase"]
    m223["Blueprints.Crystallization"]
    m224["Blueprints.SaleThroughHoldco"]
    m225["Blueprints.PostMortemPipeline"]
    m226["Blueprints.EstateFreeze"]
    m227["Blueprints.DonatingShares"]
    m228["Blueprints.InvestmentIncomeIntegration"]
    m229["Blueprints.EligibleDesignation"]
    m230["Blueprints.CrystallizationMinimumTax"]
    m231["Blueprints.DebtSwap"]
    m232["Blueprints.AttendantCare"]
    m233["Blueprints.PensionSplit"]
    m234["Blueprints.SalaryOrDividend"]
    m235["Blueprints.SupportArrears"]
    m236["Blueprints.SisterCompanyRepurchase"]
    m237["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m238["Graphs.All"]
  end
  subgraph Root["Root"]
    m239["Canteen"]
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
  m2 --> m189
  m4 --> m189
  m2 --> m190
  m4 --> m190
  m1 --> m191
  m2 --> m192
  m4 --> m192
  m2 --> m193
  m4 --> m193
  m10 --> m194
  m43 --> m195
  m44 --> m195
  m56 --> m195
  m106 --> m195
  m97 --> m195
  m107 --> m195
  m99 --> m195
  m59 --> m195
  m12 --> m196
  m10 --> m196
  m2 --> m196
  m23 --> m197
  m23 --> m198
  m37 --> m199
  m24 --> m200
  m198 --> m200
  m27 --> m200
  m28 --> m200
  m24 --> m201
  m28 --> m201
  m198 --> m201
  m36 --> m202
  m28 --> m202
  m36 --> m203
  m27 --> m203
  m29 --> m203
  m51 --> m204
  m52 --> m204
  m55 --> m204
  m27 --> m204
  m56 --> m205
  m59 --> m205
  m47 --> m206
  m51 --> m206
  m55 --> m206
  m60 --> m207
  m95 --> m207
  m100 --> m208
  m91 --> m209
  m97 --> m209
  m91 --> m210
  m99 --> m210
  m100 --> m211
  m100 --> m212
  m27 --> m212
  m100 --> m213
  m100 --> m214
  m100 --> m215
  m96 --> m215
  m100 --> m216
  m37 --> m217
  m29 --> m217
  m16 --> m218
  m198 --> m218
  m26 --> m218
  m27 --> m218
  m28 --> m218
  m31 --> m218
  m46 --> m218
  m47 --> m218
  m49 --> m218
  m51 --> m218
  m53 --> m218
  m58 --> m218
  m60 --> m218
  m61 --> m218
  m62 --> m218
  m63 --> m218
  m64 --> m218
  m66 --> m218
  m67 --> m218
  m92 --> m218
  m93 --> m218
  m94 --> m218
  m95 --> m218
  m98 --> m218
  m100 --> m218
  m101 --> m218
  m102 --> m218
  m103 --> m218
  m104 --> m218
  m105 --> m218
  m108 --> m218
  m109 --> m218
  m110 --> m218
  m111 --> m218
  m112 --> m218
  m113 --> m218
  m114 --> m218
  m115 --> m218
  m116 --> m218
  m117 --> m218
  m118 --> m218
  m120 --> m218
  m121 --> m218
  m122 --> m218
  m123 --> m218
  m124 --> m218
  m125 --> m218
  m126 --> m218
  m127 --> m218
  m128 --> m218
  m129 --> m218
  m130 --> m218
  m131 --> m218
  m132 --> m218
  m133 --> m218
  m134 --> m218
  m135 --> m218
  m136 --> m218
  m139 --> m218
  m140 --> m218
  m141 --> m218
  m142 --> m218
  m143 --> m218
  m144 --> m218
  m145 --> m218
  m146 --> m218
  m147 --> m218
  m148 --> m218
  m149 --> m218
  m150 --> m218
  m151 --> m218
  m152 --> m218
  m153 --> m218
  m154 --> m218
  m155 --> m218
  m156 --> m218
  m157 --> m218
  m158 --> m218
  m159 --> m218
  m160 --> m218
  m161 --> m218
  m162 --> m218
  m163 --> m218
  m164 --> m218
  m165 --> m218
  m166 --> m218
  m167 --> m218
  m168 --> m218
  m169 --> m218
  m171 --> m218
  m172 --> m218
  m173 --> m218
  m174 --> m218
  m175 --> m218
  m176 --> m218
  m177 --> m218
  m178 --> m218
  m179 --> m218
  m180 --> m218
  m181 --> m218
  m182 --> m218
  m183 --> m218
  m184 --> m218
  m185 --> m218
  m186 --> m218
  m187 --> m218
  m188 --> m218
  m189 --> m218
  m190 --> m218
  m191 --> m218
  m192 --> m218
  m193 --> m218
  m194 --> m218
  m137 --> m218
  m138 --> m218
  m195 --> m218
  m196 --> m218
  m199 --> m218
  m16 --> m219
  m200 --> m219
  m25 --> m219
  m197 --> m219
  m42 --> m219
  m16 --> m220
  m17 --> m220
  m201 --> m220
  m197 --> m220
  m16 --> m221
  m17 --> m221
  m202 --> m221
  m197 --> m221
  m16 --> m222
  m203 --> m222
  m197 --> m222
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
  m16 --> m231
  m212 --> m231
  m16 --> m232
  m213 --> m232
  m16 --> m233
  m214 --> m233
  m16 --> m234
  m215 --> m234
  m16 --> m235
  m216 --> m235
  m16 --> m236
  m217 --> m236
  m218 --> m237
  m219 --> m237
  m220 --> m237
  m221 --> m237
  m222 --> m237
  m236 --> m237
  m223 --> m237
  m224 --> m237
  m225 --> m237
  m226 --> m237
  m227 --> m237
  m228 --> m237
  m229 --> m237
  m230 --> m237
  m231 --> m237
  m232 --> m237
  m233 --> m237
  m234 --> m237
  m235 --> m237
  m22 --> m238
  m21 --> m238
  m197 --> m238
  m26 --> m238
  m200 --> m238
  m201 --> m238
  m202 --> m238
  m203 --> m238
  m31 --> m238
  m196 --> m238
  m46 --> m238
  m47 --> m238
  m49 --> m238
  m53 --> m238
  m61 --> m238
  m63 --> m238
  m98 --> m238
  m101 --> m238
  m102 --> m238
  m103 --> m238
  m104 --> m238
  m105 --> m238
  m108 --> m238
  m109 --> m238
  m110 --> m238
  m111 --> m238
  m112 --> m238
  m113 --> m238
  m114 --> m238
  m115 --> m238
  m116 --> m238
  m117 --> m238
  m118 --> m238
  m120 --> m238
  m121 --> m238
  m122 --> m238
  m123 --> m238
  m124 --> m238
  m125 --> m238
  m126 --> m238
  m127 --> m238
  m128 --> m238
  m129 --> m238
  m130 --> m238
  m131 --> m238
  m132 --> m238
  m133 --> m238
  m134 --> m238
  m135 --> m238
  m136 --> m238
  m137 --> m238
  m138 --> m238
  m139 --> m238
  m140 --> m238
  m141 --> m238
  m142 --> m238
  m143 --> m238
  m144 --> m238
  m145 --> m238
  m146 --> m238
  m147 --> m238
  m148 --> m238
  m149 --> m238
  m150 --> m238
  m151 --> m238
  m152 --> m238
  m153 --> m238
  m154 --> m238
  m155 --> m238
  m156 --> m238
  m157 --> m238
  m158 --> m238
  m159 --> m238
  m160 --> m238
  m161 --> m238
  m162 --> m238
  m163 --> m238
  m164 --> m238
  m165 --> m238
  m166 --> m238
  m167 --> m238
  m168 --> m238
  m169 --> m238
  m171 --> m238
  m172 --> m238
  m173 --> m238
  m174 --> m238
  m175 --> m238
  m176 --> m238
  m177 --> m238
  m178 --> m238
  m179 --> m238
  m180 --> m238
  m181 --> m238
  m182 --> m238
  m183 --> m238
  m184 --> m238
  m185 --> m238
  m186 --> m238
  m187 --> m238
  m188 --> m238
  m189 --> m238
  m190 --> m238
  m191 --> m238
  m192 --> m238
  m193 --> m238
  m194 --> m238
  m195 --> m238
  m212 --> m238
  m66 --> m238
  m92 --> m238
  m93 --> m238
  m217 --> m238
  m204 --> m238
  m205 --> m238
  m207 --> m238
  m18 --> m239
  m20 --> m239
  m237 --> m239
  m238 --> m239
```
