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
    m270["ITA.S127.ResearchCreditRecapture"]
    m271["ITA.S95.AffiliateGainCurrency"]
    m272["ITA.S127.CarbonRebate"]
    m273["ITA.S127.RelatedSupplies"]
    m274["ITA.S142.FinancialInstitutionDebt"]
    m275["ITA.S3.CorporateYear"]
    m276["ITA.S50.BadDebtPersonalUse"]
    m277["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m278["Lemmas.SuperficialLoss"]
    m279["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m280["Transactions.SpouseRepurchase"]
    m281["Transactions.SiblingAndLateRepurchase"]
    m282["Transactions.TfsaContribution"]
    m283["Transactions.HoldcoRepurchase"]
    m284["Transactions.Crystallization"]
    m285["Transactions.SaleThroughHoldco"]
    m286["Transactions.PostMortemPipeline"]
    m287["Transactions.EstateFreeze"]
    m288["Transactions.DonatingShares"]
    m289["Transactions.InvestmentIncomeIntegration"]
    m290["Transactions.EligibleDesignation"]
    m291["Transactions.CrystallizationMinimumTax"]
    m292["Transactions.DebtSwap"]
    m293["Transactions.AttendantCare"]
    m294["Transactions.PensionSplit"]
    m295["Transactions.SalaryOrDividend"]
    m296["Transactions.SupportArrears"]
    m297["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m298["Blueprints.SuperficialLoss"]
    m299["Blueprints.SpouseRepurchase"]
    m300["Blueprints.SiblingAndLateRepurchase"]
    m301["Blueprints.TfsaContribution"]
    m302["Blueprints.HoldcoRepurchase"]
    m303["Blueprints.Crystallization"]
    m304["Blueprints.SaleThroughHoldco"]
    m305["Blueprints.PostMortemPipeline"]
    m306["Blueprints.EstateFreeze"]
    m307["Blueprints.DonatingShares"]
    m308["Blueprints.InvestmentIncomeIntegration"]
    m309["Blueprints.EligibleDesignation"]
    m310["Blueprints.CrystallizationMinimumTax"]
    m311["Blueprints.DebtSwap"]
    m312["Blueprints.AttendantCare"]
    m313["Blueprints.PensionSplit"]
    m314["Blueprints.SalaryOrDividend"]
    m315["Blueprints.SupportArrears"]
    m316["Blueprints.SisterCompanyRepurchase"]
    m317["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m318["Graphs.All"]
  end
  subgraph Root["Root"]
    m319["Canteen"]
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
  m2 --> m270
  m4 --> m270
  m2 --> m271
  m4 --> m271
  m2 --> m272
  m4 --> m272
  m2 --> m273
  m4 --> m273
  m2 --> m274
  m4 --> m274
  m43 --> m275
  m44 --> m275
  m56 --> m275
  m106 --> m275
  m97 --> m275
  m107 --> m275
  m99 --> m275
  m59 --> m275
  m12 --> m276
  m10 --> m276
  m2 --> m276
  m23 --> m277
  m23 --> m278
  m37 --> m279
  m24 --> m280
  m278 --> m280
  m27 --> m280
  m28 --> m280
  m24 --> m281
  m28 --> m281
  m278 --> m281
  m36 --> m282
  m28 --> m282
  m36 --> m283
  m27 --> m283
  m29 --> m283
  m51 --> m284
  m52 --> m284
  m55 --> m284
  m27 --> m284
  m56 --> m285
  m59 --> m285
  m47 --> m286
  m51 --> m286
  m55 --> m286
  m60 --> m287
  m95 --> m287
  m100 --> m288
  m91 --> m289
  m97 --> m289
  m91 --> m290
  m99 --> m290
  m100 --> m291
  m100 --> m292
  m27 --> m292
  m100 --> m293
  m100 --> m294
  m100 --> m295
  m96 --> m295
  m100 --> m296
  m37 --> m297
  m29 --> m297
  m16 --> m298
  m278 --> m298
  m26 --> m298
  m27 --> m298
  m28 --> m298
  m31 --> m298
  m46 --> m298
  m47 --> m298
  m49 --> m298
  m53 --> m298
  m58 --> m298
  m60 --> m298
  m61 --> m298
  m62 --> m298
  m63 --> m298
  m64 --> m298
  m66 --> m298
  m67 --> m298
  m92 --> m298
  m93 --> m298
  m94 --> m298
  m95 --> m298
  m98 --> m298
  m100 --> m298
  m101 --> m298
  m102 --> m298
  m103 --> m298
  m104 --> m298
  m105 --> m298
  m108 --> m298
  m109 --> m298
  m110 --> m298
  m111 --> m298
  m112 --> m298
  m113 --> m298
  m114 --> m298
  m115 --> m298
  m116 --> m298
  m117 --> m298
  m118 --> m298
  m120 --> m298
  m121 --> m298
  m122 --> m298
  m123 --> m298
  m124 --> m298
  m125 --> m298
  m126 --> m298
  m127 --> m298
  m128 --> m298
  m129 --> m298
  m130 --> m298
  m131 --> m298
  m132 --> m298
  m133 --> m298
  m134 --> m298
  m135 --> m298
  m136 --> m298
  m139 --> m298
  m140 --> m298
  m141 --> m298
  m142 --> m298
  m143 --> m298
  m144 --> m298
  m145 --> m298
  m146 --> m298
  m147 --> m298
  m148 --> m298
  m149 --> m298
  m150 --> m298
  m151 --> m298
  m152 --> m298
  m153 --> m298
  m154 --> m298
  m155 --> m298
  m156 --> m298
  m157 --> m298
  m158 --> m298
  m159 --> m298
  m160 --> m298
  m161 --> m298
  m162 --> m298
  m163 --> m298
  m164 --> m298
  m165 --> m298
  m166 --> m298
  m167 --> m298
  m168 --> m298
  m169 --> m298
  m171 --> m298
  m172 --> m298
  m173 --> m298
  m174 --> m298
  m175 --> m298
  m176 --> m298
  m178 --> m298
  m179 --> m298
  m180 --> m298
  m181 --> m298
  m182 --> m298
  m183 --> m298
  m184 --> m298
  m185 --> m298
  m186 --> m298
  m187 --> m298
  m188 --> m298
  m189 --> m298
  m190 --> m298
  m191 --> m298
  m192 --> m298
  m193 --> m298
  m194 --> m298
  m195 --> m298
  m196 --> m298
  m197 --> m298
  m198 --> m298
  m199 --> m298
  m200 --> m298
  m201 --> m298
  m202 --> m298
  m203 --> m298
  m204 --> m298
  m205 --> m298
  m207 --> m298
  m208 --> m298
  m209 --> m298
  m211 --> m298
  m212 --> m298
  m213 --> m298
  m214 --> m298
  m215 --> m298
  m216 --> m298
  m217 --> m298
  m218 --> m298
  m219 --> m298
  m220 --> m298
  m221 --> m298
  m222 --> m298
  m223 --> m298
  m224 --> m298
  m225 --> m298
  m226 --> m298
  m227 --> m298
  m228 --> m298
  m229 --> m298
  m230 --> m298
  m231 --> m298
  m232 --> m298
  m233 --> m298
  m234 --> m298
  m235 --> m298
  m236 --> m298
  m237 --> m298
  m238 --> m298
  m239 --> m298
  m240 --> m298
  m241 --> m298
  m242 --> m298
  m243 --> m298
  m244 --> m298
  m245 --> m298
  m246 --> m298
  m247 --> m298
  m248 --> m298
  m249 --> m298
  m250 --> m298
  m251 --> m298
  m252 --> m298
  m253 --> m298
  m254 --> m298
  m255 --> m298
  m256 --> m298
  m257 --> m298
  m258 --> m298
  m259 --> m298
  m260 --> m298
  m261 --> m298
  m262 --> m298
  m263 --> m298
  m264 --> m298
  m265 --> m298
  m266 --> m298
  m267 --> m298
  m268 --> m298
  m269 --> m298
  m270 --> m298
  m271 --> m298
  m272 --> m298
  m273 --> m298
  m274 --> m298
  m137 --> m298
  m138 --> m298
  m275 --> m298
  m276 --> m298
  m279 --> m298
  m16 --> m299
  m280 --> m299
  m25 --> m299
  m277 --> m299
  m42 --> m299
  m16 --> m300
  m17 --> m300
  m281 --> m300
  m277 --> m300
  m16 --> m301
  m17 --> m301
  m282 --> m301
  m277 --> m301
  m16 --> m302
  m283 --> m302
  m277 --> m302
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
  m16 --> m312
  m293 --> m312
  m16 --> m313
  m294 --> m313
  m16 --> m314
  m295 --> m314
  m16 --> m315
  m296 --> m315
  m16 --> m316
  m297 --> m316
  m298 --> m317
  m299 --> m317
  m300 --> m317
  m301 --> m317
  m302 --> m317
  m316 --> m317
  m303 --> m317
  m304 --> m317
  m305 --> m317
  m306 --> m317
  m307 --> m317
  m308 --> m317
  m309 --> m317
  m310 --> m317
  m311 --> m317
  m312 --> m317
  m313 --> m317
  m314 --> m317
  m315 --> m317
  m22 --> m318
  m21 --> m318
  m277 --> m318
  m26 --> m318
  m280 --> m318
  m281 --> m318
  m282 --> m318
  m283 --> m318
  m31 --> m318
  m276 --> m318
  m46 --> m318
  m47 --> m318
  m49 --> m318
  m53 --> m318
  m61 --> m318
  m63 --> m318
  m98 --> m318
  m101 --> m318
  m102 --> m318
  m103 --> m318
  m104 --> m318
  m105 --> m318
  m108 --> m318
  m109 --> m318
  m110 --> m318
  m111 --> m318
  m112 --> m318
  m113 --> m318
  m114 --> m318
  m115 --> m318
  m116 --> m318
  m117 --> m318
  m118 --> m318
  m120 --> m318
  m121 --> m318
  m122 --> m318
  m123 --> m318
  m124 --> m318
  m125 --> m318
  m126 --> m318
  m127 --> m318
  m128 --> m318
  m129 --> m318
  m130 --> m318
  m131 --> m318
  m132 --> m318
  m133 --> m318
  m134 --> m318
  m135 --> m318
  m136 --> m318
  m137 --> m318
  m138 --> m318
  m139 --> m318
  m140 --> m318
  m141 --> m318
  m142 --> m318
  m143 --> m318
  m144 --> m318
  m145 --> m318
  m146 --> m318
  m147 --> m318
  m148 --> m318
  m149 --> m318
  m150 --> m318
  m151 --> m318
  m152 --> m318
  m153 --> m318
  m154 --> m318
  m155 --> m318
  m156 --> m318
  m157 --> m318
  m158 --> m318
  m159 --> m318
  m160 --> m318
  m161 --> m318
  m162 --> m318
  m163 --> m318
  m164 --> m318
  m165 --> m318
  m166 --> m318
  m167 --> m318
  m168 --> m318
  m169 --> m318
  m171 --> m318
  m172 --> m318
  m173 --> m318
  m174 --> m318
  m175 --> m318
  m176 --> m318
  m178 --> m318
  m179 --> m318
  m180 --> m318
  m181 --> m318
  m182 --> m318
  m183 --> m318
  m184 --> m318
  m185 --> m318
  m186 --> m318
  m187 --> m318
  m188 --> m318
  m189 --> m318
  m190 --> m318
  m191 --> m318
  m192 --> m318
  m193 --> m318
  m194 --> m318
  m195 --> m318
  m196 --> m318
  m197 --> m318
  m198 --> m318
  m199 --> m318
  m200 --> m318
  m201 --> m318
  m202 --> m318
  m203 --> m318
  m204 --> m318
  m205 --> m318
  m207 --> m318
  m208 --> m318
  m209 --> m318
  m211 --> m318
  m212 --> m318
  m213 --> m318
  m214 --> m318
  m215 --> m318
  m216 --> m318
  m217 --> m318
  m218 --> m318
  m219 --> m318
  m220 --> m318
  m221 --> m318
  m222 --> m318
  m223 --> m318
  m224 --> m318
  m225 --> m318
  m226 --> m318
  m227 --> m318
  m228 --> m318
  m229 --> m318
  m230 --> m318
  m231 --> m318
  m232 --> m318
  m233 --> m318
  m234 --> m318
  m235 --> m318
  m236 --> m318
  m237 --> m318
  m238 --> m318
  m239 --> m318
  m240 --> m318
  m241 --> m318
  m242 --> m318
  m243 --> m318
  m244 --> m318
  m245 --> m318
  m246 --> m318
  m247 --> m318
  m248 --> m318
  m249 --> m318
  m250 --> m318
  m251 --> m318
  m252 --> m318
  m253 --> m318
  m254 --> m318
  m255 --> m318
  m256 --> m318
  m257 --> m318
  m258 --> m318
  m259 --> m318
  m260 --> m318
  m261 --> m318
  m262 --> m318
  m263 --> m318
  m264 --> m318
  m265 --> m318
  m266 --> m318
  m267 --> m318
  m268 --> m318
  m269 --> m318
  m270 --> m318
  m271 --> m318
  m272 --> m318
  m273 --> m318
  m274 --> m318
  m275 --> m318
  m292 --> m318
  m66 --> m318
  m92 --> m318
  m93 --> m318
  m297 --> m318
  m284 --> m318
  m285 --> m318
  m287 --> m318
  m18 --> m319
  m20 --> m319
  m317 --> m319
  m318 --> m319
```
