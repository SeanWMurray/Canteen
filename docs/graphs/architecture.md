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
    m212["ITA.S15.BackToBackLoans"]
    m213["ITA.S13.GovernmentAssistance"]
    m214["ITA.S93.AffiliateShareDisposition"]
    m215["ITA.S3.CorporateYear"]
    m216["ITA.S50.BadDebtPersonalUse"]
    m217["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m218["Lemmas.SuperficialLoss"]
    m219["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m220["Transactions.SpouseRepurchase"]
    m221["Transactions.SiblingAndLateRepurchase"]
    m222["Transactions.TfsaContribution"]
    m223["Transactions.HoldcoRepurchase"]
    m224["Transactions.Crystallization"]
    m225["Transactions.SaleThroughHoldco"]
    m226["Transactions.PostMortemPipeline"]
    m227["Transactions.EstateFreeze"]
    m228["Transactions.DonatingShares"]
    m229["Transactions.InvestmentIncomeIntegration"]
    m230["Transactions.EligibleDesignation"]
    m231["Transactions.CrystallizationMinimumTax"]
    m232["Transactions.DebtSwap"]
    m233["Transactions.AttendantCare"]
    m234["Transactions.PensionSplit"]
    m235["Transactions.SalaryOrDividend"]
    m236["Transactions.SupportArrears"]
    m237["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m238["Blueprints.SuperficialLoss"]
    m239["Blueprints.SpouseRepurchase"]
    m240["Blueprints.SiblingAndLateRepurchase"]
    m241["Blueprints.TfsaContribution"]
    m242["Blueprints.HoldcoRepurchase"]
    m243["Blueprints.Crystallization"]
    m244["Blueprints.SaleThroughHoldco"]
    m245["Blueprints.PostMortemPipeline"]
    m246["Blueprints.EstateFreeze"]
    m247["Blueprints.DonatingShares"]
    m248["Blueprints.InvestmentIncomeIntegration"]
    m249["Blueprints.EligibleDesignation"]
    m250["Blueprints.CrystallizationMinimumTax"]
    m251["Blueprints.DebtSwap"]
    m252["Blueprints.AttendantCare"]
    m253["Blueprints.PensionSplit"]
    m254["Blueprints.SalaryOrDividend"]
    m255["Blueprints.SupportArrears"]
    m256["Blueprints.SisterCompanyRepurchase"]
    m257["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m258["Graphs.All"]
  end
  subgraph Root["Root"]
    m259["Canteen"]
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
  m10 --> m212
  m2 --> m212
  m2 --> m213
  m4 --> m213
  m206 --> m214
  m43 --> m215
  m44 --> m215
  m56 --> m215
  m106 --> m215
  m97 --> m215
  m107 --> m215
  m99 --> m215
  m59 --> m215
  m12 --> m216
  m10 --> m216
  m2 --> m216
  m23 --> m217
  m23 --> m218
  m37 --> m219
  m24 --> m220
  m218 --> m220
  m27 --> m220
  m28 --> m220
  m24 --> m221
  m28 --> m221
  m218 --> m221
  m36 --> m222
  m28 --> m222
  m36 --> m223
  m27 --> m223
  m29 --> m223
  m51 --> m224
  m52 --> m224
  m55 --> m224
  m27 --> m224
  m56 --> m225
  m59 --> m225
  m47 --> m226
  m51 --> m226
  m55 --> m226
  m60 --> m227
  m95 --> m227
  m100 --> m228
  m91 --> m229
  m97 --> m229
  m91 --> m230
  m99 --> m230
  m100 --> m231
  m100 --> m232
  m27 --> m232
  m100 --> m233
  m100 --> m234
  m100 --> m235
  m96 --> m235
  m100 --> m236
  m37 --> m237
  m29 --> m237
  m16 --> m238
  m218 --> m238
  m26 --> m238
  m27 --> m238
  m28 --> m238
  m31 --> m238
  m46 --> m238
  m47 --> m238
  m49 --> m238
  m53 --> m238
  m58 --> m238
  m60 --> m238
  m61 --> m238
  m62 --> m238
  m63 --> m238
  m64 --> m238
  m66 --> m238
  m67 --> m238
  m92 --> m238
  m93 --> m238
  m94 --> m238
  m95 --> m238
  m98 --> m238
  m100 --> m238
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
  m196 --> m238
  m197 --> m238
  m198 --> m238
  m199 --> m238
  m200 --> m238
  m201 --> m238
  m202 --> m238
  m203 --> m238
  m204 --> m238
  m205 --> m238
  m207 --> m238
  m208 --> m238
  m209 --> m238
  m210 --> m238
  m211 --> m238
  m212 --> m238
  m213 --> m238
  m214 --> m238
  m137 --> m238
  m138 --> m238
  m215 --> m238
  m216 --> m238
  m219 --> m238
  m16 --> m239
  m220 --> m239
  m25 --> m239
  m217 --> m239
  m42 --> m239
  m16 --> m240
  m17 --> m240
  m221 --> m240
  m217 --> m240
  m16 --> m241
  m17 --> m241
  m222 --> m241
  m217 --> m241
  m16 --> m242
  m223 --> m242
  m217 --> m242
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
  m16 --> m254
  m235 --> m254
  m16 --> m255
  m236 --> m255
  m16 --> m256
  m237 --> m256
  m238 --> m257
  m239 --> m257
  m240 --> m257
  m241 --> m257
  m242 --> m257
  m256 --> m257
  m243 --> m257
  m244 --> m257
  m245 --> m257
  m246 --> m257
  m247 --> m257
  m248 --> m257
  m249 --> m257
  m250 --> m257
  m251 --> m257
  m252 --> m257
  m253 --> m257
  m254 --> m257
  m255 --> m257
  m22 --> m258
  m21 --> m258
  m217 --> m258
  m26 --> m258
  m220 --> m258
  m221 --> m258
  m222 --> m258
  m223 --> m258
  m31 --> m258
  m216 --> m258
  m46 --> m258
  m47 --> m258
  m49 --> m258
  m53 --> m258
  m61 --> m258
  m63 --> m258
  m98 --> m258
  m101 --> m258
  m102 --> m258
  m103 --> m258
  m104 --> m258
  m105 --> m258
  m108 --> m258
  m109 --> m258
  m110 --> m258
  m111 --> m258
  m112 --> m258
  m113 --> m258
  m114 --> m258
  m115 --> m258
  m116 --> m258
  m117 --> m258
  m118 --> m258
  m120 --> m258
  m121 --> m258
  m122 --> m258
  m123 --> m258
  m124 --> m258
  m125 --> m258
  m126 --> m258
  m127 --> m258
  m128 --> m258
  m129 --> m258
  m130 --> m258
  m131 --> m258
  m132 --> m258
  m133 --> m258
  m134 --> m258
  m135 --> m258
  m136 --> m258
  m137 --> m258
  m138 --> m258
  m139 --> m258
  m140 --> m258
  m141 --> m258
  m142 --> m258
  m143 --> m258
  m144 --> m258
  m145 --> m258
  m146 --> m258
  m147 --> m258
  m148 --> m258
  m149 --> m258
  m150 --> m258
  m151 --> m258
  m152 --> m258
  m153 --> m258
  m154 --> m258
  m155 --> m258
  m156 --> m258
  m157 --> m258
  m158 --> m258
  m159 --> m258
  m160 --> m258
  m161 --> m258
  m162 --> m258
  m163 --> m258
  m164 --> m258
  m165 --> m258
  m166 --> m258
  m167 --> m258
  m168 --> m258
  m169 --> m258
  m171 --> m258
  m172 --> m258
  m173 --> m258
  m174 --> m258
  m175 --> m258
  m176 --> m258
  m178 --> m258
  m179 --> m258
  m180 --> m258
  m181 --> m258
  m182 --> m258
  m183 --> m258
  m184 --> m258
  m185 --> m258
  m186 --> m258
  m187 --> m258
  m188 --> m258
  m189 --> m258
  m190 --> m258
  m191 --> m258
  m192 --> m258
  m193 --> m258
  m194 --> m258
  m195 --> m258
  m196 --> m258
  m197 --> m258
  m198 --> m258
  m199 --> m258
  m200 --> m258
  m201 --> m258
  m202 --> m258
  m203 --> m258
  m204 --> m258
  m205 --> m258
  m207 --> m258
  m208 --> m258
  m209 --> m258
  m210 --> m258
  m211 --> m258
  m212 --> m258
  m213 --> m258
  m214 --> m258
  m215 --> m258
  m232 --> m258
  m66 --> m258
  m92 --> m258
  m93 --> m258
  m237 --> m258
  m224 --> m258
  m225 --> m258
  m227 --> m258
  m18 --> m259
  m20 --> m259
  m257 --> m259
  m258 --> m259
```
