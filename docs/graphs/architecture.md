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
    m291["ITA.S16_1.LeaseElection"]
    m292["ITA.S18_1.MatchableExpenditures"]
    m293["ITA.S143_2.TaxShelterInvestments"]
    m294["ITA.S80.DistressPreferredShares"]
    m295["ITA.S125_6.JournalismLabourCredit"]
    m296["ITA.S183_1.DividendSubstitutes"]
    m297["ITA.S125_2.ZeroEmissionManufacturing"]
    m298["ITA.S94_1.OffshoreInvestmentFunds"]
    m299["ITA.S80_3.LivestockDeferral"]
    m300["ITA.S125_7.WageSubsidy"]
    m301["ITA.S125_7.RentSubsidy"]
    m302["ITA.S125_7.RecoveryHiring"]
    m303["ITA.S122_1.SiftEntities"]
    m304["ITA.S20_3.WeakCurrencyDebt"]
    m305["ITA.S3.CorporateYear"]
    m306["ITA.S50.BadDebtPersonalUse"]
    m307["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m308["Lemmas.SuperficialLoss"]
    m309["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m310["Transactions.SpouseRepurchase"]
    m311["Transactions.SiblingAndLateRepurchase"]
    m312["Transactions.TfsaContribution"]
    m313["Transactions.HoldcoRepurchase"]
    m314["Transactions.Crystallization"]
    m315["Transactions.SaleThroughHoldco"]
    m316["Transactions.PostMortemPipeline"]
    m317["Transactions.EstateFreeze"]
    m318["Transactions.DonatingShares"]
    m319["Transactions.InvestmentIncomeIntegration"]
    m320["Transactions.EligibleDesignation"]
    m321["Transactions.CrystallizationMinimumTax"]
    m322["Transactions.DebtSwap"]
    m323["Transactions.AttendantCare"]
    m324["Transactions.PensionSplit"]
    m325["Transactions.SalaryOrDividend"]
    m326["Transactions.SupportArrears"]
    m327["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m328["Blueprints.SuperficialLoss"]
    m329["Blueprints.SpouseRepurchase"]
    m330["Blueprints.SiblingAndLateRepurchase"]
    m331["Blueprints.TfsaContribution"]
    m332["Blueprints.HoldcoRepurchase"]
    m333["Blueprints.Crystallization"]
    m334["Blueprints.SaleThroughHoldco"]
    m335["Blueprints.PostMortemPipeline"]
    m336["Blueprints.EstateFreeze"]
    m337["Blueprints.DonatingShares"]
    m338["Blueprints.InvestmentIncomeIntegration"]
    m339["Blueprints.EligibleDesignation"]
    m340["Blueprints.CrystallizationMinimumTax"]
    m341["Blueprints.DebtSwap"]
    m342["Blueprints.AttendantCare"]
    m343["Blueprints.PensionSplit"]
    m344["Blueprints.SalaryOrDividend"]
    m345["Blueprints.SupportArrears"]
    m346["Blueprints.SisterCompanyRepurchase"]
    m347["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m348["Graphs.All"]
  end
  subgraph Root["Root"]
    m349["Canteen"]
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
  m2 --> m291
  m4 --> m291
  m2 --> m292
  m4 --> m292
  m2 --> m293
  m4 --> m293
  m170 --> m294
  m2 --> m295
  m4 --> m295
  m2 --> m296
  m4 --> m296
  m2 --> m297
  m4 --> m297
  m2 --> m298
  m4 --> m298
  m2 --> m299
  m4 --> m299
  m2 --> m300
  m4 --> m300
  m300 --> m301
  m300 --> m302
  m2 --> m303
  m4 --> m303
  m2 --> m304
  m4 --> m304
  m43 --> m305
  m44 --> m305
  m56 --> m305
  m106 --> m305
  m97 --> m305
  m107 --> m305
  m99 --> m305
  m59 --> m305
  m12 --> m306
  m10 --> m306
  m2 --> m306
  m23 --> m307
  m23 --> m308
  m37 --> m309
  m24 --> m310
  m308 --> m310
  m27 --> m310
  m28 --> m310
  m24 --> m311
  m28 --> m311
  m308 --> m311
  m36 --> m312
  m28 --> m312
  m36 --> m313
  m27 --> m313
  m29 --> m313
  m51 --> m314
  m52 --> m314
  m55 --> m314
  m27 --> m314
  m56 --> m315
  m59 --> m315
  m47 --> m316
  m51 --> m316
  m55 --> m316
  m60 --> m317
  m95 --> m317
  m100 --> m318
  m91 --> m319
  m97 --> m319
  m91 --> m320
  m99 --> m320
  m100 --> m321
  m100 --> m322
  m27 --> m322
  m100 --> m323
  m100 --> m324
  m100 --> m325
  m96 --> m325
  m100 --> m326
  m37 --> m327
  m29 --> m327
  m16 --> m328
  m308 --> m328
  m26 --> m328
  m27 --> m328
  m28 --> m328
  m31 --> m328
  m46 --> m328
  m47 --> m328
  m49 --> m328
  m53 --> m328
  m58 --> m328
  m60 --> m328
  m61 --> m328
  m62 --> m328
  m63 --> m328
  m64 --> m328
  m66 --> m328
  m67 --> m328
  m92 --> m328
  m93 --> m328
  m94 --> m328
  m95 --> m328
  m98 --> m328
  m100 --> m328
  m101 --> m328
  m102 --> m328
  m103 --> m328
  m104 --> m328
  m105 --> m328
  m108 --> m328
  m109 --> m328
  m110 --> m328
  m111 --> m328
  m112 --> m328
  m113 --> m328
  m114 --> m328
  m115 --> m328
  m116 --> m328
  m118 --> m328
  m120 --> m328
  m121 --> m328
  m122 --> m328
  m123 --> m328
  m124 --> m328
  m125 --> m328
  m126 --> m328
  m127 --> m328
  m128 --> m328
  m129 --> m328
  m130 --> m328
  m131 --> m328
  m132 --> m328
  m133 --> m328
  m134 --> m328
  m135 --> m328
  m136 --> m328
  m139 --> m328
  m140 --> m328
  m141 --> m328
  m142 --> m328
  m143 --> m328
  m144 --> m328
  m145 --> m328
  m146 --> m328
  m147 --> m328
  m148 --> m328
  m149 --> m328
  m150 --> m328
  m151 --> m328
  m152 --> m328
  m153 --> m328
  m154 --> m328
  m155 --> m328
  m156 --> m328
  m157 --> m328
  m158 --> m328
  m159 --> m328
  m160 --> m328
  m161 --> m328
  m162 --> m328
  m163 --> m328
  m164 --> m328
  m165 --> m328
  m166 --> m328
  m167 --> m328
  m168 --> m328
  m169 --> m328
  m171 --> m328
  m172 --> m328
  m173 --> m328
  m174 --> m328
  m175 --> m328
  m176 --> m328
  m178 --> m328
  m179 --> m328
  m180 --> m328
  m181 --> m328
  m182 --> m328
  m183 --> m328
  m184 --> m328
  m185 --> m328
  m186 --> m328
  m187 --> m328
  m188 --> m328
  m189 --> m328
  m190 --> m328
  m191 --> m328
  m192 --> m328
  m193 --> m328
  m194 --> m328
  m195 --> m328
  m196 --> m328
  m197 --> m328
  m198 --> m328
  m200 --> m328
  m201 --> m328
  m202 --> m328
  m203 --> m328
  m204 --> m328
  m205 --> m328
  m207 --> m328
  m208 --> m328
  m209 --> m328
  m211 --> m328
  m212 --> m328
  m213 --> m328
  m214 --> m328
  m215 --> m328
  m216 --> m328
  m217 --> m328
  m218 --> m328
  m219 --> m328
  m220 --> m328
  m221 --> m328
  m222 --> m328
  m223 --> m328
  m224 --> m328
  m225 --> m328
  m226 --> m328
  m227 --> m328
  m228 --> m328
  m229 --> m328
  m230 --> m328
  m231 --> m328
  m232 --> m328
  m233 --> m328
  m234 --> m328
  m235 --> m328
  m236 --> m328
  m237 --> m328
  m238 --> m328
  m239 --> m328
  m240 --> m328
  m241 --> m328
  m242 --> m328
  m243 --> m328
  m244 --> m328
  m245 --> m328
  m246 --> m328
  m247 --> m328
  m248 --> m328
  m249 --> m328
  m250 --> m328
  m251 --> m328
  m252 --> m328
  m253 --> m328
  m254 --> m328
  m255 --> m328
  m256 --> m328
  m257 --> m328
  m258 --> m328
  m259 --> m328
  m260 --> m328
  m261 --> m328
  m262 --> m328
  m263 --> m328
  m264 --> m328
  m265 --> m328
  m266 --> m328
  m267 --> m328
  m268 --> m328
  m269 --> m328
  m270 --> m328
  m271 --> m328
  m272 --> m328
  m273 --> m328
  m274 --> m328
  m275 --> m328
  m276 --> m328
  m277 --> m328
  m278 --> m328
  m279 --> m328
  m280 --> m328
  m281 --> m328
  m282 --> m328
  m283 --> m328
  m284 --> m328
  m285 --> m328
  m286 --> m328
  m287 --> m328
  m288 --> m328
  m289 --> m328
  m290 --> m328
  m291 --> m328
  m292 --> m328
  m293 --> m328
  m294 --> m328
  m295 --> m328
  m296 --> m328
  m297 --> m328
  m298 --> m328
  m299 --> m328
  m301 --> m328
  m302 --> m328
  m303 --> m328
  m304 --> m328
  m137 --> m328
  m138 --> m328
  m305 --> m328
  m306 --> m328
  m309 --> m328
  m16 --> m329
  m310 --> m329
  m25 --> m329
  m307 --> m329
  m42 --> m329
  m16 --> m330
  m17 --> m330
  m311 --> m330
  m307 --> m330
  m16 --> m331
  m17 --> m331
  m312 --> m331
  m307 --> m331
  m16 --> m332
  m313 --> m332
  m307 --> m332
  m16 --> m333
  m314 --> m333
  m16 --> m334
  m315 --> m334
  m16 --> m335
  m316 --> m335
  m16 --> m336
  m317 --> m336
  m16 --> m337
  m318 --> m337
  m16 --> m338
  m319 --> m338
  m16 --> m339
  m320 --> m339
  m16 --> m340
  m321 --> m340
  m16 --> m341
  m322 --> m341
  m16 --> m342
  m323 --> m342
  m16 --> m343
  m324 --> m343
  m16 --> m344
  m325 --> m344
  m16 --> m345
  m326 --> m345
  m16 --> m346
  m327 --> m346
  m328 --> m347
  m329 --> m347
  m330 --> m347
  m331 --> m347
  m332 --> m347
  m346 --> m347
  m333 --> m347
  m334 --> m347
  m335 --> m347
  m336 --> m347
  m337 --> m347
  m338 --> m347
  m339 --> m347
  m340 --> m347
  m341 --> m347
  m342 --> m347
  m343 --> m347
  m344 --> m347
  m345 --> m347
  m22 --> m348
  m21 --> m348
  m307 --> m348
  m26 --> m348
  m310 --> m348
  m311 --> m348
  m312 --> m348
  m313 --> m348
  m31 --> m348
  m306 --> m348
  m46 --> m348
  m47 --> m348
  m49 --> m348
  m53 --> m348
  m61 --> m348
  m63 --> m348
  m98 --> m348
  m101 --> m348
  m102 --> m348
  m103 --> m348
  m104 --> m348
  m105 --> m348
  m108 --> m348
  m109 --> m348
  m110 --> m348
  m111 --> m348
  m112 --> m348
  m113 --> m348
  m114 --> m348
  m115 --> m348
  m116 --> m348
  m118 --> m348
  m120 --> m348
  m121 --> m348
  m122 --> m348
  m123 --> m348
  m124 --> m348
  m125 --> m348
  m126 --> m348
  m127 --> m348
  m128 --> m348
  m129 --> m348
  m130 --> m348
  m131 --> m348
  m132 --> m348
  m133 --> m348
  m134 --> m348
  m135 --> m348
  m136 --> m348
  m137 --> m348
  m138 --> m348
  m139 --> m348
  m140 --> m348
  m141 --> m348
  m142 --> m348
  m143 --> m348
  m144 --> m348
  m145 --> m348
  m146 --> m348
  m147 --> m348
  m148 --> m348
  m149 --> m348
  m150 --> m348
  m151 --> m348
  m152 --> m348
  m153 --> m348
  m154 --> m348
  m155 --> m348
  m156 --> m348
  m157 --> m348
  m158 --> m348
  m159 --> m348
  m160 --> m348
  m161 --> m348
  m162 --> m348
  m163 --> m348
  m164 --> m348
  m165 --> m348
  m166 --> m348
  m167 --> m348
  m168 --> m348
  m169 --> m348
  m171 --> m348
  m172 --> m348
  m173 --> m348
  m174 --> m348
  m175 --> m348
  m176 --> m348
  m178 --> m348
  m179 --> m348
  m180 --> m348
  m181 --> m348
  m182 --> m348
  m183 --> m348
  m184 --> m348
  m185 --> m348
  m186 --> m348
  m187 --> m348
  m188 --> m348
  m189 --> m348
  m190 --> m348
  m191 --> m348
  m192 --> m348
  m193 --> m348
  m194 --> m348
  m195 --> m348
  m196 --> m348
  m197 --> m348
  m198 --> m348
  m200 --> m348
  m201 --> m348
  m202 --> m348
  m203 --> m348
  m204 --> m348
  m205 --> m348
  m207 --> m348
  m208 --> m348
  m209 --> m348
  m211 --> m348
  m212 --> m348
  m213 --> m348
  m214 --> m348
  m215 --> m348
  m216 --> m348
  m217 --> m348
  m218 --> m348
  m219 --> m348
  m220 --> m348
  m221 --> m348
  m222 --> m348
  m223 --> m348
  m224 --> m348
  m225 --> m348
  m226 --> m348
  m227 --> m348
  m228 --> m348
  m229 --> m348
  m230 --> m348
  m231 --> m348
  m232 --> m348
  m233 --> m348
  m234 --> m348
  m235 --> m348
  m236 --> m348
  m237 --> m348
  m238 --> m348
  m239 --> m348
  m240 --> m348
  m241 --> m348
  m242 --> m348
  m243 --> m348
  m244 --> m348
  m245 --> m348
  m246 --> m348
  m247 --> m348
  m248 --> m348
  m249 --> m348
  m250 --> m348
  m251 --> m348
  m252 --> m348
  m253 --> m348
  m254 --> m348
  m255 --> m348
  m256 --> m348
  m257 --> m348
  m258 --> m348
  m259 --> m348
  m260 --> m348
  m261 --> m348
  m262 --> m348
  m263 --> m348
  m264 --> m348
  m265 --> m348
  m266 --> m348
  m267 --> m348
  m268 --> m348
  m269 --> m348
  m270 --> m348
  m271 --> m348
  m272 --> m348
  m273 --> m348
  m274 --> m348
  m275 --> m348
  m276 --> m348
  m277 --> m348
  m278 --> m348
  m279 --> m348
  m280 --> m348
  m281 --> m348
  m282 --> m348
  m283 --> m348
  m284 --> m348
  m285 --> m348
  m286 --> m348
  m287 --> m348
  m288 --> m348
  m289 --> m348
  m290 --> m348
  m291 --> m348
  m292 --> m348
  m293 --> m348
  m294 --> m348
  m295 --> m348
  m296 --> m348
  m297 --> m348
  m298 --> m348
  m299 --> m348
  m301 --> m348
  m302 --> m348
  m303 --> m348
  m304 --> m348
  m305 --> m348
  m322 --> m348
  m66 --> m348
  m92 --> m348
  m93 --> m348
  m327 --> m348
  m314 --> m348
  m315 --> m348
  m317 --> m348
  m18 --> m349
  m20 --> m349
  m347 --> m349
  m348 --> m349
```
