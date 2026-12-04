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
    m305["ITA.S144_1.EmployeeHealthTrusts"]
    m306["ITA.S94_2.CommercialTrusts"]
    m307["ITA.S160.TransfereeLiability"]
    m308["ITA.S125_7.ExecutiveCompensation"]
    m309["ITA.S211.LifeInvestmentIncome"]
    m310["ITA.S139_1.Demutualization"]
    m311["ITA.Reg400.ProvincialAllocation"]
    m312["ITA.Reg2600.IndividualAllocation"]
    m313["ITA.S256_1.AttributeTrading"]
    m314["ITA.S214.DeemedPayments"]
    m315["ITA.S191.ExcludedDividends"]
    m316["ITA.S70.FarmFishingRollover"]
    m317["ITA.S3.CorporateYear"]
    m318["ITA.S50.BadDebtPersonalUse"]
    m319["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m320["Lemmas.SuperficialLoss"]
    m321["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m322["Transactions.SpouseRepurchase"]
    m323["Transactions.SiblingAndLateRepurchase"]
    m324["Transactions.TfsaContribution"]
    m325["Transactions.HoldcoRepurchase"]
    m326["Transactions.Crystallization"]
    m327["Transactions.SaleThroughHoldco"]
    m328["Transactions.PostMortemPipeline"]
    m329["Transactions.EstateFreeze"]
    m330["Transactions.DonatingShares"]
    m331["Transactions.InvestmentIncomeIntegration"]
    m332["Transactions.EligibleDesignation"]
    m333["Transactions.CrystallizationMinimumTax"]
    m334["Transactions.DebtSwap"]
    m335["Transactions.AttendantCare"]
    m336["Transactions.PensionSplit"]
    m337["Transactions.SalaryOrDividend"]
    m338["Transactions.SupportArrears"]
    m339["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m340["Blueprints.SuperficialLoss"]
    m341["Blueprints.SpouseRepurchase"]
    m342["Blueprints.SiblingAndLateRepurchase"]
    m343["Blueprints.TfsaContribution"]
    m344["Blueprints.HoldcoRepurchase"]
    m345["Blueprints.Crystallization"]
    m346["Blueprints.SaleThroughHoldco"]
    m347["Blueprints.PostMortemPipeline"]
    m348["Blueprints.EstateFreeze"]
    m349["Blueprints.DonatingShares"]
    m350["Blueprints.InvestmentIncomeIntegration"]
    m351["Blueprints.EligibleDesignation"]
    m352["Blueprints.CrystallizationMinimumTax"]
    m353["Blueprints.DebtSwap"]
    m354["Blueprints.AttendantCare"]
    m355["Blueprints.PensionSplit"]
    m356["Blueprints.SalaryOrDividend"]
    m357["Blueprints.SupportArrears"]
    m358["Blueprints.SisterCompanyRepurchase"]
    m359["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m360["Graphs.All"]
  end
  subgraph Root["Root"]
    m361["Canteen"]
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
  m2 --> m305
  m4 --> m305
  m2 --> m306
  m4 --> m306
  m2 --> m307
  m4 --> m307
  m2 --> m308
  m4 --> m308
  m2 --> m309
  m4 --> m309
  m2 --> m310
  m4 --> m310
  m2 --> m311
  m4 --> m311
  m311 --> m312
  m2 --> m313
  m10 --> m313
  m1 --> m314
  m117 --> m314
  m10 --> m315
  m189 --> m315
  m2 --> m316
  m10 --> m316
  m43 --> m317
  m44 --> m317
  m56 --> m317
  m106 --> m317
  m97 --> m317
  m107 --> m317
  m99 --> m317
  m59 --> m317
  m12 --> m318
  m10 --> m318
  m2 --> m318
  m23 --> m319
  m23 --> m320
  m37 --> m321
  m24 --> m322
  m320 --> m322
  m27 --> m322
  m28 --> m322
  m24 --> m323
  m28 --> m323
  m320 --> m323
  m36 --> m324
  m28 --> m324
  m36 --> m325
  m27 --> m325
  m29 --> m325
  m51 --> m326
  m52 --> m326
  m55 --> m326
  m27 --> m326
  m56 --> m327
  m59 --> m327
  m47 --> m328
  m51 --> m328
  m55 --> m328
  m60 --> m329
  m95 --> m329
  m100 --> m330
  m91 --> m331
  m97 --> m331
  m91 --> m332
  m99 --> m332
  m100 --> m333
  m100 --> m334
  m27 --> m334
  m100 --> m335
  m100 --> m336
  m100 --> m337
  m96 --> m337
  m100 --> m338
  m37 --> m339
  m29 --> m339
  m16 --> m340
  m320 --> m340
  m26 --> m340
  m27 --> m340
  m28 --> m340
  m31 --> m340
  m46 --> m340
  m47 --> m340
  m49 --> m340
  m53 --> m340
  m58 --> m340
  m60 --> m340
  m61 --> m340
  m62 --> m340
  m63 --> m340
  m64 --> m340
  m66 --> m340
  m67 --> m340
  m92 --> m340
  m93 --> m340
  m94 --> m340
  m95 --> m340
  m98 --> m340
  m100 --> m340
  m101 --> m340
  m102 --> m340
  m103 --> m340
  m104 --> m340
  m105 --> m340
  m108 --> m340
  m109 --> m340
  m110 --> m340
  m111 --> m340
  m112 --> m340
  m113 --> m340
  m114 --> m340
  m115 --> m340
  m116 --> m340
  m118 --> m340
  m120 --> m340
  m121 --> m340
  m122 --> m340
  m123 --> m340
  m124 --> m340
  m125 --> m340
  m126 --> m340
  m127 --> m340
  m128 --> m340
  m129 --> m340
  m130 --> m340
  m131 --> m340
  m132 --> m340
  m133 --> m340
  m134 --> m340
  m135 --> m340
  m136 --> m340
  m139 --> m340
  m140 --> m340
  m141 --> m340
  m142 --> m340
  m143 --> m340
  m144 --> m340
  m145 --> m340
  m146 --> m340
  m147 --> m340
  m148 --> m340
  m149 --> m340
  m150 --> m340
  m151 --> m340
  m152 --> m340
  m153 --> m340
  m154 --> m340
  m155 --> m340
  m156 --> m340
  m157 --> m340
  m158 --> m340
  m159 --> m340
  m160 --> m340
  m161 --> m340
  m162 --> m340
  m163 --> m340
  m164 --> m340
  m165 --> m340
  m166 --> m340
  m167 --> m340
  m168 --> m340
  m169 --> m340
  m171 --> m340
  m172 --> m340
  m173 --> m340
  m174 --> m340
  m175 --> m340
  m176 --> m340
  m178 --> m340
  m179 --> m340
  m180 --> m340
  m181 --> m340
  m182 --> m340
  m183 --> m340
  m184 --> m340
  m185 --> m340
  m186 --> m340
  m187 --> m340
  m188 --> m340
  m190 --> m340
  m191 --> m340
  m192 --> m340
  m193 --> m340
  m194 --> m340
  m195 --> m340
  m196 --> m340
  m197 --> m340
  m198 --> m340
  m200 --> m340
  m201 --> m340
  m202 --> m340
  m203 --> m340
  m204 --> m340
  m205 --> m340
  m207 --> m340
  m208 --> m340
  m209 --> m340
  m211 --> m340
  m212 --> m340
  m213 --> m340
  m214 --> m340
  m215 --> m340
  m216 --> m340
  m217 --> m340
  m218 --> m340
  m219 --> m340
  m220 --> m340
  m221 --> m340
  m222 --> m340
  m223 --> m340
  m224 --> m340
  m225 --> m340
  m226 --> m340
  m227 --> m340
  m228 --> m340
  m229 --> m340
  m230 --> m340
  m231 --> m340
  m232 --> m340
  m233 --> m340
  m234 --> m340
  m235 --> m340
  m236 --> m340
  m237 --> m340
  m238 --> m340
  m239 --> m340
  m240 --> m340
  m241 --> m340
  m242 --> m340
  m243 --> m340
  m244 --> m340
  m245 --> m340
  m246 --> m340
  m247 --> m340
  m248 --> m340
  m249 --> m340
  m250 --> m340
  m251 --> m340
  m252 --> m340
  m253 --> m340
  m254 --> m340
  m255 --> m340
  m256 --> m340
  m257 --> m340
  m258 --> m340
  m259 --> m340
  m260 --> m340
  m261 --> m340
  m262 --> m340
  m263 --> m340
  m264 --> m340
  m265 --> m340
  m266 --> m340
  m267 --> m340
  m268 --> m340
  m269 --> m340
  m270 --> m340
  m271 --> m340
  m272 --> m340
  m273 --> m340
  m274 --> m340
  m275 --> m340
  m276 --> m340
  m277 --> m340
  m278 --> m340
  m279 --> m340
  m280 --> m340
  m281 --> m340
  m282 --> m340
  m283 --> m340
  m284 --> m340
  m285 --> m340
  m286 --> m340
  m287 --> m340
  m288 --> m340
  m289 --> m340
  m290 --> m340
  m291 --> m340
  m292 --> m340
  m293 --> m340
  m294 --> m340
  m295 --> m340
  m296 --> m340
  m297 --> m340
  m298 --> m340
  m299 --> m340
  m301 --> m340
  m302 --> m340
  m303 --> m340
  m304 --> m340
  m305 --> m340
  m306 --> m340
  m307 --> m340
  m308 --> m340
  m309 --> m340
  m310 --> m340
  m312 --> m340
  m313 --> m340
  m314 --> m340
  m315 --> m340
  m316 --> m340
  m137 --> m340
  m138 --> m340
  m317 --> m340
  m318 --> m340
  m321 --> m340
  m16 --> m341
  m322 --> m341
  m25 --> m341
  m319 --> m341
  m42 --> m341
  m16 --> m342
  m17 --> m342
  m323 --> m342
  m319 --> m342
  m16 --> m343
  m17 --> m343
  m324 --> m343
  m319 --> m343
  m16 --> m344
  m325 --> m344
  m319 --> m344
  m16 --> m345
  m326 --> m345
  m16 --> m346
  m327 --> m346
  m16 --> m347
  m328 --> m347
  m16 --> m348
  m329 --> m348
  m16 --> m349
  m330 --> m349
  m16 --> m350
  m331 --> m350
  m16 --> m351
  m332 --> m351
  m16 --> m352
  m333 --> m352
  m16 --> m353
  m334 --> m353
  m16 --> m354
  m335 --> m354
  m16 --> m355
  m336 --> m355
  m16 --> m356
  m337 --> m356
  m16 --> m357
  m338 --> m357
  m16 --> m358
  m339 --> m358
  m340 --> m359
  m341 --> m359
  m342 --> m359
  m343 --> m359
  m344 --> m359
  m358 --> m359
  m345 --> m359
  m346 --> m359
  m347 --> m359
  m348 --> m359
  m349 --> m359
  m350 --> m359
  m351 --> m359
  m352 --> m359
  m353 --> m359
  m354 --> m359
  m355 --> m359
  m356 --> m359
  m357 --> m359
  m22 --> m360
  m21 --> m360
  m319 --> m360
  m26 --> m360
  m322 --> m360
  m323 --> m360
  m324 --> m360
  m325 --> m360
  m31 --> m360
  m318 --> m360
  m46 --> m360
  m47 --> m360
  m49 --> m360
  m53 --> m360
  m61 --> m360
  m63 --> m360
  m98 --> m360
  m101 --> m360
  m102 --> m360
  m103 --> m360
  m104 --> m360
  m105 --> m360
  m108 --> m360
  m109 --> m360
  m110 --> m360
  m111 --> m360
  m112 --> m360
  m113 --> m360
  m114 --> m360
  m115 --> m360
  m116 --> m360
  m118 --> m360
  m120 --> m360
  m121 --> m360
  m122 --> m360
  m123 --> m360
  m124 --> m360
  m125 --> m360
  m126 --> m360
  m127 --> m360
  m128 --> m360
  m129 --> m360
  m130 --> m360
  m131 --> m360
  m132 --> m360
  m133 --> m360
  m134 --> m360
  m135 --> m360
  m136 --> m360
  m137 --> m360
  m138 --> m360
  m139 --> m360
  m140 --> m360
  m141 --> m360
  m142 --> m360
  m143 --> m360
  m144 --> m360
  m145 --> m360
  m146 --> m360
  m147 --> m360
  m148 --> m360
  m149 --> m360
  m150 --> m360
  m151 --> m360
  m152 --> m360
  m153 --> m360
  m154 --> m360
  m155 --> m360
  m156 --> m360
  m157 --> m360
  m158 --> m360
  m159 --> m360
  m160 --> m360
  m161 --> m360
  m162 --> m360
  m163 --> m360
  m164 --> m360
  m165 --> m360
  m166 --> m360
  m167 --> m360
  m168 --> m360
  m169 --> m360
  m171 --> m360
  m172 --> m360
  m173 --> m360
  m174 --> m360
  m175 --> m360
  m176 --> m360
  m178 --> m360
  m179 --> m360
  m180 --> m360
  m181 --> m360
  m182 --> m360
  m183 --> m360
  m184 --> m360
  m185 --> m360
  m186 --> m360
  m187 --> m360
  m188 --> m360
  m190 --> m360
  m191 --> m360
  m192 --> m360
  m193 --> m360
  m194 --> m360
  m195 --> m360
  m196 --> m360
  m197 --> m360
  m198 --> m360
  m200 --> m360
  m201 --> m360
  m202 --> m360
  m203 --> m360
  m204 --> m360
  m205 --> m360
  m207 --> m360
  m208 --> m360
  m209 --> m360
  m211 --> m360
  m212 --> m360
  m213 --> m360
  m214 --> m360
  m215 --> m360
  m216 --> m360
  m217 --> m360
  m218 --> m360
  m219 --> m360
  m220 --> m360
  m221 --> m360
  m222 --> m360
  m223 --> m360
  m224 --> m360
  m225 --> m360
  m226 --> m360
  m227 --> m360
  m228 --> m360
  m229 --> m360
  m230 --> m360
  m231 --> m360
  m232 --> m360
  m233 --> m360
  m234 --> m360
  m235 --> m360
  m236 --> m360
  m237 --> m360
  m238 --> m360
  m239 --> m360
  m240 --> m360
  m241 --> m360
  m242 --> m360
  m243 --> m360
  m244 --> m360
  m245 --> m360
  m246 --> m360
  m247 --> m360
  m248 --> m360
  m249 --> m360
  m250 --> m360
  m251 --> m360
  m252 --> m360
  m253 --> m360
  m254 --> m360
  m255 --> m360
  m256 --> m360
  m257 --> m360
  m258 --> m360
  m259 --> m360
  m260 --> m360
  m261 --> m360
  m262 --> m360
  m263 --> m360
  m264 --> m360
  m265 --> m360
  m266 --> m360
  m267 --> m360
  m268 --> m360
  m269 --> m360
  m270 --> m360
  m271 --> m360
  m272 --> m360
  m273 --> m360
  m274 --> m360
  m275 --> m360
  m276 --> m360
  m277 --> m360
  m278 --> m360
  m279 --> m360
  m280 --> m360
  m281 --> m360
  m282 --> m360
  m283 --> m360
  m284 --> m360
  m285 --> m360
  m286 --> m360
  m287 --> m360
  m288 --> m360
  m289 --> m360
  m290 --> m360
  m291 --> m360
  m292 --> m360
  m293 --> m360
  m294 --> m360
  m295 --> m360
  m296 --> m360
  m297 --> m360
  m298 --> m360
  m299 --> m360
  m301 --> m360
  m302 --> m360
  m303 --> m360
  m304 --> m360
  m305 --> m360
  m306 --> m360
  m307 --> m360
  m308 --> m360
  m309 --> m360
  m310 --> m360
  m312 --> m360
  m313 --> m360
  m314 --> m360
  m315 --> m360
  m316 --> m360
  m317 --> m360
  m334 --> m360
  m66 --> m360
  m92 --> m360
  m93 --> m360
  m339 --> m360
  m326 --> m360
  m327 --> m360
  m329 --> m360
  m18 --> m361
  m20 --> m361
  m359 --> m361
  m360 --> m361
```
