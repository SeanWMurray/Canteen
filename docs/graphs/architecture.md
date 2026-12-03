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
    m261["ITA.S39.UpstreamLoanCurrency"]
    m262["ITA.S20.LeaseCancellation"]
    m263["ITA.S95.AffiliateReorganizations"]
    m264["ITA.S190.FinancialInstitutionsCapitalTax"]
    m265["ITA.Reg5900.SurplusAccounts"]
    m266["ITA.S37.ResearchExpenditures"]
    m267["ITA.S135.CooperativeShares"]
    m268["ITA.S137.CreditUnions"]
    m269["ITA.S13.ClassRules"]
    m270["ITA.S3.CorporateYear"]
    m271["ITA.S50.BadDebtPersonalUse"]
    m272["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m273["Lemmas.SuperficialLoss"]
    m274["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m275["Transactions.SpouseRepurchase"]
    m276["Transactions.SiblingAndLateRepurchase"]
    m277["Transactions.TfsaContribution"]
    m278["Transactions.HoldcoRepurchase"]
    m279["Transactions.Crystallization"]
    m280["Transactions.SaleThroughHoldco"]
    m281["Transactions.PostMortemPipeline"]
    m282["Transactions.EstateFreeze"]
    m283["Transactions.DonatingShares"]
    m284["Transactions.InvestmentIncomeIntegration"]
    m285["Transactions.EligibleDesignation"]
    m286["Transactions.CrystallizationMinimumTax"]
    m287["Transactions.DebtSwap"]
    m288["Transactions.AttendantCare"]
    m289["Transactions.PensionSplit"]
    m290["Transactions.SalaryOrDividend"]
    m291["Transactions.SupportArrears"]
    m292["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m293["Blueprints.SuperficialLoss"]
    m294["Blueprints.SpouseRepurchase"]
    m295["Blueprints.SiblingAndLateRepurchase"]
    m296["Blueprints.TfsaContribution"]
    m297["Blueprints.HoldcoRepurchase"]
    m298["Blueprints.Crystallization"]
    m299["Blueprints.SaleThroughHoldco"]
    m300["Blueprints.PostMortemPipeline"]
    m301["Blueprints.EstateFreeze"]
    m302["Blueprints.DonatingShares"]
    m303["Blueprints.InvestmentIncomeIntegration"]
    m304["Blueprints.EligibleDesignation"]
    m305["Blueprints.CrystallizationMinimumTax"]
    m306["Blueprints.DebtSwap"]
    m307["Blueprints.AttendantCare"]
    m308["Blueprints.PensionSplit"]
    m309["Blueprints.SalaryOrDividend"]
    m310["Blueprints.SupportArrears"]
    m311["Blueprints.SisterCompanyRepurchase"]
    m312["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m313["Graphs.All"]
  end
  subgraph Root["Root"]
    m314["Canteen"]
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
  m2 --> m261
  m4 --> m261
  m2 --> m262
  m4 --> m262
  m2 --> m263
  m4 --> m263
  m2 --> m264
  m4 --> m264
  m2 --> m265
  m4 --> m265
  m2 --> m266
  m4 --> m266
  m2 --> m267
  m4 --> m267
  m2 --> m268
  m4 --> m268
  m2 --> m269
  m4 --> m269
  m43 --> m270
  m44 --> m270
  m56 --> m270
  m106 --> m270
  m97 --> m270
  m107 --> m270
  m99 --> m270
  m59 --> m270
  m12 --> m271
  m10 --> m271
  m2 --> m271
  m23 --> m272
  m23 --> m273
  m37 --> m274
  m24 --> m275
  m273 --> m275
  m27 --> m275
  m28 --> m275
  m24 --> m276
  m28 --> m276
  m273 --> m276
  m36 --> m277
  m28 --> m277
  m36 --> m278
  m27 --> m278
  m29 --> m278
  m51 --> m279
  m52 --> m279
  m55 --> m279
  m27 --> m279
  m56 --> m280
  m59 --> m280
  m47 --> m281
  m51 --> m281
  m55 --> m281
  m60 --> m282
  m95 --> m282
  m100 --> m283
  m91 --> m284
  m97 --> m284
  m91 --> m285
  m99 --> m285
  m100 --> m286
  m100 --> m287
  m27 --> m287
  m100 --> m288
  m100 --> m289
  m100 --> m290
  m96 --> m290
  m100 --> m291
  m37 --> m292
  m29 --> m292
  m16 --> m293
  m273 --> m293
  m26 --> m293
  m27 --> m293
  m28 --> m293
  m31 --> m293
  m46 --> m293
  m47 --> m293
  m49 --> m293
  m53 --> m293
  m58 --> m293
  m60 --> m293
  m61 --> m293
  m62 --> m293
  m63 --> m293
  m64 --> m293
  m66 --> m293
  m67 --> m293
  m92 --> m293
  m93 --> m293
  m94 --> m293
  m95 --> m293
  m98 --> m293
  m100 --> m293
  m101 --> m293
  m102 --> m293
  m103 --> m293
  m104 --> m293
  m105 --> m293
  m108 --> m293
  m109 --> m293
  m110 --> m293
  m111 --> m293
  m112 --> m293
  m113 --> m293
  m114 --> m293
  m115 --> m293
  m116 --> m293
  m117 --> m293
  m118 --> m293
  m120 --> m293
  m121 --> m293
  m122 --> m293
  m123 --> m293
  m124 --> m293
  m125 --> m293
  m126 --> m293
  m127 --> m293
  m128 --> m293
  m129 --> m293
  m130 --> m293
  m131 --> m293
  m132 --> m293
  m133 --> m293
  m134 --> m293
  m135 --> m293
  m136 --> m293
  m139 --> m293
  m140 --> m293
  m141 --> m293
  m142 --> m293
  m143 --> m293
  m144 --> m293
  m145 --> m293
  m146 --> m293
  m147 --> m293
  m148 --> m293
  m149 --> m293
  m150 --> m293
  m151 --> m293
  m152 --> m293
  m153 --> m293
  m154 --> m293
  m155 --> m293
  m156 --> m293
  m157 --> m293
  m158 --> m293
  m159 --> m293
  m160 --> m293
  m161 --> m293
  m162 --> m293
  m163 --> m293
  m164 --> m293
  m165 --> m293
  m166 --> m293
  m167 --> m293
  m168 --> m293
  m169 --> m293
  m171 --> m293
  m172 --> m293
  m173 --> m293
  m174 --> m293
  m175 --> m293
  m176 --> m293
  m178 --> m293
  m179 --> m293
  m180 --> m293
  m181 --> m293
  m182 --> m293
  m183 --> m293
  m184 --> m293
  m185 --> m293
  m186 --> m293
  m187 --> m293
  m188 --> m293
  m189 --> m293
  m190 --> m293
  m191 --> m293
  m192 --> m293
  m193 --> m293
  m194 --> m293
  m195 --> m293
  m196 --> m293
  m197 --> m293
  m198 --> m293
  m199 --> m293
  m200 --> m293
  m201 --> m293
  m202 --> m293
  m203 --> m293
  m204 --> m293
  m205 --> m293
  m207 --> m293
  m208 --> m293
  m209 --> m293
  m211 --> m293
  m212 --> m293
  m213 --> m293
  m214 --> m293
  m215 --> m293
  m216 --> m293
  m217 --> m293
  m218 --> m293
  m219 --> m293
  m220 --> m293
  m221 --> m293
  m222 --> m293
  m223 --> m293
  m224 --> m293
  m225 --> m293
  m226 --> m293
  m227 --> m293
  m228 --> m293
  m229 --> m293
  m230 --> m293
  m231 --> m293
  m232 --> m293
  m233 --> m293
  m234 --> m293
  m235 --> m293
  m236 --> m293
  m237 --> m293
  m238 --> m293
  m239 --> m293
  m240 --> m293
  m241 --> m293
  m242 --> m293
  m243 --> m293
  m244 --> m293
  m245 --> m293
  m246 --> m293
  m247 --> m293
  m248 --> m293
  m249 --> m293
  m250 --> m293
  m251 --> m293
  m252 --> m293
  m253 --> m293
  m254 --> m293
  m255 --> m293
  m256 --> m293
  m257 --> m293
  m258 --> m293
  m259 --> m293
  m260 --> m293
  m261 --> m293
  m262 --> m293
  m263 --> m293
  m264 --> m293
  m265 --> m293
  m266 --> m293
  m267 --> m293
  m268 --> m293
  m269 --> m293
  m137 --> m293
  m138 --> m293
  m270 --> m293
  m271 --> m293
  m274 --> m293
  m16 --> m294
  m275 --> m294
  m25 --> m294
  m272 --> m294
  m42 --> m294
  m16 --> m295
  m17 --> m295
  m276 --> m295
  m272 --> m295
  m16 --> m296
  m17 --> m296
  m277 --> m296
  m272 --> m296
  m16 --> m297
  m278 --> m297
  m272 --> m297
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
  m16 --> m303
  m284 --> m303
  m16 --> m304
  m285 --> m304
  m16 --> m305
  m286 --> m305
  m16 --> m306
  m287 --> m306
  m16 --> m307
  m288 --> m307
  m16 --> m308
  m289 --> m308
  m16 --> m309
  m290 --> m309
  m16 --> m310
  m291 --> m310
  m16 --> m311
  m292 --> m311
  m293 --> m312
  m294 --> m312
  m295 --> m312
  m296 --> m312
  m297 --> m312
  m311 --> m312
  m298 --> m312
  m299 --> m312
  m300 --> m312
  m301 --> m312
  m302 --> m312
  m303 --> m312
  m304 --> m312
  m305 --> m312
  m306 --> m312
  m307 --> m312
  m308 --> m312
  m309 --> m312
  m310 --> m312
  m22 --> m313
  m21 --> m313
  m272 --> m313
  m26 --> m313
  m275 --> m313
  m276 --> m313
  m277 --> m313
  m278 --> m313
  m31 --> m313
  m271 --> m313
  m46 --> m313
  m47 --> m313
  m49 --> m313
  m53 --> m313
  m61 --> m313
  m63 --> m313
  m98 --> m313
  m101 --> m313
  m102 --> m313
  m103 --> m313
  m104 --> m313
  m105 --> m313
  m108 --> m313
  m109 --> m313
  m110 --> m313
  m111 --> m313
  m112 --> m313
  m113 --> m313
  m114 --> m313
  m115 --> m313
  m116 --> m313
  m117 --> m313
  m118 --> m313
  m120 --> m313
  m121 --> m313
  m122 --> m313
  m123 --> m313
  m124 --> m313
  m125 --> m313
  m126 --> m313
  m127 --> m313
  m128 --> m313
  m129 --> m313
  m130 --> m313
  m131 --> m313
  m132 --> m313
  m133 --> m313
  m134 --> m313
  m135 --> m313
  m136 --> m313
  m137 --> m313
  m138 --> m313
  m139 --> m313
  m140 --> m313
  m141 --> m313
  m142 --> m313
  m143 --> m313
  m144 --> m313
  m145 --> m313
  m146 --> m313
  m147 --> m313
  m148 --> m313
  m149 --> m313
  m150 --> m313
  m151 --> m313
  m152 --> m313
  m153 --> m313
  m154 --> m313
  m155 --> m313
  m156 --> m313
  m157 --> m313
  m158 --> m313
  m159 --> m313
  m160 --> m313
  m161 --> m313
  m162 --> m313
  m163 --> m313
  m164 --> m313
  m165 --> m313
  m166 --> m313
  m167 --> m313
  m168 --> m313
  m169 --> m313
  m171 --> m313
  m172 --> m313
  m173 --> m313
  m174 --> m313
  m175 --> m313
  m176 --> m313
  m178 --> m313
  m179 --> m313
  m180 --> m313
  m181 --> m313
  m182 --> m313
  m183 --> m313
  m184 --> m313
  m185 --> m313
  m186 --> m313
  m187 --> m313
  m188 --> m313
  m189 --> m313
  m190 --> m313
  m191 --> m313
  m192 --> m313
  m193 --> m313
  m194 --> m313
  m195 --> m313
  m196 --> m313
  m197 --> m313
  m198 --> m313
  m199 --> m313
  m200 --> m313
  m201 --> m313
  m202 --> m313
  m203 --> m313
  m204 --> m313
  m205 --> m313
  m207 --> m313
  m208 --> m313
  m209 --> m313
  m211 --> m313
  m212 --> m313
  m213 --> m313
  m214 --> m313
  m215 --> m313
  m216 --> m313
  m217 --> m313
  m218 --> m313
  m219 --> m313
  m220 --> m313
  m221 --> m313
  m222 --> m313
  m223 --> m313
  m224 --> m313
  m225 --> m313
  m226 --> m313
  m227 --> m313
  m228 --> m313
  m229 --> m313
  m230 --> m313
  m231 --> m313
  m232 --> m313
  m233 --> m313
  m234 --> m313
  m235 --> m313
  m236 --> m313
  m237 --> m313
  m238 --> m313
  m239 --> m313
  m240 --> m313
  m241 --> m313
  m242 --> m313
  m243 --> m313
  m244 --> m313
  m245 --> m313
  m246 --> m313
  m247 --> m313
  m248 --> m313
  m249 --> m313
  m250 --> m313
  m251 --> m313
  m252 --> m313
  m253 --> m313
  m254 --> m313
  m255 --> m313
  m256 --> m313
  m257 --> m313
  m258 --> m313
  m259 --> m313
  m260 --> m313
  m261 --> m313
  m262 --> m313
  m263 --> m313
  m264 --> m313
  m265 --> m313
  m266 --> m313
  m267 --> m313
  m268 --> m313
  m269 --> m313
  m270 --> m313
  m287 --> m313
  m66 --> m313
  m92 --> m313
  m93 --> m313
  m292 --> m313
  m279 --> m313
  m280 --> m313
  m282 --> m313
  m18 --> m314
  m20 --> m314
  m312 --> m314
  m313 --> m314
```
