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
    m321["ITA.S3.CorporateYear"]
    m322["ITA.S50.BadDebtPersonalUse"]
    m323["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m324["Lemmas.SuperficialLoss"]
    m325["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m326["Transactions.SpouseRepurchase"]
    m327["Transactions.SiblingAndLateRepurchase"]
    m328["Transactions.TfsaContribution"]
    m329["Transactions.HoldcoRepurchase"]
    m330["Transactions.Crystallization"]
    m331["Transactions.SaleThroughHoldco"]
    m332["Transactions.PostMortemPipeline"]
    m333["Transactions.EstateFreeze"]
    m334["Transactions.DonatingShares"]
    m335["Transactions.InvestmentIncomeIntegration"]
    m336["Transactions.EligibleDesignation"]
    m337["Transactions.CrystallizationMinimumTax"]
    m338["Transactions.DebtSwap"]
    m339["Transactions.AttendantCare"]
    m340["Transactions.PensionSplit"]
    m341["Transactions.SalaryOrDividend"]
    m342["Transactions.SupportArrears"]
    m343["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m344["Blueprints.SuperficialLoss"]
    m345["Blueprints.SpouseRepurchase"]
    m346["Blueprints.SiblingAndLateRepurchase"]
    m347["Blueprints.TfsaContribution"]
    m348["Blueprints.HoldcoRepurchase"]
    m349["Blueprints.Crystallization"]
    m350["Blueprints.SaleThroughHoldco"]
    m351["Blueprints.PostMortemPipeline"]
    m352["Blueprints.EstateFreeze"]
    m353["Blueprints.DonatingShares"]
    m354["Blueprints.InvestmentIncomeIntegration"]
    m355["Blueprints.EligibleDesignation"]
    m356["Blueprints.CrystallizationMinimumTax"]
    m357["Blueprints.DebtSwap"]
    m358["Blueprints.AttendantCare"]
    m359["Blueprints.PensionSplit"]
    m360["Blueprints.SalaryOrDividend"]
    m361["Blueprints.SupportArrears"]
    m362["Blueprints.SisterCompanyRepurchase"]
    m363["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m364["Graphs.All"]
  end
  subgraph Root["Root"]
    m365["Canteen"]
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
  m43 --> m321
  m44 --> m321
  m56 --> m321
  m106 --> m321
  m97 --> m321
  m107 --> m321
  m99 --> m321
  m59 --> m321
  m12 --> m322
  m10 --> m322
  m2 --> m322
  m23 --> m323
  m23 --> m324
  m37 --> m325
  m24 --> m326
  m324 --> m326
  m27 --> m326
  m28 --> m326
  m24 --> m327
  m28 --> m327
  m324 --> m327
  m36 --> m328
  m28 --> m328
  m36 --> m329
  m27 --> m329
  m29 --> m329
  m51 --> m330
  m52 --> m330
  m55 --> m330
  m27 --> m330
  m56 --> m331
  m59 --> m331
  m47 --> m332
  m51 --> m332
  m55 --> m332
  m60 --> m333
  m95 --> m333
  m100 --> m334
  m91 --> m335
  m97 --> m335
  m91 --> m336
  m99 --> m336
  m100 --> m337
  m100 --> m338
  m27 --> m338
  m100 --> m339
  m100 --> m340
  m100 --> m341
  m96 --> m341
  m100 --> m342
  m37 --> m343
  m29 --> m343
  m16 --> m344
  m324 --> m344
  m26 --> m344
  m27 --> m344
  m28 --> m344
  m31 --> m344
  m46 --> m344
  m47 --> m344
  m49 --> m344
  m53 --> m344
  m58 --> m344
  m60 --> m344
  m61 --> m344
  m62 --> m344
  m63 --> m344
  m64 --> m344
  m66 --> m344
  m67 --> m344
  m92 --> m344
  m93 --> m344
  m94 --> m344
  m95 --> m344
  m98 --> m344
  m100 --> m344
  m101 --> m344
  m102 --> m344
  m103 --> m344
  m104 --> m344
  m105 --> m344
  m108 --> m344
  m109 --> m344
  m110 --> m344
  m111 --> m344
  m112 --> m344
  m113 --> m344
  m114 --> m344
  m115 --> m344
  m116 --> m344
  m118 --> m344
  m120 --> m344
  m121 --> m344
  m122 --> m344
  m123 --> m344
  m124 --> m344
  m125 --> m344
  m126 --> m344
  m127 --> m344
  m128 --> m344
  m129 --> m344
  m130 --> m344
  m131 --> m344
  m132 --> m344
  m133 --> m344
  m134 --> m344
  m135 --> m344
  m136 --> m344
  m139 --> m344
  m140 --> m344
  m141 --> m344
  m142 --> m344
  m143 --> m344
  m144 --> m344
  m145 --> m344
  m146 --> m344
  m147 --> m344
  m148 --> m344
  m149 --> m344
  m150 --> m344
  m151 --> m344
  m152 --> m344
  m153 --> m344
  m154 --> m344
  m155 --> m344
  m156 --> m344
  m157 --> m344
  m158 --> m344
  m159 --> m344
  m160 --> m344
  m161 --> m344
  m162 --> m344
  m163 --> m344
  m164 --> m344
  m165 --> m344
  m166 --> m344
  m167 --> m344
  m168 --> m344
  m169 --> m344
  m171 --> m344
  m172 --> m344
  m173 --> m344
  m174 --> m344
  m175 --> m344
  m176 --> m344
  m178 --> m344
  m179 --> m344
  m180 --> m344
  m181 --> m344
  m182 --> m344
  m183 --> m344
  m184 --> m344
  m185 --> m344
  m186 --> m344
  m187 --> m344
  m188 --> m344
  m190 --> m344
  m191 --> m344
  m192 --> m344
  m193 --> m344
  m194 --> m344
  m195 --> m344
  m196 --> m344
  m197 --> m344
  m198 --> m344
  m200 --> m344
  m201 --> m344
  m202 --> m344
  m203 --> m344
  m204 --> m344
  m205 --> m344
  m207 --> m344
  m208 --> m344
  m209 --> m344
  m211 --> m344
  m212 --> m344
  m213 --> m344
  m214 --> m344
  m215 --> m344
  m216 --> m344
  m217 --> m344
  m218 --> m344
  m219 --> m344
  m220 --> m344
  m221 --> m344
  m222 --> m344
  m223 --> m344
  m224 --> m344
  m225 --> m344
  m226 --> m344
  m227 --> m344
  m228 --> m344
  m229 --> m344
  m230 --> m344
  m231 --> m344
  m232 --> m344
  m233 --> m344
  m234 --> m344
  m236 --> m344
  m237 --> m344
  m238 --> m344
  m239 --> m344
  m240 --> m344
  m241 --> m344
  m242 --> m344
  m243 --> m344
  m244 --> m344
  m245 --> m344
  m246 --> m344
  m247 --> m344
  m248 --> m344
  m249 --> m344
  m250 --> m344
  m251 --> m344
  m252 --> m344
  m253 --> m344
  m254 --> m344
  m255 --> m344
  m256 --> m344
  m257 --> m344
  m258 --> m344
  m259 --> m344
  m260 --> m344
  m261 --> m344
  m262 --> m344
  m263 --> m344
  m264 --> m344
  m265 --> m344
  m266 --> m344
  m267 --> m344
  m268 --> m344
  m269 --> m344
  m270 --> m344
  m271 --> m344
  m272 --> m344
  m273 --> m344
  m274 --> m344
  m275 --> m344
  m276 --> m344
  m277 --> m344
  m278 --> m344
  m279 --> m344
  m280 --> m344
  m281 --> m344
  m282 --> m344
  m283 --> m344
  m284 --> m344
  m285 --> m344
  m286 --> m344
  m287 --> m344
  m288 --> m344
  m289 --> m344
  m290 --> m344
  m291 --> m344
  m292 --> m344
  m293 --> m344
  m294 --> m344
  m295 --> m344
  m296 --> m344
  m297 --> m344
  m298 --> m344
  m299 --> m344
  m301 --> m344
  m302 --> m344
  m303 --> m344
  m304 --> m344
  m305 --> m344
  m306 --> m344
  m307 --> m344
  m308 --> m344
  m309 --> m344
  m310 --> m344
  m312 --> m344
  m313 --> m344
  m314 --> m344
  m315 --> m344
  m316 --> m344
  m317 --> m344
  m318 --> m344
  m319 --> m344
  m320 --> m344
  m137 --> m344
  m138 --> m344
  m321 --> m344
  m322 --> m344
  m325 --> m344
  m16 --> m345
  m326 --> m345
  m25 --> m345
  m323 --> m345
  m42 --> m345
  m16 --> m346
  m17 --> m346
  m327 --> m346
  m323 --> m346
  m16 --> m347
  m17 --> m347
  m328 --> m347
  m323 --> m347
  m16 --> m348
  m329 --> m348
  m323 --> m348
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
  m16 --> m362
  m343 --> m362
  m344 --> m363
  m345 --> m363
  m346 --> m363
  m347 --> m363
  m348 --> m363
  m362 --> m363
  m349 --> m363
  m350 --> m363
  m351 --> m363
  m352 --> m363
  m353 --> m363
  m354 --> m363
  m355 --> m363
  m356 --> m363
  m357 --> m363
  m358 --> m363
  m359 --> m363
  m360 --> m363
  m361 --> m363
  m22 --> m364
  m21 --> m364
  m323 --> m364
  m26 --> m364
  m326 --> m364
  m327 --> m364
  m328 --> m364
  m329 --> m364
  m31 --> m364
  m322 --> m364
  m46 --> m364
  m47 --> m364
  m49 --> m364
  m53 --> m364
  m61 --> m364
  m63 --> m364
  m98 --> m364
  m101 --> m364
  m102 --> m364
  m103 --> m364
  m104 --> m364
  m105 --> m364
  m108 --> m364
  m109 --> m364
  m110 --> m364
  m111 --> m364
  m112 --> m364
  m113 --> m364
  m114 --> m364
  m115 --> m364
  m116 --> m364
  m118 --> m364
  m120 --> m364
  m121 --> m364
  m122 --> m364
  m123 --> m364
  m124 --> m364
  m125 --> m364
  m126 --> m364
  m127 --> m364
  m128 --> m364
  m129 --> m364
  m130 --> m364
  m131 --> m364
  m132 --> m364
  m133 --> m364
  m134 --> m364
  m135 --> m364
  m136 --> m364
  m137 --> m364
  m138 --> m364
  m139 --> m364
  m140 --> m364
  m141 --> m364
  m142 --> m364
  m143 --> m364
  m144 --> m364
  m145 --> m364
  m146 --> m364
  m147 --> m364
  m148 --> m364
  m149 --> m364
  m150 --> m364
  m151 --> m364
  m152 --> m364
  m153 --> m364
  m154 --> m364
  m155 --> m364
  m156 --> m364
  m157 --> m364
  m158 --> m364
  m159 --> m364
  m160 --> m364
  m161 --> m364
  m162 --> m364
  m163 --> m364
  m164 --> m364
  m165 --> m364
  m166 --> m364
  m167 --> m364
  m168 --> m364
  m169 --> m364
  m171 --> m364
  m172 --> m364
  m173 --> m364
  m174 --> m364
  m175 --> m364
  m176 --> m364
  m178 --> m364
  m179 --> m364
  m180 --> m364
  m181 --> m364
  m182 --> m364
  m183 --> m364
  m184 --> m364
  m185 --> m364
  m186 --> m364
  m187 --> m364
  m188 --> m364
  m190 --> m364
  m191 --> m364
  m192 --> m364
  m193 --> m364
  m194 --> m364
  m195 --> m364
  m196 --> m364
  m197 --> m364
  m198 --> m364
  m200 --> m364
  m201 --> m364
  m202 --> m364
  m203 --> m364
  m204 --> m364
  m205 --> m364
  m207 --> m364
  m208 --> m364
  m209 --> m364
  m211 --> m364
  m212 --> m364
  m213 --> m364
  m214 --> m364
  m215 --> m364
  m216 --> m364
  m217 --> m364
  m218 --> m364
  m219 --> m364
  m220 --> m364
  m221 --> m364
  m222 --> m364
  m223 --> m364
  m224 --> m364
  m225 --> m364
  m226 --> m364
  m227 --> m364
  m228 --> m364
  m229 --> m364
  m230 --> m364
  m231 --> m364
  m232 --> m364
  m233 --> m364
  m234 --> m364
  m236 --> m364
  m237 --> m364
  m238 --> m364
  m239 --> m364
  m240 --> m364
  m241 --> m364
  m242 --> m364
  m243 --> m364
  m244 --> m364
  m245 --> m364
  m246 --> m364
  m247 --> m364
  m248 --> m364
  m249 --> m364
  m250 --> m364
  m251 --> m364
  m252 --> m364
  m253 --> m364
  m254 --> m364
  m255 --> m364
  m256 --> m364
  m257 --> m364
  m258 --> m364
  m259 --> m364
  m260 --> m364
  m261 --> m364
  m262 --> m364
  m263 --> m364
  m264 --> m364
  m265 --> m364
  m266 --> m364
  m267 --> m364
  m268 --> m364
  m269 --> m364
  m270 --> m364
  m271 --> m364
  m272 --> m364
  m273 --> m364
  m274 --> m364
  m275 --> m364
  m276 --> m364
  m277 --> m364
  m278 --> m364
  m279 --> m364
  m280 --> m364
  m281 --> m364
  m282 --> m364
  m283 --> m364
  m284 --> m364
  m285 --> m364
  m286 --> m364
  m287 --> m364
  m288 --> m364
  m289 --> m364
  m290 --> m364
  m291 --> m364
  m292 --> m364
  m293 --> m364
  m294 --> m364
  m295 --> m364
  m296 --> m364
  m297 --> m364
  m298 --> m364
  m299 --> m364
  m301 --> m364
  m302 --> m364
  m303 --> m364
  m304 --> m364
  m305 --> m364
  m306 --> m364
  m307 --> m364
  m308 --> m364
  m309 --> m364
  m310 --> m364
  m312 --> m364
  m313 --> m364
  m314 --> m364
  m315 --> m364
  m316 --> m364
  m317 --> m364
  m318 --> m364
  m319 --> m364
  m320 --> m364
  m321 --> m364
  m338 --> m364
  m66 --> m364
  m92 --> m364
  m93 --> m364
  m343 --> m364
  m330 --> m364
  m331 --> m364
  m333 --> m364
  m18 --> m365
  m20 --> m365
  m363 --> m365
  m364 --> m365
```
