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
    m336["ITA.S247.TransferPricingRules"]
    m337["ITA.S86_1.ForeignSpinOff"]
    m338["ITA.S12.AccrualRules"]
    m339["ITA.S20.LendingReserves"]
    m340["ITA.S20.DeductionRules"]
    m341["ITA.S66.FlowThroughRules"]
    m342["ITA.S3.CorporateYear"]
    m343["ITA.S50.BadDebtPersonalUse"]
    m344["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m345["Lemmas.SuperficialLoss"]
    m346["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m347["Transactions.SpouseRepurchase"]
    m348["Transactions.SiblingAndLateRepurchase"]
    m349["Transactions.TfsaContribution"]
    m350["Transactions.HoldcoRepurchase"]
    m351["Transactions.Crystallization"]
    m352["Transactions.SaleThroughHoldco"]
    m353["Transactions.PostMortemPipeline"]
    m354["Transactions.EstateFreeze"]
    m355["Transactions.DonatingShares"]
    m356["Transactions.InvestmentIncomeIntegration"]
    m357["Transactions.EligibleDesignation"]
    m358["Transactions.CrystallizationMinimumTax"]
    m359["Transactions.DebtSwap"]
    m360["Transactions.AttendantCare"]
    m361["Transactions.PensionSplit"]
    m362["Transactions.SalaryOrDividend"]
    m363["Transactions.SupportArrears"]
    m364["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m365["Blueprints.SuperficialLoss"]
    m366["Blueprints.SpouseRepurchase"]
    m367["Blueprints.SiblingAndLateRepurchase"]
    m368["Blueprints.TfsaContribution"]
    m369["Blueprints.HoldcoRepurchase"]
    m370["Blueprints.Crystallization"]
    m371["Blueprints.SaleThroughHoldco"]
    m372["Blueprints.PostMortemPipeline"]
    m373["Blueprints.EstateFreeze"]
    m374["Blueprints.DonatingShares"]
    m375["Blueprints.InvestmentIncomeIntegration"]
    m376["Blueprints.EligibleDesignation"]
    m377["Blueprints.CrystallizationMinimumTax"]
    m378["Blueprints.DebtSwap"]
    m379["Blueprints.AttendantCare"]
    m380["Blueprints.PensionSplit"]
    m381["Blueprints.SalaryOrDividend"]
    m382["Blueprints.SupportArrears"]
    m383["Blueprints.SisterCompanyRepurchase"]
    m384["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m385["Graphs.All"]
  end
  subgraph Root["Root"]
    m386["Canteen"]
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
  m208 --> m336
  m2 --> m337
  m4 --> m337
  m2 --> m338
  m4 --> m338
  m2 --> m339
  m4 --> m339
  m2 --> m340
  m4 --> m340
  m2 --> m341
  m4 --> m341
  m43 --> m342
  m44 --> m342
  m56 --> m342
  m106 --> m342
  m97 --> m342
  m107 --> m342
  m99 --> m342
  m59 --> m342
  m12 --> m343
  m10 --> m343
  m2 --> m343
  m23 --> m344
  m23 --> m345
  m37 --> m346
  m24 --> m347
  m345 --> m347
  m27 --> m347
  m28 --> m347
  m24 --> m348
  m28 --> m348
  m345 --> m348
  m36 --> m349
  m28 --> m349
  m36 --> m350
  m27 --> m350
  m29 --> m350
  m51 --> m351
  m52 --> m351
  m55 --> m351
  m27 --> m351
  m56 --> m352
  m59 --> m352
  m47 --> m353
  m51 --> m353
  m55 --> m353
  m60 --> m354
  m95 --> m354
  m100 --> m355
  m91 --> m356
  m97 --> m356
  m91 --> m357
  m99 --> m357
  m100 --> m358
  m100 --> m359
  m27 --> m359
  m100 --> m360
  m100 --> m361
  m100 --> m362
  m96 --> m362
  m100 --> m363
  m37 --> m364
  m29 --> m364
  m16 --> m365
  m345 --> m365
  m26 --> m365
  m27 --> m365
  m28 --> m365
  m31 --> m365
  m46 --> m365
  m47 --> m365
  m49 --> m365
  m53 --> m365
  m58 --> m365
  m60 --> m365
  m61 --> m365
  m62 --> m365
  m63 --> m365
  m64 --> m365
  m66 --> m365
  m67 --> m365
  m92 --> m365
  m93 --> m365
  m94 --> m365
  m95 --> m365
  m98 --> m365
  m100 --> m365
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
  m323 --> m365
  m324 --> m365
  m325 --> m365
  m326 --> m365
  m327 --> m365
  m328 --> m365
  m329 --> m365
  m330 --> m365
  m331 --> m365
  m332 --> m365
  m333 --> m365
  m334 --> m365
  m335 --> m365
  m336 --> m365
  m337 --> m365
  m338 --> m365
  m339 --> m365
  m340 --> m365
  m341 --> m365
  m137 --> m365
  m138 --> m365
  m342 --> m365
  m343 --> m365
  m346 --> m365
  m16 --> m366
  m347 --> m366
  m25 --> m366
  m344 --> m366
  m42 --> m366
  m16 --> m367
  m17 --> m367
  m348 --> m367
  m344 --> m367
  m16 --> m368
  m17 --> m368
  m349 --> m368
  m344 --> m368
  m16 --> m369
  m350 --> m369
  m344 --> m369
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
  m16 --> m378
  m359 --> m378
  m16 --> m379
  m360 --> m379
  m16 --> m380
  m361 --> m380
  m16 --> m381
  m362 --> m381
  m16 --> m382
  m363 --> m382
  m16 --> m383
  m364 --> m383
  m365 --> m384
  m366 --> m384
  m367 --> m384
  m368 --> m384
  m369 --> m384
  m383 --> m384
  m370 --> m384
  m371 --> m384
  m372 --> m384
  m373 --> m384
  m374 --> m384
  m375 --> m384
  m376 --> m384
  m377 --> m384
  m378 --> m384
  m379 --> m384
  m380 --> m384
  m381 --> m384
  m382 --> m384
  m22 --> m385
  m21 --> m385
  m344 --> m385
  m26 --> m385
  m347 --> m385
  m348 --> m385
  m349 --> m385
  m350 --> m385
  m31 --> m385
  m343 --> m385
  m46 --> m385
  m47 --> m385
  m49 --> m385
  m53 --> m385
  m61 --> m385
  m63 --> m385
  m98 --> m385
  m101 --> m385
  m102 --> m385
  m103 --> m385
  m104 --> m385
  m105 --> m385
  m108 --> m385
  m109 --> m385
  m110 --> m385
  m111 --> m385
  m112 --> m385
  m113 --> m385
  m114 --> m385
  m115 --> m385
  m116 --> m385
  m118 --> m385
  m120 --> m385
  m121 --> m385
  m122 --> m385
  m123 --> m385
  m124 --> m385
  m125 --> m385
  m126 --> m385
  m127 --> m385
  m128 --> m385
  m129 --> m385
  m130 --> m385
  m131 --> m385
  m132 --> m385
  m133 --> m385
  m134 --> m385
  m135 --> m385
  m136 --> m385
  m137 --> m385
  m138 --> m385
  m139 --> m385
  m140 --> m385
  m141 --> m385
  m142 --> m385
  m143 --> m385
  m144 --> m385
  m145 --> m385
  m146 --> m385
  m147 --> m385
  m148 --> m385
  m149 --> m385
  m150 --> m385
  m151 --> m385
  m152 --> m385
  m153 --> m385
  m154 --> m385
  m155 --> m385
  m156 --> m385
  m157 --> m385
  m158 --> m385
  m159 --> m385
  m160 --> m385
  m161 --> m385
  m162 --> m385
  m163 --> m385
  m164 --> m385
  m165 --> m385
  m166 --> m385
  m167 --> m385
  m168 --> m385
  m169 --> m385
  m171 --> m385
  m172 --> m385
  m173 --> m385
  m174 --> m385
  m175 --> m385
  m176 --> m385
  m178 --> m385
  m179 --> m385
  m180 --> m385
  m181 --> m385
  m182 --> m385
  m183 --> m385
  m184 --> m385
  m185 --> m385
  m186 --> m385
  m187 --> m385
  m188 --> m385
  m190 --> m385
  m191 --> m385
  m192 --> m385
  m193 --> m385
  m194 --> m385
  m195 --> m385
  m196 --> m385
  m197 --> m385
  m198 --> m385
  m200 --> m385
  m201 --> m385
  m202 --> m385
  m203 --> m385
  m204 --> m385
  m205 --> m385
  m207 --> m385
  m209 --> m385
  m211 --> m385
  m212 --> m385
  m213 --> m385
  m214 --> m385
  m215 --> m385
  m216 --> m385
  m217 --> m385
  m218 --> m385
  m219 --> m385
  m220 --> m385
  m221 --> m385
  m222 --> m385
  m223 --> m385
  m224 --> m385
  m225 --> m385
  m226 --> m385
  m227 --> m385
  m228 --> m385
  m229 --> m385
  m230 --> m385
  m231 --> m385
  m232 --> m385
  m233 --> m385
  m234 --> m385
  m236 --> m385
  m237 --> m385
  m238 --> m385
  m239 --> m385
  m240 --> m385
  m241 --> m385
  m242 --> m385
  m243 --> m385
  m244 --> m385
  m245 --> m385
  m246 --> m385
  m247 --> m385
  m248 --> m385
  m249 --> m385
  m250 --> m385
  m251 --> m385
  m252 --> m385
  m253 --> m385
  m254 --> m385
  m255 --> m385
  m256 --> m385
  m257 --> m385
  m258 --> m385
  m259 --> m385
  m260 --> m385
  m261 --> m385
  m262 --> m385
  m263 --> m385
  m264 --> m385
  m265 --> m385
  m266 --> m385
  m267 --> m385
  m268 --> m385
  m269 --> m385
  m270 --> m385
  m271 --> m385
  m272 --> m385
  m273 --> m385
  m274 --> m385
  m275 --> m385
  m276 --> m385
  m277 --> m385
  m278 --> m385
  m279 --> m385
  m280 --> m385
  m281 --> m385
  m282 --> m385
  m283 --> m385
  m284 --> m385
  m285 --> m385
  m286 --> m385
  m287 --> m385
  m288 --> m385
  m289 --> m385
  m290 --> m385
  m291 --> m385
  m292 --> m385
  m293 --> m385
  m294 --> m385
  m295 --> m385
  m296 --> m385
  m297 --> m385
  m298 --> m385
  m299 --> m385
  m301 --> m385
  m302 --> m385
  m303 --> m385
  m304 --> m385
  m305 --> m385
  m306 --> m385
  m307 --> m385
  m308 --> m385
  m309 --> m385
  m310 --> m385
  m312 --> m385
  m313 --> m385
  m314 --> m385
  m315 --> m385
  m316 --> m385
  m317 --> m385
  m318 --> m385
  m319 --> m385
  m320 --> m385
  m321 --> m385
  m322 --> m385
  m323 --> m385
  m324 --> m385
  m325 --> m385
  m326 --> m385
  m327 --> m385
  m328 --> m385
  m329 --> m385
  m330 --> m385
  m331 --> m385
  m332 --> m385
  m333 --> m385
  m334 --> m385
  m335 --> m385
  m336 --> m385
  m337 --> m385
  m338 --> m385
  m339 --> m385
  m340 --> m385
  m341 --> m385
  m342 --> m385
  m359 --> m385
  m66 --> m385
  m92 --> m385
  m93 --> m385
  m364 --> m385
  m351 --> m385
  m352 --> m385
  m354 --> m385
  m18 --> m386
  m20 --> m386
  m384 --> m386
  m385 --> m386
```
