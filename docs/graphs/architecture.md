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
    m329["ITA.S127.ResearchTransfers"]
    m330["ITA.S18.HybridExtensions"]
    m331["ITA.S18.EifelRules"]
    m332["ITA.S96.PartnershipRules"]
    m333["ITA.S37.ResearchRules"]
    m334["ITA.S129.RefundTiming"]
    m335["ITA.S89.AccountResets"]
    m336["ITA.S3.CorporateYear"]
    m337["ITA.S50.BadDebtPersonalUse"]
    m338["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m339["Lemmas.SuperficialLoss"]
    m340["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m341["Transactions.SpouseRepurchase"]
    m342["Transactions.SiblingAndLateRepurchase"]
    m343["Transactions.TfsaContribution"]
    m344["Transactions.HoldcoRepurchase"]
    m345["Transactions.Crystallization"]
    m346["Transactions.SaleThroughHoldco"]
    m347["Transactions.PostMortemPipeline"]
    m348["Transactions.EstateFreeze"]
    m349["Transactions.DonatingShares"]
    m350["Transactions.InvestmentIncomeIntegration"]
    m351["Transactions.EligibleDesignation"]
    m352["Transactions.CrystallizationMinimumTax"]
    m353["Transactions.DebtSwap"]
    m354["Transactions.AttendantCare"]
    m355["Transactions.PensionSplit"]
    m356["Transactions.SalaryOrDividend"]
    m357["Transactions.SupportArrears"]
    m358["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m359["Blueprints.SuperficialLoss"]
    m360["Blueprints.SpouseRepurchase"]
    m361["Blueprints.SiblingAndLateRepurchase"]
    m362["Blueprints.TfsaContribution"]
    m363["Blueprints.HoldcoRepurchase"]
    m364["Blueprints.Crystallization"]
    m365["Blueprints.SaleThroughHoldco"]
    m366["Blueprints.PostMortemPipeline"]
    m367["Blueprints.EstateFreeze"]
    m368["Blueprints.DonatingShares"]
    m369["Blueprints.InvestmentIncomeIntegration"]
    m370["Blueprints.EligibleDesignation"]
    m371["Blueprints.CrystallizationMinimumTax"]
    m372["Blueprints.DebtSwap"]
    m373["Blueprints.AttendantCare"]
    m374["Blueprints.PensionSplit"]
    m375["Blueprints.SalaryOrDividend"]
    m376["Blueprints.SupportArrears"]
    m377["Blueprints.SisterCompanyRepurchase"]
    m378["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m379["Graphs.All"]
  end
  subgraph Root["Root"]
    m380["Canteen"]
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
  m2 --> m329
  m4 --> m329
  m2 --> m330
  m4 --> m330
  m2 --> m331
  m4 --> m331
  m2 --> m332
  m4 --> m332
  m2 --> m333
  m4 --> m333
  m2 --> m334
  m4 --> m334
  m2 --> m335
  m4 --> m335
  m43 --> m336
  m44 --> m336
  m56 --> m336
  m106 --> m336
  m97 --> m336
  m107 --> m336
  m99 --> m336
  m59 --> m336
  m12 --> m337
  m10 --> m337
  m2 --> m337
  m23 --> m338
  m23 --> m339
  m37 --> m340
  m24 --> m341
  m339 --> m341
  m27 --> m341
  m28 --> m341
  m24 --> m342
  m28 --> m342
  m339 --> m342
  m36 --> m343
  m28 --> m343
  m36 --> m344
  m27 --> m344
  m29 --> m344
  m51 --> m345
  m52 --> m345
  m55 --> m345
  m27 --> m345
  m56 --> m346
  m59 --> m346
  m47 --> m347
  m51 --> m347
  m55 --> m347
  m60 --> m348
  m95 --> m348
  m100 --> m349
  m91 --> m350
  m97 --> m350
  m91 --> m351
  m99 --> m351
  m100 --> m352
  m100 --> m353
  m27 --> m353
  m100 --> m354
  m100 --> m355
  m100 --> m356
  m96 --> m356
  m100 --> m357
  m37 --> m358
  m29 --> m358
  m16 --> m359
  m339 --> m359
  m26 --> m359
  m27 --> m359
  m28 --> m359
  m31 --> m359
  m46 --> m359
  m47 --> m359
  m49 --> m359
  m53 --> m359
  m58 --> m359
  m60 --> m359
  m61 --> m359
  m62 --> m359
  m63 --> m359
  m64 --> m359
  m66 --> m359
  m67 --> m359
  m92 --> m359
  m93 --> m359
  m94 --> m359
  m95 --> m359
  m98 --> m359
  m100 --> m359
  m101 --> m359
  m102 --> m359
  m103 --> m359
  m104 --> m359
  m105 --> m359
  m108 --> m359
  m109 --> m359
  m110 --> m359
  m111 --> m359
  m112 --> m359
  m113 --> m359
  m114 --> m359
  m115 --> m359
  m116 --> m359
  m118 --> m359
  m120 --> m359
  m121 --> m359
  m122 --> m359
  m123 --> m359
  m124 --> m359
  m125 --> m359
  m126 --> m359
  m127 --> m359
  m128 --> m359
  m129 --> m359
  m130 --> m359
  m131 --> m359
  m132 --> m359
  m133 --> m359
  m134 --> m359
  m135 --> m359
  m136 --> m359
  m139 --> m359
  m140 --> m359
  m141 --> m359
  m142 --> m359
  m143 --> m359
  m144 --> m359
  m145 --> m359
  m146 --> m359
  m147 --> m359
  m148 --> m359
  m149 --> m359
  m150 --> m359
  m151 --> m359
  m152 --> m359
  m153 --> m359
  m154 --> m359
  m155 --> m359
  m156 --> m359
  m157 --> m359
  m158 --> m359
  m159 --> m359
  m160 --> m359
  m161 --> m359
  m162 --> m359
  m163 --> m359
  m164 --> m359
  m165 --> m359
  m166 --> m359
  m167 --> m359
  m168 --> m359
  m169 --> m359
  m171 --> m359
  m172 --> m359
  m173 --> m359
  m174 --> m359
  m175 --> m359
  m176 --> m359
  m178 --> m359
  m179 --> m359
  m180 --> m359
  m181 --> m359
  m182 --> m359
  m183 --> m359
  m184 --> m359
  m185 --> m359
  m186 --> m359
  m187 --> m359
  m188 --> m359
  m190 --> m359
  m191 --> m359
  m192 --> m359
  m193 --> m359
  m194 --> m359
  m195 --> m359
  m196 --> m359
  m197 --> m359
  m198 --> m359
  m200 --> m359
  m201 --> m359
  m202 --> m359
  m203 --> m359
  m204 --> m359
  m205 --> m359
  m207 --> m359
  m208 --> m359
  m209 --> m359
  m211 --> m359
  m212 --> m359
  m213 --> m359
  m214 --> m359
  m215 --> m359
  m216 --> m359
  m217 --> m359
  m218 --> m359
  m219 --> m359
  m220 --> m359
  m221 --> m359
  m222 --> m359
  m223 --> m359
  m224 --> m359
  m225 --> m359
  m226 --> m359
  m227 --> m359
  m228 --> m359
  m229 --> m359
  m230 --> m359
  m231 --> m359
  m232 --> m359
  m233 --> m359
  m234 --> m359
  m236 --> m359
  m237 --> m359
  m238 --> m359
  m239 --> m359
  m240 --> m359
  m241 --> m359
  m242 --> m359
  m243 --> m359
  m244 --> m359
  m245 --> m359
  m246 --> m359
  m247 --> m359
  m248 --> m359
  m249 --> m359
  m250 --> m359
  m251 --> m359
  m252 --> m359
  m253 --> m359
  m254 --> m359
  m255 --> m359
  m256 --> m359
  m257 --> m359
  m258 --> m359
  m259 --> m359
  m260 --> m359
  m261 --> m359
  m262 --> m359
  m263 --> m359
  m264 --> m359
  m265 --> m359
  m266 --> m359
  m267 --> m359
  m268 --> m359
  m269 --> m359
  m270 --> m359
  m271 --> m359
  m272 --> m359
  m273 --> m359
  m274 --> m359
  m275 --> m359
  m276 --> m359
  m277 --> m359
  m278 --> m359
  m279 --> m359
  m280 --> m359
  m281 --> m359
  m282 --> m359
  m283 --> m359
  m284 --> m359
  m285 --> m359
  m286 --> m359
  m287 --> m359
  m288 --> m359
  m289 --> m359
  m290 --> m359
  m291 --> m359
  m292 --> m359
  m293 --> m359
  m294 --> m359
  m295 --> m359
  m296 --> m359
  m297 --> m359
  m298 --> m359
  m299 --> m359
  m301 --> m359
  m302 --> m359
  m303 --> m359
  m304 --> m359
  m305 --> m359
  m306 --> m359
  m307 --> m359
  m308 --> m359
  m309 --> m359
  m310 --> m359
  m312 --> m359
  m313 --> m359
  m314 --> m359
  m315 --> m359
  m316 --> m359
  m317 --> m359
  m318 --> m359
  m319 --> m359
  m320 --> m359
  m321 --> m359
  m322 --> m359
  m323 --> m359
  m324 --> m359
  m325 --> m359
  m326 --> m359
  m327 --> m359
  m328 --> m359
  m329 --> m359
  m330 --> m359
  m331 --> m359
  m332 --> m359
  m333 --> m359
  m334 --> m359
  m335 --> m359
  m137 --> m359
  m138 --> m359
  m336 --> m359
  m337 --> m359
  m340 --> m359
  m16 --> m360
  m341 --> m360
  m25 --> m360
  m338 --> m360
  m42 --> m360
  m16 --> m361
  m17 --> m361
  m342 --> m361
  m338 --> m361
  m16 --> m362
  m17 --> m362
  m343 --> m362
  m338 --> m362
  m16 --> m363
  m344 --> m363
  m338 --> m363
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
  m16 --> m371
  m352 --> m371
  m16 --> m372
  m353 --> m372
  m16 --> m373
  m354 --> m373
  m16 --> m374
  m355 --> m374
  m16 --> m375
  m356 --> m375
  m16 --> m376
  m357 --> m376
  m16 --> m377
  m358 --> m377
  m359 --> m378
  m360 --> m378
  m361 --> m378
  m362 --> m378
  m363 --> m378
  m377 --> m378
  m364 --> m378
  m365 --> m378
  m366 --> m378
  m367 --> m378
  m368 --> m378
  m369 --> m378
  m370 --> m378
  m371 --> m378
  m372 --> m378
  m373 --> m378
  m374 --> m378
  m375 --> m378
  m376 --> m378
  m22 --> m379
  m21 --> m379
  m338 --> m379
  m26 --> m379
  m341 --> m379
  m342 --> m379
  m343 --> m379
  m344 --> m379
  m31 --> m379
  m337 --> m379
  m46 --> m379
  m47 --> m379
  m49 --> m379
  m53 --> m379
  m61 --> m379
  m63 --> m379
  m98 --> m379
  m101 --> m379
  m102 --> m379
  m103 --> m379
  m104 --> m379
  m105 --> m379
  m108 --> m379
  m109 --> m379
  m110 --> m379
  m111 --> m379
  m112 --> m379
  m113 --> m379
  m114 --> m379
  m115 --> m379
  m116 --> m379
  m118 --> m379
  m120 --> m379
  m121 --> m379
  m122 --> m379
  m123 --> m379
  m124 --> m379
  m125 --> m379
  m126 --> m379
  m127 --> m379
  m128 --> m379
  m129 --> m379
  m130 --> m379
  m131 --> m379
  m132 --> m379
  m133 --> m379
  m134 --> m379
  m135 --> m379
  m136 --> m379
  m137 --> m379
  m138 --> m379
  m139 --> m379
  m140 --> m379
  m141 --> m379
  m142 --> m379
  m143 --> m379
  m144 --> m379
  m145 --> m379
  m146 --> m379
  m147 --> m379
  m148 --> m379
  m149 --> m379
  m150 --> m379
  m151 --> m379
  m152 --> m379
  m153 --> m379
  m154 --> m379
  m155 --> m379
  m156 --> m379
  m157 --> m379
  m158 --> m379
  m159 --> m379
  m160 --> m379
  m161 --> m379
  m162 --> m379
  m163 --> m379
  m164 --> m379
  m165 --> m379
  m166 --> m379
  m167 --> m379
  m168 --> m379
  m169 --> m379
  m171 --> m379
  m172 --> m379
  m173 --> m379
  m174 --> m379
  m175 --> m379
  m176 --> m379
  m178 --> m379
  m179 --> m379
  m180 --> m379
  m181 --> m379
  m182 --> m379
  m183 --> m379
  m184 --> m379
  m185 --> m379
  m186 --> m379
  m187 --> m379
  m188 --> m379
  m190 --> m379
  m191 --> m379
  m192 --> m379
  m193 --> m379
  m194 --> m379
  m195 --> m379
  m196 --> m379
  m197 --> m379
  m198 --> m379
  m200 --> m379
  m201 --> m379
  m202 --> m379
  m203 --> m379
  m204 --> m379
  m205 --> m379
  m207 --> m379
  m208 --> m379
  m209 --> m379
  m211 --> m379
  m212 --> m379
  m213 --> m379
  m214 --> m379
  m215 --> m379
  m216 --> m379
  m217 --> m379
  m218 --> m379
  m219 --> m379
  m220 --> m379
  m221 --> m379
  m222 --> m379
  m223 --> m379
  m224 --> m379
  m225 --> m379
  m226 --> m379
  m227 --> m379
  m228 --> m379
  m229 --> m379
  m230 --> m379
  m231 --> m379
  m232 --> m379
  m233 --> m379
  m234 --> m379
  m236 --> m379
  m237 --> m379
  m238 --> m379
  m239 --> m379
  m240 --> m379
  m241 --> m379
  m242 --> m379
  m243 --> m379
  m244 --> m379
  m245 --> m379
  m246 --> m379
  m247 --> m379
  m248 --> m379
  m249 --> m379
  m250 --> m379
  m251 --> m379
  m252 --> m379
  m253 --> m379
  m254 --> m379
  m255 --> m379
  m256 --> m379
  m257 --> m379
  m258 --> m379
  m259 --> m379
  m260 --> m379
  m261 --> m379
  m262 --> m379
  m263 --> m379
  m264 --> m379
  m265 --> m379
  m266 --> m379
  m267 --> m379
  m268 --> m379
  m269 --> m379
  m270 --> m379
  m271 --> m379
  m272 --> m379
  m273 --> m379
  m274 --> m379
  m275 --> m379
  m276 --> m379
  m277 --> m379
  m278 --> m379
  m279 --> m379
  m280 --> m379
  m281 --> m379
  m282 --> m379
  m283 --> m379
  m284 --> m379
  m285 --> m379
  m286 --> m379
  m287 --> m379
  m288 --> m379
  m289 --> m379
  m290 --> m379
  m291 --> m379
  m292 --> m379
  m293 --> m379
  m294 --> m379
  m295 --> m379
  m296 --> m379
  m297 --> m379
  m298 --> m379
  m299 --> m379
  m301 --> m379
  m302 --> m379
  m303 --> m379
  m304 --> m379
  m305 --> m379
  m306 --> m379
  m307 --> m379
  m308 --> m379
  m309 --> m379
  m310 --> m379
  m312 --> m379
  m313 --> m379
  m314 --> m379
  m315 --> m379
  m316 --> m379
  m317 --> m379
  m318 --> m379
  m319 --> m379
  m320 --> m379
  m321 --> m379
  m322 --> m379
  m323 --> m379
  m324 --> m379
  m325 --> m379
  m326 --> m379
  m327 --> m379
  m328 --> m379
  m329 --> m379
  m330 --> m379
  m331 --> m379
  m332 --> m379
  m333 --> m379
  m334 --> m379
  m335 --> m379
  m336 --> m379
  m353 --> m379
  m66 --> m379
  m92 --> m379
  m93 --> m379
  m358 --> m379
  m345 --> m379
  m346 --> m379
  m348 --> m379
  m18 --> m380
  m20 --> m380
  m378 --> m380
  m379 --> m380
```
