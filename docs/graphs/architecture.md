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
    m341["ITA.S3.CorporateYear"]
    m342["ITA.S50.BadDebtPersonalUse"]
    m343["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m344["Lemmas.SuperficialLoss"]
    m345["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m346["Transactions.SpouseRepurchase"]
    m347["Transactions.SiblingAndLateRepurchase"]
    m348["Transactions.TfsaContribution"]
    m349["Transactions.HoldcoRepurchase"]
    m350["Transactions.Crystallization"]
    m351["Transactions.SaleThroughHoldco"]
    m352["Transactions.PostMortemPipeline"]
    m353["Transactions.EstateFreeze"]
    m354["Transactions.DonatingShares"]
    m355["Transactions.InvestmentIncomeIntegration"]
    m356["Transactions.EligibleDesignation"]
    m357["Transactions.CrystallizationMinimumTax"]
    m358["Transactions.DebtSwap"]
    m359["Transactions.AttendantCare"]
    m360["Transactions.PensionSplit"]
    m361["Transactions.SalaryOrDividend"]
    m362["Transactions.SupportArrears"]
    m363["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m364["Blueprints.SuperficialLoss"]
    m365["Blueprints.SpouseRepurchase"]
    m366["Blueprints.SiblingAndLateRepurchase"]
    m367["Blueprints.TfsaContribution"]
    m368["Blueprints.HoldcoRepurchase"]
    m369["Blueprints.Crystallization"]
    m370["Blueprints.SaleThroughHoldco"]
    m371["Blueprints.PostMortemPipeline"]
    m372["Blueprints.EstateFreeze"]
    m373["Blueprints.DonatingShares"]
    m374["Blueprints.InvestmentIncomeIntegration"]
    m375["Blueprints.EligibleDesignation"]
    m376["Blueprints.CrystallizationMinimumTax"]
    m377["Blueprints.DebtSwap"]
    m378["Blueprints.AttendantCare"]
    m379["Blueprints.PensionSplit"]
    m380["Blueprints.SalaryOrDividend"]
    m381["Blueprints.SupportArrears"]
    m382["Blueprints.SisterCompanyRepurchase"]
    m383["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m384["Graphs.All"]
  end
  subgraph Root["Root"]
    m385["Canteen"]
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
  m43 --> m341
  m44 --> m341
  m56 --> m341
  m106 --> m341
  m97 --> m341
  m107 --> m341
  m99 --> m341
  m59 --> m341
  m12 --> m342
  m10 --> m342
  m2 --> m342
  m23 --> m343
  m23 --> m344
  m37 --> m345
  m24 --> m346
  m344 --> m346
  m27 --> m346
  m28 --> m346
  m24 --> m347
  m28 --> m347
  m344 --> m347
  m36 --> m348
  m28 --> m348
  m36 --> m349
  m27 --> m349
  m29 --> m349
  m51 --> m350
  m52 --> m350
  m55 --> m350
  m27 --> m350
  m56 --> m351
  m59 --> m351
  m47 --> m352
  m51 --> m352
  m55 --> m352
  m60 --> m353
  m95 --> m353
  m100 --> m354
  m91 --> m355
  m97 --> m355
  m91 --> m356
  m99 --> m356
  m100 --> m357
  m100 --> m358
  m27 --> m358
  m100 --> m359
  m100 --> m360
  m100 --> m361
  m96 --> m361
  m100 --> m362
  m37 --> m363
  m29 --> m363
  m16 --> m364
  m344 --> m364
  m26 --> m364
  m27 --> m364
  m28 --> m364
  m31 --> m364
  m46 --> m364
  m47 --> m364
  m49 --> m364
  m53 --> m364
  m58 --> m364
  m60 --> m364
  m61 --> m364
  m62 --> m364
  m63 --> m364
  m64 --> m364
  m66 --> m364
  m67 --> m364
  m92 --> m364
  m93 --> m364
  m94 --> m364
  m95 --> m364
  m98 --> m364
  m100 --> m364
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
  m322 --> m364
  m323 --> m364
  m324 --> m364
  m325 --> m364
  m326 --> m364
  m327 --> m364
  m328 --> m364
  m329 --> m364
  m330 --> m364
  m331 --> m364
  m332 --> m364
  m333 --> m364
  m334 --> m364
  m335 --> m364
  m336 --> m364
  m337 --> m364
  m338 --> m364
  m339 --> m364
  m340 --> m364
  m137 --> m364
  m138 --> m364
  m341 --> m364
  m342 --> m364
  m345 --> m364
  m16 --> m365
  m346 --> m365
  m25 --> m365
  m343 --> m365
  m42 --> m365
  m16 --> m366
  m17 --> m366
  m347 --> m366
  m343 --> m366
  m16 --> m367
  m17 --> m367
  m348 --> m367
  m343 --> m367
  m16 --> m368
  m349 --> m368
  m343 --> m368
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
  m364 --> m383
  m365 --> m383
  m366 --> m383
  m367 --> m383
  m368 --> m383
  m382 --> m383
  m369 --> m383
  m370 --> m383
  m371 --> m383
  m372 --> m383
  m373 --> m383
  m374 --> m383
  m375 --> m383
  m376 --> m383
  m377 --> m383
  m378 --> m383
  m379 --> m383
  m380 --> m383
  m381 --> m383
  m22 --> m384
  m21 --> m384
  m343 --> m384
  m26 --> m384
  m346 --> m384
  m347 --> m384
  m348 --> m384
  m349 --> m384
  m31 --> m384
  m342 --> m384
  m46 --> m384
  m47 --> m384
  m49 --> m384
  m53 --> m384
  m61 --> m384
  m63 --> m384
  m98 --> m384
  m101 --> m384
  m102 --> m384
  m103 --> m384
  m104 --> m384
  m105 --> m384
  m108 --> m384
  m109 --> m384
  m110 --> m384
  m111 --> m384
  m112 --> m384
  m113 --> m384
  m114 --> m384
  m115 --> m384
  m116 --> m384
  m118 --> m384
  m120 --> m384
  m121 --> m384
  m122 --> m384
  m123 --> m384
  m124 --> m384
  m125 --> m384
  m126 --> m384
  m127 --> m384
  m128 --> m384
  m129 --> m384
  m130 --> m384
  m131 --> m384
  m132 --> m384
  m133 --> m384
  m134 --> m384
  m135 --> m384
  m136 --> m384
  m137 --> m384
  m138 --> m384
  m139 --> m384
  m140 --> m384
  m141 --> m384
  m142 --> m384
  m143 --> m384
  m144 --> m384
  m145 --> m384
  m146 --> m384
  m147 --> m384
  m148 --> m384
  m149 --> m384
  m150 --> m384
  m151 --> m384
  m152 --> m384
  m153 --> m384
  m154 --> m384
  m155 --> m384
  m156 --> m384
  m157 --> m384
  m158 --> m384
  m159 --> m384
  m160 --> m384
  m161 --> m384
  m162 --> m384
  m163 --> m384
  m164 --> m384
  m165 --> m384
  m166 --> m384
  m167 --> m384
  m168 --> m384
  m169 --> m384
  m171 --> m384
  m172 --> m384
  m173 --> m384
  m174 --> m384
  m175 --> m384
  m176 --> m384
  m178 --> m384
  m179 --> m384
  m180 --> m384
  m181 --> m384
  m182 --> m384
  m183 --> m384
  m184 --> m384
  m185 --> m384
  m186 --> m384
  m187 --> m384
  m188 --> m384
  m190 --> m384
  m191 --> m384
  m192 --> m384
  m193 --> m384
  m194 --> m384
  m195 --> m384
  m196 --> m384
  m197 --> m384
  m198 --> m384
  m200 --> m384
  m201 --> m384
  m202 --> m384
  m203 --> m384
  m204 --> m384
  m205 --> m384
  m207 --> m384
  m209 --> m384
  m211 --> m384
  m212 --> m384
  m213 --> m384
  m214 --> m384
  m215 --> m384
  m216 --> m384
  m217 --> m384
  m218 --> m384
  m219 --> m384
  m220 --> m384
  m221 --> m384
  m222 --> m384
  m223 --> m384
  m224 --> m384
  m225 --> m384
  m226 --> m384
  m227 --> m384
  m228 --> m384
  m229 --> m384
  m230 --> m384
  m231 --> m384
  m232 --> m384
  m233 --> m384
  m234 --> m384
  m236 --> m384
  m237 --> m384
  m238 --> m384
  m239 --> m384
  m240 --> m384
  m241 --> m384
  m242 --> m384
  m243 --> m384
  m244 --> m384
  m245 --> m384
  m246 --> m384
  m247 --> m384
  m248 --> m384
  m249 --> m384
  m250 --> m384
  m251 --> m384
  m252 --> m384
  m253 --> m384
  m254 --> m384
  m255 --> m384
  m256 --> m384
  m257 --> m384
  m258 --> m384
  m259 --> m384
  m260 --> m384
  m261 --> m384
  m262 --> m384
  m263 --> m384
  m264 --> m384
  m265 --> m384
  m266 --> m384
  m267 --> m384
  m268 --> m384
  m269 --> m384
  m270 --> m384
  m271 --> m384
  m272 --> m384
  m273 --> m384
  m274 --> m384
  m275 --> m384
  m276 --> m384
  m277 --> m384
  m278 --> m384
  m279 --> m384
  m280 --> m384
  m281 --> m384
  m282 --> m384
  m283 --> m384
  m284 --> m384
  m285 --> m384
  m286 --> m384
  m287 --> m384
  m288 --> m384
  m289 --> m384
  m290 --> m384
  m291 --> m384
  m292 --> m384
  m293 --> m384
  m294 --> m384
  m295 --> m384
  m296 --> m384
  m297 --> m384
  m298 --> m384
  m299 --> m384
  m301 --> m384
  m302 --> m384
  m303 --> m384
  m304 --> m384
  m305 --> m384
  m306 --> m384
  m307 --> m384
  m308 --> m384
  m309 --> m384
  m310 --> m384
  m312 --> m384
  m313 --> m384
  m314 --> m384
  m315 --> m384
  m316 --> m384
  m317 --> m384
  m318 --> m384
  m319 --> m384
  m320 --> m384
  m321 --> m384
  m322 --> m384
  m323 --> m384
  m324 --> m384
  m325 --> m384
  m326 --> m384
  m327 --> m384
  m328 --> m384
  m329 --> m384
  m330 --> m384
  m331 --> m384
  m332 --> m384
  m333 --> m384
  m334 --> m384
  m335 --> m384
  m336 --> m384
  m337 --> m384
  m338 --> m384
  m339 --> m384
  m340 --> m384
  m341 --> m384
  m358 --> m384
  m66 --> m384
  m92 --> m384
  m93 --> m384
  m363 --> m384
  m350 --> m384
  m351 --> m384
  m353 --> m384
  m18 --> m385
  m20 --> m385
  m383 --> m385
  m384 --> m385
```
