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
    m342["ITA.S66.ResourceAdjustments"]
    m343["ITA.S66.ResourcePoolRules"]
    m344["ITA.S127.CreditRules"]
    m345["ITA.S53.ForgivenBaseCarryover"]
    m346["ITA.S218_2.BranchInterestTax"]
    m347["ITA.S212_3.DumpingRules"]
    m348["ITA.S18.StraddleLosses"]
    m349["ITA.S18.PrepaidInterest"]
    m350["ITA.S85_1.ForeignShareExchange"]
    m351["ITA.S128_1.CorporateImmigration"]
    m352["ITA.S18.ThinCapAttribution"]
    m353["ITA.S111.LossRules"]
    m354["ITA.S183_3.RepurchaseTax"]
    m355["ITA.S123_6.BankSurtax"]
    m356["ITA.S127_48.HydrogenRules"]
    m357["ITA.S127_491.ElectricityRules"]
    m358["ITA.S127_45.TechnologyRules"]
    m359["ITA.S127_44.CcusRules"]
    m360["ITA.S127_49.ManufacturingRules"]
    m361["ITA.S91.FapiTiming"]
    m362["ITA.S90.AffiliateDistributions"]
    m363["ITA.S126.ForeignTaxRestrictions"]
    m364["ITA.S10_1.DerivativesMarkToMarket"]
    m365["ITA.S212.WithholdingRest"]
    m366["ITA.S135.PatronageRules"]
    m367["ITA.S130_1.MortgageInvestment"]
    m368["ITA.S66.ExplorationRules"]
    m369["ITA.S142_7.ForeignBankBranch"]
    m370["ITA.S211_6.EnvironmentalTrust"]
    m371["ITA.S27_1.EmissionsAllowances"]
    m372["ITA.S138.InsuranceTransfers"]
    m373["ITA.S138.MultinationalInsurers"]
    m374["ITA.S138.TransitionContinuity"]
    m375["ITA.S131.FundSwitches"]
    m376["ITA.S3.CorporateYear"]
    m377["ITA.S50.BadDebtPersonalUse"]
    m378["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m379["Lemmas.SuperficialLoss"]
    m380["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m381["Transactions.SpouseRepurchase"]
    m382["Transactions.SiblingAndLateRepurchase"]
    m383["Transactions.TfsaContribution"]
    m384["Transactions.HoldcoRepurchase"]
    m385["Transactions.Crystallization"]
    m386["Transactions.SaleThroughHoldco"]
    m387["Transactions.PostMortemPipeline"]
    m388["Transactions.EstateFreeze"]
    m389["Transactions.DonatingShares"]
    m390["Transactions.InvestmentIncomeIntegration"]
    m391["Transactions.EligibleDesignation"]
    m392["Transactions.CrystallizationMinimumTax"]
    m393["Transactions.DebtSwap"]
    m394["Transactions.AttendantCare"]
    m395["Transactions.PensionSplit"]
    m396["Transactions.SalaryOrDividend"]
    m397["Transactions.SupportArrears"]
    m398["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m399["Blueprints.SuperficialLoss"]
    m400["Blueprints.SpouseRepurchase"]
    m401["Blueprints.SiblingAndLateRepurchase"]
    m402["Blueprints.TfsaContribution"]
    m403["Blueprints.HoldcoRepurchase"]
    m404["Blueprints.Crystallization"]
    m405["Blueprints.SaleThroughHoldco"]
    m406["Blueprints.PostMortemPipeline"]
    m407["Blueprints.EstateFreeze"]
    m408["Blueprints.DonatingShares"]
    m409["Blueprints.InvestmentIncomeIntegration"]
    m410["Blueprints.EligibleDesignation"]
    m411["Blueprints.CrystallizationMinimumTax"]
    m412["Blueprints.DebtSwap"]
    m413["Blueprints.AttendantCare"]
    m414["Blueprints.PensionSplit"]
    m415["Blueprints.SalaryOrDividend"]
    m416["Blueprints.SupportArrears"]
    m417["Blueprints.SisterCompanyRepurchase"]
    m418["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m419["Graphs.All"]
  end
  subgraph Root["Root"]
    m420["Canteen"]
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
  m2 --> m342
  m4 --> m342
  m2 --> m343
  m4 --> m343
  m2 --> m344
  m4 --> m344
  m2 --> m345
  m4 --> m345
  m2 --> m346
  m4 --> m346
  m2 --> m347
  m4 --> m347
  m2 --> m348
  m4 --> m348
  m2 --> m349
  m4 --> m349
  m2 --> m350
  m4 --> m350
  m2 --> m351
  m4 --> m351
  m2 --> m352
  m4 --> m352
  m2 --> m353
  m4 --> m353
  m2 --> m354
  m4 --> m354
  m2 --> m355
  m4 --> m355
  m234 --> m356
  m236 --> m357
  m2 --> m358
  m4 --> m358
  m235 --> m359
  m2 --> m360
  m4 --> m360
  m2 --> m361
  m4 --> m361
  m2 --> m362
  m4 --> m362
  m2 --> m363
  m4 --> m363
  m2 --> m364
  m4 --> m364
  m2 --> m365
  m4 --> m365
  m2 --> m366
  m4 --> m366
  m2 --> m367
  m4 --> m367
  m2 --> m368
  m4 --> m368
  m50 --> m369
  m142 --> m369
  m2 --> m370
  m4 --> m370
  m1 --> m370
  m2 --> m371
  m4 --> m371
  m50 --> m372
  m2 --> m373
  m10 --> m373
  m1 --> m373
  m282 --> m374
  m2 --> m375
  m10 --> m375
  m1 --> m375
  m43 --> m376
  m44 --> m376
  m56 --> m376
  m106 --> m376
  m97 --> m376
  m107 --> m376
  m99 --> m376
  m59 --> m376
  m12 --> m377
  m10 --> m377
  m2 --> m377
  m23 --> m378
  m23 --> m379
  m37 --> m380
  m24 --> m381
  m379 --> m381
  m27 --> m381
  m28 --> m381
  m24 --> m382
  m28 --> m382
  m379 --> m382
  m36 --> m383
  m28 --> m383
  m36 --> m384
  m27 --> m384
  m29 --> m384
  m51 --> m385
  m52 --> m385
  m55 --> m385
  m27 --> m385
  m56 --> m386
  m59 --> m386
  m47 --> m387
  m51 --> m387
  m55 --> m387
  m60 --> m388
  m95 --> m388
  m100 --> m389
  m91 --> m390
  m97 --> m390
  m91 --> m391
  m99 --> m391
  m100 --> m392
  m100 --> m393
  m27 --> m393
  m100 --> m394
  m100 --> m395
  m100 --> m396
  m96 --> m396
  m100 --> m397
  m37 --> m398
  m29 --> m398
  m16 --> m399
  m379 --> m399
  m26 --> m399
  m27 --> m399
  m28 --> m399
  m31 --> m399
  m46 --> m399
  m47 --> m399
  m49 --> m399
  m53 --> m399
  m58 --> m399
  m60 --> m399
  m61 --> m399
  m62 --> m399
  m63 --> m399
  m64 --> m399
  m66 --> m399
  m67 --> m399
  m92 --> m399
  m93 --> m399
  m94 --> m399
  m95 --> m399
  m98 --> m399
  m100 --> m399
  m101 --> m399
  m102 --> m399
  m103 --> m399
  m104 --> m399
  m105 --> m399
  m108 --> m399
  m109 --> m399
  m110 --> m399
  m111 --> m399
  m112 --> m399
  m113 --> m399
  m114 --> m399
  m115 --> m399
  m116 --> m399
  m118 --> m399
  m120 --> m399
  m121 --> m399
  m122 --> m399
  m123 --> m399
  m124 --> m399
  m125 --> m399
  m126 --> m399
  m127 --> m399
  m128 --> m399
  m129 --> m399
  m130 --> m399
  m131 --> m399
  m132 --> m399
  m133 --> m399
  m134 --> m399
  m135 --> m399
  m136 --> m399
  m139 --> m399
  m140 --> m399
  m141 --> m399
  m143 --> m399
  m144 --> m399
  m145 --> m399
  m146 --> m399
  m147 --> m399
  m148 --> m399
  m149 --> m399
  m150 --> m399
  m151 --> m399
  m152 --> m399
  m153 --> m399
  m154 --> m399
  m155 --> m399
  m156 --> m399
  m157 --> m399
  m158 --> m399
  m159 --> m399
  m160 --> m399
  m161 --> m399
  m162 --> m399
  m163 --> m399
  m164 --> m399
  m165 --> m399
  m166 --> m399
  m167 --> m399
  m168 --> m399
  m169 --> m399
  m171 --> m399
  m172 --> m399
  m173 --> m399
  m174 --> m399
  m175 --> m399
  m176 --> m399
  m178 --> m399
  m179 --> m399
  m180 --> m399
  m181 --> m399
  m182 --> m399
  m183 --> m399
  m184 --> m399
  m185 --> m399
  m186 --> m399
  m187 --> m399
  m188 --> m399
  m190 --> m399
  m191 --> m399
  m192 --> m399
  m193 --> m399
  m194 --> m399
  m195 --> m399
  m196 --> m399
  m197 --> m399
  m198 --> m399
  m200 --> m399
  m201 --> m399
  m202 --> m399
  m203 --> m399
  m204 --> m399
  m205 --> m399
  m207 --> m399
  m209 --> m399
  m211 --> m399
  m212 --> m399
  m213 --> m399
  m214 --> m399
  m215 --> m399
  m216 --> m399
  m217 --> m399
  m218 --> m399
  m219 --> m399
  m220 --> m399
  m221 --> m399
  m222 --> m399
  m223 --> m399
  m224 --> m399
  m225 --> m399
  m226 --> m399
  m227 --> m399
  m228 --> m399
  m229 --> m399
  m230 --> m399
  m231 --> m399
  m232 --> m399
  m233 --> m399
  m237 --> m399
  m238 --> m399
  m239 --> m399
  m240 --> m399
  m241 --> m399
  m242 --> m399
  m243 --> m399
  m244 --> m399
  m245 --> m399
  m246 --> m399
  m247 --> m399
  m248 --> m399
  m249 --> m399
  m250 --> m399
  m251 --> m399
  m252 --> m399
  m253 --> m399
  m254 --> m399
  m255 --> m399
  m256 --> m399
  m257 --> m399
  m258 --> m399
  m259 --> m399
  m260 --> m399
  m261 --> m399
  m262 --> m399
  m263 --> m399
  m264 --> m399
  m265 --> m399
  m266 --> m399
  m267 --> m399
  m268 --> m399
  m269 --> m399
  m270 --> m399
  m271 --> m399
  m272 --> m399
  m273 --> m399
  m274 --> m399
  m275 --> m399
  m276 --> m399
  m277 --> m399
  m278 --> m399
  m279 --> m399
  m280 --> m399
  m281 --> m399
  m283 --> m399
  m284 --> m399
  m285 --> m399
  m286 --> m399
  m287 --> m399
  m288 --> m399
  m289 --> m399
  m290 --> m399
  m291 --> m399
  m292 --> m399
  m293 --> m399
  m294 --> m399
  m295 --> m399
  m296 --> m399
  m297 --> m399
  m298 --> m399
  m299 --> m399
  m301 --> m399
  m302 --> m399
  m303 --> m399
  m304 --> m399
  m305 --> m399
  m306 --> m399
  m307 --> m399
  m308 --> m399
  m309 --> m399
  m310 --> m399
  m312 --> m399
  m313 --> m399
  m314 --> m399
  m315 --> m399
  m316 --> m399
  m317 --> m399
  m318 --> m399
  m319 --> m399
  m320 --> m399
  m321 --> m399
  m322 --> m399
  m323 --> m399
  m324 --> m399
  m325 --> m399
  m326 --> m399
  m327 --> m399
  m328 --> m399
  m329 --> m399
  m330 --> m399
  m331 --> m399
  m332 --> m399
  m333 --> m399
  m334 --> m399
  m335 --> m399
  m336 --> m399
  m337 --> m399
  m338 --> m399
  m339 --> m399
  m340 --> m399
  m341 --> m399
  m342 --> m399
  m343 --> m399
  m344 --> m399
  m345 --> m399
  m346 --> m399
  m347 --> m399
  m348 --> m399
  m349 --> m399
  m350 --> m399
  m351 --> m399
  m352 --> m399
  m353 --> m399
  m354 --> m399
  m355 --> m399
  m356 --> m399
  m357 --> m399
  m358 --> m399
  m359 --> m399
  m360 --> m399
  m361 --> m399
  m362 --> m399
  m363 --> m399
  m364 --> m399
  m365 --> m399
  m366 --> m399
  m367 --> m399
  m368 --> m399
  m369 --> m399
  m370 --> m399
  m371 --> m399
  m372 --> m399
  m373 --> m399
  m374 --> m399
  m375 --> m399
  m137 --> m399
  m138 --> m399
  m376 --> m399
  m377 --> m399
  m380 --> m399
  m16 --> m400
  m381 --> m400
  m25 --> m400
  m378 --> m400
  m42 --> m400
  m16 --> m401
  m17 --> m401
  m382 --> m401
  m378 --> m401
  m16 --> m402
  m17 --> m402
  m383 --> m402
  m378 --> m402
  m16 --> m403
  m384 --> m403
  m378 --> m403
  m16 --> m404
  m385 --> m404
  m16 --> m405
  m386 --> m405
  m16 --> m406
  m387 --> m406
  m16 --> m407
  m388 --> m407
  m16 --> m408
  m389 --> m408
  m16 --> m409
  m390 --> m409
  m16 --> m410
  m391 --> m410
  m16 --> m411
  m392 --> m411
  m16 --> m412
  m393 --> m412
  m16 --> m413
  m394 --> m413
  m16 --> m414
  m395 --> m414
  m16 --> m415
  m396 --> m415
  m16 --> m416
  m397 --> m416
  m16 --> m417
  m398 --> m417
  m399 --> m418
  m400 --> m418
  m401 --> m418
  m402 --> m418
  m403 --> m418
  m417 --> m418
  m404 --> m418
  m405 --> m418
  m406 --> m418
  m407 --> m418
  m408 --> m418
  m409 --> m418
  m410 --> m418
  m411 --> m418
  m412 --> m418
  m413 --> m418
  m414 --> m418
  m415 --> m418
  m416 --> m418
  m22 --> m419
  m21 --> m419
  m378 --> m419
  m26 --> m419
  m381 --> m419
  m382 --> m419
  m383 --> m419
  m384 --> m419
  m31 --> m419
  m377 --> m419
  m46 --> m419
  m47 --> m419
  m49 --> m419
  m53 --> m419
  m61 --> m419
  m63 --> m419
  m98 --> m419
  m101 --> m419
  m102 --> m419
  m103 --> m419
  m104 --> m419
  m105 --> m419
  m108 --> m419
  m109 --> m419
  m110 --> m419
  m111 --> m419
  m112 --> m419
  m113 --> m419
  m114 --> m419
  m115 --> m419
  m116 --> m419
  m118 --> m419
  m120 --> m419
  m121 --> m419
  m122 --> m419
  m123 --> m419
  m124 --> m419
  m125 --> m419
  m126 --> m419
  m127 --> m419
  m128 --> m419
  m129 --> m419
  m130 --> m419
  m131 --> m419
  m132 --> m419
  m133 --> m419
  m134 --> m419
  m135 --> m419
  m136 --> m419
  m137 --> m419
  m138 --> m419
  m139 --> m419
  m140 --> m419
  m141 --> m419
  m143 --> m419
  m144 --> m419
  m145 --> m419
  m146 --> m419
  m147 --> m419
  m148 --> m419
  m149 --> m419
  m150 --> m419
  m151 --> m419
  m152 --> m419
  m153 --> m419
  m154 --> m419
  m155 --> m419
  m156 --> m419
  m157 --> m419
  m158 --> m419
  m159 --> m419
  m160 --> m419
  m161 --> m419
  m162 --> m419
  m163 --> m419
  m164 --> m419
  m165 --> m419
  m166 --> m419
  m167 --> m419
  m168 --> m419
  m169 --> m419
  m171 --> m419
  m172 --> m419
  m173 --> m419
  m174 --> m419
  m175 --> m419
  m176 --> m419
  m178 --> m419
  m179 --> m419
  m180 --> m419
  m181 --> m419
  m182 --> m419
  m183 --> m419
  m184 --> m419
  m185 --> m419
  m186 --> m419
  m187 --> m419
  m188 --> m419
  m190 --> m419
  m191 --> m419
  m192 --> m419
  m193 --> m419
  m194 --> m419
  m195 --> m419
  m196 --> m419
  m197 --> m419
  m198 --> m419
  m200 --> m419
  m201 --> m419
  m202 --> m419
  m203 --> m419
  m204 --> m419
  m205 --> m419
  m207 --> m419
  m209 --> m419
  m211 --> m419
  m212 --> m419
  m213 --> m419
  m214 --> m419
  m215 --> m419
  m216 --> m419
  m217 --> m419
  m218 --> m419
  m219 --> m419
  m220 --> m419
  m221 --> m419
  m222 --> m419
  m223 --> m419
  m224 --> m419
  m225 --> m419
  m226 --> m419
  m227 --> m419
  m228 --> m419
  m229 --> m419
  m230 --> m419
  m231 --> m419
  m232 --> m419
  m233 --> m419
  m237 --> m419
  m238 --> m419
  m239 --> m419
  m240 --> m419
  m241 --> m419
  m242 --> m419
  m243 --> m419
  m244 --> m419
  m245 --> m419
  m246 --> m419
  m247 --> m419
  m248 --> m419
  m249 --> m419
  m250 --> m419
  m251 --> m419
  m252 --> m419
  m253 --> m419
  m254 --> m419
  m255 --> m419
  m256 --> m419
  m257 --> m419
  m258 --> m419
  m259 --> m419
  m260 --> m419
  m261 --> m419
  m262 --> m419
  m263 --> m419
  m264 --> m419
  m265 --> m419
  m266 --> m419
  m267 --> m419
  m268 --> m419
  m269 --> m419
  m270 --> m419
  m271 --> m419
  m272 --> m419
  m273 --> m419
  m274 --> m419
  m275 --> m419
  m276 --> m419
  m277 --> m419
  m278 --> m419
  m279 --> m419
  m280 --> m419
  m281 --> m419
  m283 --> m419
  m284 --> m419
  m285 --> m419
  m286 --> m419
  m287 --> m419
  m288 --> m419
  m289 --> m419
  m290 --> m419
  m291 --> m419
  m292 --> m419
  m293 --> m419
  m294 --> m419
  m295 --> m419
  m296 --> m419
  m297 --> m419
  m298 --> m419
  m299 --> m419
  m301 --> m419
  m302 --> m419
  m303 --> m419
  m304 --> m419
  m305 --> m419
  m306 --> m419
  m307 --> m419
  m308 --> m419
  m309 --> m419
  m310 --> m419
  m312 --> m419
  m313 --> m419
  m314 --> m419
  m315 --> m419
  m316 --> m419
  m317 --> m419
  m318 --> m419
  m319 --> m419
  m320 --> m419
  m321 --> m419
  m322 --> m419
  m323 --> m419
  m324 --> m419
  m325 --> m419
  m326 --> m419
  m327 --> m419
  m328 --> m419
  m329 --> m419
  m330 --> m419
  m331 --> m419
  m332 --> m419
  m333 --> m419
  m334 --> m419
  m335 --> m419
  m336 --> m419
  m337 --> m419
  m338 --> m419
  m339 --> m419
  m340 --> m419
  m341 --> m419
  m342 --> m419
  m343 --> m419
  m344 --> m419
  m345 --> m419
  m346 --> m419
  m347 --> m419
  m348 --> m419
  m349 --> m419
  m350 --> m419
  m351 --> m419
  m352 --> m419
  m353 --> m419
  m354 --> m419
  m355 --> m419
  m356 --> m419
  m357 --> m419
  m358 --> m419
  m359 --> m419
  m360 --> m419
  m361 --> m419
  m362 --> m419
  m363 --> m419
  m364 --> m419
  m365 --> m419
  m366 --> m419
  m367 --> m419
  m368 --> m419
  m369 --> m419
  m370 --> m419
  m371 --> m419
  m372 --> m419
  m373 --> m419
  m374 --> m419
  m375 --> m419
  m376 --> m419
  m393 --> m419
  m66 --> m419
  m92 --> m419
  m93 --> m419
  m398 --> m419
  m385 --> m419
  m386 --> m419
  m388 --> m419
  m18 --> m420
  m20 --> m420
  m418 --> m420
  m419 --> m420
```
