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
    m234["ITA.S127_48.CleanHydrogen"]
    m235["ITA.S127_44.CarbonCapture"]
    m236["ITA.S127_491.CleanElectricity"]
    m237["ITA.S127_49.CleanManufacturing"]
    m238["ITA.S3.CorporateYear"]
    m239["ITA.S50.BadDebtPersonalUse"]
    m240["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m241["Lemmas.SuperficialLoss"]
    m242["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m243["Transactions.SpouseRepurchase"]
    m244["Transactions.SiblingAndLateRepurchase"]
    m245["Transactions.TfsaContribution"]
    m246["Transactions.HoldcoRepurchase"]
    m247["Transactions.Crystallization"]
    m248["Transactions.SaleThroughHoldco"]
    m249["Transactions.PostMortemPipeline"]
    m250["Transactions.EstateFreeze"]
    m251["Transactions.DonatingShares"]
    m252["Transactions.InvestmentIncomeIntegration"]
    m253["Transactions.EligibleDesignation"]
    m254["Transactions.CrystallizationMinimumTax"]
    m255["Transactions.DebtSwap"]
    m256["Transactions.AttendantCare"]
    m257["Transactions.PensionSplit"]
    m258["Transactions.SalaryOrDividend"]
    m259["Transactions.SupportArrears"]
    m260["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m261["Blueprints.SuperficialLoss"]
    m262["Blueprints.SpouseRepurchase"]
    m263["Blueprints.SiblingAndLateRepurchase"]
    m264["Blueprints.TfsaContribution"]
    m265["Blueprints.HoldcoRepurchase"]
    m266["Blueprints.Crystallization"]
    m267["Blueprints.SaleThroughHoldco"]
    m268["Blueprints.PostMortemPipeline"]
    m269["Blueprints.EstateFreeze"]
    m270["Blueprints.DonatingShares"]
    m271["Blueprints.InvestmentIncomeIntegration"]
    m272["Blueprints.EligibleDesignation"]
    m273["Blueprints.CrystallizationMinimumTax"]
    m274["Blueprints.DebtSwap"]
    m275["Blueprints.AttendantCare"]
    m276["Blueprints.PensionSplit"]
    m277["Blueprints.SalaryOrDividend"]
    m278["Blueprints.SupportArrears"]
    m279["Blueprints.SisterCompanyRepurchase"]
    m280["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m281["Graphs.All"]
  end
  subgraph Root["Root"]
    m282["Canteen"]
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
  m2 --> m234
  m4 --> m234
  m2 --> m235
  m4 --> m235
  m2 --> m236
  m4 --> m236
  m2 --> m237
  m4 --> m237
  m43 --> m238
  m44 --> m238
  m56 --> m238
  m106 --> m238
  m97 --> m238
  m107 --> m238
  m99 --> m238
  m59 --> m238
  m12 --> m239
  m10 --> m239
  m2 --> m239
  m23 --> m240
  m23 --> m241
  m37 --> m242
  m24 --> m243
  m241 --> m243
  m27 --> m243
  m28 --> m243
  m24 --> m244
  m28 --> m244
  m241 --> m244
  m36 --> m245
  m28 --> m245
  m36 --> m246
  m27 --> m246
  m29 --> m246
  m51 --> m247
  m52 --> m247
  m55 --> m247
  m27 --> m247
  m56 --> m248
  m59 --> m248
  m47 --> m249
  m51 --> m249
  m55 --> m249
  m60 --> m250
  m95 --> m250
  m100 --> m251
  m91 --> m252
  m97 --> m252
  m91 --> m253
  m99 --> m253
  m100 --> m254
  m100 --> m255
  m27 --> m255
  m100 --> m256
  m100 --> m257
  m100 --> m258
  m96 --> m258
  m100 --> m259
  m37 --> m260
  m29 --> m260
  m16 --> m261
  m241 --> m261
  m26 --> m261
  m27 --> m261
  m28 --> m261
  m31 --> m261
  m46 --> m261
  m47 --> m261
  m49 --> m261
  m53 --> m261
  m58 --> m261
  m60 --> m261
  m61 --> m261
  m62 --> m261
  m63 --> m261
  m64 --> m261
  m66 --> m261
  m67 --> m261
  m92 --> m261
  m93 --> m261
  m94 --> m261
  m95 --> m261
  m98 --> m261
  m100 --> m261
  m101 --> m261
  m102 --> m261
  m103 --> m261
  m104 --> m261
  m105 --> m261
  m108 --> m261
  m109 --> m261
  m110 --> m261
  m111 --> m261
  m112 --> m261
  m113 --> m261
  m114 --> m261
  m115 --> m261
  m116 --> m261
  m117 --> m261
  m118 --> m261
  m120 --> m261
  m121 --> m261
  m122 --> m261
  m123 --> m261
  m124 --> m261
  m125 --> m261
  m126 --> m261
  m127 --> m261
  m128 --> m261
  m129 --> m261
  m130 --> m261
  m131 --> m261
  m132 --> m261
  m133 --> m261
  m134 --> m261
  m135 --> m261
  m136 --> m261
  m139 --> m261
  m140 --> m261
  m141 --> m261
  m142 --> m261
  m143 --> m261
  m144 --> m261
  m145 --> m261
  m146 --> m261
  m147 --> m261
  m148 --> m261
  m149 --> m261
  m150 --> m261
  m151 --> m261
  m152 --> m261
  m153 --> m261
  m154 --> m261
  m155 --> m261
  m156 --> m261
  m157 --> m261
  m158 --> m261
  m159 --> m261
  m160 --> m261
  m161 --> m261
  m162 --> m261
  m163 --> m261
  m164 --> m261
  m165 --> m261
  m166 --> m261
  m167 --> m261
  m168 --> m261
  m169 --> m261
  m171 --> m261
  m172 --> m261
  m173 --> m261
  m174 --> m261
  m175 --> m261
  m176 --> m261
  m178 --> m261
  m179 --> m261
  m180 --> m261
  m181 --> m261
  m182 --> m261
  m183 --> m261
  m184 --> m261
  m185 --> m261
  m186 --> m261
  m187 --> m261
  m188 --> m261
  m189 --> m261
  m190 --> m261
  m191 --> m261
  m192 --> m261
  m193 --> m261
  m194 --> m261
  m195 --> m261
  m196 --> m261
  m197 --> m261
  m198 --> m261
  m199 --> m261
  m200 --> m261
  m201 --> m261
  m202 --> m261
  m203 --> m261
  m204 --> m261
  m205 --> m261
  m207 --> m261
  m208 --> m261
  m209 --> m261
  m211 --> m261
  m212 --> m261
  m213 --> m261
  m214 --> m261
  m215 --> m261
  m216 --> m261
  m217 --> m261
  m218 --> m261
  m219 --> m261
  m220 --> m261
  m221 --> m261
  m222 --> m261
  m223 --> m261
  m224 --> m261
  m225 --> m261
  m226 --> m261
  m227 --> m261
  m228 --> m261
  m229 --> m261
  m230 --> m261
  m231 --> m261
  m232 --> m261
  m233 --> m261
  m234 --> m261
  m235 --> m261
  m236 --> m261
  m237 --> m261
  m137 --> m261
  m138 --> m261
  m238 --> m261
  m239 --> m261
  m242 --> m261
  m16 --> m262
  m243 --> m262
  m25 --> m262
  m240 --> m262
  m42 --> m262
  m16 --> m263
  m17 --> m263
  m244 --> m263
  m240 --> m263
  m16 --> m264
  m17 --> m264
  m245 --> m264
  m240 --> m264
  m16 --> m265
  m246 --> m265
  m240 --> m265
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
  m16 --> m276
  m257 --> m276
  m16 --> m277
  m258 --> m277
  m16 --> m278
  m259 --> m278
  m16 --> m279
  m260 --> m279
  m261 --> m280
  m262 --> m280
  m263 --> m280
  m264 --> m280
  m265 --> m280
  m279 --> m280
  m266 --> m280
  m267 --> m280
  m268 --> m280
  m269 --> m280
  m270 --> m280
  m271 --> m280
  m272 --> m280
  m273 --> m280
  m274 --> m280
  m275 --> m280
  m276 --> m280
  m277 --> m280
  m278 --> m280
  m22 --> m281
  m21 --> m281
  m240 --> m281
  m26 --> m281
  m243 --> m281
  m244 --> m281
  m245 --> m281
  m246 --> m281
  m31 --> m281
  m239 --> m281
  m46 --> m281
  m47 --> m281
  m49 --> m281
  m53 --> m281
  m61 --> m281
  m63 --> m281
  m98 --> m281
  m101 --> m281
  m102 --> m281
  m103 --> m281
  m104 --> m281
  m105 --> m281
  m108 --> m281
  m109 --> m281
  m110 --> m281
  m111 --> m281
  m112 --> m281
  m113 --> m281
  m114 --> m281
  m115 --> m281
  m116 --> m281
  m117 --> m281
  m118 --> m281
  m120 --> m281
  m121 --> m281
  m122 --> m281
  m123 --> m281
  m124 --> m281
  m125 --> m281
  m126 --> m281
  m127 --> m281
  m128 --> m281
  m129 --> m281
  m130 --> m281
  m131 --> m281
  m132 --> m281
  m133 --> m281
  m134 --> m281
  m135 --> m281
  m136 --> m281
  m137 --> m281
  m138 --> m281
  m139 --> m281
  m140 --> m281
  m141 --> m281
  m142 --> m281
  m143 --> m281
  m144 --> m281
  m145 --> m281
  m146 --> m281
  m147 --> m281
  m148 --> m281
  m149 --> m281
  m150 --> m281
  m151 --> m281
  m152 --> m281
  m153 --> m281
  m154 --> m281
  m155 --> m281
  m156 --> m281
  m157 --> m281
  m158 --> m281
  m159 --> m281
  m160 --> m281
  m161 --> m281
  m162 --> m281
  m163 --> m281
  m164 --> m281
  m165 --> m281
  m166 --> m281
  m167 --> m281
  m168 --> m281
  m169 --> m281
  m171 --> m281
  m172 --> m281
  m173 --> m281
  m174 --> m281
  m175 --> m281
  m176 --> m281
  m178 --> m281
  m179 --> m281
  m180 --> m281
  m181 --> m281
  m182 --> m281
  m183 --> m281
  m184 --> m281
  m185 --> m281
  m186 --> m281
  m187 --> m281
  m188 --> m281
  m189 --> m281
  m190 --> m281
  m191 --> m281
  m192 --> m281
  m193 --> m281
  m194 --> m281
  m195 --> m281
  m196 --> m281
  m197 --> m281
  m198 --> m281
  m199 --> m281
  m200 --> m281
  m201 --> m281
  m202 --> m281
  m203 --> m281
  m204 --> m281
  m205 --> m281
  m207 --> m281
  m208 --> m281
  m209 --> m281
  m211 --> m281
  m212 --> m281
  m213 --> m281
  m214 --> m281
  m215 --> m281
  m216 --> m281
  m217 --> m281
  m218 --> m281
  m219 --> m281
  m220 --> m281
  m221 --> m281
  m222 --> m281
  m223 --> m281
  m224 --> m281
  m225 --> m281
  m226 --> m281
  m227 --> m281
  m228 --> m281
  m229 --> m281
  m230 --> m281
  m231 --> m281
  m232 --> m281
  m233 --> m281
  m234 --> m281
  m235 --> m281
  m236 --> m281
  m237 --> m281
  m238 --> m281
  m255 --> m281
  m66 --> m281
  m92 --> m281
  m93 --> m281
  m260 --> m281
  m247 --> m281
  m248 --> m281
  m250 --> m281
  m18 --> m282
  m20 --> m282
  m280 --> m282
  m281 --> m282
```
