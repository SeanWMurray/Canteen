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
    m229["ITA.S13.GoodwillClass"]
    m230["ITA.S181.TaxableCapital"]
    m231["ITA.S125.AdjustedInvestmentIncome"]
    m232["ITA.S3.CorporateYear"]
    m233["ITA.S50.BadDebtPersonalUse"]
    m234["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m235["Lemmas.SuperficialLoss"]
    m236["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m237["Transactions.SpouseRepurchase"]
    m238["Transactions.SiblingAndLateRepurchase"]
    m239["Transactions.TfsaContribution"]
    m240["Transactions.HoldcoRepurchase"]
    m241["Transactions.Crystallization"]
    m242["Transactions.SaleThroughHoldco"]
    m243["Transactions.PostMortemPipeline"]
    m244["Transactions.EstateFreeze"]
    m245["Transactions.DonatingShares"]
    m246["Transactions.InvestmentIncomeIntegration"]
    m247["Transactions.EligibleDesignation"]
    m248["Transactions.CrystallizationMinimumTax"]
    m249["Transactions.DebtSwap"]
    m250["Transactions.AttendantCare"]
    m251["Transactions.PensionSplit"]
    m252["Transactions.SalaryOrDividend"]
    m253["Transactions.SupportArrears"]
    m254["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m255["Blueprints.SuperficialLoss"]
    m256["Blueprints.SpouseRepurchase"]
    m257["Blueprints.SiblingAndLateRepurchase"]
    m258["Blueprints.TfsaContribution"]
    m259["Blueprints.HoldcoRepurchase"]
    m260["Blueprints.Crystallization"]
    m261["Blueprints.SaleThroughHoldco"]
    m262["Blueprints.PostMortemPipeline"]
    m263["Blueprints.EstateFreeze"]
    m264["Blueprints.DonatingShares"]
    m265["Blueprints.InvestmentIncomeIntegration"]
    m266["Blueprints.EligibleDesignation"]
    m267["Blueprints.CrystallizationMinimumTax"]
    m268["Blueprints.DebtSwap"]
    m269["Blueprints.AttendantCare"]
    m270["Blueprints.PensionSplit"]
    m271["Blueprints.SalaryOrDividend"]
    m272["Blueprints.SupportArrears"]
    m273["Blueprints.SisterCompanyRepurchase"]
    m274["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m275["Graphs.All"]
  end
  subgraph Root["Root"]
    m276["Canteen"]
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
  m2 --> m229
  m4 --> m229
  m107 --> m230
  m107 --> m231
  m43 --> m232
  m44 --> m232
  m56 --> m232
  m106 --> m232
  m97 --> m232
  m107 --> m232
  m99 --> m232
  m59 --> m232
  m12 --> m233
  m10 --> m233
  m2 --> m233
  m23 --> m234
  m23 --> m235
  m37 --> m236
  m24 --> m237
  m235 --> m237
  m27 --> m237
  m28 --> m237
  m24 --> m238
  m28 --> m238
  m235 --> m238
  m36 --> m239
  m28 --> m239
  m36 --> m240
  m27 --> m240
  m29 --> m240
  m51 --> m241
  m52 --> m241
  m55 --> m241
  m27 --> m241
  m56 --> m242
  m59 --> m242
  m47 --> m243
  m51 --> m243
  m55 --> m243
  m60 --> m244
  m95 --> m244
  m100 --> m245
  m91 --> m246
  m97 --> m246
  m91 --> m247
  m99 --> m247
  m100 --> m248
  m100 --> m249
  m27 --> m249
  m100 --> m250
  m100 --> m251
  m100 --> m252
  m96 --> m252
  m100 --> m253
  m37 --> m254
  m29 --> m254
  m16 --> m255
  m235 --> m255
  m26 --> m255
  m27 --> m255
  m28 --> m255
  m31 --> m255
  m46 --> m255
  m47 --> m255
  m49 --> m255
  m53 --> m255
  m58 --> m255
  m60 --> m255
  m61 --> m255
  m62 --> m255
  m63 --> m255
  m64 --> m255
  m66 --> m255
  m67 --> m255
  m92 --> m255
  m93 --> m255
  m94 --> m255
  m95 --> m255
  m98 --> m255
  m100 --> m255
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
  m207 --> m255
  m208 --> m255
  m209 --> m255
  m211 --> m255
  m212 --> m255
  m213 --> m255
  m214 --> m255
  m215 --> m255
  m216 --> m255
  m217 --> m255
  m218 --> m255
  m219 --> m255
  m220 --> m255
  m221 --> m255
  m222 --> m255
  m223 --> m255
  m224 --> m255
  m225 --> m255
  m226 --> m255
  m227 --> m255
  m228 --> m255
  m229 --> m255
  m230 --> m255
  m231 --> m255
  m137 --> m255
  m138 --> m255
  m232 --> m255
  m233 --> m255
  m236 --> m255
  m16 --> m256
  m237 --> m256
  m25 --> m256
  m234 --> m256
  m42 --> m256
  m16 --> m257
  m17 --> m257
  m238 --> m257
  m234 --> m257
  m16 --> m258
  m17 --> m258
  m239 --> m258
  m234 --> m258
  m16 --> m259
  m240 --> m259
  m234 --> m259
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
  m16 --> m271
  m252 --> m271
  m16 --> m272
  m253 --> m272
  m16 --> m273
  m254 --> m273
  m255 --> m274
  m256 --> m274
  m257 --> m274
  m258 --> m274
  m259 --> m274
  m273 --> m274
  m260 --> m274
  m261 --> m274
  m262 --> m274
  m263 --> m274
  m264 --> m274
  m265 --> m274
  m266 --> m274
  m267 --> m274
  m268 --> m274
  m269 --> m274
  m270 --> m274
  m271 --> m274
  m272 --> m274
  m22 --> m275
  m21 --> m275
  m234 --> m275
  m26 --> m275
  m237 --> m275
  m238 --> m275
  m239 --> m275
  m240 --> m275
  m31 --> m275
  m233 --> m275
  m46 --> m275
  m47 --> m275
  m49 --> m275
  m53 --> m275
  m61 --> m275
  m63 --> m275
  m98 --> m275
  m101 --> m275
  m102 --> m275
  m103 --> m275
  m104 --> m275
  m105 --> m275
  m108 --> m275
  m109 --> m275
  m110 --> m275
  m111 --> m275
  m112 --> m275
  m113 --> m275
  m114 --> m275
  m115 --> m275
  m116 --> m275
  m117 --> m275
  m118 --> m275
  m120 --> m275
  m121 --> m275
  m122 --> m275
  m123 --> m275
  m124 --> m275
  m125 --> m275
  m126 --> m275
  m127 --> m275
  m128 --> m275
  m129 --> m275
  m130 --> m275
  m131 --> m275
  m132 --> m275
  m133 --> m275
  m134 --> m275
  m135 --> m275
  m136 --> m275
  m137 --> m275
  m138 --> m275
  m139 --> m275
  m140 --> m275
  m141 --> m275
  m142 --> m275
  m143 --> m275
  m144 --> m275
  m145 --> m275
  m146 --> m275
  m147 --> m275
  m148 --> m275
  m149 --> m275
  m150 --> m275
  m151 --> m275
  m152 --> m275
  m153 --> m275
  m154 --> m275
  m155 --> m275
  m156 --> m275
  m157 --> m275
  m158 --> m275
  m159 --> m275
  m160 --> m275
  m161 --> m275
  m162 --> m275
  m163 --> m275
  m164 --> m275
  m165 --> m275
  m166 --> m275
  m167 --> m275
  m168 --> m275
  m169 --> m275
  m171 --> m275
  m172 --> m275
  m173 --> m275
  m174 --> m275
  m175 --> m275
  m176 --> m275
  m178 --> m275
  m179 --> m275
  m180 --> m275
  m181 --> m275
  m182 --> m275
  m183 --> m275
  m184 --> m275
  m185 --> m275
  m186 --> m275
  m187 --> m275
  m188 --> m275
  m189 --> m275
  m190 --> m275
  m191 --> m275
  m192 --> m275
  m193 --> m275
  m194 --> m275
  m195 --> m275
  m196 --> m275
  m197 --> m275
  m198 --> m275
  m199 --> m275
  m200 --> m275
  m201 --> m275
  m202 --> m275
  m203 --> m275
  m204 --> m275
  m205 --> m275
  m207 --> m275
  m208 --> m275
  m209 --> m275
  m211 --> m275
  m212 --> m275
  m213 --> m275
  m214 --> m275
  m215 --> m275
  m216 --> m275
  m217 --> m275
  m218 --> m275
  m219 --> m275
  m220 --> m275
  m221 --> m275
  m222 --> m275
  m223 --> m275
  m224 --> m275
  m225 --> m275
  m226 --> m275
  m227 --> m275
  m228 --> m275
  m229 --> m275
  m230 --> m275
  m231 --> m275
  m232 --> m275
  m249 --> m275
  m66 --> m275
  m92 --> m275
  m93 --> m275
  m254 --> m275
  m241 --> m275
  m242 --> m275
  m244 --> m275
  m18 --> m276
  m20 --> m276
  m274 --> m276
  m275 --> m276
```
