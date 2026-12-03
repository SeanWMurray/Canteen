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
    m256["ITA.S261.FunctionalCurrency"]
    m257["ITA.S66.LimitedPartnerResource"]
    m258["ITA.S39.ForeignExchange"]
    m259["ITA.S95.BaseErosion"]
    m260["ITA.S135.PatronageDividends"]
    m261["ITA.S3.CorporateYear"]
    m262["ITA.S50.BadDebtPersonalUse"]
    m263["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m264["Lemmas.SuperficialLoss"]
    m265["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m266["Transactions.SpouseRepurchase"]
    m267["Transactions.SiblingAndLateRepurchase"]
    m268["Transactions.TfsaContribution"]
    m269["Transactions.HoldcoRepurchase"]
    m270["Transactions.Crystallization"]
    m271["Transactions.SaleThroughHoldco"]
    m272["Transactions.PostMortemPipeline"]
    m273["Transactions.EstateFreeze"]
    m274["Transactions.DonatingShares"]
    m275["Transactions.InvestmentIncomeIntegration"]
    m276["Transactions.EligibleDesignation"]
    m277["Transactions.CrystallizationMinimumTax"]
    m278["Transactions.DebtSwap"]
    m279["Transactions.AttendantCare"]
    m280["Transactions.PensionSplit"]
    m281["Transactions.SalaryOrDividend"]
    m282["Transactions.SupportArrears"]
    m283["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m284["Blueprints.SuperficialLoss"]
    m285["Blueprints.SpouseRepurchase"]
    m286["Blueprints.SiblingAndLateRepurchase"]
    m287["Blueprints.TfsaContribution"]
    m288["Blueprints.HoldcoRepurchase"]
    m289["Blueprints.Crystallization"]
    m290["Blueprints.SaleThroughHoldco"]
    m291["Blueprints.PostMortemPipeline"]
    m292["Blueprints.EstateFreeze"]
    m293["Blueprints.DonatingShares"]
    m294["Blueprints.InvestmentIncomeIntegration"]
    m295["Blueprints.EligibleDesignation"]
    m296["Blueprints.CrystallizationMinimumTax"]
    m297["Blueprints.DebtSwap"]
    m298["Blueprints.AttendantCare"]
    m299["Blueprints.PensionSplit"]
    m300["Blueprints.SalaryOrDividend"]
    m301["Blueprints.SupportArrears"]
    m302["Blueprints.SisterCompanyRepurchase"]
    m303["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m304["Graphs.All"]
  end
  subgraph Root["Root"]
    m305["Canteen"]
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
  m2 --> m256
  m4 --> m256
  m2 --> m257
  m4 --> m257
  m10 --> m258
  m2 --> m258
  m10 --> m259
  m2 --> m259
  m2 --> m260
  m4 --> m260
  m43 --> m261
  m44 --> m261
  m56 --> m261
  m106 --> m261
  m97 --> m261
  m107 --> m261
  m99 --> m261
  m59 --> m261
  m12 --> m262
  m10 --> m262
  m2 --> m262
  m23 --> m263
  m23 --> m264
  m37 --> m265
  m24 --> m266
  m264 --> m266
  m27 --> m266
  m28 --> m266
  m24 --> m267
  m28 --> m267
  m264 --> m267
  m36 --> m268
  m28 --> m268
  m36 --> m269
  m27 --> m269
  m29 --> m269
  m51 --> m270
  m52 --> m270
  m55 --> m270
  m27 --> m270
  m56 --> m271
  m59 --> m271
  m47 --> m272
  m51 --> m272
  m55 --> m272
  m60 --> m273
  m95 --> m273
  m100 --> m274
  m91 --> m275
  m97 --> m275
  m91 --> m276
  m99 --> m276
  m100 --> m277
  m100 --> m278
  m27 --> m278
  m100 --> m279
  m100 --> m280
  m100 --> m281
  m96 --> m281
  m100 --> m282
  m37 --> m283
  m29 --> m283
  m16 --> m284
  m264 --> m284
  m26 --> m284
  m27 --> m284
  m28 --> m284
  m31 --> m284
  m46 --> m284
  m47 --> m284
  m49 --> m284
  m53 --> m284
  m58 --> m284
  m60 --> m284
  m61 --> m284
  m62 --> m284
  m63 --> m284
  m64 --> m284
  m66 --> m284
  m67 --> m284
  m92 --> m284
  m93 --> m284
  m94 --> m284
  m95 --> m284
  m98 --> m284
  m100 --> m284
  m101 --> m284
  m102 --> m284
  m103 --> m284
  m104 --> m284
  m105 --> m284
  m108 --> m284
  m109 --> m284
  m110 --> m284
  m111 --> m284
  m112 --> m284
  m113 --> m284
  m114 --> m284
  m115 --> m284
  m116 --> m284
  m117 --> m284
  m118 --> m284
  m120 --> m284
  m121 --> m284
  m122 --> m284
  m123 --> m284
  m124 --> m284
  m125 --> m284
  m126 --> m284
  m127 --> m284
  m128 --> m284
  m129 --> m284
  m130 --> m284
  m131 --> m284
  m132 --> m284
  m133 --> m284
  m134 --> m284
  m135 --> m284
  m136 --> m284
  m139 --> m284
  m140 --> m284
  m141 --> m284
  m142 --> m284
  m143 --> m284
  m144 --> m284
  m145 --> m284
  m146 --> m284
  m147 --> m284
  m148 --> m284
  m149 --> m284
  m150 --> m284
  m151 --> m284
  m152 --> m284
  m153 --> m284
  m154 --> m284
  m155 --> m284
  m156 --> m284
  m157 --> m284
  m158 --> m284
  m159 --> m284
  m160 --> m284
  m161 --> m284
  m162 --> m284
  m163 --> m284
  m164 --> m284
  m165 --> m284
  m166 --> m284
  m167 --> m284
  m168 --> m284
  m169 --> m284
  m171 --> m284
  m172 --> m284
  m173 --> m284
  m174 --> m284
  m175 --> m284
  m176 --> m284
  m178 --> m284
  m179 --> m284
  m180 --> m284
  m181 --> m284
  m182 --> m284
  m183 --> m284
  m184 --> m284
  m185 --> m284
  m186 --> m284
  m187 --> m284
  m188 --> m284
  m189 --> m284
  m190 --> m284
  m191 --> m284
  m192 --> m284
  m193 --> m284
  m194 --> m284
  m195 --> m284
  m196 --> m284
  m197 --> m284
  m198 --> m284
  m199 --> m284
  m200 --> m284
  m201 --> m284
  m202 --> m284
  m203 --> m284
  m204 --> m284
  m205 --> m284
  m207 --> m284
  m208 --> m284
  m209 --> m284
  m211 --> m284
  m212 --> m284
  m213 --> m284
  m214 --> m284
  m215 --> m284
  m216 --> m284
  m217 --> m284
  m218 --> m284
  m219 --> m284
  m220 --> m284
  m221 --> m284
  m222 --> m284
  m223 --> m284
  m224 --> m284
  m225 --> m284
  m226 --> m284
  m227 --> m284
  m228 --> m284
  m229 --> m284
  m230 --> m284
  m231 --> m284
  m232 --> m284
  m233 --> m284
  m234 --> m284
  m235 --> m284
  m236 --> m284
  m237 --> m284
  m238 --> m284
  m239 --> m284
  m240 --> m284
  m241 --> m284
  m242 --> m284
  m243 --> m284
  m244 --> m284
  m245 --> m284
  m246 --> m284
  m247 --> m284
  m248 --> m284
  m249 --> m284
  m250 --> m284
  m251 --> m284
  m252 --> m284
  m253 --> m284
  m254 --> m284
  m255 --> m284
  m256 --> m284
  m257 --> m284
  m258 --> m284
  m259 --> m284
  m260 --> m284
  m137 --> m284
  m138 --> m284
  m261 --> m284
  m262 --> m284
  m265 --> m284
  m16 --> m285
  m266 --> m285
  m25 --> m285
  m263 --> m285
  m42 --> m285
  m16 --> m286
  m17 --> m286
  m267 --> m286
  m263 --> m286
  m16 --> m287
  m17 --> m287
  m268 --> m287
  m263 --> m287
  m16 --> m288
  m269 --> m288
  m263 --> m288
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
  m16 --> m298
  m279 --> m298
  m16 --> m299
  m280 --> m299
  m16 --> m300
  m281 --> m300
  m16 --> m301
  m282 --> m301
  m16 --> m302
  m283 --> m302
  m284 --> m303
  m285 --> m303
  m286 --> m303
  m287 --> m303
  m288 --> m303
  m302 --> m303
  m289 --> m303
  m290 --> m303
  m291 --> m303
  m292 --> m303
  m293 --> m303
  m294 --> m303
  m295 --> m303
  m296 --> m303
  m297 --> m303
  m298 --> m303
  m299 --> m303
  m300 --> m303
  m301 --> m303
  m22 --> m304
  m21 --> m304
  m263 --> m304
  m26 --> m304
  m266 --> m304
  m267 --> m304
  m268 --> m304
  m269 --> m304
  m31 --> m304
  m262 --> m304
  m46 --> m304
  m47 --> m304
  m49 --> m304
  m53 --> m304
  m61 --> m304
  m63 --> m304
  m98 --> m304
  m101 --> m304
  m102 --> m304
  m103 --> m304
  m104 --> m304
  m105 --> m304
  m108 --> m304
  m109 --> m304
  m110 --> m304
  m111 --> m304
  m112 --> m304
  m113 --> m304
  m114 --> m304
  m115 --> m304
  m116 --> m304
  m117 --> m304
  m118 --> m304
  m120 --> m304
  m121 --> m304
  m122 --> m304
  m123 --> m304
  m124 --> m304
  m125 --> m304
  m126 --> m304
  m127 --> m304
  m128 --> m304
  m129 --> m304
  m130 --> m304
  m131 --> m304
  m132 --> m304
  m133 --> m304
  m134 --> m304
  m135 --> m304
  m136 --> m304
  m137 --> m304
  m138 --> m304
  m139 --> m304
  m140 --> m304
  m141 --> m304
  m142 --> m304
  m143 --> m304
  m144 --> m304
  m145 --> m304
  m146 --> m304
  m147 --> m304
  m148 --> m304
  m149 --> m304
  m150 --> m304
  m151 --> m304
  m152 --> m304
  m153 --> m304
  m154 --> m304
  m155 --> m304
  m156 --> m304
  m157 --> m304
  m158 --> m304
  m159 --> m304
  m160 --> m304
  m161 --> m304
  m162 --> m304
  m163 --> m304
  m164 --> m304
  m165 --> m304
  m166 --> m304
  m167 --> m304
  m168 --> m304
  m169 --> m304
  m171 --> m304
  m172 --> m304
  m173 --> m304
  m174 --> m304
  m175 --> m304
  m176 --> m304
  m178 --> m304
  m179 --> m304
  m180 --> m304
  m181 --> m304
  m182 --> m304
  m183 --> m304
  m184 --> m304
  m185 --> m304
  m186 --> m304
  m187 --> m304
  m188 --> m304
  m189 --> m304
  m190 --> m304
  m191 --> m304
  m192 --> m304
  m193 --> m304
  m194 --> m304
  m195 --> m304
  m196 --> m304
  m197 --> m304
  m198 --> m304
  m199 --> m304
  m200 --> m304
  m201 --> m304
  m202 --> m304
  m203 --> m304
  m204 --> m304
  m205 --> m304
  m207 --> m304
  m208 --> m304
  m209 --> m304
  m211 --> m304
  m212 --> m304
  m213 --> m304
  m214 --> m304
  m215 --> m304
  m216 --> m304
  m217 --> m304
  m218 --> m304
  m219 --> m304
  m220 --> m304
  m221 --> m304
  m222 --> m304
  m223 --> m304
  m224 --> m304
  m225 --> m304
  m226 --> m304
  m227 --> m304
  m228 --> m304
  m229 --> m304
  m230 --> m304
  m231 --> m304
  m232 --> m304
  m233 --> m304
  m234 --> m304
  m235 --> m304
  m236 --> m304
  m237 --> m304
  m238 --> m304
  m239 --> m304
  m240 --> m304
  m241 --> m304
  m242 --> m304
  m243 --> m304
  m244 --> m304
  m245 --> m304
  m246 --> m304
  m247 --> m304
  m248 --> m304
  m249 --> m304
  m250 --> m304
  m251 --> m304
  m252 --> m304
  m253 --> m304
  m254 --> m304
  m255 --> m304
  m256 --> m304
  m257 --> m304
  m258 --> m304
  m259 --> m304
  m260 --> m304
  m261 --> m304
  m278 --> m304
  m66 --> m304
  m92 --> m304
  m93 --> m304
  m283 --> m304
  m270 --> m304
  m271 --> m304
  m273 --> m304
  m18 --> m305
  m20 --> m305
  m303 --> m305
  m304 --> m305
```
