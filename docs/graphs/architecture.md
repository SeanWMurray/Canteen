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
    m249["ITA.S219.CorporateEmigration"]
    m250["ITA.S13.AvailableForUse"]
    m251["ITA.S20.DebtTransfers"]
    m252["ITA.S13.LeasedPropertyAcquisitions"]
    m253["ITA.S157.CorporateInstalments"]
    m254["ITA.Reg5900.SurplusOrdering"]
    m255["ITA.S227.SourceDeductions"]
    m256["ITA.S3.CorporateYear"]
    m257["ITA.S50.BadDebtPersonalUse"]
    m258["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m259["Lemmas.SuperficialLoss"]
    m260["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m261["Transactions.SpouseRepurchase"]
    m262["Transactions.SiblingAndLateRepurchase"]
    m263["Transactions.TfsaContribution"]
    m264["Transactions.HoldcoRepurchase"]
    m265["Transactions.Crystallization"]
    m266["Transactions.SaleThroughHoldco"]
    m267["Transactions.PostMortemPipeline"]
    m268["Transactions.EstateFreeze"]
    m269["Transactions.DonatingShares"]
    m270["Transactions.InvestmentIncomeIntegration"]
    m271["Transactions.EligibleDesignation"]
    m272["Transactions.CrystallizationMinimumTax"]
    m273["Transactions.DebtSwap"]
    m274["Transactions.AttendantCare"]
    m275["Transactions.PensionSplit"]
    m276["Transactions.SalaryOrDividend"]
    m277["Transactions.SupportArrears"]
    m278["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m279["Blueprints.SuperficialLoss"]
    m280["Blueprints.SpouseRepurchase"]
    m281["Blueprints.SiblingAndLateRepurchase"]
    m282["Blueprints.TfsaContribution"]
    m283["Blueprints.HoldcoRepurchase"]
    m284["Blueprints.Crystallization"]
    m285["Blueprints.SaleThroughHoldco"]
    m286["Blueprints.PostMortemPipeline"]
    m287["Blueprints.EstateFreeze"]
    m288["Blueprints.DonatingShares"]
    m289["Blueprints.InvestmentIncomeIntegration"]
    m290["Blueprints.EligibleDesignation"]
    m291["Blueprints.CrystallizationMinimumTax"]
    m292["Blueprints.DebtSwap"]
    m293["Blueprints.AttendantCare"]
    m294["Blueprints.PensionSplit"]
    m295["Blueprints.SalaryOrDividend"]
    m296["Blueprints.SupportArrears"]
    m297["Blueprints.SisterCompanyRepurchase"]
    m298["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m299["Graphs.All"]
  end
  subgraph Root["Root"]
    m300["Canteen"]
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
  m10 --> m249
  m2 --> m249
  m2 --> m250
  m4 --> m250
  m10 --> m251
  m2 --> m251
  m2 --> m252
  m4 --> m252
  m2 --> m253
  m4 --> m253
  m2 --> m254
  m4 --> m254
  m10 --> m255
  m2 --> m255
  m43 --> m256
  m44 --> m256
  m56 --> m256
  m106 --> m256
  m97 --> m256
  m107 --> m256
  m99 --> m256
  m59 --> m256
  m12 --> m257
  m10 --> m257
  m2 --> m257
  m23 --> m258
  m23 --> m259
  m37 --> m260
  m24 --> m261
  m259 --> m261
  m27 --> m261
  m28 --> m261
  m24 --> m262
  m28 --> m262
  m259 --> m262
  m36 --> m263
  m28 --> m263
  m36 --> m264
  m27 --> m264
  m29 --> m264
  m51 --> m265
  m52 --> m265
  m55 --> m265
  m27 --> m265
  m56 --> m266
  m59 --> m266
  m47 --> m267
  m51 --> m267
  m55 --> m267
  m60 --> m268
  m95 --> m268
  m100 --> m269
  m91 --> m270
  m97 --> m270
  m91 --> m271
  m99 --> m271
  m100 --> m272
  m100 --> m273
  m27 --> m273
  m100 --> m274
  m100 --> m275
  m100 --> m276
  m96 --> m276
  m100 --> m277
  m37 --> m278
  m29 --> m278
  m16 --> m279
  m259 --> m279
  m26 --> m279
  m27 --> m279
  m28 --> m279
  m31 --> m279
  m46 --> m279
  m47 --> m279
  m49 --> m279
  m53 --> m279
  m58 --> m279
  m60 --> m279
  m61 --> m279
  m62 --> m279
  m63 --> m279
  m64 --> m279
  m66 --> m279
  m67 --> m279
  m92 --> m279
  m93 --> m279
  m94 --> m279
  m95 --> m279
  m98 --> m279
  m100 --> m279
  m101 --> m279
  m102 --> m279
  m103 --> m279
  m104 --> m279
  m105 --> m279
  m108 --> m279
  m109 --> m279
  m110 --> m279
  m111 --> m279
  m112 --> m279
  m113 --> m279
  m114 --> m279
  m115 --> m279
  m116 --> m279
  m117 --> m279
  m118 --> m279
  m120 --> m279
  m121 --> m279
  m122 --> m279
  m123 --> m279
  m124 --> m279
  m125 --> m279
  m126 --> m279
  m127 --> m279
  m128 --> m279
  m129 --> m279
  m130 --> m279
  m131 --> m279
  m132 --> m279
  m133 --> m279
  m134 --> m279
  m135 --> m279
  m136 --> m279
  m139 --> m279
  m140 --> m279
  m141 --> m279
  m142 --> m279
  m143 --> m279
  m144 --> m279
  m145 --> m279
  m146 --> m279
  m147 --> m279
  m148 --> m279
  m149 --> m279
  m150 --> m279
  m151 --> m279
  m152 --> m279
  m153 --> m279
  m154 --> m279
  m155 --> m279
  m156 --> m279
  m157 --> m279
  m158 --> m279
  m159 --> m279
  m160 --> m279
  m161 --> m279
  m162 --> m279
  m163 --> m279
  m164 --> m279
  m165 --> m279
  m166 --> m279
  m167 --> m279
  m168 --> m279
  m169 --> m279
  m171 --> m279
  m172 --> m279
  m173 --> m279
  m174 --> m279
  m175 --> m279
  m176 --> m279
  m178 --> m279
  m179 --> m279
  m180 --> m279
  m181 --> m279
  m182 --> m279
  m183 --> m279
  m184 --> m279
  m185 --> m279
  m186 --> m279
  m187 --> m279
  m188 --> m279
  m189 --> m279
  m190 --> m279
  m191 --> m279
  m192 --> m279
  m193 --> m279
  m194 --> m279
  m195 --> m279
  m196 --> m279
  m197 --> m279
  m198 --> m279
  m199 --> m279
  m200 --> m279
  m201 --> m279
  m202 --> m279
  m203 --> m279
  m204 --> m279
  m205 --> m279
  m207 --> m279
  m208 --> m279
  m209 --> m279
  m211 --> m279
  m212 --> m279
  m213 --> m279
  m214 --> m279
  m215 --> m279
  m216 --> m279
  m217 --> m279
  m218 --> m279
  m219 --> m279
  m220 --> m279
  m221 --> m279
  m222 --> m279
  m223 --> m279
  m224 --> m279
  m225 --> m279
  m226 --> m279
  m227 --> m279
  m228 --> m279
  m229 --> m279
  m230 --> m279
  m231 --> m279
  m232 --> m279
  m233 --> m279
  m234 --> m279
  m235 --> m279
  m236 --> m279
  m237 --> m279
  m238 --> m279
  m239 --> m279
  m240 --> m279
  m241 --> m279
  m242 --> m279
  m243 --> m279
  m244 --> m279
  m245 --> m279
  m246 --> m279
  m247 --> m279
  m248 --> m279
  m249 --> m279
  m250 --> m279
  m251 --> m279
  m252 --> m279
  m253 --> m279
  m254 --> m279
  m255 --> m279
  m137 --> m279
  m138 --> m279
  m256 --> m279
  m257 --> m279
  m260 --> m279
  m16 --> m280
  m261 --> m280
  m25 --> m280
  m258 --> m280
  m42 --> m280
  m16 --> m281
  m17 --> m281
  m262 --> m281
  m258 --> m281
  m16 --> m282
  m17 --> m282
  m263 --> m282
  m258 --> m282
  m16 --> m283
  m264 --> m283
  m258 --> m283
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
  m16 --> m291
  m272 --> m291
  m16 --> m292
  m273 --> m292
  m16 --> m293
  m274 --> m293
  m16 --> m294
  m275 --> m294
  m16 --> m295
  m276 --> m295
  m16 --> m296
  m277 --> m296
  m16 --> m297
  m278 --> m297
  m279 --> m298
  m280 --> m298
  m281 --> m298
  m282 --> m298
  m283 --> m298
  m297 --> m298
  m284 --> m298
  m285 --> m298
  m286 --> m298
  m287 --> m298
  m288 --> m298
  m289 --> m298
  m290 --> m298
  m291 --> m298
  m292 --> m298
  m293 --> m298
  m294 --> m298
  m295 --> m298
  m296 --> m298
  m22 --> m299
  m21 --> m299
  m258 --> m299
  m26 --> m299
  m261 --> m299
  m262 --> m299
  m263 --> m299
  m264 --> m299
  m31 --> m299
  m257 --> m299
  m46 --> m299
  m47 --> m299
  m49 --> m299
  m53 --> m299
  m61 --> m299
  m63 --> m299
  m98 --> m299
  m101 --> m299
  m102 --> m299
  m103 --> m299
  m104 --> m299
  m105 --> m299
  m108 --> m299
  m109 --> m299
  m110 --> m299
  m111 --> m299
  m112 --> m299
  m113 --> m299
  m114 --> m299
  m115 --> m299
  m116 --> m299
  m117 --> m299
  m118 --> m299
  m120 --> m299
  m121 --> m299
  m122 --> m299
  m123 --> m299
  m124 --> m299
  m125 --> m299
  m126 --> m299
  m127 --> m299
  m128 --> m299
  m129 --> m299
  m130 --> m299
  m131 --> m299
  m132 --> m299
  m133 --> m299
  m134 --> m299
  m135 --> m299
  m136 --> m299
  m137 --> m299
  m138 --> m299
  m139 --> m299
  m140 --> m299
  m141 --> m299
  m142 --> m299
  m143 --> m299
  m144 --> m299
  m145 --> m299
  m146 --> m299
  m147 --> m299
  m148 --> m299
  m149 --> m299
  m150 --> m299
  m151 --> m299
  m152 --> m299
  m153 --> m299
  m154 --> m299
  m155 --> m299
  m156 --> m299
  m157 --> m299
  m158 --> m299
  m159 --> m299
  m160 --> m299
  m161 --> m299
  m162 --> m299
  m163 --> m299
  m164 --> m299
  m165 --> m299
  m166 --> m299
  m167 --> m299
  m168 --> m299
  m169 --> m299
  m171 --> m299
  m172 --> m299
  m173 --> m299
  m174 --> m299
  m175 --> m299
  m176 --> m299
  m178 --> m299
  m179 --> m299
  m180 --> m299
  m181 --> m299
  m182 --> m299
  m183 --> m299
  m184 --> m299
  m185 --> m299
  m186 --> m299
  m187 --> m299
  m188 --> m299
  m189 --> m299
  m190 --> m299
  m191 --> m299
  m192 --> m299
  m193 --> m299
  m194 --> m299
  m195 --> m299
  m196 --> m299
  m197 --> m299
  m198 --> m299
  m199 --> m299
  m200 --> m299
  m201 --> m299
  m202 --> m299
  m203 --> m299
  m204 --> m299
  m205 --> m299
  m207 --> m299
  m208 --> m299
  m209 --> m299
  m211 --> m299
  m212 --> m299
  m213 --> m299
  m214 --> m299
  m215 --> m299
  m216 --> m299
  m217 --> m299
  m218 --> m299
  m219 --> m299
  m220 --> m299
  m221 --> m299
  m222 --> m299
  m223 --> m299
  m224 --> m299
  m225 --> m299
  m226 --> m299
  m227 --> m299
  m228 --> m299
  m229 --> m299
  m230 --> m299
  m231 --> m299
  m232 --> m299
  m233 --> m299
  m234 --> m299
  m235 --> m299
  m236 --> m299
  m237 --> m299
  m238 --> m299
  m239 --> m299
  m240 --> m299
  m241 --> m299
  m242 --> m299
  m243 --> m299
  m244 --> m299
  m245 --> m299
  m246 --> m299
  m247 --> m299
  m248 --> m299
  m249 --> m299
  m250 --> m299
  m251 --> m299
  m252 --> m299
  m253 --> m299
  m254 --> m299
  m255 --> m299
  m256 --> m299
  m273 --> m299
  m66 --> m299
  m92 --> m299
  m93 --> m299
  m278 --> m299
  m265 --> m299
  m266 --> m299
  m268 --> m299
  m18 --> m300
  m20 --> m300
  m298 --> m300
  m299 --> m300
```
