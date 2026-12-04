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
    m320["ITA.S127_44.CcusRecovery"]
    m321["ITA.S18.ThinCapExtensions"]
    m322["ITA.S3.CorporateYear"]
    m323["ITA.S50.BadDebtPersonalUse"]
    m324["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m325["Lemmas.SuperficialLoss"]
    m326["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m327["Transactions.SpouseRepurchase"]
    m328["Transactions.SiblingAndLateRepurchase"]
    m329["Transactions.TfsaContribution"]
    m330["Transactions.HoldcoRepurchase"]
    m331["Transactions.Crystallization"]
    m332["Transactions.SaleThroughHoldco"]
    m333["Transactions.PostMortemPipeline"]
    m334["Transactions.EstateFreeze"]
    m335["Transactions.DonatingShares"]
    m336["Transactions.InvestmentIncomeIntegration"]
    m337["Transactions.EligibleDesignation"]
    m338["Transactions.CrystallizationMinimumTax"]
    m339["Transactions.DebtSwap"]
    m340["Transactions.AttendantCare"]
    m341["Transactions.PensionSplit"]
    m342["Transactions.SalaryOrDividend"]
    m343["Transactions.SupportArrears"]
    m344["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m345["Blueprints.SuperficialLoss"]
    m346["Blueprints.SpouseRepurchase"]
    m347["Blueprints.SiblingAndLateRepurchase"]
    m348["Blueprints.TfsaContribution"]
    m349["Blueprints.HoldcoRepurchase"]
    m350["Blueprints.Crystallization"]
    m351["Blueprints.SaleThroughHoldco"]
    m352["Blueprints.PostMortemPipeline"]
    m353["Blueprints.EstateFreeze"]
    m354["Blueprints.DonatingShares"]
    m355["Blueprints.InvestmentIncomeIntegration"]
    m356["Blueprints.EligibleDesignation"]
    m357["Blueprints.CrystallizationMinimumTax"]
    m358["Blueprints.DebtSwap"]
    m359["Blueprints.AttendantCare"]
    m360["Blueprints.PensionSplit"]
    m361["Blueprints.SalaryOrDividend"]
    m362["Blueprints.SupportArrears"]
    m363["Blueprints.SisterCompanyRepurchase"]
    m364["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m365["Graphs.All"]
  end
  subgraph Root["Root"]
    m366["Canteen"]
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
  m1 --> m320
  m10 --> m320
  m235 --> m320
  m2 --> m321
  m10 --> m321
  m43 --> m322
  m44 --> m322
  m56 --> m322
  m106 --> m322
  m97 --> m322
  m107 --> m322
  m99 --> m322
  m59 --> m322
  m12 --> m323
  m10 --> m323
  m2 --> m323
  m23 --> m324
  m23 --> m325
  m37 --> m326
  m24 --> m327
  m325 --> m327
  m27 --> m327
  m28 --> m327
  m24 --> m328
  m28 --> m328
  m325 --> m328
  m36 --> m329
  m28 --> m329
  m36 --> m330
  m27 --> m330
  m29 --> m330
  m51 --> m331
  m52 --> m331
  m55 --> m331
  m27 --> m331
  m56 --> m332
  m59 --> m332
  m47 --> m333
  m51 --> m333
  m55 --> m333
  m60 --> m334
  m95 --> m334
  m100 --> m335
  m91 --> m336
  m97 --> m336
  m91 --> m337
  m99 --> m337
  m100 --> m338
  m100 --> m339
  m27 --> m339
  m100 --> m340
  m100 --> m341
  m100 --> m342
  m96 --> m342
  m100 --> m343
  m37 --> m344
  m29 --> m344
  m16 --> m345
  m325 --> m345
  m26 --> m345
  m27 --> m345
  m28 --> m345
  m31 --> m345
  m46 --> m345
  m47 --> m345
  m49 --> m345
  m53 --> m345
  m58 --> m345
  m60 --> m345
  m61 --> m345
  m62 --> m345
  m63 --> m345
  m64 --> m345
  m66 --> m345
  m67 --> m345
  m92 --> m345
  m93 --> m345
  m94 --> m345
  m95 --> m345
  m98 --> m345
  m100 --> m345
  m101 --> m345
  m102 --> m345
  m103 --> m345
  m104 --> m345
  m105 --> m345
  m108 --> m345
  m109 --> m345
  m110 --> m345
  m111 --> m345
  m112 --> m345
  m113 --> m345
  m114 --> m345
  m115 --> m345
  m116 --> m345
  m118 --> m345
  m120 --> m345
  m121 --> m345
  m122 --> m345
  m123 --> m345
  m124 --> m345
  m125 --> m345
  m126 --> m345
  m127 --> m345
  m128 --> m345
  m129 --> m345
  m130 --> m345
  m131 --> m345
  m132 --> m345
  m133 --> m345
  m134 --> m345
  m135 --> m345
  m136 --> m345
  m139 --> m345
  m140 --> m345
  m141 --> m345
  m142 --> m345
  m143 --> m345
  m144 --> m345
  m145 --> m345
  m146 --> m345
  m147 --> m345
  m148 --> m345
  m149 --> m345
  m150 --> m345
  m151 --> m345
  m152 --> m345
  m153 --> m345
  m154 --> m345
  m155 --> m345
  m156 --> m345
  m157 --> m345
  m158 --> m345
  m159 --> m345
  m160 --> m345
  m161 --> m345
  m162 --> m345
  m163 --> m345
  m164 --> m345
  m165 --> m345
  m166 --> m345
  m167 --> m345
  m168 --> m345
  m169 --> m345
  m171 --> m345
  m172 --> m345
  m173 --> m345
  m174 --> m345
  m175 --> m345
  m176 --> m345
  m178 --> m345
  m179 --> m345
  m180 --> m345
  m181 --> m345
  m182 --> m345
  m183 --> m345
  m184 --> m345
  m185 --> m345
  m186 --> m345
  m187 --> m345
  m188 --> m345
  m190 --> m345
  m191 --> m345
  m192 --> m345
  m193 --> m345
  m194 --> m345
  m195 --> m345
  m196 --> m345
  m197 --> m345
  m198 --> m345
  m200 --> m345
  m201 --> m345
  m202 --> m345
  m203 --> m345
  m204 --> m345
  m205 --> m345
  m207 --> m345
  m208 --> m345
  m209 --> m345
  m211 --> m345
  m212 --> m345
  m213 --> m345
  m214 --> m345
  m215 --> m345
  m216 --> m345
  m217 --> m345
  m218 --> m345
  m219 --> m345
  m220 --> m345
  m221 --> m345
  m222 --> m345
  m223 --> m345
  m224 --> m345
  m225 --> m345
  m226 --> m345
  m227 --> m345
  m228 --> m345
  m229 --> m345
  m230 --> m345
  m231 --> m345
  m232 --> m345
  m233 --> m345
  m234 --> m345
  m236 --> m345
  m237 --> m345
  m238 --> m345
  m239 --> m345
  m240 --> m345
  m241 --> m345
  m242 --> m345
  m243 --> m345
  m244 --> m345
  m245 --> m345
  m246 --> m345
  m247 --> m345
  m248 --> m345
  m249 --> m345
  m250 --> m345
  m251 --> m345
  m252 --> m345
  m253 --> m345
  m254 --> m345
  m255 --> m345
  m256 --> m345
  m257 --> m345
  m258 --> m345
  m259 --> m345
  m260 --> m345
  m261 --> m345
  m262 --> m345
  m263 --> m345
  m264 --> m345
  m265 --> m345
  m266 --> m345
  m267 --> m345
  m268 --> m345
  m269 --> m345
  m270 --> m345
  m271 --> m345
  m272 --> m345
  m273 --> m345
  m274 --> m345
  m275 --> m345
  m276 --> m345
  m277 --> m345
  m278 --> m345
  m279 --> m345
  m280 --> m345
  m281 --> m345
  m282 --> m345
  m283 --> m345
  m284 --> m345
  m285 --> m345
  m286 --> m345
  m287 --> m345
  m288 --> m345
  m289 --> m345
  m290 --> m345
  m291 --> m345
  m292 --> m345
  m293 --> m345
  m294 --> m345
  m295 --> m345
  m296 --> m345
  m297 --> m345
  m298 --> m345
  m299 --> m345
  m301 --> m345
  m302 --> m345
  m303 --> m345
  m304 --> m345
  m305 --> m345
  m306 --> m345
  m307 --> m345
  m308 --> m345
  m309 --> m345
  m310 --> m345
  m312 --> m345
  m313 --> m345
  m314 --> m345
  m315 --> m345
  m316 --> m345
  m317 --> m345
  m318 --> m345
  m319 --> m345
  m320 --> m345
  m321 --> m345
  m137 --> m345
  m138 --> m345
  m322 --> m345
  m323 --> m345
  m326 --> m345
  m16 --> m346
  m327 --> m346
  m25 --> m346
  m324 --> m346
  m42 --> m346
  m16 --> m347
  m17 --> m347
  m328 --> m347
  m324 --> m347
  m16 --> m348
  m17 --> m348
  m329 --> m348
  m324 --> m348
  m16 --> m349
  m330 --> m349
  m324 --> m349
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
  m16 --> m362
  m343 --> m362
  m16 --> m363
  m344 --> m363
  m345 --> m364
  m346 --> m364
  m347 --> m364
  m348 --> m364
  m349 --> m364
  m363 --> m364
  m350 --> m364
  m351 --> m364
  m352 --> m364
  m353 --> m364
  m354 --> m364
  m355 --> m364
  m356 --> m364
  m357 --> m364
  m358 --> m364
  m359 --> m364
  m360 --> m364
  m361 --> m364
  m362 --> m364
  m22 --> m365
  m21 --> m365
  m324 --> m365
  m26 --> m365
  m327 --> m365
  m328 --> m365
  m329 --> m365
  m330 --> m365
  m31 --> m365
  m323 --> m365
  m46 --> m365
  m47 --> m365
  m49 --> m365
  m53 --> m365
  m61 --> m365
  m63 --> m365
  m98 --> m365
  m101 --> m365
  m102 --> m365
  m103 --> m365
  m104 --> m365
  m105 --> m365
  m108 --> m365
  m109 --> m365
  m110 --> m365
  m111 --> m365
  m112 --> m365
  m113 --> m365
  m114 --> m365
  m115 --> m365
  m116 --> m365
  m118 --> m365
  m120 --> m365
  m121 --> m365
  m122 --> m365
  m123 --> m365
  m124 --> m365
  m125 --> m365
  m126 --> m365
  m127 --> m365
  m128 --> m365
  m129 --> m365
  m130 --> m365
  m131 --> m365
  m132 --> m365
  m133 --> m365
  m134 --> m365
  m135 --> m365
  m136 --> m365
  m137 --> m365
  m138 --> m365
  m139 --> m365
  m140 --> m365
  m141 --> m365
  m142 --> m365
  m143 --> m365
  m144 --> m365
  m145 --> m365
  m146 --> m365
  m147 --> m365
  m148 --> m365
  m149 --> m365
  m150 --> m365
  m151 --> m365
  m152 --> m365
  m153 --> m365
  m154 --> m365
  m155 --> m365
  m156 --> m365
  m157 --> m365
  m158 --> m365
  m159 --> m365
  m160 --> m365
  m161 --> m365
  m162 --> m365
  m163 --> m365
  m164 --> m365
  m165 --> m365
  m166 --> m365
  m167 --> m365
  m168 --> m365
  m169 --> m365
  m171 --> m365
  m172 --> m365
  m173 --> m365
  m174 --> m365
  m175 --> m365
  m176 --> m365
  m178 --> m365
  m179 --> m365
  m180 --> m365
  m181 --> m365
  m182 --> m365
  m183 --> m365
  m184 --> m365
  m185 --> m365
  m186 --> m365
  m187 --> m365
  m188 --> m365
  m190 --> m365
  m191 --> m365
  m192 --> m365
  m193 --> m365
  m194 --> m365
  m195 --> m365
  m196 --> m365
  m197 --> m365
  m198 --> m365
  m200 --> m365
  m201 --> m365
  m202 --> m365
  m203 --> m365
  m204 --> m365
  m205 --> m365
  m207 --> m365
  m208 --> m365
  m209 --> m365
  m211 --> m365
  m212 --> m365
  m213 --> m365
  m214 --> m365
  m215 --> m365
  m216 --> m365
  m217 --> m365
  m218 --> m365
  m219 --> m365
  m220 --> m365
  m221 --> m365
  m222 --> m365
  m223 --> m365
  m224 --> m365
  m225 --> m365
  m226 --> m365
  m227 --> m365
  m228 --> m365
  m229 --> m365
  m230 --> m365
  m231 --> m365
  m232 --> m365
  m233 --> m365
  m234 --> m365
  m236 --> m365
  m237 --> m365
  m238 --> m365
  m239 --> m365
  m240 --> m365
  m241 --> m365
  m242 --> m365
  m243 --> m365
  m244 --> m365
  m245 --> m365
  m246 --> m365
  m247 --> m365
  m248 --> m365
  m249 --> m365
  m250 --> m365
  m251 --> m365
  m252 --> m365
  m253 --> m365
  m254 --> m365
  m255 --> m365
  m256 --> m365
  m257 --> m365
  m258 --> m365
  m259 --> m365
  m260 --> m365
  m261 --> m365
  m262 --> m365
  m263 --> m365
  m264 --> m365
  m265 --> m365
  m266 --> m365
  m267 --> m365
  m268 --> m365
  m269 --> m365
  m270 --> m365
  m271 --> m365
  m272 --> m365
  m273 --> m365
  m274 --> m365
  m275 --> m365
  m276 --> m365
  m277 --> m365
  m278 --> m365
  m279 --> m365
  m280 --> m365
  m281 --> m365
  m282 --> m365
  m283 --> m365
  m284 --> m365
  m285 --> m365
  m286 --> m365
  m287 --> m365
  m288 --> m365
  m289 --> m365
  m290 --> m365
  m291 --> m365
  m292 --> m365
  m293 --> m365
  m294 --> m365
  m295 --> m365
  m296 --> m365
  m297 --> m365
  m298 --> m365
  m299 --> m365
  m301 --> m365
  m302 --> m365
  m303 --> m365
  m304 --> m365
  m305 --> m365
  m306 --> m365
  m307 --> m365
  m308 --> m365
  m309 --> m365
  m310 --> m365
  m312 --> m365
  m313 --> m365
  m314 --> m365
  m315 --> m365
  m316 --> m365
  m317 --> m365
  m318 --> m365
  m319 --> m365
  m320 --> m365
  m321 --> m365
  m322 --> m365
  m339 --> m365
  m66 --> m365
  m92 --> m365
  m93 --> m365
  m344 --> m365
  m331 --> m365
  m332 --> m365
  m334 --> m365
  m18 --> m366
  m20 --> m366
  m364 --> m366
  m365 --> m366
```
