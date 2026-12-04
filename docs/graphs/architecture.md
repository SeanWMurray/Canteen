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
    m323["ITA.S3.CorporateYear"]
    m324["ITA.S50.BadDebtPersonalUse"]
    m325["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m326["Lemmas.SuperficialLoss"]
    m327["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m328["Transactions.SpouseRepurchase"]
    m329["Transactions.SiblingAndLateRepurchase"]
    m330["Transactions.TfsaContribution"]
    m331["Transactions.HoldcoRepurchase"]
    m332["Transactions.Crystallization"]
    m333["Transactions.SaleThroughHoldco"]
    m334["Transactions.PostMortemPipeline"]
    m335["Transactions.EstateFreeze"]
    m336["Transactions.DonatingShares"]
    m337["Transactions.InvestmentIncomeIntegration"]
    m338["Transactions.EligibleDesignation"]
    m339["Transactions.CrystallizationMinimumTax"]
    m340["Transactions.DebtSwap"]
    m341["Transactions.AttendantCare"]
    m342["Transactions.PensionSplit"]
    m343["Transactions.SalaryOrDividend"]
    m344["Transactions.SupportArrears"]
    m345["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m346["Blueprints.SuperficialLoss"]
    m347["Blueprints.SpouseRepurchase"]
    m348["Blueprints.SiblingAndLateRepurchase"]
    m349["Blueprints.TfsaContribution"]
    m350["Blueprints.HoldcoRepurchase"]
    m351["Blueprints.Crystallization"]
    m352["Blueprints.SaleThroughHoldco"]
    m353["Blueprints.PostMortemPipeline"]
    m354["Blueprints.EstateFreeze"]
    m355["Blueprints.DonatingShares"]
    m356["Blueprints.InvestmentIncomeIntegration"]
    m357["Blueprints.EligibleDesignation"]
    m358["Blueprints.CrystallizationMinimumTax"]
    m359["Blueprints.DebtSwap"]
    m360["Blueprints.AttendantCare"]
    m361["Blueprints.PensionSplit"]
    m362["Blueprints.SalaryOrDividend"]
    m363["Blueprints.SupportArrears"]
    m364["Blueprints.SisterCompanyRepurchase"]
    m365["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m366["Graphs.All"]
  end
  subgraph Root["Root"]
    m367["Canteen"]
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
  m43 --> m323
  m44 --> m323
  m56 --> m323
  m106 --> m323
  m97 --> m323
  m107 --> m323
  m99 --> m323
  m59 --> m323
  m12 --> m324
  m10 --> m324
  m2 --> m324
  m23 --> m325
  m23 --> m326
  m37 --> m327
  m24 --> m328
  m326 --> m328
  m27 --> m328
  m28 --> m328
  m24 --> m329
  m28 --> m329
  m326 --> m329
  m36 --> m330
  m28 --> m330
  m36 --> m331
  m27 --> m331
  m29 --> m331
  m51 --> m332
  m52 --> m332
  m55 --> m332
  m27 --> m332
  m56 --> m333
  m59 --> m333
  m47 --> m334
  m51 --> m334
  m55 --> m334
  m60 --> m335
  m95 --> m335
  m100 --> m336
  m91 --> m337
  m97 --> m337
  m91 --> m338
  m99 --> m338
  m100 --> m339
  m100 --> m340
  m27 --> m340
  m100 --> m341
  m100 --> m342
  m100 --> m343
  m96 --> m343
  m100 --> m344
  m37 --> m345
  m29 --> m345
  m16 --> m346
  m326 --> m346
  m26 --> m346
  m27 --> m346
  m28 --> m346
  m31 --> m346
  m46 --> m346
  m47 --> m346
  m49 --> m346
  m53 --> m346
  m58 --> m346
  m60 --> m346
  m61 --> m346
  m62 --> m346
  m63 --> m346
  m64 --> m346
  m66 --> m346
  m67 --> m346
  m92 --> m346
  m93 --> m346
  m94 --> m346
  m95 --> m346
  m98 --> m346
  m100 --> m346
  m101 --> m346
  m102 --> m346
  m103 --> m346
  m104 --> m346
  m105 --> m346
  m108 --> m346
  m109 --> m346
  m110 --> m346
  m111 --> m346
  m112 --> m346
  m113 --> m346
  m114 --> m346
  m115 --> m346
  m116 --> m346
  m118 --> m346
  m120 --> m346
  m121 --> m346
  m122 --> m346
  m123 --> m346
  m124 --> m346
  m125 --> m346
  m126 --> m346
  m127 --> m346
  m128 --> m346
  m129 --> m346
  m130 --> m346
  m131 --> m346
  m132 --> m346
  m133 --> m346
  m134 --> m346
  m135 --> m346
  m136 --> m346
  m139 --> m346
  m140 --> m346
  m141 --> m346
  m142 --> m346
  m143 --> m346
  m144 --> m346
  m145 --> m346
  m146 --> m346
  m147 --> m346
  m148 --> m346
  m149 --> m346
  m150 --> m346
  m151 --> m346
  m152 --> m346
  m153 --> m346
  m154 --> m346
  m155 --> m346
  m156 --> m346
  m157 --> m346
  m158 --> m346
  m159 --> m346
  m160 --> m346
  m161 --> m346
  m162 --> m346
  m163 --> m346
  m164 --> m346
  m165 --> m346
  m166 --> m346
  m167 --> m346
  m168 --> m346
  m169 --> m346
  m171 --> m346
  m172 --> m346
  m173 --> m346
  m174 --> m346
  m175 --> m346
  m176 --> m346
  m178 --> m346
  m179 --> m346
  m180 --> m346
  m181 --> m346
  m182 --> m346
  m183 --> m346
  m184 --> m346
  m185 --> m346
  m186 --> m346
  m187 --> m346
  m188 --> m346
  m190 --> m346
  m191 --> m346
  m192 --> m346
  m193 --> m346
  m194 --> m346
  m195 --> m346
  m196 --> m346
  m197 --> m346
  m198 --> m346
  m200 --> m346
  m201 --> m346
  m202 --> m346
  m203 --> m346
  m204 --> m346
  m205 --> m346
  m207 --> m346
  m208 --> m346
  m209 --> m346
  m211 --> m346
  m212 --> m346
  m213 --> m346
  m214 --> m346
  m215 --> m346
  m216 --> m346
  m217 --> m346
  m218 --> m346
  m219 --> m346
  m220 --> m346
  m221 --> m346
  m222 --> m346
  m223 --> m346
  m224 --> m346
  m225 --> m346
  m226 --> m346
  m227 --> m346
  m228 --> m346
  m229 --> m346
  m230 --> m346
  m231 --> m346
  m232 --> m346
  m233 --> m346
  m234 --> m346
  m236 --> m346
  m237 --> m346
  m238 --> m346
  m239 --> m346
  m240 --> m346
  m241 --> m346
  m242 --> m346
  m243 --> m346
  m244 --> m346
  m245 --> m346
  m246 --> m346
  m247 --> m346
  m248 --> m346
  m249 --> m346
  m250 --> m346
  m251 --> m346
  m252 --> m346
  m253 --> m346
  m254 --> m346
  m255 --> m346
  m256 --> m346
  m257 --> m346
  m258 --> m346
  m259 --> m346
  m260 --> m346
  m261 --> m346
  m262 --> m346
  m263 --> m346
  m264 --> m346
  m265 --> m346
  m266 --> m346
  m267 --> m346
  m268 --> m346
  m269 --> m346
  m270 --> m346
  m271 --> m346
  m272 --> m346
  m273 --> m346
  m274 --> m346
  m275 --> m346
  m276 --> m346
  m277 --> m346
  m278 --> m346
  m279 --> m346
  m280 --> m346
  m281 --> m346
  m282 --> m346
  m283 --> m346
  m284 --> m346
  m285 --> m346
  m286 --> m346
  m287 --> m346
  m288 --> m346
  m289 --> m346
  m290 --> m346
  m291 --> m346
  m292 --> m346
  m293 --> m346
  m294 --> m346
  m295 --> m346
  m296 --> m346
  m297 --> m346
  m298 --> m346
  m299 --> m346
  m301 --> m346
  m302 --> m346
  m303 --> m346
  m304 --> m346
  m305 --> m346
  m306 --> m346
  m307 --> m346
  m308 --> m346
  m309 --> m346
  m310 --> m346
  m312 --> m346
  m313 --> m346
  m314 --> m346
  m315 --> m346
  m316 --> m346
  m317 --> m346
  m318 --> m346
  m319 --> m346
  m320 --> m346
  m321 --> m346
  m322 --> m346
  m137 --> m346
  m138 --> m346
  m323 --> m346
  m324 --> m346
  m327 --> m346
  m16 --> m347
  m328 --> m347
  m25 --> m347
  m325 --> m347
  m42 --> m347
  m16 --> m348
  m17 --> m348
  m329 --> m348
  m325 --> m348
  m16 --> m349
  m17 --> m349
  m330 --> m349
  m325 --> m349
  m16 --> m350
  m331 --> m350
  m325 --> m350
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
  m16 --> m364
  m345 --> m364
  m346 --> m365
  m347 --> m365
  m348 --> m365
  m349 --> m365
  m350 --> m365
  m364 --> m365
  m351 --> m365
  m352 --> m365
  m353 --> m365
  m354 --> m365
  m355 --> m365
  m356 --> m365
  m357 --> m365
  m358 --> m365
  m359 --> m365
  m360 --> m365
  m361 --> m365
  m362 --> m365
  m363 --> m365
  m22 --> m366
  m21 --> m366
  m325 --> m366
  m26 --> m366
  m328 --> m366
  m329 --> m366
  m330 --> m366
  m331 --> m366
  m31 --> m366
  m324 --> m366
  m46 --> m366
  m47 --> m366
  m49 --> m366
  m53 --> m366
  m61 --> m366
  m63 --> m366
  m98 --> m366
  m101 --> m366
  m102 --> m366
  m103 --> m366
  m104 --> m366
  m105 --> m366
  m108 --> m366
  m109 --> m366
  m110 --> m366
  m111 --> m366
  m112 --> m366
  m113 --> m366
  m114 --> m366
  m115 --> m366
  m116 --> m366
  m118 --> m366
  m120 --> m366
  m121 --> m366
  m122 --> m366
  m123 --> m366
  m124 --> m366
  m125 --> m366
  m126 --> m366
  m127 --> m366
  m128 --> m366
  m129 --> m366
  m130 --> m366
  m131 --> m366
  m132 --> m366
  m133 --> m366
  m134 --> m366
  m135 --> m366
  m136 --> m366
  m137 --> m366
  m138 --> m366
  m139 --> m366
  m140 --> m366
  m141 --> m366
  m142 --> m366
  m143 --> m366
  m144 --> m366
  m145 --> m366
  m146 --> m366
  m147 --> m366
  m148 --> m366
  m149 --> m366
  m150 --> m366
  m151 --> m366
  m152 --> m366
  m153 --> m366
  m154 --> m366
  m155 --> m366
  m156 --> m366
  m157 --> m366
  m158 --> m366
  m159 --> m366
  m160 --> m366
  m161 --> m366
  m162 --> m366
  m163 --> m366
  m164 --> m366
  m165 --> m366
  m166 --> m366
  m167 --> m366
  m168 --> m366
  m169 --> m366
  m171 --> m366
  m172 --> m366
  m173 --> m366
  m174 --> m366
  m175 --> m366
  m176 --> m366
  m178 --> m366
  m179 --> m366
  m180 --> m366
  m181 --> m366
  m182 --> m366
  m183 --> m366
  m184 --> m366
  m185 --> m366
  m186 --> m366
  m187 --> m366
  m188 --> m366
  m190 --> m366
  m191 --> m366
  m192 --> m366
  m193 --> m366
  m194 --> m366
  m195 --> m366
  m196 --> m366
  m197 --> m366
  m198 --> m366
  m200 --> m366
  m201 --> m366
  m202 --> m366
  m203 --> m366
  m204 --> m366
  m205 --> m366
  m207 --> m366
  m208 --> m366
  m209 --> m366
  m211 --> m366
  m212 --> m366
  m213 --> m366
  m214 --> m366
  m215 --> m366
  m216 --> m366
  m217 --> m366
  m218 --> m366
  m219 --> m366
  m220 --> m366
  m221 --> m366
  m222 --> m366
  m223 --> m366
  m224 --> m366
  m225 --> m366
  m226 --> m366
  m227 --> m366
  m228 --> m366
  m229 --> m366
  m230 --> m366
  m231 --> m366
  m232 --> m366
  m233 --> m366
  m234 --> m366
  m236 --> m366
  m237 --> m366
  m238 --> m366
  m239 --> m366
  m240 --> m366
  m241 --> m366
  m242 --> m366
  m243 --> m366
  m244 --> m366
  m245 --> m366
  m246 --> m366
  m247 --> m366
  m248 --> m366
  m249 --> m366
  m250 --> m366
  m251 --> m366
  m252 --> m366
  m253 --> m366
  m254 --> m366
  m255 --> m366
  m256 --> m366
  m257 --> m366
  m258 --> m366
  m259 --> m366
  m260 --> m366
  m261 --> m366
  m262 --> m366
  m263 --> m366
  m264 --> m366
  m265 --> m366
  m266 --> m366
  m267 --> m366
  m268 --> m366
  m269 --> m366
  m270 --> m366
  m271 --> m366
  m272 --> m366
  m273 --> m366
  m274 --> m366
  m275 --> m366
  m276 --> m366
  m277 --> m366
  m278 --> m366
  m279 --> m366
  m280 --> m366
  m281 --> m366
  m282 --> m366
  m283 --> m366
  m284 --> m366
  m285 --> m366
  m286 --> m366
  m287 --> m366
  m288 --> m366
  m289 --> m366
  m290 --> m366
  m291 --> m366
  m292 --> m366
  m293 --> m366
  m294 --> m366
  m295 --> m366
  m296 --> m366
  m297 --> m366
  m298 --> m366
  m299 --> m366
  m301 --> m366
  m302 --> m366
  m303 --> m366
  m304 --> m366
  m305 --> m366
  m306 --> m366
  m307 --> m366
  m308 --> m366
  m309 --> m366
  m310 --> m366
  m312 --> m366
  m313 --> m366
  m314 --> m366
  m315 --> m366
  m316 --> m366
  m317 --> m366
  m318 --> m366
  m319 --> m366
  m320 --> m366
  m321 --> m366
  m322 --> m366
  m323 --> m366
  m340 --> m366
  m66 --> m366
  m92 --> m366
  m93 --> m366
  m345 --> m366
  m332 --> m366
  m333 --> m366
  m335 --> m366
  m18 --> m367
  m20 --> m367
  m365 --> m367
  m366 --> m367
```
