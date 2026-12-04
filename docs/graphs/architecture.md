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
    m340["ITA.S3.CorporateYear"]
    m341["ITA.S50.BadDebtPersonalUse"]
    m342["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m343["Lemmas.SuperficialLoss"]
    m344["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m345["Transactions.SpouseRepurchase"]
    m346["Transactions.SiblingAndLateRepurchase"]
    m347["Transactions.TfsaContribution"]
    m348["Transactions.HoldcoRepurchase"]
    m349["Transactions.Crystallization"]
    m350["Transactions.SaleThroughHoldco"]
    m351["Transactions.PostMortemPipeline"]
    m352["Transactions.EstateFreeze"]
    m353["Transactions.DonatingShares"]
    m354["Transactions.InvestmentIncomeIntegration"]
    m355["Transactions.EligibleDesignation"]
    m356["Transactions.CrystallizationMinimumTax"]
    m357["Transactions.DebtSwap"]
    m358["Transactions.AttendantCare"]
    m359["Transactions.PensionSplit"]
    m360["Transactions.SalaryOrDividend"]
    m361["Transactions.SupportArrears"]
    m362["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m363["Blueprints.SuperficialLoss"]
    m364["Blueprints.SpouseRepurchase"]
    m365["Blueprints.SiblingAndLateRepurchase"]
    m366["Blueprints.TfsaContribution"]
    m367["Blueprints.HoldcoRepurchase"]
    m368["Blueprints.Crystallization"]
    m369["Blueprints.SaleThroughHoldco"]
    m370["Blueprints.PostMortemPipeline"]
    m371["Blueprints.EstateFreeze"]
    m372["Blueprints.DonatingShares"]
    m373["Blueprints.InvestmentIncomeIntegration"]
    m374["Blueprints.EligibleDesignation"]
    m375["Blueprints.CrystallizationMinimumTax"]
    m376["Blueprints.DebtSwap"]
    m377["Blueprints.AttendantCare"]
    m378["Blueprints.PensionSplit"]
    m379["Blueprints.SalaryOrDividend"]
    m380["Blueprints.SupportArrears"]
    m381["Blueprints.SisterCompanyRepurchase"]
    m382["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m383["Graphs.All"]
  end
  subgraph Root["Root"]
    m384["Canteen"]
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
  m43 --> m340
  m44 --> m340
  m56 --> m340
  m106 --> m340
  m97 --> m340
  m107 --> m340
  m99 --> m340
  m59 --> m340
  m12 --> m341
  m10 --> m341
  m2 --> m341
  m23 --> m342
  m23 --> m343
  m37 --> m344
  m24 --> m345
  m343 --> m345
  m27 --> m345
  m28 --> m345
  m24 --> m346
  m28 --> m346
  m343 --> m346
  m36 --> m347
  m28 --> m347
  m36 --> m348
  m27 --> m348
  m29 --> m348
  m51 --> m349
  m52 --> m349
  m55 --> m349
  m27 --> m349
  m56 --> m350
  m59 --> m350
  m47 --> m351
  m51 --> m351
  m55 --> m351
  m60 --> m352
  m95 --> m352
  m100 --> m353
  m91 --> m354
  m97 --> m354
  m91 --> m355
  m99 --> m355
  m100 --> m356
  m100 --> m357
  m27 --> m357
  m100 --> m358
  m100 --> m359
  m100 --> m360
  m96 --> m360
  m100 --> m361
  m37 --> m362
  m29 --> m362
  m16 --> m363
  m343 --> m363
  m26 --> m363
  m27 --> m363
  m28 --> m363
  m31 --> m363
  m46 --> m363
  m47 --> m363
  m49 --> m363
  m53 --> m363
  m58 --> m363
  m60 --> m363
  m61 --> m363
  m62 --> m363
  m63 --> m363
  m64 --> m363
  m66 --> m363
  m67 --> m363
  m92 --> m363
  m93 --> m363
  m94 --> m363
  m95 --> m363
  m98 --> m363
  m100 --> m363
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
  m321 --> m363
  m322 --> m363
  m323 --> m363
  m324 --> m363
  m325 --> m363
  m326 --> m363
  m327 --> m363
  m328 --> m363
  m329 --> m363
  m330 --> m363
  m331 --> m363
  m332 --> m363
  m333 --> m363
  m334 --> m363
  m335 --> m363
  m336 --> m363
  m337 --> m363
  m338 --> m363
  m339 --> m363
  m137 --> m363
  m138 --> m363
  m340 --> m363
  m341 --> m363
  m344 --> m363
  m16 --> m364
  m345 --> m364
  m25 --> m364
  m342 --> m364
  m42 --> m364
  m16 --> m365
  m17 --> m365
  m346 --> m365
  m342 --> m365
  m16 --> m366
  m17 --> m366
  m347 --> m366
  m342 --> m366
  m16 --> m367
  m348 --> m367
  m342 --> m367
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
  m16 --> m378
  m359 --> m378
  m16 --> m379
  m360 --> m379
  m16 --> m380
  m361 --> m380
  m16 --> m381
  m362 --> m381
  m363 --> m382
  m364 --> m382
  m365 --> m382
  m366 --> m382
  m367 --> m382
  m381 --> m382
  m368 --> m382
  m369 --> m382
  m370 --> m382
  m371 --> m382
  m372 --> m382
  m373 --> m382
  m374 --> m382
  m375 --> m382
  m376 --> m382
  m377 --> m382
  m378 --> m382
  m379 --> m382
  m380 --> m382
  m22 --> m383
  m21 --> m383
  m342 --> m383
  m26 --> m383
  m345 --> m383
  m346 --> m383
  m347 --> m383
  m348 --> m383
  m31 --> m383
  m341 --> m383
  m46 --> m383
  m47 --> m383
  m49 --> m383
  m53 --> m383
  m61 --> m383
  m63 --> m383
  m98 --> m383
  m101 --> m383
  m102 --> m383
  m103 --> m383
  m104 --> m383
  m105 --> m383
  m108 --> m383
  m109 --> m383
  m110 --> m383
  m111 --> m383
  m112 --> m383
  m113 --> m383
  m114 --> m383
  m115 --> m383
  m116 --> m383
  m118 --> m383
  m120 --> m383
  m121 --> m383
  m122 --> m383
  m123 --> m383
  m124 --> m383
  m125 --> m383
  m126 --> m383
  m127 --> m383
  m128 --> m383
  m129 --> m383
  m130 --> m383
  m131 --> m383
  m132 --> m383
  m133 --> m383
  m134 --> m383
  m135 --> m383
  m136 --> m383
  m137 --> m383
  m138 --> m383
  m139 --> m383
  m140 --> m383
  m141 --> m383
  m142 --> m383
  m143 --> m383
  m144 --> m383
  m145 --> m383
  m146 --> m383
  m147 --> m383
  m148 --> m383
  m149 --> m383
  m150 --> m383
  m151 --> m383
  m152 --> m383
  m153 --> m383
  m154 --> m383
  m155 --> m383
  m156 --> m383
  m157 --> m383
  m158 --> m383
  m159 --> m383
  m160 --> m383
  m161 --> m383
  m162 --> m383
  m163 --> m383
  m164 --> m383
  m165 --> m383
  m166 --> m383
  m167 --> m383
  m168 --> m383
  m169 --> m383
  m171 --> m383
  m172 --> m383
  m173 --> m383
  m174 --> m383
  m175 --> m383
  m176 --> m383
  m178 --> m383
  m179 --> m383
  m180 --> m383
  m181 --> m383
  m182 --> m383
  m183 --> m383
  m184 --> m383
  m185 --> m383
  m186 --> m383
  m187 --> m383
  m188 --> m383
  m190 --> m383
  m191 --> m383
  m192 --> m383
  m193 --> m383
  m194 --> m383
  m195 --> m383
  m196 --> m383
  m197 --> m383
  m198 --> m383
  m200 --> m383
  m201 --> m383
  m202 --> m383
  m203 --> m383
  m204 --> m383
  m205 --> m383
  m207 --> m383
  m209 --> m383
  m211 --> m383
  m212 --> m383
  m213 --> m383
  m214 --> m383
  m215 --> m383
  m216 --> m383
  m217 --> m383
  m218 --> m383
  m219 --> m383
  m220 --> m383
  m221 --> m383
  m222 --> m383
  m223 --> m383
  m224 --> m383
  m225 --> m383
  m226 --> m383
  m227 --> m383
  m228 --> m383
  m229 --> m383
  m230 --> m383
  m231 --> m383
  m232 --> m383
  m233 --> m383
  m234 --> m383
  m236 --> m383
  m237 --> m383
  m238 --> m383
  m239 --> m383
  m240 --> m383
  m241 --> m383
  m242 --> m383
  m243 --> m383
  m244 --> m383
  m245 --> m383
  m246 --> m383
  m247 --> m383
  m248 --> m383
  m249 --> m383
  m250 --> m383
  m251 --> m383
  m252 --> m383
  m253 --> m383
  m254 --> m383
  m255 --> m383
  m256 --> m383
  m257 --> m383
  m258 --> m383
  m259 --> m383
  m260 --> m383
  m261 --> m383
  m262 --> m383
  m263 --> m383
  m264 --> m383
  m265 --> m383
  m266 --> m383
  m267 --> m383
  m268 --> m383
  m269 --> m383
  m270 --> m383
  m271 --> m383
  m272 --> m383
  m273 --> m383
  m274 --> m383
  m275 --> m383
  m276 --> m383
  m277 --> m383
  m278 --> m383
  m279 --> m383
  m280 --> m383
  m281 --> m383
  m282 --> m383
  m283 --> m383
  m284 --> m383
  m285 --> m383
  m286 --> m383
  m287 --> m383
  m288 --> m383
  m289 --> m383
  m290 --> m383
  m291 --> m383
  m292 --> m383
  m293 --> m383
  m294 --> m383
  m295 --> m383
  m296 --> m383
  m297 --> m383
  m298 --> m383
  m299 --> m383
  m301 --> m383
  m302 --> m383
  m303 --> m383
  m304 --> m383
  m305 --> m383
  m306 --> m383
  m307 --> m383
  m308 --> m383
  m309 --> m383
  m310 --> m383
  m312 --> m383
  m313 --> m383
  m314 --> m383
  m315 --> m383
  m316 --> m383
  m317 --> m383
  m318 --> m383
  m319 --> m383
  m320 --> m383
  m321 --> m383
  m322 --> m383
  m323 --> m383
  m324 --> m383
  m325 --> m383
  m326 --> m383
  m327 --> m383
  m328 --> m383
  m329 --> m383
  m330 --> m383
  m331 --> m383
  m332 --> m383
  m333 --> m383
  m334 --> m383
  m335 --> m383
  m336 --> m383
  m337 --> m383
  m338 --> m383
  m339 --> m383
  m340 --> m383
  m357 --> m383
  m66 --> m383
  m92 --> m383
  m93 --> m383
  m362 --> m383
  m349 --> m383
  m350 --> m383
  m352 --> m383
  m18 --> m384
  m20 --> m384
  m382 --> m384
  m383 --> m384
```
