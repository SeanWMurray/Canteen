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
    m268["ITA.S3.CorporateYear"]
    m269["ITA.S50.BadDebtPersonalUse"]
    m270["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m271["Lemmas.SuperficialLoss"]
    m272["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m273["Transactions.SpouseRepurchase"]
    m274["Transactions.SiblingAndLateRepurchase"]
    m275["Transactions.TfsaContribution"]
    m276["Transactions.HoldcoRepurchase"]
    m277["Transactions.Crystallization"]
    m278["Transactions.SaleThroughHoldco"]
    m279["Transactions.PostMortemPipeline"]
    m280["Transactions.EstateFreeze"]
    m281["Transactions.DonatingShares"]
    m282["Transactions.InvestmentIncomeIntegration"]
    m283["Transactions.EligibleDesignation"]
    m284["Transactions.CrystallizationMinimumTax"]
    m285["Transactions.DebtSwap"]
    m286["Transactions.AttendantCare"]
    m287["Transactions.PensionSplit"]
    m288["Transactions.SalaryOrDividend"]
    m289["Transactions.SupportArrears"]
    m290["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m291["Blueprints.SuperficialLoss"]
    m292["Blueprints.SpouseRepurchase"]
    m293["Blueprints.SiblingAndLateRepurchase"]
    m294["Blueprints.TfsaContribution"]
    m295["Blueprints.HoldcoRepurchase"]
    m296["Blueprints.Crystallization"]
    m297["Blueprints.SaleThroughHoldco"]
    m298["Blueprints.PostMortemPipeline"]
    m299["Blueprints.EstateFreeze"]
    m300["Blueprints.DonatingShares"]
    m301["Blueprints.InvestmentIncomeIntegration"]
    m302["Blueprints.EligibleDesignation"]
    m303["Blueprints.CrystallizationMinimumTax"]
    m304["Blueprints.DebtSwap"]
    m305["Blueprints.AttendantCare"]
    m306["Blueprints.PensionSplit"]
    m307["Blueprints.SalaryOrDividend"]
    m308["Blueprints.SupportArrears"]
    m309["Blueprints.SisterCompanyRepurchase"]
    m310["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m311["Graphs.All"]
  end
  subgraph Root["Root"]
    m312["Canteen"]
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
  m43 --> m268
  m44 --> m268
  m56 --> m268
  m106 --> m268
  m97 --> m268
  m107 --> m268
  m99 --> m268
  m59 --> m268
  m12 --> m269
  m10 --> m269
  m2 --> m269
  m23 --> m270
  m23 --> m271
  m37 --> m272
  m24 --> m273
  m271 --> m273
  m27 --> m273
  m28 --> m273
  m24 --> m274
  m28 --> m274
  m271 --> m274
  m36 --> m275
  m28 --> m275
  m36 --> m276
  m27 --> m276
  m29 --> m276
  m51 --> m277
  m52 --> m277
  m55 --> m277
  m27 --> m277
  m56 --> m278
  m59 --> m278
  m47 --> m279
  m51 --> m279
  m55 --> m279
  m60 --> m280
  m95 --> m280
  m100 --> m281
  m91 --> m282
  m97 --> m282
  m91 --> m283
  m99 --> m283
  m100 --> m284
  m100 --> m285
  m27 --> m285
  m100 --> m286
  m100 --> m287
  m100 --> m288
  m96 --> m288
  m100 --> m289
  m37 --> m290
  m29 --> m290
  m16 --> m291
  m271 --> m291
  m26 --> m291
  m27 --> m291
  m28 --> m291
  m31 --> m291
  m46 --> m291
  m47 --> m291
  m49 --> m291
  m53 --> m291
  m58 --> m291
  m60 --> m291
  m61 --> m291
  m62 --> m291
  m63 --> m291
  m64 --> m291
  m66 --> m291
  m67 --> m291
  m92 --> m291
  m93 --> m291
  m94 --> m291
  m95 --> m291
  m98 --> m291
  m100 --> m291
  m101 --> m291
  m102 --> m291
  m103 --> m291
  m104 --> m291
  m105 --> m291
  m108 --> m291
  m109 --> m291
  m110 --> m291
  m111 --> m291
  m112 --> m291
  m113 --> m291
  m114 --> m291
  m115 --> m291
  m116 --> m291
  m117 --> m291
  m118 --> m291
  m120 --> m291
  m121 --> m291
  m122 --> m291
  m123 --> m291
  m124 --> m291
  m125 --> m291
  m126 --> m291
  m127 --> m291
  m128 --> m291
  m129 --> m291
  m130 --> m291
  m131 --> m291
  m132 --> m291
  m133 --> m291
  m134 --> m291
  m135 --> m291
  m136 --> m291
  m139 --> m291
  m140 --> m291
  m141 --> m291
  m142 --> m291
  m143 --> m291
  m144 --> m291
  m145 --> m291
  m146 --> m291
  m147 --> m291
  m148 --> m291
  m149 --> m291
  m150 --> m291
  m151 --> m291
  m152 --> m291
  m153 --> m291
  m154 --> m291
  m155 --> m291
  m156 --> m291
  m157 --> m291
  m158 --> m291
  m159 --> m291
  m160 --> m291
  m161 --> m291
  m162 --> m291
  m163 --> m291
  m164 --> m291
  m165 --> m291
  m166 --> m291
  m167 --> m291
  m168 --> m291
  m169 --> m291
  m171 --> m291
  m172 --> m291
  m173 --> m291
  m174 --> m291
  m175 --> m291
  m176 --> m291
  m178 --> m291
  m179 --> m291
  m180 --> m291
  m181 --> m291
  m182 --> m291
  m183 --> m291
  m184 --> m291
  m185 --> m291
  m186 --> m291
  m187 --> m291
  m188 --> m291
  m189 --> m291
  m190 --> m291
  m191 --> m291
  m192 --> m291
  m193 --> m291
  m194 --> m291
  m195 --> m291
  m196 --> m291
  m197 --> m291
  m198 --> m291
  m199 --> m291
  m200 --> m291
  m201 --> m291
  m202 --> m291
  m203 --> m291
  m204 --> m291
  m205 --> m291
  m207 --> m291
  m208 --> m291
  m209 --> m291
  m211 --> m291
  m212 --> m291
  m213 --> m291
  m214 --> m291
  m215 --> m291
  m216 --> m291
  m217 --> m291
  m218 --> m291
  m219 --> m291
  m220 --> m291
  m221 --> m291
  m222 --> m291
  m223 --> m291
  m224 --> m291
  m225 --> m291
  m226 --> m291
  m227 --> m291
  m228 --> m291
  m229 --> m291
  m230 --> m291
  m231 --> m291
  m232 --> m291
  m233 --> m291
  m234 --> m291
  m235 --> m291
  m236 --> m291
  m237 --> m291
  m238 --> m291
  m239 --> m291
  m240 --> m291
  m241 --> m291
  m242 --> m291
  m243 --> m291
  m244 --> m291
  m245 --> m291
  m246 --> m291
  m247 --> m291
  m248 --> m291
  m249 --> m291
  m250 --> m291
  m251 --> m291
  m252 --> m291
  m253 --> m291
  m254 --> m291
  m255 --> m291
  m256 --> m291
  m257 --> m291
  m258 --> m291
  m259 --> m291
  m260 --> m291
  m261 --> m291
  m262 --> m291
  m263 --> m291
  m264 --> m291
  m265 --> m291
  m266 --> m291
  m267 --> m291
  m137 --> m291
  m138 --> m291
  m268 --> m291
  m269 --> m291
  m272 --> m291
  m16 --> m292
  m273 --> m292
  m25 --> m292
  m270 --> m292
  m42 --> m292
  m16 --> m293
  m17 --> m293
  m274 --> m293
  m270 --> m293
  m16 --> m294
  m17 --> m294
  m275 --> m294
  m270 --> m294
  m16 --> m295
  m276 --> m295
  m270 --> m295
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
  m291 --> m310
  m292 --> m310
  m293 --> m310
  m294 --> m310
  m295 --> m310
  m309 --> m310
  m296 --> m310
  m297 --> m310
  m298 --> m310
  m299 --> m310
  m300 --> m310
  m301 --> m310
  m302 --> m310
  m303 --> m310
  m304 --> m310
  m305 --> m310
  m306 --> m310
  m307 --> m310
  m308 --> m310
  m22 --> m311
  m21 --> m311
  m270 --> m311
  m26 --> m311
  m273 --> m311
  m274 --> m311
  m275 --> m311
  m276 --> m311
  m31 --> m311
  m269 --> m311
  m46 --> m311
  m47 --> m311
  m49 --> m311
  m53 --> m311
  m61 --> m311
  m63 --> m311
  m98 --> m311
  m101 --> m311
  m102 --> m311
  m103 --> m311
  m104 --> m311
  m105 --> m311
  m108 --> m311
  m109 --> m311
  m110 --> m311
  m111 --> m311
  m112 --> m311
  m113 --> m311
  m114 --> m311
  m115 --> m311
  m116 --> m311
  m117 --> m311
  m118 --> m311
  m120 --> m311
  m121 --> m311
  m122 --> m311
  m123 --> m311
  m124 --> m311
  m125 --> m311
  m126 --> m311
  m127 --> m311
  m128 --> m311
  m129 --> m311
  m130 --> m311
  m131 --> m311
  m132 --> m311
  m133 --> m311
  m134 --> m311
  m135 --> m311
  m136 --> m311
  m137 --> m311
  m138 --> m311
  m139 --> m311
  m140 --> m311
  m141 --> m311
  m142 --> m311
  m143 --> m311
  m144 --> m311
  m145 --> m311
  m146 --> m311
  m147 --> m311
  m148 --> m311
  m149 --> m311
  m150 --> m311
  m151 --> m311
  m152 --> m311
  m153 --> m311
  m154 --> m311
  m155 --> m311
  m156 --> m311
  m157 --> m311
  m158 --> m311
  m159 --> m311
  m160 --> m311
  m161 --> m311
  m162 --> m311
  m163 --> m311
  m164 --> m311
  m165 --> m311
  m166 --> m311
  m167 --> m311
  m168 --> m311
  m169 --> m311
  m171 --> m311
  m172 --> m311
  m173 --> m311
  m174 --> m311
  m175 --> m311
  m176 --> m311
  m178 --> m311
  m179 --> m311
  m180 --> m311
  m181 --> m311
  m182 --> m311
  m183 --> m311
  m184 --> m311
  m185 --> m311
  m186 --> m311
  m187 --> m311
  m188 --> m311
  m189 --> m311
  m190 --> m311
  m191 --> m311
  m192 --> m311
  m193 --> m311
  m194 --> m311
  m195 --> m311
  m196 --> m311
  m197 --> m311
  m198 --> m311
  m199 --> m311
  m200 --> m311
  m201 --> m311
  m202 --> m311
  m203 --> m311
  m204 --> m311
  m205 --> m311
  m207 --> m311
  m208 --> m311
  m209 --> m311
  m211 --> m311
  m212 --> m311
  m213 --> m311
  m214 --> m311
  m215 --> m311
  m216 --> m311
  m217 --> m311
  m218 --> m311
  m219 --> m311
  m220 --> m311
  m221 --> m311
  m222 --> m311
  m223 --> m311
  m224 --> m311
  m225 --> m311
  m226 --> m311
  m227 --> m311
  m228 --> m311
  m229 --> m311
  m230 --> m311
  m231 --> m311
  m232 --> m311
  m233 --> m311
  m234 --> m311
  m235 --> m311
  m236 --> m311
  m237 --> m311
  m238 --> m311
  m239 --> m311
  m240 --> m311
  m241 --> m311
  m242 --> m311
  m243 --> m311
  m244 --> m311
  m245 --> m311
  m246 --> m311
  m247 --> m311
  m248 --> m311
  m249 --> m311
  m250 --> m311
  m251 --> m311
  m252 --> m311
  m253 --> m311
  m254 --> m311
  m255 --> m311
  m256 --> m311
  m257 --> m311
  m258 --> m311
  m259 --> m311
  m260 --> m311
  m261 --> m311
  m262 --> m311
  m263 --> m311
  m264 --> m311
  m265 --> m311
  m266 --> m311
  m267 --> m311
  m268 --> m311
  m285 --> m311
  m66 --> m311
  m92 --> m311
  m93 --> m311
  m290 --> m311
  m277 --> m311
  m278 --> m311
  m280 --> m311
  m18 --> m312
  m20 --> m312
  m310 --> m312
  m311 --> m312
```
