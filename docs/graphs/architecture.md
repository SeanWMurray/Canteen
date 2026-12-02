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
    m202["ITA.S66.ResourcePools"]
    m203["ITA.S66.FlowThroughShares"]
    m204["ITA.S17.NonResidentDebt"]
    m205["ITA.S212_3.ForeignAffiliateDumping"]
    m206["ITA.S91.ForeignAccrualPropertyIncome"]
    m207["ITA.S126.ForeignTaxCredit"]
    m208["ITA.S247.TransferPricing"]
    m209["ITA.S69.InadequateConsideration"]
    m210["ITA.S245.GeneralAntiAvoidance"]
    m211["ITA.S219.BranchTax"]
    m212["ITA.S3.CorporateYear"]
    m213["ITA.S50.BadDebtPersonalUse"]
    m214["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m215["Lemmas.SuperficialLoss"]
    m216["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m217["Transactions.SpouseRepurchase"]
    m218["Transactions.SiblingAndLateRepurchase"]
    m219["Transactions.TfsaContribution"]
    m220["Transactions.HoldcoRepurchase"]
    m221["Transactions.Crystallization"]
    m222["Transactions.SaleThroughHoldco"]
    m223["Transactions.PostMortemPipeline"]
    m224["Transactions.EstateFreeze"]
    m225["Transactions.DonatingShares"]
    m226["Transactions.InvestmentIncomeIntegration"]
    m227["Transactions.EligibleDesignation"]
    m228["Transactions.CrystallizationMinimumTax"]
    m229["Transactions.DebtSwap"]
    m230["Transactions.AttendantCare"]
    m231["Transactions.PensionSplit"]
    m232["Transactions.SalaryOrDividend"]
    m233["Transactions.SupportArrears"]
    m234["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m235["Blueprints.SuperficialLoss"]
    m236["Blueprints.SpouseRepurchase"]
    m237["Blueprints.SiblingAndLateRepurchase"]
    m238["Blueprints.TfsaContribution"]
    m239["Blueprints.HoldcoRepurchase"]
    m240["Blueprints.Crystallization"]
    m241["Blueprints.SaleThroughHoldco"]
    m242["Blueprints.PostMortemPipeline"]
    m243["Blueprints.EstateFreeze"]
    m244["Blueprints.DonatingShares"]
    m245["Blueprints.InvestmentIncomeIntegration"]
    m246["Blueprints.EligibleDesignation"]
    m247["Blueprints.CrystallizationMinimumTax"]
    m248["Blueprints.DebtSwap"]
    m249["Blueprints.AttendantCare"]
    m250["Blueprints.PensionSplit"]
    m251["Blueprints.SalaryOrDividend"]
    m252["Blueprints.SupportArrears"]
    m253["Blueprints.SisterCompanyRepurchase"]
    m254["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m255["Graphs.All"]
  end
  subgraph Root["Root"]
    m256["Canteen"]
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
  m2 --> m202
  m4 --> m202
  m2 --> m203
  m4 --> m203
  m10 --> m204
  m2 --> m204
  m10 --> m205
  m2 --> m205
  m2 --> m206
  m4 --> m206
  m2 --> m207
  m4 --> m207
  m10 --> m208
  m2 --> m208
  m10 --> m209
  m2 --> m209
  m10 --> m210
  m2 --> m210
  m2 --> m211
  m4 --> m211
  m43 --> m212
  m44 --> m212
  m56 --> m212
  m106 --> m212
  m97 --> m212
  m107 --> m212
  m99 --> m212
  m59 --> m212
  m12 --> m213
  m10 --> m213
  m2 --> m213
  m23 --> m214
  m23 --> m215
  m37 --> m216
  m24 --> m217
  m215 --> m217
  m27 --> m217
  m28 --> m217
  m24 --> m218
  m28 --> m218
  m215 --> m218
  m36 --> m219
  m28 --> m219
  m36 --> m220
  m27 --> m220
  m29 --> m220
  m51 --> m221
  m52 --> m221
  m55 --> m221
  m27 --> m221
  m56 --> m222
  m59 --> m222
  m47 --> m223
  m51 --> m223
  m55 --> m223
  m60 --> m224
  m95 --> m224
  m100 --> m225
  m91 --> m226
  m97 --> m226
  m91 --> m227
  m99 --> m227
  m100 --> m228
  m100 --> m229
  m27 --> m229
  m100 --> m230
  m100 --> m231
  m100 --> m232
  m96 --> m232
  m100 --> m233
  m37 --> m234
  m29 --> m234
  m16 --> m235
  m215 --> m235
  m26 --> m235
  m27 --> m235
  m28 --> m235
  m31 --> m235
  m46 --> m235
  m47 --> m235
  m49 --> m235
  m53 --> m235
  m58 --> m235
  m60 --> m235
  m61 --> m235
  m62 --> m235
  m63 --> m235
  m64 --> m235
  m66 --> m235
  m67 --> m235
  m92 --> m235
  m93 --> m235
  m94 --> m235
  m95 --> m235
  m98 --> m235
  m100 --> m235
  m101 --> m235
  m102 --> m235
  m103 --> m235
  m104 --> m235
  m105 --> m235
  m108 --> m235
  m109 --> m235
  m110 --> m235
  m111 --> m235
  m112 --> m235
  m113 --> m235
  m114 --> m235
  m115 --> m235
  m116 --> m235
  m117 --> m235
  m118 --> m235
  m120 --> m235
  m121 --> m235
  m122 --> m235
  m123 --> m235
  m124 --> m235
  m125 --> m235
  m126 --> m235
  m127 --> m235
  m128 --> m235
  m129 --> m235
  m130 --> m235
  m131 --> m235
  m132 --> m235
  m133 --> m235
  m134 --> m235
  m135 --> m235
  m136 --> m235
  m139 --> m235
  m140 --> m235
  m141 --> m235
  m142 --> m235
  m143 --> m235
  m144 --> m235
  m145 --> m235
  m146 --> m235
  m147 --> m235
  m148 --> m235
  m149 --> m235
  m150 --> m235
  m151 --> m235
  m152 --> m235
  m153 --> m235
  m154 --> m235
  m155 --> m235
  m156 --> m235
  m157 --> m235
  m158 --> m235
  m159 --> m235
  m160 --> m235
  m161 --> m235
  m162 --> m235
  m163 --> m235
  m164 --> m235
  m165 --> m235
  m166 --> m235
  m167 --> m235
  m168 --> m235
  m169 --> m235
  m171 --> m235
  m172 --> m235
  m173 --> m235
  m174 --> m235
  m175 --> m235
  m176 --> m235
  m178 --> m235
  m179 --> m235
  m180 --> m235
  m181 --> m235
  m182 --> m235
  m183 --> m235
  m184 --> m235
  m185 --> m235
  m186 --> m235
  m187 --> m235
  m188 --> m235
  m189 --> m235
  m190 --> m235
  m191 --> m235
  m192 --> m235
  m193 --> m235
  m194 --> m235
  m195 --> m235
  m196 --> m235
  m197 --> m235
  m198 --> m235
  m199 --> m235
  m200 --> m235
  m201 --> m235
  m202 --> m235
  m203 --> m235
  m204 --> m235
  m205 --> m235
  m206 --> m235
  m207 --> m235
  m208 --> m235
  m209 --> m235
  m210 --> m235
  m211 --> m235
  m137 --> m235
  m138 --> m235
  m212 --> m235
  m213 --> m235
  m216 --> m235
  m16 --> m236
  m217 --> m236
  m25 --> m236
  m214 --> m236
  m42 --> m236
  m16 --> m237
  m17 --> m237
  m218 --> m237
  m214 --> m237
  m16 --> m238
  m17 --> m238
  m219 --> m238
  m214 --> m238
  m16 --> m239
  m220 --> m239
  m214 --> m239
  m16 --> m240
  m221 --> m240
  m16 --> m241
  m222 --> m241
  m16 --> m242
  m223 --> m242
  m16 --> m243
  m224 --> m243
  m16 --> m244
  m225 --> m244
  m16 --> m245
  m226 --> m245
  m16 --> m246
  m227 --> m246
  m16 --> m247
  m228 --> m247
  m16 --> m248
  m229 --> m248
  m16 --> m249
  m230 --> m249
  m16 --> m250
  m231 --> m250
  m16 --> m251
  m232 --> m251
  m16 --> m252
  m233 --> m252
  m16 --> m253
  m234 --> m253
  m235 --> m254
  m236 --> m254
  m237 --> m254
  m238 --> m254
  m239 --> m254
  m253 --> m254
  m240 --> m254
  m241 --> m254
  m242 --> m254
  m243 --> m254
  m244 --> m254
  m245 --> m254
  m246 --> m254
  m247 --> m254
  m248 --> m254
  m249 --> m254
  m250 --> m254
  m251 --> m254
  m252 --> m254
  m22 --> m255
  m21 --> m255
  m214 --> m255
  m26 --> m255
  m217 --> m255
  m218 --> m255
  m219 --> m255
  m220 --> m255
  m31 --> m255
  m213 --> m255
  m46 --> m255
  m47 --> m255
  m49 --> m255
  m53 --> m255
  m61 --> m255
  m63 --> m255
  m98 --> m255
  m101 --> m255
  m102 --> m255
  m103 --> m255
  m104 --> m255
  m105 --> m255
  m108 --> m255
  m109 --> m255
  m110 --> m255
  m111 --> m255
  m112 --> m255
  m113 --> m255
  m114 --> m255
  m115 --> m255
  m116 --> m255
  m117 --> m255
  m118 --> m255
  m120 --> m255
  m121 --> m255
  m122 --> m255
  m123 --> m255
  m124 --> m255
  m125 --> m255
  m126 --> m255
  m127 --> m255
  m128 --> m255
  m129 --> m255
  m130 --> m255
  m131 --> m255
  m132 --> m255
  m133 --> m255
  m134 --> m255
  m135 --> m255
  m136 --> m255
  m137 --> m255
  m138 --> m255
  m139 --> m255
  m140 --> m255
  m141 --> m255
  m142 --> m255
  m143 --> m255
  m144 --> m255
  m145 --> m255
  m146 --> m255
  m147 --> m255
  m148 --> m255
  m149 --> m255
  m150 --> m255
  m151 --> m255
  m152 --> m255
  m153 --> m255
  m154 --> m255
  m155 --> m255
  m156 --> m255
  m157 --> m255
  m158 --> m255
  m159 --> m255
  m160 --> m255
  m161 --> m255
  m162 --> m255
  m163 --> m255
  m164 --> m255
  m165 --> m255
  m166 --> m255
  m167 --> m255
  m168 --> m255
  m169 --> m255
  m171 --> m255
  m172 --> m255
  m173 --> m255
  m174 --> m255
  m175 --> m255
  m176 --> m255
  m178 --> m255
  m179 --> m255
  m180 --> m255
  m181 --> m255
  m182 --> m255
  m183 --> m255
  m184 --> m255
  m185 --> m255
  m186 --> m255
  m187 --> m255
  m188 --> m255
  m189 --> m255
  m190 --> m255
  m191 --> m255
  m192 --> m255
  m193 --> m255
  m194 --> m255
  m195 --> m255
  m196 --> m255
  m197 --> m255
  m198 --> m255
  m199 --> m255
  m200 --> m255
  m201 --> m255
  m202 --> m255
  m203 --> m255
  m204 --> m255
  m205 --> m255
  m206 --> m255
  m207 --> m255
  m208 --> m255
  m209 --> m255
  m210 --> m255
  m211 --> m255
  m212 --> m255
  m229 --> m255
  m66 --> m255
  m92 --> m255
  m93 --> m255
  m234 --> m255
  m221 --> m255
  m222 --> m255
  m224 --> m255
  m18 --> m256
  m20 --> m256
  m254 --> m256
  m255 --> m256
```
