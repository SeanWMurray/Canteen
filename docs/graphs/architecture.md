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
    m327["ITA.S13.CcaAcquisitions"]
    m328["ITA.S127.PartnershipCredits"]
    m329["ITA.S3.CorporateYear"]
    m330["ITA.S50.BadDebtPersonalUse"]
    m331["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m332["Lemmas.SuperficialLoss"]
    m333["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m334["Transactions.SpouseRepurchase"]
    m335["Transactions.SiblingAndLateRepurchase"]
    m336["Transactions.TfsaContribution"]
    m337["Transactions.HoldcoRepurchase"]
    m338["Transactions.Crystallization"]
    m339["Transactions.SaleThroughHoldco"]
    m340["Transactions.PostMortemPipeline"]
    m341["Transactions.EstateFreeze"]
    m342["Transactions.DonatingShares"]
    m343["Transactions.InvestmentIncomeIntegration"]
    m344["Transactions.EligibleDesignation"]
    m345["Transactions.CrystallizationMinimumTax"]
    m346["Transactions.DebtSwap"]
    m347["Transactions.AttendantCare"]
    m348["Transactions.PensionSplit"]
    m349["Transactions.SalaryOrDividend"]
    m350["Transactions.SupportArrears"]
    m351["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m352["Blueprints.SuperficialLoss"]
    m353["Blueprints.SpouseRepurchase"]
    m354["Blueprints.SiblingAndLateRepurchase"]
    m355["Blueprints.TfsaContribution"]
    m356["Blueprints.HoldcoRepurchase"]
    m357["Blueprints.Crystallization"]
    m358["Blueprints.SaleThroughHoldco"]
    m359["Blueprints.PostMortemPipeline"]
    m360["Blueprints.EstateFreeze"]
    m361["Blueprints.DonatingShares"]
    m362["Blueprints.InvestmentIncomeIntegration"]
    m363["Blueprints.EligibleDesignation"]
    m364["Blueprints.CrystallizationMinimumTax"]
    m365["Blueprints.DebtSwap"]
    m366["Blueprints.AttendantCare"]
    m367["Blueprints.PensionSplit"]
    m368["Blueprints.SalaryOrDividend"]
    m369["Blueprints.SupportArrears"]
    m370["Blueprints.SisterCompanyRepurchase"]
    m371["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m372["Graphs.All"]
  end
  subgraph Root["Root"]
    m373["Canteen"]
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
  m2 --> m327
  m4 --> m327
  m2 --> m328
  m4 --> m328
  m43 --> m329
  m44 --> m329
  m56 --> m329
  m106 --> m329
  m97 --> m329
  m107 --> m329
  m99 --> m329
  m59 --> m329
  m12 --> m330
  m10 --> m330
  m2 --> m330
  m23 --> m331
  m23 --> m332
  m37 --> m333
  m24 --> m334
  m332 --> m334
  m27 --> m334
  m28 --> m334
  m24 --> m335
  m28 --> m335
  m332 --> m335
  m36 --> m336
  m28 --> m336
  m36 --> m337
  m27 --> m337
  m29 --> m337
  m51 --> m338
  m52 --> m338
  m55 --> m338
  m27 --> m338
  m56 --> m339
  m59 --> m339
  m47 --> m340
  m51 --> m340
  m55 --> m340
  m60 --> m341
  m95 --> m341
  m100 --> m342
  m91 --> m343
  m97 --> m343
  m91 --> m344
  m99 --> m344
  m100 --> m345
  m100 --> m346
  m27 --> m346
  m100 --> m347
  m100 --> m348
  m100 --> m349
  m96 --> m349
  m100 --> m350
  m37 --> m351
  m29 --> m351
  m16 --> m352
  m332 --> m352
  m26 --> m352
  m27 --> m352
  m28 --> m352
  m31 --> m352
  m46 --> m352
  m47 --> m352
  m49 --> m352
  m53 --> m352
  m58 --> m352
  m60 --> m352
  m61 --> m352
  m62 --> m352
  m63 --> m352
  m64 --> m352
  m66 --> m352
  m67 --> m352
  m92 --> m352
  m93 --> m352
  m94 --> m352
  m95 --> m352
  m98 --> m352
  m100 --> m352
  m101 --> m352
  m102 --> m352
  m103 --> m352
  m104 --> m352
  m105 --> m352
  m108 --> m352
  m109 --> m352
  m110 --> m352
  m111 --> m352
  m112 --> m352
  m113 --> m352
  m114 --> m352
  m115 --> m352
  m116 --> m352
  m118 --> m352
  m120 --> m352
  m121 --> m352
  m122 --> m352
  m123 --> m352
  m124 --> m352
  m125 --> m352
  m126 --> m352
  m127 --> m352
  m128 --> m352
  m129 --> m352
  m130 --> m352
  m131 --> m352
  m132 --> m352
  m133 --> m352
  m134 --> m352
  m135 --> m352
  m136 --> m352
  m139 --> m352
  m140 --> m352
  m141 --> m352
  m142 --> m352
  m143 --> m352
  m144 --> m352
  m145 --> m352
  m146 --> m352
  m147 --> m352
  m148 --> m352
  m149 --> m352
  m150 --> m352
  m151 --> m352
  m152 --> m352
  m153 --> m352
  m154 --> m352
  m155 --> m352
  m156 --> m352
  m157 --> m352
  m158 --> m352
  m159 --> m352
  m160 --> m352
  m161 --> m352
  m162 --> m352
  m163 --> m352
  m164 --> m352
  m165 --> m352
  m166 --> m352
  m167 --> m352
  m168 --> m352
  m169 --> m352
  m171 --> m352
  m172 --> m352
  m173 --> m352
  m174 --> m352
  m175 --> m352
  m176 --> m352
  m178 --> m352
  m179 --> m352
  m180 --> m352
  m181 --> m352
  m182 --> m352
  m183 --> m352
  m184 --> m352
  m185 --> m352
  m186 --> m352
  m187 --> m352
  m188 --> m352
  m190 --> m352
  m191 --> m352
  m192 --> m352
  m193 --> m352
  m194 --> m352
  m195 --> m352
  m196 --> m352
  m197 --> m352
  m198 --> m352
  m200 --> m352
  m201 --> m352
  m202 --> m352
  m203 --> m352
  m204 --> m352
  m205 --> m352
  m207 --> m352
  m208 --> m352
  m209 --> m352
  m211 --> m352
  m212 --> m352
  m213 --> m352
  m214 --> m352
  m215 --> m352
  m216 --> m352
  m217 --> m352
  m218 --> m352
  m219 --> m352
  m220 --> m352
  m221 --> m352
  m222 --> m352
  m223 --> m352
  m224 --> m352
  m225 --> m352
  m226 --> m352
  m227 --> m352
  m228 --> m352
  m229 --> m352
  m230 --> m352
  m231 --> m352
  m232 --> m352
  m233 --> m352
  m234 --> m352
  m236 --> m352
  m237 --> m352
  m238 --> m352
  m239 --> m352
  m240 --> m352
  m241 --> m352
  m242 --> m352
  m243 --> m352
  m244 --> m352
  m245 --> m352
  m246 --> m352
  m247 --> m352
  m248 --> m352
  m249 --> m352
  m250 --> m352
  m251 --> m352
  m252 --> m352
  m253 --> m352
  m254 --> m352
  m255 --> m352
  m256 --> m352
  m257 --> m352
  m258 --> m352
  m259 --> m352
  m260 --> m352
  m261 --> m352
  m262 --> m352
  m263 --> m352
  m264 --> m352
  m265 --> m352
  m266 --> m352
  m267 --> m352
  m268 --> m352
  m269 --> m352
  m270 --> m352
  m271 --> m352
  m272 --> m352
  m273 --> m352
  m274 --> m352
  m275 --> m352
  m276 --> m352
  m277 --> m352
  m278 --> m352
  m279 --> m352
  m280 --> m352
  m281 --> m352
  m282 --> m352
  m283 --> m352
  m284 --> m352
  m285 --> m352
  m286 --> m352
  m287 --> m352
  m288 --> m352
  m289 --> m352
  m290 --> m352
  m291 --> m352
  m292 --> m352
  m293 --> m352
  m294 --> m352
  m295 --> m352
  m296 --> m352
  m297 --> m352
  m298 --> m352
  m299 --> m352
  m301 --> m352
  m302 --> m352
  m303 --> m352
  m304 --> m352
  m305 --> m352
  m306 --> m352
  m307 --> m352
  m308 --> m352
  m309 --> m352
  m310 --> m352
  m312 --> m352
  m313 --> m352
  m314 --> m352
  m315 --> m352
  m316 --> m352
  m317 --> m352
  m318 --> m352
  m319 --> m352
  m320 --> m352
  m321 --> m352
  m322 --> m352
  m323 --> m352
  m324 --> m352
  m325 --> m352
  m326 --> m352
  m327 --> m352
  m328 --> m352
  m137 --> m352
  m138 --> m352
  m329 --> m352
  m330 --> m352
  m333 --> m352
  m16 --> m353
  m334 --> m353
  m25 --> m353
  m331 --> m353
  m42 --> m353
  m16 --> m354
  m17 --> m354
  m335 --> m354
  m331 --> m354
  m16 --> m355
  m17 --> m355
  m336 --> m355
  m331 --> m355
  m16 --> m356
  m337 --> m356
  m331 --> m356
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
  m16 --> m369
  m350 --> m369
  m16 --> m370
  m351 --> m370
  m352 --> m371
  m353 --> m371
  m354 --> m371
  m355 --> m371
  m356 --> m371
  m370 --> m371
  m357 --> m371
  m358 --> m371
  m359 --> m371
  m360 --> m371
  m361 --> m371
  m362 --> m371
  m363 --> m371
  m364 --> m371
  m365 --> m371
  m366 --> m371
  m367 --> m371
  m368 --> m371
  m369 --> m371
  m22 --> m372
  m21 --> m372
  m331 --> m372
  m26 --> m372
  m334 --> m372
  m335 --> m372
  m336 --> m372
  m337 --> m372
  m31 --> m372
  m330 --> m372
  m46 --> m372
  m47 --> m372
  m49 --> m372
  m53 --> m372
  m61 --> m372
  m63 --> m372
  m98 --> m372
  m101 --> m372
  m102 --> m372
  m103 --> m372
  m104 --> m372
  m105 --> m372
  m108 --> m372
  m109 --> m372
  m110 --> m372
  m111 --> m372
  m112 --> m372
  m113 --> m372
  m114 --> m372
  m115 --> m372
  m116 --> m372
  m118 --> m372
  m120 --> m372
  m121 --> m372
  m122 --> m372
  m123 --> m372
  m124 --> m372
  m125 --> m372
  m126 --> m372
  m127 --> m372
  m128 --> m372
  m129 --> m372
  m130 --> m372
  m131 --> m372
  m132 --> m372
  m133 --> m372
  m134 --> m372
  m135 --> m372
  m136 --> m372
  m137 --> m372
  m138 --> m372
  m139 --> m372
  m140 --> m372
  m141 --> m372
  m142 --> m372
  m143 --> m372
  m144 --> m372
  m145 --> m372
  m146 --> m372
  m147 --> m372
  m148 --> m372
  m149 --> m372
  m150 --> m372
  m151 --> m372
  m152 --> m372
  m153 --> m372
  m154 --> m372
  m155 --> m372
  m156 --> m372
  m157 --> m372
  m158 --> m372
  m159 --> m372
  m160 --> m372
  m161 --> m372
  m162 --> m372
  m163 --> m372
  m164 --> m372
  m165 --> m372
  m166 --> m372
  m167 --> m372
  m168 --> m372
  m169 --> m372
  m171 --> m372
  m172 --> m372
  m173 --> m372
  m174 --> m372
  m175 --> m372
  m176 --> m372
  m178 --> m372
  m179 --> m372
  m180 --> m372
  m181 --> m372
  m182 --> m372
  m183 --> m372
  m184 --> m372
  m185 --> m372
  m186 --> m372
  m187 --> m372
  m188 --> m372
  m190 --> m372
  m191 --> m372
  m192 --> m372
  m193 --> m372
  m194 --> m372
  m195 --> m372
  m196 --> m372
  m197 --> m372
  m198 --> m372
  m200 --> m372
  m201 --> m372
  m202 --> m372
  m203 --> m372
  m204 --> m372
  m205 --> m372
  m207 --> m372
  m208 --> m372
  m209 --> m372
  m211 --> m372
  m212 --> m372
  m213 --> m372
  m214 --> m372
  m215 --> m372
  m216 --> m372
  m217 --> m372
  m218 --> m372
  m219 --> m372
  m220 --> m372
  m221 --> m372
  m222 --> m372
  m223 --> m372
  m224 --> m372
  m225 --> m372
  m226 --> m372
  m227 --> m372
  m228 --> m372
  m229 --> m372
  m230 --> m372
  m231 --> m372
  m232 --> m372
  m233 --> m372
  m234 --> m372
  m236 --> m372
  m237 --> m372
  m238 --> m372
  m239 --> m372
  m240 --> m372
  m241 --> m372
  m242 --> m372
  m243 --> m372
  m244 --> m372
  m245 --> m372
  m246 --> m372
  m247 --> m372
  m248 --> m372
  m249 --> m372
  m250 --> m372
  m251 --> m372
  m252 --> m372
  m253 --> m372
  m254 --> m372
  m255 --> m372
  m256 --> m372
  m257 --> m372
  m258 --> m372
  m259 --> m372
  m260 --> m372
  m261 --> m372
  m262 --> m372
  m263 --> m372
  m264 --> m372
  m265 --> m372
  m266 --> m372
  m267 --> m372
  m268 --> m372
  m269 --> m372
  m270 --> m372
  m271 --> m372
  m272 --> m372
  m273 --> m372
  m274 --> m372
  m275 --> m372
  m276 --> m372
  m277 --> m372
  m278 --> m372
  m279 --> m372
  m280 --> m372
  m281 --> m372
  m282 --> m372
  m283 --> m372
  m284 --> m372
  m285 --> m372
  m286 --> m372
  m287 --> m372
  m288 --> m372
  m289 --> m372
  m290 --> m372
  m291 --> m372
  m292 --> m372
  m293 --> m372
  m294 --> m372
  m295 --> m372
  m296 --> m372
  m297 --> m372
  m298 --> m372
  m299 --> m372
  m301 --> m372
  m302 --> m372
  m303 --> m372
  m304 --> m372
  m305 --> m372
  m306 --> m372
  m307 --> m372
  m308 --> m372
  m309 --> m372
  m310 --> m372
  m312 --> m372
  m313 --> m372
  m314 --> m372
  m315 --> m372
  m316 --> m372
  m317 --> m372
  m318 --> m372
  m319 --> m372
  m320 --> m372
  m321 --> m372
  m322 --> m372
  m323 --> m372
  m324 --> m372
  m325 --> m372
  m326 --> m372
  m327 --> m372
  m328 --> m372
  m329 --> m372
  m346 --> m372
  m66 --> m372
  m92 --> m372
  m93 --> m372
  m351 --> m372
  m338 --> m372
  m339 --> m372
  m341 --> m372
  m18 --> m373
  m20 --> m373
  m371 --> m373
  m372 --> m373
```
