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
    m225["ITA.S87.AmalgamationPools"]
    m226["ITA.S127.ControlChange"]
    m227["ITA.S18.InventoryLossSuspension"]
    m228["ITA.S125.CcpcStatus"]
    m229["ITA.S3.CorporateYear"]
    m230["ITA.S50.BadDebtPersonalUse"]
    m231["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m232["Lemmas.SuperficialLoss"]
    m233["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m234["Transactions.SpouseRepurchase"]
    m235["Transactions.SiblingAndLateRepurchase"]
    m236["Transactions.TfsaContribution"]
    m237["Transactions.HoldcoRepurchase"]
    m238["Transactions.Crystallization"]
    m239["Transactions.SaleThroughHoldco"]
    m240["Transactions.PostMortemPipeline"]
    m241["Transactions.EstateFreeze"]
    m242["Transactions.DonatingShares"]
    m243["Transactions.InvestmentIncomeIntegration"]
    m244["Transactions.EligibleDesignation"]
    m245["Transactions.CrystallizationMinimumTax"]
    m246["Transactions.DebtSwap"]
    m247["Transactions.AttendantCare"]
    m248["Transactions.PensionSplit"]
    m249["Transactions.SalaryOrDividend"]
    m250["Transactions.SupportArrears"]
    m251["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m252["Blueprints.SuperficialLoss"]
    m253["Blueprints.SpouseRepurchase"]
    m254["Blueprints.SiblingAndLateRepurchase"]
    m255["Blueprints.TfsaContribution"]
    m256["Blueprints.HoldcoRepurchase"]
    m257["Blueprints.Crystallization"]
    m258["Blueprints.SaleThroughHoldco"]
    m259["Blueprints.PostMortemPipeline"]
    m260["Blueprints.EstateFreeze"]
    m261["Blueprints.DonatingShares"]
    m262["Blueprints.InvestmentIncomeIntegration"]
    m263["Blueprints.EligibleDesignation"]
    m264["Blueprints.CrystallizationMinimumTax"]
    m265["Blueprints.DebtSwap"]
    m266["Blueprints.AttendantCare"]
    m267["Blueprints.PensionSplit"]
    m268["Blueprints.SalaryOrDividend"]
    m269["Blueprints.SupportArrears"]
    m270["Blueprints.SisterCompanyRepurchase"]
    m271["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m272["Graphs.All"]
  end
  subgraph Root["Root"]
    m273["Canteen"]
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
  m2 --> m225
  m4 --> m225
  m2 --> m226
  m4 --> m226
  m2 --> m227
  m4 --> m227
  m10 --> m228
  m43 --> m229
  m44 --> m229
  m56 --> m229
  m106 --> m229
  m97 --> m229
  m107 --> m229
  m99 --> m229
  m59 --> m229
  m12 --> m230
  m10 --> m230
  m2 --> m230
  m23 --> m231
  m23 --> m232
  m37 --> m233
  m24 --> m234
  m232 --> m234
  m27 --> m234
  m28 --> m234
  m24 --> m235
  m28 --> m235
  m232 --> m235
  m36 --> m236
  m28 --> m236
  m36 --> m237
  m27 --> m237
  m29 --> m237
  m51 --> m238
  m52 --> m238
  m55 --> m238
  m27 --> m238
  m56 --> m239
  m59 --> m239
  m47 --> m240
  m51 --> m240
  m55 --> m240
  m60 --> m241
  m95 --> m241
  m100 --> m242
  m91 --> m243
  m97 --> m243
  m91 --> m244
  m99 --> m244
  m100 --> m245
  m100 --> m246
  m27 --> m246
  m100 --> m247
  m100 --> m248
  m100 --> m249
  m96 --> m249
  m100 --> m250
  m37 --> m251
  m29 --> m251
  m16 --> m252
  m232 --> m252
  m26 --> m252
  m27 --> m252
  m28 --> m252
  m31 --> m252
  m46 --> m252
  m47 --> m252
  m49 --> m252
  m53 --> m252
  m58 --> m252
  m60 --> m252
  m61 --> m252
  m62 --> m252
  m63 --> m252
  m64 --> m252
  m66 --> m252
  m67 --> m252
  m92 --> m252
  m93 --> m252
  m94 --> m252
  m95 --> m252
  m98 --> m252
  m100 --> m252
  m101 --> m252
  m102 --> m252
  m103 --> m252
  m104 --> m252
  m105 --> m252
  m108 --> m252
  m109 --> m252
  m110 --> m252
  m111 --> m252
  m112 --> m252
  m113 --> m252
  m114 --> m252
  m115 --> m252
  m116 --> m252
  m117 --> m252
  m118 --> m252
  m120 --> m252
  m121 --> m252
  m122 --> m252
  m123 --> m252
  m124 --> m252
  m125 --> m252
  m126 --> m252
  m127 --> m252
  m128 --> m252
  m129 --> m252
  m130 --> m252
  m131 --> m252
  m132 --> m252
  m133 --> m252
  m134 --> m252
  m135 --> m252
  m136 --> m252
  m139 --> m252
  m140 --> m252
  m141 --> m252
  m142 --> m252
  m143 --> m252
  m144 --> m252
  m145 --> m252
  m146 --> m252
  m147 --> m252
  m148 --> m252
  m149 --> m252
  m150 --> m252
  m151 --> m252
  m152 --> m252
  m153 --> m252
  m154 --> m252
  m155 --> m252
  m156 --> m252
  m157 --> m252
  m158 --> m252
  m159 --> m252
  m160 --> m252
  m161 --> m252
  m162 --> m252
  m163 --> m252
  m164 --> m252
  m165 --> m252
  m166 --> m252
  m167 --> m252
  m168 --> m252
  m169 --> m252
  m171 --> m252
  m172 --> m252
  m173 --> m252
  m174 --> m252
  m175 --> m252
  m176 --> m252
  m178 --> m252
  m179 --> m252
  m180 --> m252
  m181 --> m252
  m182 --> m252
  m183 --> m252
  m184 --> m252
  m185 --> m252
  m186 --> m252
  m187 --> m252
  m188 --> m252
  m189 --> m252
  m190 --> m252
  m191 --> m252
  m192 --> m252
  m193 --> m252
  m194 --> m252
  m195 --> m252
  m196 --> m252
  m197 --> m252
  m198 --> m252
  m199 --> m252
  m200 --> m252
  m201 --> m252
  m202 --> m252
  m203 --> m252
  m204 --> m252
  m205 --> m252
  m207 --> m252
  m208 --> m252
  m209 --> m252
  m211 --> m252
  m212 --> m252
  m213 --> m252
  m214 --> m252
  m215 --> m252
  m216 --> m252
  m217 --> m252
  m218 --> m252
  m219 --> m252
  m220 --> m252
  m221 --> m252
  m222 --> m252
  m223 --> m252
  m224 --> m252
  m225 --> m252
  m226 --> m252
  m227 --> m252
  m228 --> m252
  m137 --> m252
  m138 --> m252
  m229 --> m252
  m230 --> m252
  m233 --> m252
  m16 --> m253
  m234 --> m253
  m25 --> m253
  m231 --> m253
  m42 --> m253
  m16 --> m254
  m17 --> m254
  m235 --> m254
  m231 --> m254
  m16 --> m255
  m17 --> m255
  m236 --> m255
  m231 --> m255
  m16 --> m256
  m237 --> m256
  m231 --> m256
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
  m16 --> m267
  m248 --> m267
  m16 --> m268
  m249 --> m268
  m16 --> m269
  m250 --> m269
  m16 --> m270
  m251 --> m270
  m252 --> m271
  m253 --> m271
  m254 --> m271
  m255 --> m271
  m256 --> m271
  m270 --> m271
  m257 --> m271
  m258 --> m271
  m259 --> m271
  m260 --> m271
  m261 --> m271
  m262 --> m271
  m263 --> m271
  m264 --> m271
  m265 --> m271
  m266 --> m271
  m267 --> m271
  m268 --> m271
  m269 --> m271
  m22 --> m272
  m21 --> m272
  m231 --> m272
  m26 --> m272
  m234 --> m272
  m235 --> m272
  m236 --> m272
  m237 --> m272
  m31 --> m272
  m230 --> m272
  m46 --> m272
  m47 --> m272
  m49 --> m272
  m53 --> m272
  m61 --> m272
  m63 --> m272
  m98 --> m272
  m101 --> m272
  m102 --> m272
  m103 --> m272
  m104 --> m272
  m105 --> m272
  m108 --> m272
  m109 --> m272
  m110 --> m272
  m111 --> m272
  m112 --> m272
  m113 --> m272
  m114 --> m272
  m115 --> m272
  m116 --> m272
  m117 --> m272
  m118 --> m272
  m120 --> m272
  m121 --> m272
  m122 --> m272
  m123 --> m272
  m124 --> m272
  m125 --> m272
  m126 --> m272
  m127 --> m272
  m128 --> m272
  m129 --> m272
  m130 --> m272
  m131 --> m272
  m132 --> m272
  m133 --> m272
  m134 --> m272
  m135 --> m272
  m136 --> m272
  m137 --> m272
  m138 --> m272
  m139 --> m272
  m140 --> m272
  m141 --> m272
  m142 --> m272
  m143 --> m272
  m144 --> m272
  m145 --> m272
  m146 --> m272
  m147 --> m272
  m148 --> m272
  m149 --> m272
  m150 --> m272
  m151 --> m272
  m152 --> m272
  m153 --> m272
  m154 --> m272
  m155 --> m272
  m156 --> m272
  m157 --> m272
  m158 --> m272
  m159 --> m272
  m160 --> m272
  m161 --> m272
  m162 --> m272
  m163 --> m272
  m164 --> m272
  m165 --> m272
  m166 --> m272
  m167 --> m272
  m168 --> m272
  m169 --> m272
  m171 --> m272
  m172 --> m272
  m173 --> m272
  m174 --> m272
  m175 --> m272
  m176 --> m272
  m178 --> m272
  m179 --> m272
  m180 --> m272
  m181 --> m272
  m182 --> m272
  m183 --> m272
  m184 --> m272
  m185 --> m272
  m186 --> m272
  m187 --> m272
  m188 --> m272
  m189 --> m272
  m190 --> m272
  m191 --> m272
  m192 --> m272
  m193 --> m272
  m194 --> m272
  m195 --> m272
  m196 --> m272
  m197 --> m272
  m198 --> m272
  m199 --> m272
  m200 --> m272
  m201 --> m272
  m202 --> m272
  m203 --> m272
  m204 --> m272
  m205 --> m272
  m207 --> m272
  m208 --> m272
  m209 --> m272
  m211 --> m272
  m212 --> m272
  m213 --> m272
  m214 --> m272
  m215 --> m272
  m216 --> m272
  m217 --> m272
  m218 --> m272
  m219 --> m272
  m220 --> m272
  m221 --> m272
  m222 --> m272
  m223 --> m272
  m224 --> m272
  m225 --> m272
  m226 --> m272
  m227 --> m272
  m228 --> m272
  m229 --> m272
  m246 --> m272
  m66 --> m272
  m92 --> m272
  m93 --> m272
  m251 --> m272
  m238 --> m272
  m239 --> m272
  m241 --> m272
  m18 --> m273
  m20 --> m273
  m271 --> m273
  m272 --> m273
```
