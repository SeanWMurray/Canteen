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
    m280["ITA.S233.ForeignReporting"]
    m281["ITA.S250.CorporateResidence"]
    m282["ITA.S138.InsuranceReserves"]
    m283["ITA.S142.MarkToMarketChanges"]
    m284["ITA.S212.DeemedResidence"]
    m285["ITA.S138.DesignatedInsuranceProperty"]
    m286["ITA.S219.InsurerBranchTax"]
    m287["ITA.S131.MutualFundCorporations"]
    m288["ITA.S260.SecuritiesLending"]
    m289["ITA.S88.WindingUpLosses"]
    m290["ITA.S18.LandAndSoftCosts"]
    m291["ITA.S3.CorporateYear"]
    m292["ITA.S50.BadDebtPersonalUse"]
    m293["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m294["Lemmas.SuperficialLoss"]
    m295["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m296["Transactions.SpouseRepurchase"]
    m297["Transactions.SiblingAndLateRepurchase"]
    m298["Transactions.TfsaContribution"]
    m299["Transactions.HoldcoRepurchase"]
    m300["Transactions.Crystallization"]
    m301["Transactions.SaleThroughHoldco"]
    m302["Transactions.PostMortemPipeline"]
    m303["Transactions.EstateFreeze"]
    m304["Transactions.DonatingShares"]
    m305["Transactions.InvestmentIncomeIntegration"]
    m306["Transactions.EligibleDesignation"]
    m307["Transactions.CrystallizationMinimumTax"]
    m308["Transactions.DebtSwap"]
    m309["Transactions.AttendantCare"]
    m310["Transactions.PensionSplit"]
    m311["Transactions.SalaryOrDividend"]
    m312["Transactions.SupportArrears"]
    m313["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m314["Blueprints.SuperficialLoss"]
    m315["Blueprints.SpouseRepurchase"]
    m316["Blueprints.SiblingAndLateRepurchase"]
    m317["Blueprints.TfsaContribution"]
    m318["Blueprints.HoldcoRepurchase"]
    m319["Blueprints.Crystallization"]
    m320["Blueprints.SaleThroughHoldco"]
    m321["Blueprints.PostMortemPipeline"]
    m322["Blueprints.EstateFreeze"]
    m323["Blueprints.DonatingShares"]
    m324["Blueprints.InvestmentIncomeIntegration"]
    m325["Blueprints.EligibleDesignation"]
    m326["Blueprints.CrystallizationMinimumTax"]
    m327["Blueprints.DebtSwap"]
    m328["Blueprints.AttendantCare"]
    m329["Blueprints.PensionSplit"]
    m330["Blueprints.SalaryOrDividend"]
    m331["Blueprints.SupportArrears"]
    m332["Blueprints.SisterCompanyRepurchase"]
    m333["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m334["Graphs.All"]
  end
  subgraph Root["Root"]
    m335["Canteen"]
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
  m2 --> m280
  m4 --> m280
  m2 --> m281
  m4 --> m281
  m2 --> m282
  m4 --> m282
  m2 --> m283
  m4 --> m283
  m117 --> m284
  m2 --> m285
  m4 --> m285
  m2 --> m286
  m4 --> m286
  m2 --> m287
  m4 --> m287
  m2 --> m288
  m4 --> m288
  m2 --> m289
  m4 --> m289
  m2 --> m290
  m4 --> m290
  m43 --> m291
  m44 --> m291
  m56 --> m291
  m106 --> m291
  m97 --> m291
  m107 --> m291
  m99 --> m291
  m59 --> m291
  m12 --> m292
  m10 --> m292
  m2 --> m292
  m23 --> m293
  m23 --> m294
  m37 --> m295
  m24 --> m296
  m294 --> m296
  m27 --> m296
  m28 --> m296
  m24 --> m297
  m28 --> m297
  m294 --> m297
  m36 --> m298
  m28 --> m298
  m36 --> m299
  m27 --> m299
  m29 --> m299
  m51 --> m300
  m52 --> m300
  m55 --> m300
  m27 --> m300
  m56 --> m301
  m59 --> m301
  m47 --> m302
  m51 --> m302
  m55 --> m302
  m60 --> m303
  m95 --> m303
  m100 --> m304
  m91 --> m305
  m97 --> m305
  m91 --> m306
  m99 --> m306
  m100 --> m307
  m100 --> m308
  m27 --> m308
  m100 --> m309
  m100 --> m310
  m100 --> m311
  m96 --> m311
  m100 --> m312
  m37 --> m313
  m29 --> m313
  m16 --> m314
  m294 --> m314
  m26 --> m314
  m27 --> m314
  m28 --> m314
  m31 --> m314
  m46 --> m314
  m47 --> m314
  m49 --> m314
  m53 --> m314
  m58 --> m314
  m60 --> m314
  m61 --> m314
  m62 --> m314
  m63 --> m314
  m64 --> m314
  m66 --> m314
  m67 --> m314
  m92 --> m314
  m93 --> m314
  m94 --> m314
  m95 --> m314
  m98 --> m314
  m100 --> m314
  m101 --> m314
  m102 --> m314
  m103 --> m314
  m104 --> m314
  m105 --> m314
  m108 --> m314
  m109 --> m314
  m110 --> m314
  m111 --> m314
  m112 --> m314
  m113 --> m314
  m114 --> m314
  m115 --> m314
  m116 --> m314
  m118 --> m314
  m120 --> m314
  m121 --> m314
  m122 --> m314
  m123 --> m314
  m124 --> m314
  m125 --> m314
  m126 --> m314
  m127 --> m314
  m128 --> m314
  m129 --> m314
  m130 --> m314
  m131 --> m314
  m132 --> m314
  m133 --> m314
  m134 --> m314
  m135 --> m314
  m136 --> m314
  m139 --> m314
  m140 --> m314
  m141 --> m314
  m142 --> m314
  m143 --> m314
  m144 --> m314
  m145 --> m314
  m146 --> m314
  m147 --> m314
  m148 --> m314
  m149 --> m314
  m150 --> m314
  m151 --> m314
  m152 --> m314
  m153 --> m314
  m154 --> m314
  m155 --> m314
  m156 --> m314
  m157 --> m314
  m158 --> m314
  m159 --> m314
  m160 --> m314
  m161 --> m314
  m162 --> m314
  m163 --> m314
  m164 --> m314
  m165 --> m314
  m166 --> m314
  m167 --> m314
  m168 --> m314
  m169 --> m314
  m171 --> m314
  m172 --> m314
  m173 --> m314
  m174 --> m314
  m175 --> m314
  m176 --> m314
  m178 --> m314
  m179 --> m314
  m180 --> m314
  m181 --> m314
  m182 --> m314
  m183 --> m314
  m184 --> m314
  m185 --> m314
  m186 --> m314
  m187 --> m314
  m188 --> m314
  m189 --> m314
  m190 --> m314
  m191 --> m314
  m192 --> m314
  m193 --> m314
  m194 --> m314
  m195 --> m314
  m196 --> m314
  m197 --> m314
  m198 --> m314
  m200 --> m314
  m201 --> m314
  m202 --> m314
  m203 --> m314
  m204 --> m314
  m205 --> m314
  m207 --> m314
  m208 --> m314
  m209 --> m314
  m211 --> m314
  m212 --> m314
  m213 --> m314
  m214 --> m314
  m215 --> m314
  m216 --> m314
  m217 --> m314
  m218 --> m314
  m219 --> m314
  m220 --> m314
  m221 --> m314
  m222 --> m314
  m223 --> m314
  m224 --> m314
  m225 --> m314
  m226 --> m314
  m227 --> m314
  m228 --> m314
  m229 --> m314
  m230 --> m314
  m231 --> m314
  m232 --> m314
  m233 --> m314
  m234 --> m314
  m235 --> m314
  m236 --> m314
  m237 --> m314
  m238 --> m314
  m239 --> m314
  m240 --> m314
  m241 --> m314
  m242 --> m314
  m243 --> m314
  m244 --> m314
  m245 --> m314
  m246 --> m314
  m247 --> m314
  m248 --> m314
  m249 --> m314
  m250 --> m314
  m251 --> m314
  m252 --> m314
  m253 --> m314
  m254 --> m314
  m255 --> m314
  m256 --> m314
  m257 --> m314
  m258 --> m314
  m259 --> m314
  m260 --> m314
  m261 --> m314
  m262 --> m314
  m263 --> m314
  m264 --> m314
  m265 --> m314
  m266 --> m314
  m267 --> m314
  m268 --> m314
  m269 --> m314
  m270 --> m314
  m271 --> m314
  m272 --> m314
  m273 --> m314
  m274 --> m314
  m275 --> m314
  m276 --> m314
  m277 --> m314
  m278 --> m314
  m279 --> m314
  m280 --> m314
  m281 --> m314
  m282 --> m314
  m283 --> m314
  m284 --> m314
  m285 --> m314
  m286 --> m314
  m287 --> m314
  m288 --> m314
  m289 --> m314
  m290 --> m314
  m137 --> m314
  m138 --> m314
  m291 --> m314
  m292 --> m314
  m295 --> m314
  m16 --> m315
  m296 --> m315
  m25 --> m315
  m293 --> m315
  m42 --> m315
  m16 --> m316
  m17 --> m316
  m297 --> m316
  m293 --> m316
  m16 --> m317
  m17 --> m317
  m298 --> m317
  m293 --> m317
  m16 --> m318
  m299 --> m318
  m293 --> m318
  m16 --> m319
  m300 --> m319
  m16 --> m320
  m301 --> m320
  m16 --> m321
  m302 --> m321
  m16 --> m322
  m303 --> m322
  m16 --> m323
  m304 --> m323
  m16 --> m324
  m305 --> m324
  m16 --> m325
  m306 --> m325
  m16 --> m326
  m307 --> m326
  m16 --> m327
  m308 --> m327
  m16 --> m328
  m309 --> m328
  m16 --> m329
  m310 --> m329
  m16 --> m330
  m311 --> m330
  m16 --> m331
  m312 --> m331
  m16 --> m332
  m313 --> m332
  m314 --> m333
  m315 --> m333
  m316 --> m333
  m317 --> m333
  m318 --> m333
  m332 --> m333
  m319 --> m333
  m320 --> m333
  m321 --> m333
  m322 --> m333
  m323 --> m333
  m324 --> m333
  m325 --> m333
  m326 --> m333
  m327 --> m333
  m328 --> m333
  m329 --> m333
  m330 --> m333
  m331 --> m333
  m22 --> m334
  m21 --> m334
  m293 --> m334
  m26 --> m334
  m296 --> m334
  m297 --> m334
  m298 --> m334
  m299 --> m334
  m31 --> m334
  m292 --> m334
  m46 --> m334
  m47 --> m334
  m49 --> m334
  m53 --> m334
  m61 --> m334
  m63 --> m334
  m98 --> m334
  m101 --> m334
  m102 --> m334
  m103 --> m334
  m104 --> m334
  m105 --> m334
  m108 --> m334
  m109 --> m334
  m110 --> m334
  m111 --> m334
  m112 --> m334
  m113 --> m334
  m114 --> m334
  m115 --> m334
  m116 --> m334
  m118 --> m334
  m120 --> m334
  m121 --> m334
  m122 --> m334
  m123 --> m334
  m124 --> m334
  m125 --> m334
  m126 --> m334
  m127 --> m334
  m128 --> m334
  m129 --> m334
  m130 --> m334
  m131 --> m334
  m132 --> m334
  m133 --> m334
  m134 --> m334
  m135 --> m334
  m136 --> m334
  m137 --> m334
  m138 --> m334
  m139 --> m334
  m140 --> m334
  m141 --> m334
  m142 --> m334
  m143 --> m334
  m144 --> m334
  m145 --> m334
  m146 --> m334
  m147 --> m334
  m148 --> m334
  m149 --> m334
  m150 --> m334
  m151 --> m334
  m152 --> m334
  m153 --> m334
  m154 --> m334
  m155 --> m334
  m156 --> m334
  m157 --> m334
  m158 --> m334
  m159 --> m334
  m160 --> m334
  m161 --> m334
  m162 --> m334
  m163 --> m334
  m164 --> m334
  m165 --> m334
  m166 --> m334
  m167 --> m334
  m168 --> m334
  m169 --> m334
  m171 --> m334
  m172 --> m334
  m173 --> m334
  m174 --> m334
  m175 --> m334
  m176 --> m334
  m178 --> m334
  m179 --> m334
  m180 --> m334
  m181 --> m334
  m182 --> m334
  m183 --> m334
  m184 --> m334
  m185 --> m334
  m186 --> m334
  m187 --> m334
  m188 --> m334
  m189 --> m334
  m190 --> m334
  m191 --> m334
  m192 --> m334
  m193 --> m334
  m194 --> m334
  m195 --> m334
  m196 --> m334
  m197 --> m334
  m198 --> m334
  m200 --> m334
  m201 --> m334
  m202 --> m334
  m203 --> m334
  m204 --> m334
  m205 --> m334
  m207 --> m334
  m208 --> m334
  m209 --> m334
  m211 --> m334
  m212 --> m334
  m213 --> m334
  m214 --> m334
  m215 --> m334
  m216 --> m334
  m217 --> m334
  m218 --> m334
  m219 --> m334
  m220 --> m334
  m221 --> m334
  m222 --> m334
  m223 --> m334
  m224 --> m334
  m225 --> m334
  m226 --> m334
  m227 --> m334
  m228 --> m334
  m229 --> m334
  m230 --> m334
  m231 --> m334
  m232 --> m334
  m233 --> m334
  m234 --> m334
  m235 --> m334
  m236 --> m334
  m237 --> m334
  m238 --> m334
  m239 --> m334
  m240 --> m334
  m241 --> m334
  m242 --> m334
  m243 --> m334
  m244 --> m334
  m245 --> m334
  m246 --> m334
  m247 --> m334
  m248 --> m334
  m249 --> m334
  m250 --> m334
  m251 --> m334
  m252 --> m334
  m253 --> m334
  m254 --> m334
  m255 --> m334
  m256 --> m334
  m257 --> m334
  m258 --> m334
  m259 --> m334
  m260 --> m334
  m261 --> m334
  m262 --> m334
  m263 --> m334
  m264 --> m334
  m265 --> m334
  m266 --> m334
  m267 --> m334
  m268 --> m334
  m269 --> m334
  m270 --> m334
  m271 --> m334
  m272 --> m334
  m273 --> m334
  m274 --> m334
  m275 --> m334
  m276 --> m334
  m277 --> m334
  m278 --> m334
  m279 --> m334
  m280 --> m334
  m281 --> m334
  m282 --> m334
  m283 --> m334
  m284 --> m334
  m285 --> m334
  m286 --> m334
  m287 --> m334
  m288 --> m334
  m289 --> m334
  m290 --> m334
  m291 --> m334
  m308 --> m334
  m66 --> m334
  m92 --> m334
  m93 --> m334
  m313 --> m334
  m300 --> m334
  m301 --> m334
  m303 --> m334
  m18 --> m335
  m20 --> m335
  m333 --> m335
  m334 --> m335
```
