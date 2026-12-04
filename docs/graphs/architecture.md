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
    m338["ITA.S3.CorporateYear"]
    m339["ITA.S50.BadDebtPersonalUse"]
    m340["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m341["Lemmas.SuperficialLoss"]
    m342["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m343["Transactions.SpouseRepurchase"]
    m344["Transactions.SiblingAndLateRepurchase"]
    m345["Transactions.TfsaContribution"]
    m346["Transactions.HoldcoRepurchase"]
    m347["Transactions.Crystallization"]
    m348["Transactions.SaleThroughHoldco"]
    m349["Transactions.PostMortemPipeline"]
    m350["Transactions.EstateFreeze"]
    m351["Transactions.DonatingShares"]
    m352["Transactions.InvestmentIncomeIntegration"]
    m353["Transactions.EligibleDesignation"]
    m354["Transactions.CrystallizationMinimumTax"]
    m355["Transactions.DebtSwap"]
    m356["Transactions.AttendantCare"]
    m357["Transactions.PensionSplit"]
    m358["Transactions.SalaryOrDividend"]
    m359["Transactions.SupportArrears"]
    m360["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m361["Blueprints.SuperficialLoss"]
    m362["Blueprints.SpouseRepurchase"]
    m363["Blueprints.SiblingAndLateRepurchase"]
    m364["Blueprints.TfsaContribution"]
    m365["Blueprints.HoldcoRepurchase"]
    m366["Blueprints.Crystallization"]
    m367["Blueprints.SaleThroughHoldco"]
    m368["Blueprints.PostMortemPipeline"]
    m369["Blueprints.EstateFreeze"]
    m370["Blueprints.DonatingShares"]
    m371["Blueprints.InvestmentIncomeIntegration"]
    m372["Blueprints.EligibleDesignation"]
    m373["Blueprints.CrystallizationMinimumTax"]
    m374["Blueprints.DebtSwap"]
    m375["Blueprints.AttendantCare"]
    m376["Blueprints.PensionSplit"]
    m377["Blueprints.SalaryOrDividend"]
    m378["Blueprints.SupportArrears"]
    m379["Blueprints.SisterCompanyRepurchase"]
    m380["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m381["Graphs.All"]
  end
  subgraph Root["Root"]
    m382["Canteen"]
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
  m43 --> m338
  m44 --> m338
  m56 --> m338
  m106 --> m338
  m97 --> m338
  m107 --> m338
  m99 --> m338
  m59 --> m338
  m12 --> m339
  m10 --> m339
  m2 --> m339
  m23 --> m340
  m23 --> m341
  m37 --> m342
  m24 --> m343
  m341 --> m343
  m27 --> m343
  m28 --> m343
  m24 --> m344
  m28 --> m344
  m341 --> m344
  m36 --> m345
  m28 --> m345
  m36 --> m346
  m27 --> m346
  m29 --> m346
  m51 --> m347
  m52 --> m347
  m55 --> m347
  m27 --> m347
  m56 --> m348
  m59 --> m348
  m47 --> m349
  m51 --> m349
  m55 --> m349
  m60 --> m350
  m95 --> m350
  m100 --> m351
  m91 --> m352
  m97 --> m352
  m91 --> m353
  m99 --> m353
  m100 --> m354
  m100 --> m355
  m27 --> m355
  m100 --> m356
  m100 --> m357
  m100 --> m358
  m96 --> m358
  m100 --> m359
  m37 --> m360
  m29 --> m360
  m16 --> m361
  m341 --> m361
  m26 --> m361
  m27 --> m361
  m28 --> m361
  m31 --> m361
  m46 --> m361
  m47 --> m361
  m49 --> m361
  m53 --> m361
  m58 --> m361
  m60 --> m361
  m61 --> m361
  m62 --> m361
  m63 --> m361
  m64 --> m361
  m66 --> m361
  m67 --> m361
  m92 --> m361
  m93 --> m361
  m94 --> m361
  m95 --> m361
  m98 --> m361
  m100 --> m361
  m101 --> m361
  m102 --> m361
  m103 --> m361
  m104 --> m361
  m105 --> m361
  m108 --> m361
  m109 --> m361
  m110 --> m361
  m111 --> m361
  m112 --> m361
  m113 --> m361
  m114 --> m361
  m115 --> m361
  m116 --> m361
  m118 --> m361
  m120 --> m361
  m121 --> m361
  m122 --> m361
  m123 --> m361
  m124 --> m361
  m125 --> m361
  m126 --> m361
  m127 --> m361
  m128 --> m361
  m129 --> m361
  m130 --> m361
  m131 --> m361
  m132 --> m361
  m133 --> m361
  m134 --> m361
  m135 --> m361
  m136 --> m361
  m139 --> m361
  m140 --> m361
  m141 --> m361
  m142 --> m361
  m143 --> m361
  m144 --> m361
  m145 --> m361
  m146 --> m361
  m147 --> m361
  m148 --> m361
  m149 --> m361
  m150 --> m361
  m151 --> m361
  m152 --> m361
  m153 --> m361
  m154 --> m361
  m155 --> m361
  m156 --> m361
  m157 --> m361
  m158 --> m361
  m159 --> m361
  m160 --> m361
  m161 --> m361
  m162 --> m361
  m163 --> m361
  m164 --> m361
  m165 --> m361
  m166 --> m361
  m167 --> m361
  m168 --> m361
  m169 --> m361
  m171 --> m361
  m172 --> m361
  m173 --> m361
  m174 --> m361
  m175 --> m361
  m176 --> m361
  m178 --> m361
  m179 --> m361
  m180 --> m361
  m181 --> m361
  m182 --> m361
  m183 --> m361
  m184 --> m361
  m185 --> m361
  m186 --> m361
  m187 --> m361
  m188 --> m361
  m190 --> m361
  m191 --> m361
  m192 --> m361
  m193 --> m361
  m194 --> m361
  m195 --> m361
  m196 --> m361
  m197 --> m361
  m198 --> m361
  m200 --> m361
  m201 --> m361
  m202 --> m361
  m203 --> m361
  m204 --> m361
  m205 --> m361
  m207 --> m361
  m209 --> m361
  m211 --> m361
  m212 --> m361
  m213 --> m361
  m214 --> m361
  m215 --> m361
  m216 --> m361
  m217 --> m361
  m218 --> m361
  m219 --> m361
  m220 --> m361
  m221 --> m361
  m222 --> m361
  m223 --> m361
  m224 --> m361
  m225 --> m361
  m226 --> m361
  m227 --> m361
  m228 --> m361
  m229 --> m361
  m230 --> m361
  m231 --> m361
  m232 --> m361
  m233 --> m361
  m234 --> m361
  m236 --> m361
  m237 --> m361
  m238 --> m361
  m239 --> m361
  m240 --> m361
  m241 --> m361
  m242 --> m361
  m243 --> m361
  m244 --> m361
  m245 --> m361
  m246 --> m361
  m247 --> m361
  m248 --> m361
  m249 --> m361
  m250 --> m361
  m251 --> m361
  m252 --> m361
  m253 --> m361
  m254 --> m361
  m255 --> m361
  m256 --> m361
  m257 --> m361
  m258 --> m361
  m259 --> m361
  m260 --> m361
  m261 --> m361
  m262 --> m361
  m263 --> m361
  m264 --> m361
  m265 --> m361
  m266 --> m361
  m267 --> m361
  m268 --> m361
  m269 --> m361
  m270 --> m361
  m271 --> m361
  m272 --> m361
  m273 --> m361
  m274 --> m361
  m275 --> m361
  m276 --> m361
  m277 --> m361
  m278 --> m361
  m279 --> m361
  m280 --> m361
  m281 --> m361
  m282 --> m361
  m283 --> m361
  m284 --> m361
  m285 --> m361
  m286 --> m361
  m287 --> m361
  m288 --> m361
  m289 --> m361
  m290 --> m361
  m291 --> m361
  m292 --> m361
  m293 --> m361
  m294 --> m361
  m295 --> m361
  m296 --> m361
  m297 --> m361
  m298 --> m361
  m299 --> m361
  m301 --> m361
  m302 --> m361
  m303 --> m361
  m304 --> m361
  m305 --> m361
  m306 --> m361
  m307 --> m361
  m308 --> m361
  m309 --> m361
  m310 --> m361
  m312 --> m361
  m313 --> m361
  m314 --> m361
  m315 --> m361
  m316 --> m361
  m317 --> m361
  m318 --> m361
  m319 --> m361
  m320 --> m361
  m321 --> m361
  m322 --> m361
  m323 --> m361
  m324 --> m361
  m325 --> m361
  m326 --> m361
  m327 --> m361
  m328 --> m361
  m329 --> m361
  m330 --> m361
  m331 --> m361
  m332 --> m361
  m333 --> m361
  m334 --> m361
  m335 --> m361
  m336 --> m361
  m337 --> m361
  m137 --> m361
  m138 --> m361
  m338 --> m361
  m339 --> m361
  m342 --> m361
  m16 --> m362
  m343 --> m362
  m25 --> m362
  m340 --> m362
  m42 --> m362
  m16 --> m363
  m17 --> m363
  m344 --> m363
  m340 --> m363
  m16 --> m364
  m17 --> m364
  m345 --> m364
  m340 --> m364
  m16 --> m365
  m346 --> m365
  m340 --> m365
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
  m16 --> m378
  m359 --> m378
  m16 --> m379
  m360 --> m379
  m361 --> m380
  m362 --> m380
  m363 --> m380
  m364 --> m380
  m365 --> m380
  m379 --> m380
  m366 --> m380
  m367 --> m380
  m368 --> m380
  m369 --> m380
  m370 --> m380
  m371 --> m380
  m372 --> m380
  m373 --> m380
  m374 --> m380
  m375 --> m380
  m376 --> m380
  m377 --> m380
  m378 --> m380
  m22 --> m381
  m21 --> m381
  m340 --> m381
  m26 --> m381
  m343 --> m381
  m344 --> m381
  m345 --> m381
  m346 --> m381
  m31 --> m381
  m339 --> m381
  m46 --> m381
  m47 --> m381
  m49 --> m381
  m53 --> m381
  m61 --> m381
  m63 --> m381
  m98 --> m381
  m101 --> m381
  m102 --> m381
  m103 --> m381
  m104 --> m381
  m105 --> m381
  m108 --> m381
  m109 --> m381
  m110 --> m381
  m111 --> m381
  m112 --> m381
  m113 --> m381
  m114 --> m381
  m115 --> m381
  m116 --> m381
  m118 --> m381
  m120 --> m381
  m121 --> m381
  m122 --> m381
  m123 --> m381
  m124 --> m381
  m125 --> m381
  m126 --> m381
  m127 --> m381
  m128 --> m381
  m129 --> m381
  m130 --> m381
  m131 --> m381
  m132 --> m381
  m133 --> m381
  m134 --> m381
  m135 --> m381
  m136 --> m381
  m137 --> m381
  m138 --> m381
  m139 --> m381
  m140 --> m381
  m141 --> m381
  m142 --> m381
  m143 --> m381
  m144 --> m381
  m145 --> m381
  m146 --> m381
  m147 --> m381
  m148 --> m381
  m149 --> m381
  m150 --> m381
  m151 --> m381
  m152 --> m381
  m153 --> m381
  m154 --> m381
  m155 --> m381
  m156 --> m381
  m157 --> m381
  m158 --> m381
  m159 --> m381
  m160 --> m381
  m161 --> m381
  m162 --> m381
  m163 --> m381
  m164 --> m381
  m165 --> m381
  m166 --> m381
  m167 --> m381
  m168 --> m381
  m169 --> m381
  m171 --> m381
  m172 --> m381
  m173 --> m381
  m174 --> m381
  m175 --> m381
  m176 --> m381
  m178 --> m381
  m179 --> m381
  m180 --> m381
  m181 --> m381
  m182 --> m381
  m183 --> m381
  m184 --> m381
  m185 --> m381
  m186 --> m381
  m187 --> m381
  m188 --> m381
  m190 --> m381
  m191 --> m381
  m192 --> m381
  m193 --> m381
  m194 --> m381
  m195 --> m381
  m196 --> m381
  m197 --> m381
  m198 --> m381
  m200 --> m381
  m201 --> m381
  m202 --> m381
  m203 --> m381
  m204 --> m381
  m205 --> m381
  m207 --> m381
  m209 --> m381
  m211 --> m381
  m212 --> m381
  m213 --> m381
  m214 --> m381
  m215 --> m381
  m216 --> m381
  m217 --> m381
  m218 --> m381
  m219 --> m381
  m220 --> m381
  m221 --> m381
  m222 --> m381
  m223 --> m381
  m224 --> m381
  m225 --> m381
  m226 --> m381
  m227 --> m381
  m228 --> m381
  m229 --> m381
  m230 --> m381
  m231 --> m381
  m232 --> m381
  m233 --> m381
  m234 --> m381
  m236 --> m381
  m237 --> m381
  m238 --> m381
  m239 --> m381
  m240 --> m381
  m241 --> m381
  m242 --> m381
  m243 --> m381
  m244 --> m381
  m245 --> m381
  m246 --> m381
  m247 --> m381
  m248 --> m381
  m249 --> m381
  m250 --> m381
  m251 --> m381
  m252 --> m381
  m253 --> m381
  m254 --> m381
  m255 --> m381
  m256 --> m381
  m257 --> m381
  m258 --> m381
  m259 --> m381
  m260 --> m381
  m261 --> m381
  m262 --> m381
  m263 --> m381
  m264 --> m381
  m265 --> m381
  m266 --> m381
  m267 --> m381
  m268 --> m381
  m269 --> m381
  m270 --> m381
  m271 --> m381
  m272 --> m381
  m273 --> m381
  m274 --> m381
  m275 --> m381
  m276 --> m381
  m277 --> m381
  m278 --> m381
  m279 --> m381
  m280 --> m381
  m281 --> m381
  m282 --> m381
  m283 --> m381
  m284 --> m381
  m285 --> m381
  m286 --> m381
  m287 --> m381
  m288 --> m381
  m289 --> m381
  m290 --> m381
  m291 --> m381
  m292 --> m381
  m293 --> m381
  m294 --> m381
  m295 --> m381
  m296 --> m381
  m297 --> m381
  m298 --> m381
  m299 --> m381
  m301 --> m381
  m302 --> m381
  m303 --> m381
  m304 --> m381
  m305 --> m381
  m306 --> m381
  m307 --> m381
  m308 --> m381
  m309 --> m381
  m310 --> m381
  m312 --> m381
  m313 --> m381
  m314 --> m381
  m315 --> m381
  m316 --> m381
  m317 --> m381
  m318 --> m381
  m319 --> m381
  m320 --> m381
  m321 --> m381
  m322 --> m381
  m323 --> m381
  m324 --> m381
  m325 --> m381
  m326 --> m381
  m327 --> m381
  m328 --> m381
  m329 --> m381
  m330 --> m381
  m331 --> m381
  m332 --> m381
  m333 --> m381
  m334 --> m381
  m335 --> m381
  m336 --> m381
  m337 --> m381
  m338 --> m381
  m355 --> m381
  m66 --> m381
  m92 --> m381
  m93 --> m381
  m360 --> m381
  m347 --> m381
  m348 --> m381
  m350 --> m381
  m18 --> m382
  m20 --> m382
  m380 --> m382
  m381 --> m382
```
