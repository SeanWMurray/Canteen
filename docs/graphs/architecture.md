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
    m275["ITA.S142.DebtAccrual"]
    m276["ITA.S142.FinancialInstitutions"]
    m277["ITA.S147.EmployerPensionContributions"]
    m278["ITA.S127.AssistanceRepayments"]
    m279["ITA.S161.LateTax"]
    m280["ITA.S3.CorporateYear"]
    m281["ITA.S50.BadDebtPersonalUse"]
    m282["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m283["Lemmas.SuperficialLoss"]
    m284["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m285["Transactions.SpouseRepurchase"]
    m286["Transactions.SiblingAndLateRepurchase"]
    m287["Transactions.TfsaContribution"]
    m288["Transactions.HoldcoRepurchase"]
    m289["Transactions.Crystallization"]
    m290["Transactions.SaleThroughHoldco"]
    m291["Transactions.PostMortemPipeline"]
    m292["Transactions.EstateFreeze"]
    m293["Transactions.DonatingShares"]
    m294["Transactions.InvestmentIncomeIntegration"]
    m295["Transactions.EligibleDesignation"]
    m296["Transactions.CrystallizationMinimumTax"]
    m297["Transactions.DebtSwap"]
    m298["Transactions.AttendantCare"]
    m299["Transactions.PensionSplit"]
    m300["Transactions.SalaryOrDividend"]
    m301["Transactions.SupportArrears"]
    m302["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m303["Blueprints.SuperficialLoss"]
    m304["Blueprints.SpouseRepurchase"]
    m305["Blueprints.SiblingAndLateRepurchase"]
    m306["Blueprints.TfsaContribution"]
    m307["Blueprints.HoldcoRepurchase"]
    m308["Blueprints.Crystallization"]
    m309["Blueprints.SaleThroughHoldco"]
    m310["Blueprints.PostMortemPipeline"]
    m311["Blueprints.EstateFreeze"]
    m312["Blueprints.DonatingShares"]
    m313["Blueprints.InvestmentIncomeIntegration"]
    m314["Blueprints.EligibleDesignation"]
    m315["Blueprints.CrystallizationMinimumTax"]
    m316["Blueprints.DebtSwap"]
    m317["Blueprints.AttendantCare"]
    m318["Blueprints.PensionSplit"]
    m319["Blueprints.SalaryOrDividend"]
    m320["Blueprints.SupportArrears"]
    m321["Blueprints.SisterCompanyRepurchase"]
    m322["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m323["Graphs.All"]
  end
  subgraph Root["Root"]
    m324["Canteen"]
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
  m2 --> m275
  m4 --> m275
  m2 --> m276
  m4 --> m276
  m2 --> m277
  m4 --> m277
  m199 --> m278
  m2 --> m279
  m4 --> m279
  m43 --> m280
  m44 --> m280
  m56 --> m280
  m106 --> m280
  m97 --> m280
  m107 --> m280
  m99 --> m280
  m59 --> m280
  m12 --> m281
  m10 --> m281
  m2 --> m281
  m23 --> m282
  m23 --> m283
  m37 --> m284
  m24 --> m285
  m283 --> m285
  m27 --> m285
  m28 --> m285
  m24 --> m286
  m28 --> m286
  m283 --> m286
  m36 --> m287
  m28 --> m287
  m36 --> m288
  m27 --> m288
  m29 --> m288
  m51 --> m289
  m52 --> m289
  m55 --> m289
  m27 --> m289
  m56 --> m290
  m59 --> m290
  m47 --> m291
  m51 --> m291
  m55 --> m291
  m60 --> m292
  m95 --> m292
  m100 --> m293
  m91 --> m294
  m97 --> m294
  m91 --> m295
  m99 --> m295
  m100 --> m296
  m100 --> m297
  m27 --> m297
  m100 --> m298
  m100 --> m299
  m100 --> m300
  m96 --> m300
  m100 --> m301
  m37 --> m302
  m29 --> m302
  m16 --> m303
  m283 --> m303
  m26 --> m303
  m27 --> m303
  m28 --> m303
  m31 --> m303
  m46 --> m303
  m47 --> m303
  m49 --> m303
  m53 --> m303
  m58 --> m303
  m60 --> m303
  m61 --> m303
  m62 --> m303
  m63 --> m303
  m64 --> m303
  m66 --> m303
  m67 --> m303
  m92 --> m303
  m93 --> m303
  m94 --> m303
  m95 --> m303
  m98 --> m303
  m100 --> m303
  m101 --> m303
  m102 --> m303
  m103 --> m303
  m104 --> m303
  m105 --> m303
  m108 --> m303
  m109 --> m303
  m110 --> m303
  m111 --> m303
  m112 --> m303
  m113 --> m303
  m114 --> m303
  m115 --> m303
  m116 --> m303
  m117 --> m303
  m118 --> m303
  m120 --> m303
  m121 --> m303
  m122 --> m303
  m123 --> m303
  m124 --> m303
  m125 --> m303
  m126 --> m303
  m127 --> m303
  m128 --> m303
  m129 --> m303
  m130 --> m303
  m131 --> m303
  m132 --> m303
  m133 --> m303
  m134 --> m303
  m135 --> m303
  m136 --> m303
  m139 --> m303
  m140 --> m303
  m141 --> m303
  m142 --> m303
  m143 --> m303
  m144 --> m303
  m145 --> m303
  m146 --> m303
  m147 --> m303
  m148 --> m303
  m149 --> m303
  m150 --> m303
  m151 --> m303
  m152 --> m303
  m153 --> m303
  m154 --> m303
  m155 --> m303
  m156 --> m303
  m157 --> m303
  m158 --> m303
  m159 --> m303
  m160 --> m303
  m161 --> m303
  m162 --> m303
  m163 --> m303
  m164 --> m303
  m165 --> m303
  m166 --> m303
  m167 --> m303
  m168 --> m303
  m169 --> m303
  m171 --> m303
  m172 --> m303
  m173 --> m303
  m174 --> m303
  m175 --> m303
  m176 --> m303
  m178 --> m303
  m179 --> m303
  m180 --> m303
  m181 --> m303
  m182 --> m303
  m183 --> m303
  m184 --> m303
  m185 --> m303
  m186 --> m303
  m187 --> m303
  m188 --> m303
  m189 --> m303
  m190 --> m303
  m191 --> m303
  m192 --> m303
  m193 --> m303
  m194 --> m303
  m195 --> m303
  m196 --> m303
  m197 --> m303
  m198 --> m303
  m200 --> m303
  m201 --> m303
  m202 --> m303
  m203 --> m303
  m204 --> m303
  m205 --> m303
  m207 --> m303
  m208 --> m303
  m209 --> m303
  m211 --> m303
  m212 --> m303
  m213 --> m303
  m214 --> m303
  m215 --> m303
  m216 --> m303
  m217 --> m303
  m218 --> m303
  m219 --> m303
  m220 --> m303
  m221 --> m303
  m222 --> m303
  m223 --> m303
  m224 --> m303
  m225 --> m303
  m226 --> m303
  m227 --> m303
  m228 --> m303
  m229 --> m303
  m230 --> m303
  m231 --> m303
  m232 --> m303
  m233 --> m303
  m234 --> m303
  m235 --> m303
  m236 --> m303
  m237 --> m303
  m238 --> m303
  m239 --> m303
  m240 --> m303
  m241 --> m303
  m242 --> m303
  m243 --> m303
  m244 --> m303
  m245 --> m303
  m246 --> m303
  m247 --> m303
  m248 --> m303
  m249 --> m303
  m250 --> m303
  m251 --> m303
  m252 --> m303
  m253 --> m303
  m254 --> m303
  m255 --> m303
  m256 --> m303
  m257 --> m303
  m258 --> m303
  m259 --> m303
  m260 --> m303
  m261 --> m303
  m262 --> m303
  m263 --> m303
  m264 --> m303
  m265 --> m303
  m266 --> m303
  m267 --> m303
  m268 --> m303
  m269 --> m303
  m270 --> m303
  m271 --> m303
  m272 --> m303
  m273 --> m303
  m274 --> m303
  m275 --> m303
  m276 --> m303
  m277 --> m303
  m278 --> m303
  m279 --> m303
  m137 --> m303
  m138 --> m303
  m280 --> m303
  m281 --> m303
  m284 --> m303
  m16 --> m304
  m285 --> m304
  m25 --> m304
  m282 --> m304
  m42 --> m304
  m16 --> m305
  m17 --> m305
  m286 --> m305
  m282 --> m305
  m16 --> m306
  m17 --> m306
  m287 --> m306
  m282 --> m306
  m16 --> m307
  m288 --> m307
  m282 --> m307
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
  m16 --> m317
  m298 --> m317
  m16 --> m318
  m299 --> m318
  m16 --> m319
  m300 --> m319
  m16 --> m320
  m301 --> m320
  m16 --> m321
  m302 --> m321
  m303 --> m322
  m304 --> m322
  m305 --> m322
  m306 --> m322
  m307 --> m322
  m321 --> m322
  m308 --> m322
  m309 --> m322
  m310 --> m322
  m311 --> m322
  m312 --> m322
  m313 --> m322
  m314 --> m322
  m315 --> m322
  m316 --> m322
  m317 --> m322
  m318 --> m322
  m319 --> m322
  m320 --> m322
  m22 --> m323
  m21 --> m323
  m282 --> m323
  m26 --> m323
  m285 --> m323
  m286 --> m323
  m287 --> m323
  m288 --> m323
  m31 --> m323
  m281 --> m323
  m46 --> m323
  m47 --> m323
  m49 --> m323
  m53 --> m323
  m61 --> m323
  m63 --> m323
  m98 --> m323
  m101 --> m323
  m102 --> m323
  m103 --> m323
  m104 --> m323
  m105 --> m323
  m108 --> m323
  m109 --> m323
  m110 --> m323
  m111 --> m323
  m112 --> m323
  m113 --> m323
  m114 --> m323
  m115 --> m323
  m116 --> m323
  m117 --> m323
  m118 --> m323
  m120 --> m323
  m121 --> m323
  m122 --> m323
  m123 --> m323
  m124 --> m323
  m125 --> m323
  m126 --> m323
  m127 --> m323
  m128 --> m323
  m129 --> m323
  m130 --> m323
  m131 --> m323
  m132 --> m323
  m133 --> m323
  m134 --> m323
  m135 --> m323
  m136 --> m323
  m137 --> m323
  m138 --> m323
  m139 --> m323
  m140 --> m323
  m141 --> m323
  m142 --> m323
  m143 --> m323
  m144 --> m323
  m145 --> m323
  m146 --> m323
  m147 --> m323
  m148 --> m323
  m149 --> m323
  m150 --> m323
  m151 --> m323
  m152 --> m323
  m153 --> m323
  m154 --> m323
  m155 --> m323
  m156 --> m323
  m157 --> m323
  m158 --> m323
  m159 --> m323
  m160 --> m323
  m161 --> m323
  m162 --> m323
  m163 --> m323
  m164 --> m323
  m165 --> m323
  m166 --> m323
  m167 --> m323
  m168 --> m323
  m169 --> m323
  m171 --> m323
  m172 --> m323
  m173 --> m323
  m174 --> m323
  m175 --> m323
  m176 --> m323
  m178 --> m323
  m179 --> m323
  m180 --> m323
  m181 --> m323
  m182 --> m323
  m183 --> m323
  m184 --> m323
  m185 --> m323
  m186 --> m323
  m187 --> m323
  m188 --> m323
  m189 --> m323
  m190 --> m323
  m191 --> m323
  m192 --> m323
  m193 --> m323
  m194 --> m323
  m195 --> m323
  m196 --> m323
  m197 --> m323
  m198 --> m323
  m200 --> m323
  m201 --> m323
  m202 --> m323
  m203 --> m323
  m204 --> m323
  m205 --> m323
  m207 --> m323
  m208 --> m323
  m209 --> m323
  m211 --> m323
  m212 --> m323
  m213 --> m323
  m214 --> m323
  m215 --> m323
  m216 --> m323
  m217 --> m323
  m218 --> m323
  m219 --> m323
  m220 --> m323
  m221 --> m323
  m222 --> m323
  m223 --> m323
  m224 --> m323
  m225 --> m323
  m226 --> m323
  m227 --> m323
  m228 --> m323
  m229 --> m323
  m230 --> m323
  m231 --> m323
  m232 --> m323
  m233 --> m323
  m234 --> m323
  m235 --> m323
  m236 --> m323
  m237 --> m323
  m238 --> m323
  m239 --> m323
  m240 --> m323
  m241 --> m323
  m242 --> m323
  m243 --> m323
  m244 --> m323
  m245 --> m323
  m246 --> m323
  m247 --> m323
  m248 --> m323
  m249 --> m323
  m250 --> m323
  m251 --> m323
  m252 --> m323
  m253 --> m323
  m254 --> m323
  m255 --> m323
  m256 --> m323
  m257 --> m323
  m258 --> m323
  m259 --> m323
  m260 --> m323
  m261 --> m323
  m262 --> m323
  m263 --> m323
  m264 --> m323
  m265 --> m323
  m266 --> m323
  m267 --> m323
  m268 --> m323
  m269 --> m323
  m270 --> m323
  m271 --> m323
  m272 --> m323
  m273 --> m323
  m274 --> m323
  m275 --> m323
  m276 --> m323
  m277 --> m323
  m278 --> m323
  m279 --> m323
  m280 --> m323
  m297 --> m323
  m66 --> m323
  m92 --> m323
  m93 --> m323
  m302 --> m323
  m289 --> m323
  m290 --> m323
  m292 --> m323
  m18 --> m324
  m20 --> m324
  m322 --> m324
  m323 --> m324
```
