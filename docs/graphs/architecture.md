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
    m215["ITA.S237_3.MandatoryDisclosure"]
    m216["ITA.S95.AffiliateIncomeCharacter"]
    m217["ITA.S85_1.ShareForShare"]
    m218["ITA.S143_3.ExpenditureLimits"]
    m219["ITA.S18.HybridMismatch"]
    m220["ITA.S79.SurrenderSeizure"]
    m221["ITA.S21.CapitalizedInterest"]
    m222["ITA.S87.AmalgamationDeemings"]
    m223["ITA.S88.WindingUpContinuity"]
    m224["ITA.S87.ForeignMerger"]
    m225["ITA.S3.CorporateYear"]
    m226["ITA.S50.BadDebtPersonalUse"]
    m227["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m228["Lemmas.SuperficialLoss"]
    m229["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m230["Transactions.SpouseRepurchase"]
    m231["Transactions.SiblingAndLateRepurchase"]
    m232["Transactions.TfsaContribution"]
    m233["Transactions.HoldcoRepurchase"]
    m234["Transactions.Crystallization"]
    m235["Transactions.SaleThroughHoldco"]
    m236["Transactions.PostMortemPipeline"]
    m237["Transactions.EstateFreeze"]
    m238["Transactions.DonatingShares"]
    m239["Transactions.InvestmentIncomeIntegration"]
    m240["Transactions.EligibleDesignation"]
    m241["Transactions.CrystallizationMinimumTax"]
    m242["Transactions.DebtSwap"]
    m243["Transactions.AttendantCare"]
    m244["Transactions.PensionSplit"]
    m245["Transactions.SalaryOrDividend"]
    m246["Transactions.SupportArrears"]
    m247["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m248["Blueprints.SuperficialLoss"]
    m249["Blueprints.SpouseRepurchase"]
    m250["Blueprints.SiblingAndLateRepurchase"]
    m251["Blueprints.TfsaContribution"]
    m252["Blueprints.HoldcoRepurchase"]
    m253["Blueprints.Crystallization"]
    m254["Blueprints.SaleThroughHoldco"]
    m255["Blueprints.PostMortemPipeline"]
    m256["Blueprints.EstateFreeze"]
    m257["Blueprints.DonatingShares"]
    m258["Blueprints.InvestmentIncomeIntegration"]
    m259["Blueprints.EligibleDesignation"]
    m260["Blueprints.CrystallizationMinimumTax"]
    m261["Blueprints.DebtSwap"]
    m262["Blueprints.AttendantCare"]
    m263["Blueprints.PensionSplit"]
    m264["Blueprints.SalaryOrDividend"]
    m265["Blueprints.SupportArrears"]
    m266["Blueprints.SisterCompanyRepurchase"]
    m267["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m268["Graphs.All"]
  end
  subgraph Root["Root"]
    m269["Canteen"]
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
  m210 --> m215
  m10 --> m216
  m2 --> m216
  m2 --> m217
  m4 --> m217
  m2 --> m218
  m4 --> m218
  m10 --> m219
  m2 --> m219
  m2 --> m220
  m4 --> m220
  m2 --> m221
  m4 --> m221
  m10 --> m222
  m1 --> m222
  m2 --> m222
  m2 --> m223
  m4 --> m223
  m10 --> m224
  m2 --> m224
  m43 --> m225
  m44 --> m225
  m56 --> m225
  m106 --> m225
  m97 --> m225
  m107 --> m225
  m99 --> m225
  m59 --> m225
  m12 --> m226
  m10 --> m226
  m2 --> m226
  m23 --> m227
  m23 --> m228
  m37 --> m229
  m24 --> m230
  m228 --> m230
  m27 --> m230
  m28 --> m230
  m24 --> m231
  m28 --> m231
  m228 --> m231
  m36 --> m232
  m28 --> m232
  m36 --> m233
  m27 --> m233
  m29 --> m233
  m51 --> m234
  m52 --> m234
  m55 --> m234
  m27 --> m234
  m56 --> m235
  m59 --> m235
  m47 --> m236
  m51 --> m236
  m55 --> m236
  m60 --> m237
  m95 --> m237
  m100 --> m238
  m91 --> m239
  m97 --> m239
  m91 --> m240
  m99 --> m240
  m100 --> m241
  m100 --> m242
  m27 --> m242
  m100 --> m243
  m100 --> m244
  m100 --> m245
  m96 --> m245
  m100 --> m246
  m37 --> m247
  m29 --> m247
  m16 --> m248
  m228 --> m248
  m26 --> m248
  m27 --> m248
  m28 --> m248
  m31 --> m248
  m46 --> m248
  m47 --> m248
  m49 --> m248
  m53 --> m248
  m58 --> m248
  m60 --> m248
  m61 --> m248
  m62 --> m248
  m63 --> m248
  m64 --> m248
  m66 --> m248
  m67 --> m248
  m92 --> m248
  m93 --> m248
  m94 --> m248
  m95 --> m248
  m98 --> m248
  m100 --> m248
  m101 --> m248
  m102 --> m248
  m103 --> m248
  m104 --> m248
  m105 --> m248
  m108 --> m248
  m109 --> m248
  m110 --> m248
  m111 --> m248
  m112 --> m248
  m113 --> m248
  m114 --> m248
  m115 --> m248
  m116 --> m248
  m117 --> m248
  m118 --> m248
  m120 --> m248
  m121 --> m248
  m122 --> m248
  m123 --> m248
  m124 --> m248
  m125 --> m248
  m126 --> m248
  m127 --> m248
  m128 --> m248
  m129 --> m248
  m130 --> m248
  m131 --> m248
  m132 --> m248
  m133 --> m248
  m134 --> m248
  m135 --> m248
  m136 --> m248
  m139 --> m248
  m140 --> m248
  m141 --> m248
  m142 --> m248
  m143 --> m248
  m144 --> m248
  m145 --> m248
  m146 --> m248
  m147 --> m248
  m148 --> m248
  m149 --> m248
  m150 --> m248
  m151 --> m248
  m152 --> m248
  m153 --> m248
  m154 --> m248
  m155 --> m248
  m156 --> m248
  m157 --> m248
  m158 --> m248
  m159 --> m248
  m160 --> m248
  m161 --> m248
  m162 --> m248
  m163 --> m248
  m164 --> m248
  m165 --> m248
  m166 --> m248
  m167 --> m248
  m168 --> m248
  m169 --> m248
  m171 --> m248
  m172 --> m248
  m173 --> m248
  m174 --> m248
  m175 --> m248
  m176 --> m248
  m178 --> m248
  m179 --> m248
  m180 --> m248
  m181 --> m248
  m182 --> m248
  m183 --> m248
  m184 --> m248
  m185 --> m248
  m186 --> m248
  m187 --> m248
  m188 --> m248
  m189 --> m248
  m190 --> m248
  m191 --> m248
  m192 --> m248
  m193 --> m248
  m194 --> m248
  m195 --> m248
  m196 --> m248
  m197 --> m248
  m198 --> m248
  m199 --> m248
  m200 --> m248
  m201 --> m248
  m202 --> m248
  m203 --> m248
  m204 --> m248
  m205 --> m248
  m207 --> m248
  m208 --> m248
  m209 --> m248
  m211 --> m248
  m212 --> m248
  m213 --> m248
  m214 --> m248
  m215 --> m248
  m216 --> m248
  m217 --> m248
  m218 --> m248
  m219 --> m248
  m220 --> m248
  m221 --> m248
  m222 --> m248
  m223 --> m248
  m224 --> m248
  m137 --> m248
  m138 --> m248
  m225 --> m248
  m226 --> m248
  m229 --> m248
  m16 --> m249
  m230 --> m249
  m25 --> m249
  m227 --> m249
  m42 --> m249
  m16 --> m250
  m17 --> m250
  m231 --> m250
  m227 --> m250
  m16 --> m251
  m17 --> m251
  m232 --> m251
  m227 --> m251
  m16 --> m252
  m233 --> m252
  m227 --> m252
  m16 --> m253
  m234 --> m253
  m16 --> m254
  m235 --> m254
  m16 --> m255
  m236 --> m255
  m16 --> m256
  m237 --> m256
  m16 --> m257
  m238 --> m257
  m16 --> m258
  m239 --> m258
  m16 --> m259
  m240 --> m259
  m16 --> m260
  m241 --> m260
  m16 --> m261
  m242 --> m261
  m16 --> m262
  m243 --> m262
  m16 --> m263
  m244 --> m263
  m16 --> m264
  m245 --> m264
  m16 --> m265
  m246 --> m265
  m16 --> m266
  m247 --> m266
  m248 --> m267
  m249 --> m267
  m250 --> m267
  m251 --> m267
  m252 --> m267
  m266 --> m267
  m253 --> m267
  m254 --> m267
  m255 --> m267
  m256 --> m267
  m257 --> m267
  m258 --> m267
  m259 --> m267
  m260 --> m267
  m261 --> m267
  m262 --> m267
  m263 --> m267
  m264 --> m267
  m265 --> m267
  m22 --> m268
  m21 --> m268
  m227 --> m268
  m26 --> m268
  m230 --> m268
  m231 --> m268
  m232 --> m268
  m233 --> m268
  m31 --> m268
  m226 --> m268
  m46 --> m268
  m47 --> m268
  m49 --> m268
  m53 --> m268
  m61 --> m268
  m63 --> m268
  m98 --> m268
  m101 --> m268
  m102 --> m268
  m103 --> m268
  m104 --> m268
  m105 --> m268
  m108 --> m268
  m109 --> m268
  m110 --> m268
  m111 --> m268
  m112 --> m268
  m113 --> m268
  m114 --> m268
  m115 --> m268
  m116 --> m268
  m117 --> m268
  m118 --> m268
  m120 --> m268
  m121 --> m268
  m122 --> m268
  m123 --> m268
  m124 --> m268
  m125 --> m268
  m126 --> m268
  m127 --> m268
  m128 --> m268
  m129 --> m268
  m130 --> m268
  m131 --> m268
  m132 --> m268
  m133 --> m268
  m134 --> m268
  m135 --> m268
  m136 --> m268
  m137 --> m268
  m138 --> m268
  m139 --> m268
  m140 --> m268
  m141 --> m268
  m142 --> m268
  m143 --> m268
  m144 --> m268
  m145 --> m268
  m146 --> m268
  m147 --> m268
  m148 --> m268
  m149 --> m268
  m150 --> m268
  m151 --> m268
  m152 --> m268
  m153 --> m268
  m154 --> m268
  m155 --> m268
  m156 --> m268
  m157 --> m268
  m158 --> m268
  m159 --> m268
  m160 --> m268
  m161 --> m268
  m162 --> m268
  m163 --> m268
  m164 --> m268
  m165 --> m268
  m166 --> m268
  m167 --> m268
  m168 --> m268
  m169 --> m268
  m171 --> m268
  m172 --> m268
  m173 --> m268
  m174 --> m268
  m175 --> m268
  m176 --> m268
  m178 --> m268
  m179 --> m268
  m180 --> m268
  m181 --> m268
  m182 --> m268
  m183 --> m268
  m184 --> m268
  m185 --> m268
  m186 --> m268
  m187 --> m268
  m188 --> m268
  m189 --> m268
  m190 --> m268
  m191 --> m268
  m192 --> m268
  m193 --> m268
  m194 --> m268
  m195 --> m268
  m196 --> m268
  m197 --> m268
  m198 --> m268
  m199 --> m268
  m200 --> m268
  m201 --> m268
  m202 --> m268
  m203 --> m268
  m204 --> m268
  m205 --> m268
  m207 --> m268
  m208 --> m268
  m209 --> m268
  m211 --> m268
  m212 --> m268
  m213 --> m268
  m214 --> m268
  m215 --> m268
  m216 --> m268
  m217 --> m268
  m218 --> m268
  m219 --> m268
  m220 --> m268
  m221 --> m268
  m222 --> m268
  m223 --> m268
  m224 --> m268
  m225 --> m268
  m242 --> m268
  m66 --> m268
  m92 --> m268
  m93 --> m268
  m247 --> m268
  m234 --> m268
  m235 --> m268
  m237 --> m268
  m18 --> m269
  m20 --> m269
  m267 --> m269
  m268 --> m269
```
