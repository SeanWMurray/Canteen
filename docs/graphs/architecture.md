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
    m238["ITA.S127.CreditCarryover"]
    m239["ITA.S127.InvestmentCredits"]
    m240["ITA.S66.ForeignResource"]
    m241["ITA.S66.SuccessorPools"]
    m242["ITA.S13.ImmediateExpensing"]
    m243["ITA.S13.RentalPropertyCca"]
    m244["ITA.S13.LeasingPropertyCca"]
    m245["ITA.S125.BusinessCharacter"]
    m246["ITA.S90.UpstreamLoans"]
    m247["ITA.S78.UnpaidAmounts"]
    m248["ITA.S249.DeemedYearEnd"]
    m249["ITA.S3.CorporateYear"]
    m250["ITA.S50.BadDebtPersonalUse"]
    m251["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m252["Lemmas.SuperficialLoss"]
    m253["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m254["Transactions.SpouseRepurchase"]
    m255["Transactions.SiblingAndLateRepurchase"]
    m256["Transactions.TfsaContribution"]
    m257["Transactions.HoldcoRepurchase"]
    m258["Transactions.Crystallization"]
    m259["Transactions.SaleThroughHoldco"]
    m260["Transactions.PostMortemPipeline"]
    m261["Transactions.EstateFreeze"]
    m262["Transactions.DonatingShares"]
    m263["Transactions.InvestmentIncomeIntegration"]
    m264["Transactions.EligibleDesignation"]
    m265["Transactions.CrystallizationMinimumTax"]
    m266["Transactions.DebtSwap"]
    m267["Transactions.AttendantCare"]
    m268["Transactions.PensionSplit"]
    m269["Transactions.SalaryOrDividend"]
    m270["Transactions.SupportArrears"]
    m271["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m272["Blueprints.SuperficialLoss"]
    m273["Blueprints.SpouseRepurchase"]
    m274["Blueprints.SiblingAndLateRepurchase"]
    m275["Blueprints.TfsaContribution"]
    m276["Blueprints.HoldcoRepurchase"]
    m277["Blueprints.Crystallization"]
    m278["Blueprints.SaleThroughHoldco"]
    m279["Blueprints.PostMortemPipeline"]
    m280["Blueprints.EstateFreeze"]
    m281["Blueprints.DonatingShares"]
    m282["Blueprints.InvestmentIncomeIntegration"]
    m283["Blueprints.EligibleDesignation"]
    m284["Blueprints.CrystallizationMinimumTax"]
    m285["Blueprints.DebtSwap"]
    m286["Blueprints.AttendantCare"]
    m287["Blueprints.PensionSplit"]
    m288["Blueprints.SalaryOrDividend"]
    m289["Blueprints.SupportArrears"]
    m290["Blueprints.SisterCompanyRepurchase"]
    m291["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m292["Graphs.All"]
  end
  subgraph Root["Root"]
    m293["Canteen"]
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
  m2 --> m238
  m4 --> m238
  m2 --> m239
  m4 --> m239
  m2 --> m240
  m4 --> m240
  m2 --> m241
  m4 --> m241
  m2 --> m242
  m4 --> m242
  m2 --> m243
  m4 --> m243
  m2 --> m244
  m4 --> m244
  m10 --> m245
  m2 --> m245
  m10 --> m246
  m2 --> m246
  m2 --> m247
  m4 --> m247
  m2 --> m248
  m4 --> m248
  m43 --> m249
  m44 --> m249
  m56 --> m249
  m106 --> m249
  m97 --> m249
  m107 --> m249
  m99 --> m249
  m59 --> m249
  m12 --> m250
  m10 --> m250
  m2 --> m250
  m23 --> m251
  m23 --> m252
  m37 --> m253
  m24 --> m254
  m252 --> m254
  m27 --> m254
  m28 --> m254
  m24 --> m255
  m28 --> m255
  m252 --> m255
  m36 --> m256
  m28 --> m256
  m36 --> m257
  m27 --> m257
  m29 --> m257
  m51 --> m258
  m52 --> m258
  m55 --> m258
  m27 --> m258
  m56 --> m259
  m59 --> m259
  m47 --> m260
  m51 --> m260
  m55 --> m260
  m60 --> m261
  m95 --> m261
  m100 --> m262
  m91 --> m263
  m97 --> m263
  m91 --> m264
  m99 --> m264
  m100 --> m265
  m100 --> m266
  m27 --> m266
  m100 --> m267
  m100 --> m268
  m100 --> m269
  m96 --> m269
  m100 --> m270
  m37 --> m271
  m29 --> m271
  m16 --> m272
  m252 --> m272
  m26 --> m272
  m27 --> m272
  m28 --> m272
  m31 --> m272
  m46 --> m272
  m47 --> m272
  m49 --> m272
  m53 --> m272
  m58 --> m272
  m60 --> m272
  m61 --> m272
  m62 --> m272
  m63 --> m272
  m64 --> m272
  m66 --> m272
  m67 --> m272
  m92 --> m272
  m93 --> m272
  m94 --> m272
  m95 --> m272
  m98 --> m272
  m100 --> m272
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
  m230 --> m272
  m231 --> m272
  m232 --> m272
  m233 --> m272
  m234 --> m272
  m235 --> m272
  m236 --> m272
  m237 --> m272
  m238 --> m272
  m239 --> m272
  m240 --> m272
  m241 --> m272
  m242 --> m272
  m243 --> m272
  m244 --> m272
  m245 --> m272
  m246 --> m272
  m247 --> m272
  m248 --> m272
  m137 --> m272
  m138 --> m272
  m249 --> m272
  m250 --> m272
  m253 --> m272
  m16 --> m273
  m254 --> m273
  m25 --> m273
  m251 --> m273
  m42 --> m273
  m16 --> m274
  m17 --> m274
  m255 --> m274
  m251 --> m274
  m16 --> m275
  m17 --> m275
  m256 --> m275
  m251 --> m275
  m16 --> m276
  m257 --> m276
  m251 --> m276
  m16 --> m277
  m258 --> m277
  m16 --> m278
  m259 --> m278
  m16 --> m279
  m260 --> m279
  m16 --> m280
  m261 --> m280
  m16 --> m281
  m262 --> m281
  m16 --> m282
  m263 --> m282
  m16 --> m283
  m264 --> m283
  m16 --> m284
  m265 --> m284
  m16 --> m285
  m266 --> m285
  m16 --> m286
  m267 --> m286
  m16 --> m287
  m268 --> m287
  m16 --> m288
  m269 --> m288
  m16 --> m289
  m270 --> m289
  m16 --> m290
  m271 --> m290
  m272 --> m291
  m273 --> m291
  m274 --> m291
  m275 --> m291
  m276 --> m291
  m290 --> m291
  m277 --> m291
  m278 --> m291
  m279 --> m291
  m280 --> m291
  m281 --> m291
  m282 --> m291
  m283 --> m291
  m284 --> m291
  m285 --> m291
  m286 --> m291
  m287 --> m291
  m288 --> m291
  m289 --> m291
  m22 --> m292
  m21 --> m292
  m251 --> m292
  m26 --> m292
  m254 --> m292
  m255 --> m292
  m256 --> m292
  m257 --> m292
  m31 --> m292
  m250 --> m292
  m46 --> m292
  m47 --> m292
  m49 --> m292
  m53 --> m292
  m61 --> m292
  m63 --> m292
  m98 --> m292
  m101 --> m292
  m102 --> m292
  m103 --> m292
  m104 --> m292
  m105 --> m292
  m108 --> m292
  m109 --> m292
  m110 --> m292
  m111 --> m292
  m112 --> m292
  m113 --> m292
  m114 --> m292
  m115 --> m292
  m116 --> m292
  m117 --> m292
  m118 --> m292
  m120 --> m292
  m121 --> m292
  m122 --> m292
  m123 --> m292
  m124 --> m292
  m125 --> m292
  m126 --> m292
  m127 --> m292
  m128 --> m292
  m129 --> m292
  m130 --> m292
  m131 --> m292
  m132 --> m292
  m133 --> m292
  m134 --> m292
  m135 --> m292
  m136 --> m292
  m137 --> m292
  m138 --> m292
  m139 --> m292
  m140 --> m292
  m141 --> m292
  m142 --> m292
  m143 --> m292
  m144 --> m292
  m145 --> m292
  m146 --> m292
  m147 --> m292
  m148 --> m292
  m149 --> m292
  m150 --> m292
  m151 --> m292
  m152 --> m292
  m153 --> m292
  m154 --> m292
  m155 --> m292
  m156 --> m292
  m157 --> m292
  m158 --> m292
  m159 --> m292
  m160 --> m292
  m161 --> m292
  m162 --> m292
  m163 --> m292
  m164 --> m292
  m165 --> m292
  m166 --> m292
  m167 --> m292
  m168 --> m292
  m169 --> m292
  m171 --> m292
  m172 --> m292
  m173 --> m292
  m174 --> m292
  m175 --> m292
  m176 --> m292
  m178 --> m292
  m179 --> m292
  m180 --> m292
  m181 --> m292
  m182 --> m292
  m183 --> m292
  m184 --> m292
  m185 --> m292
  m186 --> m292
  m187 --> m292
  m188 --> m292
  m189 --> m292
  m190 --> m292
  m191 --> m292
  m192 --> m292
  m193 --> m292
  m194 --> m292
  m195 --> m292
  m196 --> m292
  m197 --> m292
  m198 --> m292
  m199 --> m292
  m200 --> m292
  m201 --> m292
  m202 --> m292
  m203 --> m292
  m204 --> m292
  m205 --> m292
  m207 --> m292
  m208 --> m292
  m209 --> m292
  m211 --> m292
  m212 --> m292
  m213 --> m292
  m214 --> m292
  m215 --> m292
  m216 --> m292
  m217 --> m292
  m218 --> m292
  m219 --> m292
  m220 --> m292
  m221 --> m292
  m222 --> m292
  m223 --> m292
  m224 --> m292
  m225 --> m292
  m226 --> m292
  m227 --> m292
  m228 --> m292
  m229 --> m292
  m230 --> m292
  m231 --> m292
  m232 --> m292
  m233 --> m292
  m234 --> m292
  m235 --> m292
  m236 --> m292
  m237 --> m292
  m238 --> m292
  m239 --> m292
  m240 --> m292
  m241 --> m292
  m242 --> m292
  m243 --> m292
  m244 --> m292
  m245 --> m292
  m246 --> m292
  m247 --> m292
  m248 --> m292
  m249 --> m292
  m266 --> m292
  m66 --> m292
  m92 --> m292
  m93 --> m292
  m271 --> m292
  m258 --> m292
  m259 --> m292
  m261 --> m292
  m18 --> m293
  m20 --> m293
  m291 --> m293
  m292 --> m293
```
