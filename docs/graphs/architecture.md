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
    m322["ITA.S110_6.QsbcRules"]
    m323["ITA.S66.SuccessorRules"]
    m324["ITA.S93.PartnershipAffiliates"]
    m325["ITA.S95.AffiliateStatus"]
    m326["ITA.S95.FapiInstitutions"]
    m327["ITA.S3.CorporateYear"]
    m328["ITA.S50.BadDebtPersonalUse"]
    m329["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m330["Lemmas.SuperficialLoss"]
    m331["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m332["Transactions.SpouseRepurchase"]
    m333["Transactions.SiblingAndLateRepurchase"]
    m334["Transactions.TfsaContribution"]
    m335["Transactions.HoldcoRepurchase"]
    m336["Transactions.Crystallization"]
    m337["Transactions.SaleThroughHoldco"]
    m338["Transactions.PostMortemPipeline"]
    m339["Transactions.EstateFreeze"]
    m340["Transactions.DonatingShares"]
    m341["Transactions.InvestmentIncomeIntegration"]
    m342["Transactions.EligibleDesignation"]
    m343["Transactions.CrystallizationMinimumTax"]
    m344["Transactions.DebtSwap"]
    m345["Transactions.AttendantCare"]
    m346["Transactions.PensionSplit"]
    m347["Transactions.SalaryOrDividend"]
    m348["Transactions.SupportArrears"]
    m349["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m350["Blueprints.SuperficialLoss"]
    m351["Blueprints.SpouseRepurchase"]
    m352["Blueprints.SiblingAndLateRepurchase"]
    m353["Blueprints.TfsaContribution"]
    m354["Blueprints.HoldcoRepurchase"]
    m355["Blueprints.Crystallization"]
    m356["Blueprints.SaleThroughHoldco"]
    m357["Blueprints.PostMortemPipeline"]
    m358["Blueprints.EstateFreeze"]
    m359["Blueprints.DonatingShares"]
    m360["Blueprints.InvestmentIncomeIntegration"]
    m361["Blueprints.EligibleDesignation"]
    m362["Blueprints.CrystallizationMinimumTax"]
    m363["Blueprints.DebtSwap"]
    m364["Blueprints.AttendantCare"]
    m365["Blueprints.PensionSplit"]
    m366["Blueprints.SalaryOrDividend"]
    m367["Blueprints.SupportArrears"]
    m368["Blueprints.SisterCompanyRepurchase"]
    m369["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m370["Graphs.All"]
  end
  subgraph Root["Root"]
    m371["Canteen"]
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
  m1 --> m322
  m2 --> m322
  m4 --> m322
  m2 --> m323
  m4 --> m323
  m2 --> m324
  m4 --> m324
  m2 --> m325
  m4 --> m325
  m2 --> m326
  m4 --> m326
  m43 --> m327
  m44 --> m327
  m56 --> m327
  m106 --> m327
  m97 --> m327
  m107 --> m327
  m99 --> m327
  m59 --> m327
  m12 --> m328
  m10 --> m328
  m2 --> m328
  m23 --> m329
  m23 --> m330
  m37 --> m331
  m24 --> m332
  m330 --> m332
  m27 --> m332
  m28 --> m332
  m24 --> m333
  m28 --> m333
  m330 --> m333
  m36 --> m334
  m28 --> m334
  m36 --> m335
  m27 --> m335
  m29 --> m335
  m51 --> m336
  m52 --> m336
  m55 --> m336
  m27 --> m336
  m56 --> m337
  m59 --> m337
  m47 --> m338
  m51 --> m338
  m55 --> m338
  m60 --> m339
  m95 --> m339
  m100 --> m340
  m91 --> m341
  m97 --> m341
  m91 --> m342
  m99 --> m342
  m100 --> m343
  m100 --> m344
  m27 --> m344
  m100 --> m345
  m100 --> m346
  m100 --> m347
  m96 --> m347
  m100 --> m348
  m37 --> m349
  m29 --> m349
  m16 --> m350
  m330 --> m350
  m26 --> m350
  m27 --> m350
  m28 --> m350
  m31 --> m350
  m46 --> m350
  m47 --> m350
  m49 --> m350
  m53 --> m350
  m58 --> m350
  m60 --> m350
  m61 --> m350
  m62 --> m350
  m63 --> m350
  m64 --> m350
  m66 --> m350
  m67 --> m350
  m92 --> m350
  m93 --> m350
  m94 --> m350
  m95 --> m350
  m98 --> m350
  m100 --> m350
  m101 --> m350
  m102 --> m350
  m103 --> m350
  m104 --> m350
  m105 --> m350
  m108 --> m350
  m109 --> m350
  m110 --> m350
  m111 --> m350
  m112 --> m350
  m113 --> m350
  m114 --> m350
  m115 --> m350
  m116 --> m350
  m118 --> m350
  m120 --> m350
  m121 --> m350
  m122 --> m350
  m123 --> m350
  m124 --> m350
  m125 --> m350
  m126 --> m350
  m127 --> m350
  m128 --> m350
  m129 --> m350
  m130 --> m350
  m131 --> m350
  m132 --> m350
  m133 --> m350
  m134 --> m350
  m135 --> m350
  m136 --> m350
  m139 --> m350
  m140 --> m350
  m141 --> m350
  m142 --> m350
  m143 --> m350
  m144 --> m350
  m145 --> m350
  m146 --> m350
  m147 --> m350
  m148 --> m350
  m149 --> m350
  m150 --> m350
  m151 --> m350
  m152 --> m350
  m153 --> m350
  m154 --> m350
  m155 --> m350
  m156 --> m350
  m157 --> m350
  m158 --> m350
  m159 --> m350
  m160 --> m350
  m161 --> m350
  m162 --> m350
  m163 --> m350
  m164 --> m350
  m165 --> m350
  m166 --> m350
  m167 --> m350
  m168 --> m350
  m169 --> m350
  m171 --> m350
  m172 --> m350
  m173 --> m350
  m174 --> m350
  m175 --> m350
  m176 --> m350
  m178 --> m350
  m179 --> m350
  m180 --> m350
  m181 --> m350
  m182 --> m350
  m183 --> m350
  m184 --> m350
  m185 --> m350
  m186 --> m350
  m187 --> m350
  m188 --> m350
  m190 --> m350
  m191 --> m350
  m192 --> m350
  m193 --> m350
  m194 --> m350
  m195 --> m350
  m196 --> m350
  m197 --> m350
  m198 --> m350
  m200 --> m350
  m201 --> m350
  m202 --> m350
  m203 --> m350
  m204 --> m350
  m205 --> m350
  m207 --> m350
  m208 --> m350
  m209 --> m350
  m211 --> m350
  m212 --> m350
  m213 --> m350
  m214 --> m350
  m215 --> m350
  m216 --> m350
  m217 --> m350
  m218 --> m350
  m219 --> m350
  m220 --> m350
  m221 --> m350
  m222 --> m350
  m223 --> m350
  m224 --> m350
  m225 --> m350
  m226 --> m350
  m227 --> m350
  m228 --> m350
  m229 --> m350
  m230 --> m350
  m231 --> m350
  m232 --> m350
  m233 --> m350
  m234 --> m350
  m236 --> m350
  m237 --> m350
  m238 --> m350
  m239 --> m350
  m240 --> m350
  m241 --> m350
  m242 --> m350
  m243 --> m350
  m244 --> m350
  m245 --> m350
  m246 --> m350
  m247 --> m350
  m248 --> m350
  m249 --> m350
  m250 --> m350
  m251 --> m350
  m252 --> m350
  m253 --> m350
  m254 --> m350
  m255 --> m350
  m256 --> m350
  m257 --> m350
  m258 --> m350
  m259 --> m350
  m260 --> m350
  m261 --> m350
  m262 --> m350
  m263 --> m350
  m264 --> m350
  m265 --> m350
  m266 --> m350
  m267 --> m350
  m268 --> m350
  m269 --> m350
  m270 --> m350
  m271 --> m350
  m272 --> m350
  m273 --> m350
  m274 --> m350
  m275 --> m350
  m276 --> m350
  m277 --> m350
  m278 --> m350
  m279 --> m350
  m280 --> m350
  m281 --> m350
  m282 --> m350
  m283 --> m350
  m284 --> m350
  m285 --> m350
  m286 --> m350
  m287 --> m350
  m288 --> m350
  m289 --> m350
  m290 --> m350
  m291 --> m350
  m292 --> m350
  m293 --> m350
  m294 --> m350
  m295 --> m350
  m296 --> m350
  m297 --> m350
  m298 --> m350
  m299 --> m350
  m301 --> m350
  m302 --> m350
  m303 --> m350
  m304 --> m350
  m305 --> m350
  m306 --> m350
  m307 --> m350
  m308 --> m350
  m309 --> m350
  m310 --> m350
  m312 --> m350
  m313 --> m350
  m314 --> m350
  m315 --> m350
  m316 --> m350
  m317 --> m350
  m318 --> m350
  m319 --> m350
  m320 --> m350
  m321 --> m350
  m322 --> m350
  m323 --> m350
  m324 --> m350
  m325 --> m350
  m326 --> m350
  m137 --> m350
  m138 --> m350
  m327 --> m350
  m328 --> m350
  m331 --> m350
  m16 --> m351
  m332 --> m351
  m25 --> m351
  m329 --> m351
  m42 --> m351
  m16 --> m352
  m17 --> m352
  m333 --> m352
  m329 --> m352
  m16 --> m353
  m17 --> m353
  m334 --> m353
  m329 --> m353
  m16 --> m354
  m335 --> m354
  m329 --> m354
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
  m16 --> m364
  m345 --> m364
  m16 --> m365
  m346 --> m365
  m16 --> m366
  m347 --> m366
  m16 --> m367
  m348 --> m367
  m16 --> m368
  m349 --> m368
  m350 --> m369
  m351 --> m369
  m352 --> m369
  m353 --> m369
  m354 --> m369
  m368 --> m369
  m355 --> m369
  m356 --> m369
  m357 --> m369
  m358 --> m369
  m359 --> m369
  m360 --> m369
  m361 --> m369
  m362 --> m369
  m363 --> m369
  m364 --> m369
  m365 --> m369
  m366 --> m369
  m367 --> m369
  m22 --> m370
  m21 --> m370
  m329 --> m370
  m26 --> m370
  m332 --> m370
  m333 --> m370
  m334 --> m370
  m335 --> m370
  m31 --> m370
  m328 --> m370
  m46 --> m370
  m47 --> m370
  m49 --> m370
  m53 --> m370
  m61 --> m370
  m63 --> m370
  m98 --> m370
  m101 --> m370
  m102 --> m370
  m103 --> m370
  m104 --> m370
  m105 --> m370
  m108 --> m370
  m109 --> m370
  m110 --> m370
  m111 --> m370
  m112 --> m370
  m113 --> m370
  m114 --> m370
  m115 --> m370
  m116 --> m370
  m118 --> m370
  m120 --> m370
  m121 --> m370
  m122 --> m370
  m123 --> m370
  m124 --> m370
  m125 --> m370
  m126 --> m370
  m127 --> m370
  m128 --> m370
  m129 --> m370
  m130 --> m370
  m131 --> m370
  m132 --> m370
  m133 --> m370
  m134 --> m370
  m135 --> m370
  m136 --> m370
  m137 --> m370
  m138 --> m370
  m139 --> m370
  m140 --> m370
  m141 --> m370
  m142 --> m370
  m143 --> m370
  m144 --> m370
  m145 --> m370
  m146 --> m370
  m147 --> m370
  m148 --> m370
  m149 --> m370
  m150 --> m370
  m151 --> m370
  m152 --> m370
  m153 --> m370
  m154 --> m370
  m155 --> m370
  m156 --> m370
  m157 --> m370
  m158 --> m370
  m159 --> m370
  m160 --> m370
  m161 --> m370
  m162 --> m370
  m163 --> m370
  m164 --> m370
  m165 --> m370
  m166 --> m370
  m167 --> m370
  m168 --> m370
  m169 --> m370
  m171 --> m370
  m172 --> m370
  m173 --> m370
  m174 --> m370
  m175 --> m370
  m176 --> m370
  m178 --> m370
  m179 --> m370
  m180 --> m370
  m181 --> m370
  m182 --> m370
  m183 --> m370
  m184 --> m370
  m185 --> m370
  m186 --> m370
  m187 --> m370
  m188 --> m370
  m190 --> m370
  m191 --> m370
  m192 --> m370
  m193 --> m370
  m194 --> m370
  m195 --> m370
  m196 --> m370
  m197 --> m370
  m198 --> m370
  m200 --> m370
  m201 --> m370
  m202 --> m370
  m203 --> m370
  m204 --> m370
  m205 --> m370
  m207 --> m370
  m208 --> m370
  m209 --> m370
  m211 --> m370
  m212 --> m370
  m213 --> m370
  m214 --> m370
  m215 --> m370
  m216 --> m370
  m217 --> m370
  m218 --> m370
  m219 --> m370
  m220 --> m370
  m221 --> m370
  m222 --> m370
  m223 --> m370
  m224 --> m370
  m225 --> m370
  m226 --> m370
  m227 --> m370
  m228 --> m370
  m229 --> m370
  m230 --> m370
  m231 --> m370
  m232 --> m370
  m233 --> m370
  m234 --> m370
  m236 --> m370
  m237 --> m370
  m238 --> m370
  m239 --> m370
  m240 --> m370
  m241 --> m370
  m242 --> m370
  m243 --> m370
  m244 --> m370
  m245 --> m370
  m246 --> m370
  m247 --> m370
  m248 --> m370
  m249 --> m370
  m250 --> m370
  m251 --> m370
  m252 --> m370
  m253 --> m370
  m254 --> m370
  m255 --> m370
  m256 --> m370
  m257 --> m370
  m258 --> m370
  m259 --> m370
  m260 --> m370
  m261 --> m370
  m262 --> m370
  m263 --> m370
  m264 --> m370
  m265 --> m370
  m266 --> m370
  m267 --> m370
  m268 --> m370
  m269 --> m370
  m270 --> m370
  m271 --> m370
  m272 --> m370
  m273 --> m370
  m274 --> m370
  m275 --> m370
  m276 --> m370
  m277 --> m370
  m278 --> m370
  m279 --> m370
  m280 --> m370
  m281 --> m370
  m282 --> m370
  m283 --> m370
  m284 --> m370
  m285 --> m370
  m286 --> m370
  m287 --> m370
  m288 --> m370
  m289 --> m370
  m290 --> m370
  m291 --> m370
  m292 --> m370
  m293 --> m370
  m294 --> m370
  m295 --> m370
  m296 --> m370
  m297 --> m370
  m298 --> m370
  m299 --> m370
  m301 --> m370
  m302 --> m370
  m303 --> m370
  m304 --> m370
  m305 --> m370
  m306 --> m370
  m307 --> m370
  m308 --> m370
  m309 --> m370
  m310 --> m370
  m312 --> m370
  m313 --> m370
  m314 --> m370
  m315 --> m370
  m316 --> m370
  m317 --> m370
  m318 --> m370
  m319 --> m370
  m320 --> m370
  m321 --> m370
  m322 --> m370
  m323 --> m370
  m324 --> m370
  m325 --> m370
  m326 --> m370
  m327 --> m370
  m344 --> m370
  m66 --> m370
  m92 --> m370
  m93 --> m370
  m349 --> m370
  m336 --> m370
  m337 --> m370
  m339 --> m370
  m18 --> m371
  m20 --> m371
  m369 --> m371
  m370 --> m371
```
