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
    m196["ITA.S96.PartnershipAllocations"]
    m197["ITA.S84_1.IntergenerationalTransfer"]
    m198["ITA.S18.GroupRatio"]
    m199["ITA.S127.ScientificResearch"]
    m200["ITA.S28.CashMethod"]
    m201["ITA.S125_1.ManufacturingProcessing"]
    m202["ITA.S3.CorporateYear"]
    m203["ITA.S50.BadDebtPersonalUse"]
    m204["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m205["Lemmas.SuperficialLoss"]
    m206["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m207["Transactions.SpouseRepurchase"]
    m208["Transactions.SiblingAndLateRepurchase"]
    m209["Transactions.TfsaContribution"]
    m210["Transactions.HoldcoRepurchase"]
    m211["Transactions.Crystallization"]
    m212["Transactions.SaleThroughHoldco"]
    m213["Transactions.PostMortemPipeline"]
    m214["Transactions.EstateFreeze"]
    m215["Transactions.DonatingShares"]
    m216["Transactions.InvestmentIncomeIntegration"]
    m217["Transactions.EligibleDesignation"]
    m218["Transactions.CrystallizationMinimumTax"]
    m219["Transactions.DebtSwap"]
    m220["Transactions.AttendantCare"]
    m221["Transactions.PensionSplit"]
    m222["Transactions.SalaryOrDividend"]
    m223["Transactions.SupportArrears"]
    m224["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m225["Blueprints.SuperficialLoss"]
    m226["Blueprints.SpouseRepurchase"]
    m227["Blueprints.SiblingAndLateRepurchase"]
    m228["Blueprints.TfsaContribution"]
    m229["Blueprints.HoldcoRepurchase"]
    m230["Blueprints.Crystallization"]
    m231["Blueprints.SaleThroughHoldco"]
    m232["Blueprints.PostMortemPipeline"]
    m233["Blueprints.EstateFreeze"]
    m234["Blueprints.DonatingShares"]
    m235["Blueprints.InvestmentIncomeIntegration"]
    m236["Blueprints.EligibleDesignation"]
    m237["Blueprints.CrystallizationMinimumTax"]
    m238["Blueprints.DebtSwap"]
    m239["Blueprints.AttendantCare"]
    m240["Blueprints.PensionSplit"]
    m241["Blueprints.SalaryOrDividend"]
    m242["Blueprints.SupportArrears"]
    m243["Blueprints.SisterCompanyRepurchase"]
    m244["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m245["Graphs.All"]
  end
  subgraph Root["Root"]
    m246["Canteen"]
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
  m2 --> m196
  m10 --> m196
  m51 --> m197
  m177 --> m198
  m2 --> m199
  m4 --> m199
  m2 --> m200
  m4 --> m200
  m96 --> m201
  m43 --> m202
  m44 --> m202
  m56 --> m202
  m106 --> m202
  m97 --> m202
  m107 --> m202
  m99 --> m202
  m59 --> m202
  m12 --> m203
  m10 --> m203
  m2 --> m203
  m23 --> m204
  m23 --> m205
  m37 --> m206
  m24 --> m207
  m205 --> m207
  m27 --> m207
  m28 --> m207
  m24 --> m208
  m28 --> m208
  m205 --> m208
  m36 --> m209
  m28 --> m209
  m36 --> m210
  m27 --> m210
  m29 --> m210
  m51 --> m211
  m52 --> m211
  m55 --> m211
  m27 --> m211
  m56 --> m212
  m59 --> m212
  m47 --> m213
  m51 --> m213
  m55 --> m213
  m60 --> m214
  m95 --> m214
  m100 --> m215
  m91 --> m216
  m97 --> m216
  m91 --> m217
  m99 --> m217
  m100 --> m218
  m100 --> m219
  m27 --> m219
  m100 --> m220
  m100 --> m221
  m100 --> m222
  m96 --> m222
  m100 --> m223
  m37 --> m224
  m29 --> m224
  m16 --> m225
  m205 --> m225
  m26 --> m225
  m27 --> m225
  m28 --> m225
  m31 --> m225
  m46 --> m225
  m47 --> m225
  m49 --> m225
  m53 --> m225
  m58 --> m225
  m60 --> m225
  m61 --> m225
  m62 --> m225
  m63 --> m225
  m64 --> m225
  m66 --> m225
  m67 --> m225
  m92 --> m225
  m93 --> m225
  m94 --> m225
  m95 --> m225
  m98 --> m225
  m100 --> m225
  m101 --> m225
  m102 --> m225
  m103 --> m225
  m104 --> m225
  m105 --> m225
  m108 --> m225
  m109 --> m225
  m110 --> m225
  m111 --> m225
  m112 --> m225
  m113 --> m225
  m114 --> m225
  m115 --> m225
  m116 --> m225
  m117 --> m225
  m118 --> m225
  m120 --> m225
  m121 --> m225
  m122 --> m225
  m123 --> m225
  m124 --> m225
  m125 --> m225
  m126 --> m225
  m127 --> m225
  m128 --> m225
  m129 --> m225
  m130 --> m225
  m131 --> m225
  m132 --> m225
  m133 --> m225
  m134 --> m225
  m135 --> m225
  m136 --> m225
  m139 --> m225
  m140 --> m225
  m141 --> m225
  m142 --> m225
  m143 --> m225
  m144 --> m225
  m145 --> m225
  m146 --> m225
  m147 --> m225
  m148 --> m225
  m149 --> m225
  m150 --> m225
  m151 --> m225
  m152 --> m225
  m153 --> m225
  m154 --> m225
  m155 --> m225
  m156 --> m225
  m157 --> m225
  m158 --> m225
  m159 --> m225
  m160 --> m225
  m161 --> m225
  m162 --> m225
  m163 --> m225
  m164 --> m225
  m165 --> m225
  m166 --> m225
  m167 --> m225
  m168 --> m225
  m169 --> m225
  m171 --> m225
  m172 --> m225
  m173 --> m225
  m174 --> m225
  m175 --> m225
  m176 --> m225
  m178 --> m225
  m179 --> m225
  m180 --> m225
  m181 --> m225
  m182 --> m225
  m183 --> m225
  m184 --> m225
  m185 --> m225
  m186 --> m225
  m187 --> m225
  m188 --> m225
  m189 --> m225
  m190 --> m225
  m191 --> m225
  m192 --> m225
  m193 --> m225
  m194 --> m225
  m195 --> m225
  m196 --> m225
  m197 --> m225
  m198 --> m225
  m199 --> m225
  m200 --> m225
  m201 --> m225
  m137 --> m225
  m138 --> m225
  m202 --> m225
  m203 --> m225
  m206 --> m225
  m16 --> m226
  m207 --> m226
  m25 --> m226
  m204 --> m226
  m42 --> m226
  m16 --> m227
  m17 --> m227
  m208 --> m227
  m204 --> m227
  m16 --> m228
  m17 --> m228
  m209 --> m228
  m204 --> m228
  m16 --> m229
  m210 --> m229
  m204 --> m229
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
  m16 --> m238
  m219 --> m238
  m16 --> m239
  m220 --> m239
  m16 --> m240
  m221 --> m240
  m16 --> m241
  m222 --> m241
  m16 --> m242
  m223 --> m242
  m16 --> m243
  m224 --> m243
  m225 --> m244
  m226 --> m244
  m227 --> m244
  m228 --> m244
  m229 --> m244
  m243 --> m244
  m230 --> m244
  m231 --> m244
  m232 --> m244
  m233 --> m244
  m234 --> m244
  m235 --> m244
  m236 --> m244
  m237 --> m244
  m238 --> m244
  m239 --> m244
  m240 --> m244
  m241 --> m244
  m242 --> m244
  m22 --> m245
  m21 --> m245
  m204 --> m245
  m26 --> m245
  m207 --> m245
  m208 --> m245
  m209 --> m245
  m210 --> m245
  m31 --> m245
  m203 --> m245
  m46 --> m245
  m47 --> m245
  m49 --> m245
  m53 --> m245
  m61 --> m245
  m63 --> m245
  m98 --> m245
  m101 --> m245
  m102 --> m245
  m103 --> m245
  m104 --> m245
  m105 --> m245
  m108 --> m245
  m109 --> m245
  m110 --> m245
  m111 --> m245
  m112 --> m245
  m113 --> m245
  m114 --> m245
  m115 --> m245
  m116 --> m245
  m117 --> m245
  m118 --> m245
  m120 --> m245
  m121 --> m245
  m122 --> m245
  m123 --> m245
  m124 --> m245
  m125 --> m245
  m126 --> m245
  m127 --> m245
  m128 --> m245
  m129 --> m245
  m130 --> m245
  m131 --> m245
  m132 --> m245
  m133 --> m245
  m134 --> m245
  m135 --> m245
  m136 --> m245
  m137 --> m245
  m138 --> m245
  m139 --> m245
  m140 --> m245
  m141 --> m245
  m142 --> m245
  m143 --> m245
  m144 --> m245
  m145 --> m245
  m146 --> m245
  m147 --> m245
  m148 --> m245
  m149 --> m245
  m150 --> m245
  m151 --> m245
  m152 --> m245
  m153 --> m245
  m154 --> m245
  m155 --> m245
  m156 --> m245
  m157 --> m245
  m158 --> m245
  m159 --> m245
  m160 --> m245
  m161 --> m245
  m162 --> m245
  m163 --> m245
  m164 --> m245
  m165 --> m245
  m166 --> m245
  m167 --> m245
  m168 --> m245
  m169 --> m245
  m171 --> m245
  m172 --> m245
  m173 --> m245
  m174 --> m245
  m175 --> m245
  m176 --> m245
  m178 --> m245
  m179 --> m245
  m180 --> m245
  m181 --> m245
  m182 --> m245
  m183 --> m245
  m184 --> m245
  m185 --> m245
  m186 --> m245
  m187 --> m245
  m188 --> m245
  m189 --> m245
  m190 --> m245
  m191 --> m245
  m192 --> m245
  m193 --> m245
  m194 --> m245
  m195 --> m245
  m196 --> m245
  m197 --> m245
  m198 --> m245
  m199 --> m245
  m200 --> m245
  m201 --> m245
  m202 --> m245
  m219 --> m245
  m66 --> m245
  m92 --> m245
  m93 --> m245
  m224 --> m245
  m211 --> m245
  m212 --> m245
  m214 --> m245
  m18 --> m246
  m20 --> m246
  m244 --> m246
  m245 --> m246
```
