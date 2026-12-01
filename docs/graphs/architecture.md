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
    m195["ITA.S110_6.Additional2024"]
    m196["ITA.S3.CorporateYear"]
    m197["ITA.S50.BadDebtPersonalUse"]
    m198["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m199["Lemmas.SuperficialLoss"]
    m200["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m201["Transactions.SpouseRepurchase"]
    m202["Transactions.SiblingAndLateRepurchase"]
    m203["Transactions.TfsaContribution"]
    m204["Transactions.HoldcoRepurchase"]
    m205["Transactions.Crystallization"]
    m206["Transactions.SaleThroughHoldco"]
    m207["Transactions.PostMortemPipeline"]
    m208["Transactions.EstateFreeze"]
    m209["Transactions.DonatingShares"]
    m210["Transactions.InvestmentIncomeIntegration"]
    m211["Transactions.EligibleDesignation"]
    m212["Transactions.CrystallizationMinimumTax"]
    m213["Transactions.DebtSwap"]
    m214["Transactions.AttendantCare"]
    m215["Transactions.PensionSplit"]
    m216["Transactions.SalaryOrDividend"]
    m217["Transactions.SupportArrears"]
    m218["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m219["Blueprints.SuperficialLoss"]
    m220["Blueprints.SpouseRepurchase"]
    m221["Blueprints.SiblingAndLateRepurchase"]
    m222["Blueprints.TfsaContribution"]
    m223["Blueprints.HoldcoRepurchase"]
    m224["Blueprints.Crystallization"]
    m225["Blueprints.SaleThroughHoldco"]
    m226["Blueprints.PostMortemPipeline"]
    m227["Blueprints.EstateFreeze"]
    m228["Blueprints.DonatingShares"]
    m229["Blueprints.InvestmentIncomeIntegration"]
    m230["Blueprints.EligibleDesignation"]
    m231["Blueprints.CrystallizationMinimumTax"]
    m232["Blueprints.DebtSwap"]
    m233["Blueprints.AttendantCare"]
    m234["Blueprints.PensionSplit"]
    m235["Blueprints.SalaryOrDividend"]
    m236["Blueprints.SupportArrears"]
    m237["Blueprints.SisterCompanyRepurchase"]
    m238["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m239["Graphs.All"]
  end
  subgraph Root["Root"]
    m240["Canteen"]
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
  m41 --> m195
  m43 --> m196
  m44 --> m196
  m56 --> m196
  m106 --> m196
  m97 --> m196
  m107 --> m196
  m99 --> m196
  m59 --> m196
  m12 --> m197
  m10 --> m197
  m2 --> m197
  m23 --> m198
  m23 --> m199
  m37 --> m200
  m24 --> m201
  m199 --> m201
  m27 --> m201
  m28 --> m201
  m24 --> m202
  m28 --> m202
  m199 --> m202
  m36 --> m203
  m28 --> m203
  m36 --> m204
  m27 --> m204
  m29 --> m204
  m51 --> m205
  m52 --> m205
  m55 --> m205
  m27 --> m205
  m56 --> m206
  m59 --> m206
  m47 --> m207
  m51 --> m207
  m55 --> m207
  m60 --> m208
  m95 --> m208
  m100 --> m209
  m91 --> m210
  m97 --> m210
  m91 --> m211
  m99 --> m211
  m100 --> m212
  m100 --> m213
  m27 --> m213
  m100 --> m214
  m100 --> m215
  m100 --> m216
  m96 --> m216
  m100 --> m217
  m37 --> m218
  m29 --> m218
  m16 --> m219
  m199 --> m219
  m26 --> m219
  m27 --> m219
  m28 --> m219
  m31 --> m219
  m46 --> m219
  m47 --> m219
  m49 --> m219
  m51 --> m219
  m53 --> m219
  m58 --> m219
  m60 --> m219
  m61 --> m219
  m62 --> m219
  m63 --> m219
  m64 --> m219
  m66 --> m219
  m67 --> m219
  m92 --> m219
  m93 --> m219
  m94 --> m219
  m95 --> m219
  m98 --> m219
  m100 --> m219
  m101 --> m219
  m102 --> m219
  m103 --> m219
  m104 --> m219
  m105 --> m219
  m108 --> m219
  m109 --> m219
  m110 --> m219
  m111 --> m219
  m112 --> m219
  m113 --> m219
  m114 --> m219
  m115 --> m219
  m116 --> m219
  m117 --> m219
  m118 --> m219
  m120 --> m219
  m121 --> m219
  m122 --> m219
  m123 --> m219
  m124 --> m219
  m125 --> m219
  m126 --> m219
  m127 --> m219
  m128 --> m219
  m129 --> m219
  m130 --> m219
  m131 --> m219
  m132 --> m219
  m133 --> m219
  m134 --> m219
  m135 --> m219
  m136 --> m219
  m139 --> m219
  m140 --> m219
  m141 --> m219
  m142 --> m219
  m143 --> m219
  m144 --> m219
  m145 --> m219
  m146 --> m219
  m147 --> m219
  m148 --> m219
  m149 --> m219
  m150 --> m219
  m151 --> m219
  m152 --> m219
  m153 --> m219
  m154 --> m219
  m155 --> m219
  m156 --> m219
  m157 --> m219
  m158 --> m219
  m159 --> m219
  m160 --> m219
  m161 --> m219
  m162 --> m219
  m163 --> m219
  m164 --> m219
  m165 --> m219
  m166 --> m219
  m167 --> m219
  m168 --> m219
  m169 --> m219
  m171 --> m219
  m172 --> m219
  m173 --> m219
  m174 --> m219
  m175 --> m219
  m176 --> m219
  m177 --> m219
  m178 --> m219
  m179 --> m219
  m180 --> m219
  m181 --> m219
  m182 --> m219
  m183 --> m219
  m184 --> m219
  m185 --> m219
  m186 --> m219
  m187 --> m219
  m188 --> m219
  m189 --> m219
  m190 --> m219
  m191 --> m219
  m192 --> m219
  m193 --> m219
  m194 --> m219
  m195 --> m219
  m137 --> m219
  m138 --> m219
  m196 --> m219
  m197 --> m219
  m200 --> m219
  m16 --> m220
  m201 --> m220
  m25 --> m220
  m198 --> m220
  m42 --> m220
  m16 --> m221
  m17 --> m221
  m202 --> m221
  m198 --> m221
  m16 --> m222
  m17 --> m222
  m203 --> m222
  m198 --> m222
  m16 --> m223
  m204 --> m223
  m198 --> m223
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
  m16 --> m237
  m218 --> m237
  m219 --> m238
  m220 --> m238
  m221 --> m238
  m222 --> m238
  m223 --> m238
  m237 --> m238
  m224 --> m238
  m225 --> m238
  m226 --> m238
  m227 --> m238
  m228 --> m238
  m229 --> m238
  m230 --> m238
  m231 --> m238
  m232 --> m238
  m233 --> m238
  m234 --> m238
  m235 --> m238
  m236 --> m238
  m22 --> m239
  m21 --> m239
  m198 --> m239
  m26 --> m239
  m201 --> m239
  m202 --> m239
  m203 --> m239
  m204 --> m239
  m31 --> m239
  m197 --> m239
  m46 --> m239
  m47 --> m239
  m49 --> m239
  m53 --> m239
  m61 --> m239
  m63 --> m239
  m98 --> m239
  m101 --> m239
  m102 --> m239
  m103 --> m239
  m104 --> m239
  m105 --> m239
  m108 --> m239
  m109 --> m239
  m110 --> m239
  m111 --> m239
  m112 --> m239
  m113 --> m239
  m114 --> m239
  m115 --> m239
  m116 --> m239
  m117 --> m239
  m118 --> m239
  m120 --> m239
  m121 --> m239
  m122 --> m239
  m123 --> m239
  m124 --> m239
  m125 --> m239
  m126 --> m239
  m127 --> m239
  m128 --> m239
  m129 --> m239
  m130 --> m239
  m131 --> m239
  m132 --> m239
  m133 --> m239
  m134 --> m239
  m135 --> m239
  m136 --> m239
  m137 --> m239
  m138 --> m239
  m139 --> m239
  m140 --> m239
  m141 --> m239
  m142 --> m239
  m143 --> m239
  m144 --> m239
  m145 --> m239
  m146 --> m239
  m147 --> m239
  m148 --> m239
  m149 --> m239
  m150 --> m239
  m151 --> m239
  m152 --> m239
  m153 --> m239
  m154 --> m239
  m155 --> m239
  m156 --> m239
  m157 --> m239
  m158 --> m239
  m159 --> m239
  m160 --> m239
  m161 --> m239
  m162 --> m239
  m163 --> m239
  m164 --> m239
  m165 --> m239
  m166 --> m239
  m167 --> m239
  m168 --> m239
  m169 --> m239
  m171 --> m239
  m172 --> m239
  m173 --> m239
  m174 --> m239
  m175 --> m239
  m176 --> m239
  m177 --> m239
  m178 --> m239
  m179 --> m239
  m180 --> m239
  m181 --> m239
  m182 --> m239
  m183 --> m239
  m184 --> m239
  m185 --> m239
  m186 --> m239
  m187 --> m239
  m188 --> m239
  m189 --> m239
  m190 --> m239
  m191 --> m239
  m192 --> m239
  m193 --> m239
  m194 --> m239
  m195 --> m239
  m196 --> m239
  m213 --> m239
  m66 --> m239
  m92 --> m239
  m93 --> m239
  m218 --> m239
  m205 --> m239
  m206 --> m239
  m208 --> m239
  m18 --> m240
  m20 --> m240
  m238 --> m240
  m239 --> m240
```
