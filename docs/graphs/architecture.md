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
    m232["ITA.S125_4.FilmCredits"]
    m233["ITA.S127_45.CleanTechnology"]
    m234["ITA.S3.CorporateYear"]
    m235["ITA.S50.BadDebtPersonalUse"]
    m236["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m237["Lemmas.SuperficialLoss"]
    m238["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m239["Transactions.SpouseRepurchase"]
    m240["Transactions.SiblingAndLateRepurchase"]
    m241["Transactions.TfsaContribution"]
    m242["Transactions.HoldcoRepurchase"]
    m243["Transactions.Crystallization"]
    m244["Transactions.SaleThroughHoldco"]
    m245["Transactions.PostMortemPipeline"]
    m246["Transactions.EstateFreeze"]
    m247["Transactions.DonatingShares"]
    m248["Transactions.InvestmentIncomeIntegration"]
    m249["Transactions.EligibleDesignation"]
    m250["Transactions.CrystallizationMinimumTax"]
    m251["Transactions.DebtSwap"]
    m252["Transactions.AttendantCare"]
    m253["Transactions.PensionSplit"]
    m254["Transactions.SalaryOrDividend"]
    m255["Transactions.SupportArrears"]
    m256["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m257["Blueprints.SuperficialLoss"]
    m258["Blueprints.SpouseRepurchase"]
    m259["Blueprints.SiblingAndLateRepurchase"]
    m260["Blueprints.TfsaContribution"]
    m261["Blueprints.HoldcoRepurchase"]
    m262["Blueprints.Crystallization"]
    m263["Blueprints.SaleThroughHoldco"]
    m264["Blueprints.PostMortemPipeline"]
    m265["Blueprints.EstateFreeze"]
    m266["Blueprints.DonatingShares"]
    m267["Blueprints.InvestmentIncomeIntegration"]
    m268["Blueprints.EligibleDesignation"]
    m269["Blueprints.CrystallizationMinimumTax"]
    m270["Blueprints.DebtSwap"]
    m271["Blueprints.AttendantCare"]
    m272["Blueprints.PensionSplit"]
    m273["Blueprints.SalaryOrDividend"]
    m274["Blueprints.SupportArrears"]
    m275["Blueprints.SisterCompanyRepurchase"]
    m276["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m277["Graphs.All"]
  end
  subgraph Root["Root"]
    m278["Canteen"]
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
  m2 --> m232
  m4 --> m232
  m2 --> m233
  m4 --> m233
  m43 --> m234
  m44 --> m234
  m56 --> m234
  m106 --> m234
  m97 --> m234
  m107 --> m234
  m99 --> m234
  m59 --> m234
  m12 --> m235
  m10 --> m235
  m2 --> m235
  m23 --> m236
  m23 --> m237
  m37 --> m238
  m24 --> m239
  m237 --> m239
  m27 --> m239
  m28 --> m239
  m24 --> m240
  m28 --> m240
  m237 --> m240
  m36 --> m241
  m28 --> m241
  m36 --> m242
  m27 --> m242
  m29 --> m242
  m51 --> m243
  m52 --> m243
  m55 --> m243
  m27 --> m243
  m56 --> m244
  m59 --> m244
  m47 --> m245
  m51 --> m245
  m55 --> m245
  m60 --> m246
  m95 --> m246
  m100 --> m247
  m91 --> m248
  m97 --> m248
  m91 --> m249
  m99 --> m249
  m100 --> m250
  m100 --> m251
  m27 --> m251
  m100 --> m252
  m100 --> m253
  m100 --> m254
  m96 --> m254
  m100 --> m255
  m37 --> m256
  m29 --> m256
  m16 --> m257
  m237 --> m257
  m26 --> m257
  m27 --> m257
  m28 --> m257
  m31 --> m257
  m46 --> m257
  m47 --> m257
  m49 --> m257
  m53 --> m257
  m58 --> m257
  m60 --> m257
  m61 --> m257
  m62 --> m257
  m63 --> m257
  m64 --> m257
  m66 --> m257
  m67 --> m257
  m92 --> m257
  m93 --> m257
  m94 --> m257
  m95 --> m257
  m98 --> m257
  m100 --> m257
  m101 --> m257
  m102 --> m257
  m103 --> m257
  m104 --> m257
  m105 --> m257
  m108 --> m257
  m109 --> m257
  m110 --> m257
  m111 --> m257
  m112 --> m257
  m113 --> m257
  m114 --> m257
  m115 --> m257
  m116 --> m257
  m117 --> m257
  m118 --> m257
  m120 --> m257
  m121 --> m257
  m122 --> m257
  m123 --> m257
  m124 --> m257
  m125 --> m257
  m126 --> m257
  m127 --> m257
  m128 --> m257
  m129 --> m257
  m130 --> m257
  m131 --> m257
  m132 --> m257
  m133 --> m257
  m134 --> m257
  m135 --> m257
  m136 --> m257
  m139 --> m257
  m140 --> m257
  m141 --> m257
  m142 --> m257
  m143 --> m257
  m144 --> m257
  m145 --> m257
  m146 --> m257
  m147 --> m257
  m148 --> m257
  m149 --> m257
  m150 --> m257
  m151 --> m257
  m152 --> m257
  m153 --> m257
  m154 --> m257
  m155 --> m257
  m156 --> m257
  m157 --> m257
  m158 --> m257
  m159 --> m257
  m160 --> m257
  m161 --> m257
  m162 --> m257
  m163 --> m257
  m164 --> m257
  m165 --> m257
  m166 --> m257
  m167 --> m257
  m168 --> m257
  m169 --> m257
  m171 --> m257
  m172 --> m257
  m173 --> m257
  m174 --> m257
  m175 --> m257
  m176 --> m257
  m178 --> m257
  m179 --> m257
  m180 --> m257
  m181 --> m257
  m182 --> m257
  m183 --> m257
  m184 --> m257
  m185 --> m257
  m186 --> m257
  m187 --> m257
  m188 --> m257
  m189 --> m257
  m190 --> m257
  m191 --> m257
  m192 --> m257
  m193 --> m257
  m194 --> m257
  m195 --> m257
  m196 --> m257
  m197 --> m257
  m198 --> m257
  m199 --> m257
  m200 --> m257
  m201 --> m257
  m202 --> m257
  m203 --> m257
  m204 --> m257
  m205 --> m257
  m207 --> m257
  m208 --> m257
  m209 --> m257
  m211 --> m257
  m212 --> m257
  m213 --> m257
  m214 --> m257
  m215 --> m257
  m216 --> m257
  m217 --> m257
  m218 --> m257
  m219 --> m257
  m220 --> m257
  m221 --> m257
  m222 --> m257
  m223 --> m257
  m224 --> m257
  m225 --> m257
  m226 --> m257
  m227 --> m257
  m228 --> m257
  m229 --> m257
  m230 --> m257
  m231 --> m257
  m232 --> m257
  m233 --> m257
  m137 --> m257
  m138 --> m257
  m234 --> m257
  m235 --> m257
  m238 --> m257
  m16 --> m258
  m239 --> m258
  m25 --> m258
  m236 --> m258
  m42 --> m258
  m16 --> m259
  m17 --> m259
  m240 --> m259
  m236 --> m259
  m16 --> m260
  m17 --> m260
  m241 --> m260
  m236 --> m260
  m16 --> m261
  m242 --> m261
  m236 --> m261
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
  m16 --> m274
  m255 --> m274
  m16 --> m275
  m256 --> m275
  m257 --> m276
  m258 --> m276
  m259 --> m276
  m260 --> m276
  m261 --> m276
  m275 --> m276
  m262 --> m276
  m263 --> m276
  m264 --> m276
  m265 --> m276
  m266 --> m276
  m267 --> m276
  m268 --> m276
  m269 --> m276
  m270 --> m276
  m271 --> m276
  m272 --> m276
  m273 --> m276
  m274 --> m276
  m22 --> m277
  m21 --> m277
  m236 --> m277
  m26 --> m277
  m239 --> m277
  m240 --> m277
  m241 --> m277
  m242 --> m277
  m31 --> m277
  m235 --> m277
  m46 --> m277
  m47 --> m277
  m49 --> m277
  m53 --> m277
  m61 --> m277
  m63 --> m277
  m98 --> m277
  m101 --> m277
  m102 --> m277
  m103 --> m277
  m104 --> m277
  m105 --> m277
  m108 --> m277
  m109 --> m277
  m110 --> m277
  m111 --> m277
  m112 --> m277
  m113 --> m277
  m114 --> m277
  m115 --> m277
  m116 --> m277
  m117 --> m277
  m118 --> m277
  m120 --> m277
  m121 --> m277
  m122 --> m277
  m123 --> m277
  m124 --> m277
  m125 --> m277
  m126 --> m277
  m127 --> m277
  m128 --> m277
  m129 --> m277
  m130 --> m277
  m131 --> m277
  m132 --> m277
  m133 --> m277
  m134 --> m277
  m135 --> m277
  m136 --> m277
  m137 --> m277
  m138 --> m277
  m139 --> m277
  m140 --> m277
  m141 --> m277
  m142 --> m277
  m143 --> m277
  m144 --> m277
  m145 --> m277
  m146 --> m277
  m147 --> m277
  m148 --> m277
  m149 --> m277
  m150 --> m277
  m151 --> m277
  m152 --> m277
  m153 --> m277
  m154 --> m277
  m155 --> m277
  m156 --> m277
  m157 --> m277
  m158 --> m277
  m159 --> m277
  m160 --> m277
  m161 --> m277
  m162 --> m277
  m163 --> m277
  m164 --> m277
  m165 --> m277
  m166 --> m277
  m167 --> m277
  m168 --> m277
  m169 --> m277
  m171 --> m277
  m172 --> m277
  m173 --> m277
  m174 --> m277
  m175 --> m277
  m176 --> m277
  m178 --> m277
  m179 --> m277
  m180 --> m277
  m181 --> m277
  m182 --> m277
  m183 --> m277
  m184 --> m277
  m185 --> m277
  m186 --> m277
  m187 --> m277
  m188 --> m277
  m189 --> m277
  m190 --> m277
  m191 --> m277
  m192 --> m277
  m193 --> m277
  m194 --> m277
  m195 --> m277
  m196 --> m277
  m197 --> m277
  m198 --> m277
  m199 --> m277
  m200 --> m277
  m201 --> m277
  m202 --> m277
  m203 --> m277
  m204 --> m277
  m205 --> m277
  m207 --> m277
  m208 --> m277
  m209 --> m277
  m211 --> m277
  m212 --> m277
  m213 --> m277
  m214 --> m277
  m215 --> m277
  m216 --> m277
  m217 --> m277
  m218 --> m277
  m219 --> m277
  m220 --> m277
  m221 --> m277
  m222 --> m277
  m223 --> m277
  m224 --> m277
  m225 --> m277
  m226 --> m277
  m227 --> m277
  m228 --> m277
  m229 --> m277
  m230 --> m277
  m231 --> m277
  m232 --> m277
  m233 --> m277
  m234 --> m277
  m251 --> m277
  m66 --> m277
  m92 --> m277
  m93 --> m277
  m256 --> m277
  m243 --> m277
  m244 --> m277
  m246 --> m277
  m18 --> m278
  m20 --> m278
  m276 --> m278
  m277 --> m278
```
