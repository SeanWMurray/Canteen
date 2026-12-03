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
    m237["ITA.S3.CorporateYear"]
    m238["ITA.S50.BadDebtPersonalUse"]
    m239["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m240["Lemmas.SuperficialLoss"]
    m241["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m242["Transactions.SpouseRepurchase"]
    m243["Transactions.SiblingAndLateRepurchase"]
    m244["Transactions.TfsaContribution"]
    m245["Transactions.HoldcoRepurchase"]
    m246["Transactions.Crystallization"]
    m247["Transactions.SaleThroughHoldco"]
    m248["Transactions.PostMortemPipeline"]
    m249["Transactions.EstateFreeze"]
    m250["Transactions.DonatingShares"]
    m251["Transactions.InvestmentIncomeIntegration"]
    m252["Transactions.EligibleDesignation"]
    m253["Transactions.CrystallizationMinimumTax"]
    m254["Transactions.DebtSwap"]
    m255["Transactions.AttendantCare"]
    m256["Transactions.PensionSplit"]
    m257["Transactions.SalaryOrDividend"]
    m258["Transactions.SupportArrears"]
    m259["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m260["Blueprints.SuperficialLoss"]
    m261["Blueprints.SpouseRepurchase"]
    m262["Blueprints.SiblingAndLateRepurchase"]
    m263["Blueprints.TfsaContribution"]
    m264["Blueprints.HoldcoRepurchase"]
    m265["Blueprints.Crystallization"]
    m266["Blueprints.SaleThroughHoldco"]
    m267["Blueprints.PostMortemPipeline"]
    m268["Blueprints.EstateFreeze"]
    m269["Blueprints.DonatingShares"]
    m270["Blueprints.InvestmentIncomeIntegration"]
    m271["Blueprints.EligibleDesignation"]
    m272["Blueprints.CrystallizationMinimumTax"]
    m273["Blueprints.DebtSwap"]
    m274["Blueprints.AttendantCare"]
    m275["Blueprints.PensionSplit"]
    m276["Blueprints.SalaryOrDividend"]
    m277["Blueprints.SupportArrears"]
    m278["Blueprints.SisterCompanyRepurchase"]
    m279["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m280["Graphs.All"]
  end
  subgraph Root["Root"]
    m281["Canteen"]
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
  m43 --> m237
  m44 --> m237
  m56 --> m237
  m106 --> m237
  m97 --> m237
  m107 --> m237
  m99 --> m237
  m59 --> m237
  m12 --> m238
  m10 --> m238
  m2 --> m238
  m23 --> m239
  m23 --> m240
  m37 --> m241
  m24 --> m242
  m240 --> m242
  m27 --> m242
  m28 --> m242
  m24 --> m243
  m28 --> m243
  m240 --> m243
  m36 --> m244
  m28 --> m244
  m36 --> m245
  m27 --> m245
  m29 --> m245
  m51 --> m246
  m52 --> m246
  m55 --> m246
  m27 --> m246
  m56 --> m247
  m59 --> m247
  m47 --> m248
  m51 --> m248
  m55 --> m248
  m60 --> m249
  m95 --> m249
  m100 --> m250
  m91 --> m251
  m97 --> m251
  m91 --> m252
  m99 --> m252
  m100 --> m253
  m100 --> m254
  m27 --> m254
  m100 --> m255
  m100 --> m256
  m100 --> m257
  m96 --> m257
  m100 --> m258
  m37 --> m259
  m29 --> m259
  m16 --> m260
  m240 --> m260
  m26 --> m260
  m27 --> m260
  m28 --> m260
  m31 --> m260
  m46 --> m260
  m47 --> m260
  m49 --> m260
  m53 --> m260
  m58 --> m260
  m60 --> m260
  m61 --> m260
  m62 --> m260
  m63 --> m260
  m64 --> m260
  m66 --> m260
  m67 --> m260
  m92 --> m260
  m93 --> m260
  m94 --> m260
  m95 --> m260
  m98 --> m260
  m100 --> m260
  m101 --> m260
  m102 --> m260
  m103 --> m260
  m104 --> m260
  m105 --> m260
  m108 --> m260
  m109 --> m260
  m110 --> m260
  m111 --> m260
  m112 --> m260
  m113 --> m260
  m114 --> m260
  m115 --> m260
  m116 --> m260
  m117 --> m260
  m118 --> m260
  m120 --> m260
  m121 --> m260
  m122 --> m260
  m123 --> m260
  m124 --> m260
  m125 --> m260
  m126 --> m260
  m127 --> m260
  m128 --> m260
  m129 --> m260
  m130 --> m260
  m131 --> m260
  m132 --> m260
  m133 --> m260
  m134 --> m260
  m135 --> m260
  m136 --> m260
  m139 --> m260
  m140 --> m260
  m141 --> m260
  m142 --> m260
  m143 --> m260
  m144 --> m260
  m145 --> m260
  m146 --> m260
  m147 --> m260
  m148 --> m260
  m149 --> m260
  m150 --> m260
  m151 --> m260
  m152 --> m260
  m153 --> m260
  m154 --> m260
  m155 --> m260
  m156 --> m260
  m157 --> m260
  m158 --> m260
  m159 --> m260
  m160 --> m260
  m161 --> m260
  m162 --> m260
  m163 --> m260
  m164 --> m260
  m165 --> m260
  m166 --> m260
  m167 --> m260
  m168 --> m260
  m169 --> m260
  m171 --> m260
  m172 --> m260
  m173 --> m260
  m174 --> m260
  m175 --> m260
  m176 --> m260
  m178 --> m260
  m179 --> m260
  m180 --> m260
  m181 --> m260
  m182 --> m260
  m183 --> m260
  m184 --> m260
  m185 --> m260
  m186 --> m260
  m187 --> m260
  m188 --> m260
  m189 --> m260
  m190 --> m260
  m191 --> m260
  m192 --> m260
  m193 --> m260
  m194 --> m260
  m195 --> m260
  m196 --> m260
  m197 --> m260
  m198 --> m260
  m199 --> m260
  m200 --> m260
  m201 --> m260
  m202 --> m260
  m203 --> m260
  m204 --> m260
  m205 --> m260
  m207 --> m260
  m208 --> m260
  m209 --> m260
  m211 --> m260
  m212 --> m260
  m213 --> m260
  m214 --> m260
  m215 --> m260
  m216 --> m260
  m217 --> m260
  m218 --> m260
  m219 --> m260
  m220 --> m260
  m221 --> m260
  m222 --> m260
  m223 --> m260
  m224 --> m260
  m225 --> m260
  m226 --> m260
  m227 --> m260
  m228 --> m260
  m229 --> m260
  m230 --> m260
  m231 --> m260
  m232 --> m260
  m233 --> m260
  m234 --> m260
  m235 --> m260
  m236 --> m260
  m137 --> m260
  m138 --> m260
  m237 --> m260
  m238 --> m260
  m241 --> m260
  m16 --> m261
  m242 --> m261
  m25 --> m261
  m239 --> m261
  m42 --> m261
  m16 --> m262
  m17 --> m262
  m243 --> m262
  m239 --> m262
  m16 --> m263
  m17 --> m263
  m244 --> m263
  m239 --> m263
  m16 --> m264
  m245 --> m264
  m239 --> m264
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
  m16 --> m276
  m257 --> m276
  m16 --> m277
  m258 --> m277
  m16 --> m278
  m259 --> m278
  m260 --> m279
  m261 --> m279
  m262 --> m279
  m263 --> m279
  m264 --> m279
  m278 --> m279
  m265 --> m279
  m266 --> m279
  m267 --> m279
  m268 --> m279
  m269 --> m279
  m270 --> m279
  m271 --> m279
  m272 --> m279
  m273 --> m279
  m274 --> m279
  m275 --> m279
  m276 --> m279
  m277 --> m279
  m22 --> m280
  m21 --> m280
  m239 --> m280
  m26 --> m280
  m242 --> m280
  m243 --> m280
  m244 --> m280
  m245 --> m280
  m31 --> m280
  m238 --> m280
  m46 --> m280
  m47 --> m280
  m49 --> m280
  m53 --> m280
  m61 --> m280
  m63 --> m280
  m98 --> m280
  m101 --> m280
  m102 --> m280
  m103 --> m280
  m104 --> m280
  m105 --> m280
  m108 --> m280
  m109 --> m280
  m110 --> m280
  m111 --> m280
  m112 --> m280
  m113 --> m280
  m114 --> m280
  m115 --> m280
  m116 --> m280
  m117 --> m280
  m118 --> m280
  m120 --> m280
  m121 --> m280
  m122 --> m280
  m123 --> m280
  m124 --> m280
  m125 --> m280
  m126 --> m280
  m127 --> m280
  m128 --> m280
  m129 --> m280
  m130 --> m280
  m131 --> m280
  m132 --> m280
  m133 --> m280
  m134 --> m280
  m135 --> m280
  m136 --> m280
  m137 --> m280
  m138 --> m280
  m139 --> m280
  m140 --> m280
  m141 --> m280
  m142 --> m280
  m143 --> m280
  m144 --> m280
  m145 --> m280
  m146 --> m280
  m147 --> m280
  m148 --> m280
  m149 --> m280
  m150 --> m280
  m151 --> m280
  m152 --> m280
  m153 --> m280
  m154 --> m280
  m155 --> m280
  m156 --> m280
  m157 --> m280
  m158 --> m280
  m159 --> m280
  m160 --> m280
  m161 --> m280
  m162 --> m280
  m163 --> m280
  m164 --> m280
  m165 --> m280
  m166 --> m280
  m167 --> m280
  m168 --> m280
  m169 --> m280
  m171 --> m280
  m172 --> m280
  m173 --> m280
  m174 --> m280
  m175 --> m280
  m176 --> m280
  m178 --> m280
  m179 --> m280
  m180 --> m280
  m181 --> m280
  m182 --> m280
  m183 --> m280
  m184 --> m280
  m185 --> m280
  m186 --> m280
  m187 --> m280
  m188 --> m280
  m189 --> m280
  m190 --> m280
  m191 --> m280
  m192 --> m280
  m193 --> m280
  m194 --> m280
  m195 --> m280
  m196 --> m280
  m197 --> m280
  m198 --> m280
  m199 --> m280
  m200 --> m280
  m201 --> m280
  m202 --> m280
  m203 --> m280
  m204 --> m280
  m205 --> m280
  m207 --> m280
  m208 --> m280
  m209 --> m280
  m211 --> m280
  m212 --> m280
  m213 --> m280
  m214 --> m280
  m215 --> m280
  m216 --> m280
  m217 --> m280
  m218 --> m280
  m219 --> m280
  m220 --> m280
  m221 --> m280
  m222 --> m280
  m223 --> m280
  m224 --> m280
  m225 --> m280
  m226 --> m280
  m227 --> m280
  m228 --> m280
  m229 --> m280
  m230 --> m280
  m231 --> m280
  m232 --> m280
  m233 --> m280
  m234 --> m280
  m235 --> m280
  m236 --> m280
  m237 --> m280
  m254 --> m280
  m66 --> m280
  m92 --> m280
  m93 --> m280
  m259 --> m280
  m246 --> m280
  m247 --> m280
  m249 --> m280
  m18 --> m281
  m20 --> m281
  m279 --> m281
  m280 --> m281
```
