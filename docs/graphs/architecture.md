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
    m317["ITA.S212.BackToBack"]
    m318["ITA.S18.StapledSecurities"]
    m319["ITA.S127_46.LabourRequirements"]
    m320["ITA.S3.CorporateYear"]
    m321["ITA.S50.BadDebtPersonalUse"]
    m322["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m323["Lemmas.SuperficialLoss"]
    m324["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m325["Transactions.SpouseRepurchase"]
    m326["Transactions.SiblingAndLateRepurchase"]
    m327["Transactions.TfsaContribution"]
    m328["Transactions.HoldcoRepurchase"]
    m329["Transactions.Crystallization"]
    m330["Transactions.SaleThroughHoldco"]
    m331["Transactions.PostMortemPipeline"]
    m332["Transactions.EstateFreeze"]
    m333["Transactions.DonatingShares"]
    m334["Transactions.InvestmentIncomeIntegration"]
    m335["Transactions.EligibleDesignation"]
    m336["Transactions.CrystallizationMinimumTax"]
    m337["Transactions.DebtSwap"]
    m338["Transactions.AttendantCare"]
    m339["Transactions.PensionSplit"]
    m340["Transactions.SalaryOrDividend"]
    m341["Transactions.SupportArrears"]
    m342["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m343["Blueprints.SuperficialLoss"]
    m344["Blueprints.SpouseRepurchase"]
    m345["Blueprints.SiblingAndLateRepurchase"]
    m346["Blueprints.TfsaContribution"]
    m347["Blueprints.HoldcoRepurchase"]
    m348["Blueprints.Crystallization"]
    m349["Blueprints.SaleThroughHoldco"]
    m350["Blueprints.PostMortemPipeline"]
    m351["Blueprints.EstateFreeze"]
    m352["Blueprints.DonatingShares"]
    m353["Blueprints.InvestmentIncomeIntegration"]
    m354["Blueprints.EligibleDesignation"]
    m355["Blueprints.CrystallizationMinimumTax"]
    m356["Blueprints.DebtSwap"]
    m357["Blueprints.AttendantCare"]
    m358["Blueprints.PensionSplit"]
    m359["Blueprints.SalaryOrDividend"]
    m360["Blueprints.SupportArrears"]
    m361["Blueprints.SisterCompanyRepurchase"]
    m362["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m363["Graphs.All"]
  end
  subgraph Root["Root"]
    m364["Canteen"]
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
  m2 --> m317
  m10 --> m317
  m2 --> m318
  m4 --> m318
  m2 --> m319
  m10 --> m319
  m43 --> m320
  m44 --> m320
  m56 --> m320
  m106 --> m320
  m97 --> m320
  m107 --> m320
  m99 --> m320
  m59 --> m320
  m12 --> m321
  m10 --> m321
  m2 --> m321
  m23 --> m322
  m23 --> m323
  m37 --> m324
  m24 --> m325
  m323 --> m325
  m27 --> m325
  m28 --> m325
  m24 --> m326
  m28 --> m326
  m323 --> m326
  m36 --> m327
  m28 --> m327
  m36 --> m328
  m27 --> m328
  m29 --> m328
  m51 --> m329
  m52 --> m329
  m55 --> m329
  m27 --> m329
  m56 --> m330
  m59 --> m330
  m47 --> m331
  m51 --> m331
  m55 --> m331
  m60 --> m332
  m95 --> m332
  m100 --> m333
  m91 --> m334
  m97 --> m334
  m91 --> m335
  m99 --> m335
  m100 --> m336
  m100 --> m337
  m27 --> m337
  m100 --> m338
  m100 --> m339
  m100 --> m340
  m96 --> m340
  m100 --> m341
  m37 --> m342
  m29 --> m342
  m16 --> m343
  m323 --> m343
  m26 --> m343
  m27 --> m343
  m28 --> m343
  m31 --> m343
  m46 --> m343
  m47 --> m343
  m49 --> m343
  m53 --> m343
  m58 --> m343
  m60 --> m343
  m61 --> m343
  m62 --> m343
  m63 --> m343
  m64 --> m343
  m66 --> m343
  m67 --> m343
  m92 --> m343
  m93 --> m343
  m94 --> m343
  m95 --> m343
  m98 --> m343
  m100 --> m343
  m101 --> m343
  m102 --> m343
  m103 --> m343
  m104 --> m343
  m105 --> m343
  m108 --> m343
  m109 --> m343
  m110 --> m343
  m111 --> m343
  m112 --> m343
  m113 --> m343
  m114 --> m343
  m115 --> m343
  m116 --> m343
  m118 --> m343
  m120 --> m343
  m121 --> m343
  m122 --> m343
  m123 --> m343
  m124 --> m343
  m125 --> m343
  m126 --> m343
  m127 --> m343
  m128 --> m343
  m129 --> m343
  m130 --> m343
  m131 --> m343
  m132 --> m343
  m133 --> m343
  m134 --> m343
  m135 --> m343
  m136 --> m343
  m139 --> m343
  m140 --> m343
  m141 --> m343
  m142 --> m343
  m143 --> m343
  m144 --> m343
  m145 --> m343
  m146 --> m343
  m147 --> m343
  m148 --> m343
  m149 --> m343
  m150 --> m343
  m151 --> m343
  m152 --> m343
  m153 --> m343
  m154 --> m343
  m155 --> m343
  m156 --> m343
  m157 --> m343
  m158 --> m343
  m159 --> m343
  m160 --> m343
  m161 --> m343
  m162 --> m343
  m163 --> m343
  m164 --> m343
  m165 --> m343
  m166 --> m343
  m167 --> m343
  m168 --> m343
  m169 --> m343
  m171 --> m343
  m172 --> m343
  m173 --> m343
  m174 --> m343
  m175 --> m343
  m176 --> m343
  m178 --> m343
  m179 --> m343
  m180 --> m343
  m181 --> m343
  m182 --> m343
  m183 --> m343
  m184 --> m343
  m185 --> m343
  m186 --> m343
  m187 --> m343
  m188 --> m343
  m190 --> m343
  m191 --> m343
  m192 --> m343
  m193 --> m343
  m194 --> m343
  m195 --> m343
  m196 --> m343
  m197 --> m343
  m198 --> m343
  m200 --> m343
  m201 --> m343
  m202 --> m343
  m203 --> m343
  m204 --> m343
  m205 --> m343
  m207 --> m343
  m208 --> m343
  m209 --> m343
  m211 --> m343
  m212 --> m343
  m213 --> m343
  m214 --> m343
  m215 --> m343
  m216 --> m343
  m217 --> m343
  m218 --> m343
  m219 --> m343
  m220 --> m343
  m221 --> m343
  m222 --> m343
  m223 --> m343
  m224 --> m343
  m225 --> m343
  m226 --> m343
  m227 --> m343
  m228 --> m343
  m229 --> m343
  m230 --> m343
  m231 --> m343
  m232 --> m343
  m233 --> m343
  m234 --> m343
  m235 --> m343
  m236 --> m343
  m237 --> m343
  m238 --> m343
  m239 --> m343
  m240 --> m343
  m241 --> m343
  m242 --> m343
  m243 --> m343
  m244 --> m343
  m245 --> m343
  m246 --> m343
  m247 --> m343
  m248 --> m343
  m249 --> m343
  m250 --> m343
  m251 --> m343
  m252 --> m343
  m253 --> m343
  m254 --> m343
  m255 --> m343
  m256 --> m343
  m257 --> m343
  m258 --> m343
  m259 --> m343
  m260 --> m343
  m261 --> m343
  m262 --> m343
  m263 --> m343
  m264 --> m343
  m265 --> m343
  m266 --> m343
  m267 --> m343
  m268 --> m343
  m269 --> m343
  m270 --> m343
  m271 --> m343
  m272 --> m343
  m273 --> m343
  m274 --> m343
  m275 --> m343
  m276 --> m343
  m277 --> m343
  m278 --> m343
  m279 --> m343
  m280 --> m343
  m281 --> m343
  m282 --> m343
  m283 --> m343
  m284 --> m343
  m285 --> m343
  m286 --> m343
  m287 --> m343
  m288 --> m343
  m289 --> m343
  m290 --> m343
  m291 --> m343
  m292 --> m343
  m293 --> m343
  m294 --> m343
  m295 --> m343
  m296 --> m343
  m297 --> m343
  m298 --> m343
  m299 --> m343
  m301 --> m343
  m302 --> m343
  m303 --> m343
  m304 --> m343
  m305 --> m343
  m306 --> m343
  m307 --> m343
  m308 --> m343
  m309 --> m343
  m310 --> m343
  m312 --> m343
  m313 --> m343
  m314 --> m343
  m315 --> m343
  m316 --> m343
  m317 --> m343
  m318 --> m343
  m319 --> m343
  m137 --> m343
  m138 --> m343
  m320 --> m343
  m321 --> m343
  m324 --> m343
  m16 --> m344
  m325 --> m344
  m25 --> m344
  m322 --> m344
  m42 --> m344
  m16 --> m345
  m17 --> m345
  m326 --> m345
  m322 --> m345
  m16 --> m346
  m17 --> m346
  m327 --> m346
  m322 --> m346
  m16 --> m347
  m328 --> m347
  m322 --> m347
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
  m16 --> m359
  m340 --> m359
  m16 --> m360
  m341 --> m360
  m16 --> m361
  m342 --> m361
  m343 --> m362
  m344 --> m362
  m345 --> m362
  m346 --> m362
  m347 --> m362
  m361 --> m362
  m348 --> m362
  m349 --> m362
  m350 --> m362
  m351 --> m362
  m352 --> m362
  m353 --> m362
  m354 --> m362
  m355 --> m362
  m356 --> m362
  m357 --> m362
  m358 --> m362
  m359 --> m362
  m360 --> m362
  m22 --> m363
  m21 --> m363
  m322 --> m363
  m26 --> m363
  m325 --> m363
  m326 --> m363
  m327 --> m363
  m328 --> m363
  m31 --> m363
  m321 --> m363
  m46 --> m363
  m47 --> m363
  m49 --> m363
  m53 --> m363
  m61 --> m363
  m63 --> m363
  m98 --> m363
  m101 --> m363
  m102 --> m363
  m103 --> m363
  m104 --> m363
  m105 --> m363
  m108 --> m363
  m109 --> m363
  m110 --> m363
  m111 --> m363
  m112 --> m363
  m113 --> m363
  m114 --> m363
  m115 --> m363
  m116 --> m363
  m118 --> m363
  m120 --> m363
  m121 --> m363
  m122 --> m363
  m123 --> m363
  m124 --> m363
  m125 --> m363
  m126 --> m363
  m127 --> m363
  m128 --> m363
  m129 --> m363
  m130 --> m363
  m131 --> m363
  m132 --> m363
  m133 --> m363
  m134 --> m363
  m135 --> m363
  m136 --> m363
  m137 --> m363
  m138 --> m363
  m139 --> m363
  m140 --> m363
  m141 --> m363
  m142 --> m363
  m143 --> m363
  m144 --> m363
  m145 --> m363
  m146 --> m363
  m147 --> m363
  m148 --> m363
  m149 --> m363
  m150 --> m363
  m151 --> m363
  m152 --> m363
  m153 --> m363
  m154 --> m363
  m155 --> m363
  m156 --> m363
  m157 --> m363
  m158 --> m363
  m159 --> m363
  m160 --> m363
  m161 --> m363
  m162 --> m363
  m163 --> m363
  m164 --> m363
  m165 --> m363
  m166 --> m363
  m167 --> m363
  m168 --> m363
  m169 --> m363
  m171 --> m363
  m172 --> m363
  m173 --> m363
  m174 --> m363
  m175 --> m363
  m176 --> m363
  m178 --> m363
  m179 --> m363
  m180 --> m363
  m181 --> m363
  m182 --> m363
  m183 --> m363
  m184 --> m363
  m185 --> m363
  m186 --> m363
  m187 --> m363
  m188 --> m363
  m190 --> m363
  m191 --> m363
  m192 --> m363
  m193 --> m363
  m194 --> m363
  m195 --> m363
  m196 --> m363
  m197 --> m363
  m198 --> m363
  m200 --> m363
  m201 --> m363
  m202 --> m363
  m203 --> m363
  m204 --> m363
  m205 --> m363
  m207 --> m363
  m208 --> m363
  m209 --> m363
  m211 --> m363
  m212 --> m363
  m213 --> m363
  m214 --> m363
  m215 --> m363
  m216 --> m363
  m217 --> m363
  m218 --> m363
  m219 --> m363
  m220 --> m363
  m221 --> m363
  m222 --> m363
  m223 --> m363
  m224 --> m363
  m225 --> m363
  m226 --> m363
  m227 --> m363
  m228 --> m363
  m229 --> m363
  m230 --> m363
  m231 --> m363
  m232 --> m363
  m233 --> m363
  m234 --> m363
  m235 --> m363
  m236 --> m363
  m237 --> m363
  m238 --> m363
  m239 --> m363
  m240 --> m363
  m241 --> m363
  m242 --> m363
  m243 --> m363
  m244 --> m363
  m245 --> m363
  m246 --> m363
  m247 --> m363
  m248 --> m363
  m249 --> m363
  m250 --> m363
  m251 --> m363
  m252 --> m363
  m253 --> m363
  m254 --> m363
  m255 --> m363
  m256 --> m363
  m257 --> m363
  m258 --> m363
  m259 --> m363
  m260 --> m363
  m261 --> m363
  m262 --> m363
  m263 --> m363
  m264 --> m363
  m265 --> m363
  m266 --> m363
  m267 --> m363
  m268 --> m363
  m269 --> m363
  m270 --> m363
  m271 --> m363
  m272 --> m363
  m273 --> m363
  m274 --> m363
  m275 --> m363
  m276 --> m363
  m277 --> m363
  m278 --> m363
  m279 --> m363
  m280 --> m363
  m281 --> m363
  m282 --> m363
  m283 --> m363
  m284 --> m363
  m285 --> m363
  m286 --> m363
  m287 --> m363
  m288 --> m363
  m289 --> m363
  m290 --> m363
  m291 --> m363
  m292 --> m363
  m293 --> m363
  m294 --> m363
  m295 --> m363
  m296 --> m363
  m297 --> m363
  m298 --> m363
  m299 --> m363
  m301 --> m363
  m302 --> m363
  m303 --> m363
  m304 --> m363
  m305 --> m363
  m306 --> m363
  m307 --> m363
  m308 --> m363
  m309 --> m363
  m310 --> m363
  m312 --> m363
  m313 --> m363
  m314 --> m363
  m315 --> m363
  m316 --> m363
  m317 --> m363
  m318 --> m363
  m319 --> m363
  m320 --> m363
  m337 --> m363
  m66 --> m363
  m92 --> m363
  m93 --> m363
  m342 --> m363
  m329 --> m363
  m330 --> m363
  m332 --> m363
  m18 --> m364
  m20 --> m364
  m362 --> m364
  m363 --> m364
```
