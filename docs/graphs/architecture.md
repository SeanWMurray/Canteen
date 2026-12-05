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
    m369["ITA.S3.CorporateYear"]
    m370["ITA.S50.BadDebtPersonalUse"]
    m371["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m372["Lemmas.SuperficialLoss"]
    m373["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m374["Transactions.SpouseRepurchase"]
    m375["Transactions.SiblingAndLateRepurchase"]
    m376["Transactions.TfsaContribution"]
    m377["Transactions.HoldcoRepurchase"]
    m378["Transactions.Crystallization"]
    m379["Transactions.SaleThroughHoldco"]
    m380["Transactions.PostMortemPipeline"]
    m381["Transactions.EstateFreeze"]
    m382["Transactions.DonatingShares"]
    m383["Transactions.InvestmentIncomeIntegration"]
    m384["Transactions.EligibleDesignation"]
    m385["Transactions.CrystallizationMinimumTax"]
    m386["Transactions.DebtSwap"]
    m387["Transactions.AttendantCare"]
    m388["Transactions.PensionSplit"]
    m389["Transactions.SalaryOrDividend"]
    m390["Transactions.SupportArrears"]
    m391["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m392["Blueprints.SuperficialLoss"]
    m393["Blueprints.SpouseRepurchase"]
    m394["Blueprints.SiblingAndLateRepurchase"]
    m395["Blueprints.TfsaContribution"]
    m396["Blueprints.HoldcoRepurchase"]
    m397["Blueprints.Crystallization"]
    m398["Blueprints.SaleThroughHoldco"]
    m399["Blueprints.PostMortemPipeline"]
    m400["Blueprints.EstateFreeze"]
    m401["Blueprints.DonatingShares"]
    m402["Blueprints.InvestmentIncomeIntegration"]
    m403["Blueprints.EligibleDesignation"]
    m404["Blueprints.CrystallizationMinimumTax"]
    m405["Blueprints.DebtSwap"]
    m406["Blueprints.AttendantCare"]
    m407["Blueprints.PensionSplit"]
    m408["Blueprints.SalaryOrDividend"]
    m409["Blueprints.SupportArrears"]
    m410["Blueprints.SisterCompanyRepurchase"]
    m411["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m412["Graphs.All"]
  end
  subgraph Root["Root"]
    m413["Canteen"]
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
  m43 --> m369
  m44 --> m369
  m56 --> m369
  m106 --> m369
  m97 --> m369
  m107 --> m369
  m99 --> m369
  m59 --> m369
  m12 --> m370
  m10 --> m370
  m2 --> m370
  m23 --> m371
  m23 --> m372
  m37 --> m373
  m24 --> m374
  m372 --> m374
  m27 --> m374
  m28 --> m374
  m24 --> m375
  m28 --> m375
  m372 --> m375
  m36 --> m376
  m28 --> m376
  m36 --> m377
  m27 --> m377
  m29 --> m377
  m51 --> m378
  m52 --> m378
  m55 --> m378
  m27 --> m378
  m56 --> m379
  m59 --> m379
  m47 --> m380
  m51 --> m380
  m55 --> m380
  m60 --> m381
  m95 --> m381
  m100 --> m382
  m91 --> m383
  m97 --> m383
  m91 --> m384
  m99 --> m384
  m100 --> m385
  m100 --> m386
  m27 --> m386
  m100 --> m387
  m100 --> m388
  m100 --> m389
  m96 --> m389
  m100 --> m390
  m37 --> m391
  m29 --> m391
  m16 --> m392
  m372 --> m392
  m26 --> m392
  m27 --> m392
  m28 --> m392
  m31 --> m392
  m46 --> m392
  m47 --> m392
  m49 --> m392
  m53 --> m392
  m58 --> m392
  m60 --> m392
  m61 --> m392
  m62 --> m392
  m63 --> m392
  m64 --> m392
  m66 --> m392
  m67 --> m392
  m92 --> m392
  m93 --> m392
  m94 --> m392
  m95 --> m392
  m98 --> m392
  m100 --> m392
  m101 --> m392
  m102 --> m392
  m103 --> m392
  m104 --> m392
  m105 --> m392
  m108 --> m392
  m109 --> m392
  m110 --> m392
  m111 --> m392
  m112 --> m392
  m113 --> m392
  m114 --> m392
  m115 --> m392
  m116 --> m392
  m118 --> m392
  m120 --> m392
  m121 --> m392
  m122 --> m392
  m123 --> m392
  m124 --> m392
  m125 --> m392
  m126 --> m392
  m127 --> m392
  m128 --> m392
  m129 --> m392
  m130 --> m392
  m131 --> m392
  m132 --> m392
  m133 --> m392
  m134 --> m392
  m135 --> m392
  m136 --> m392
  m139 --> m392
  m140 --> m392
  m141 --> m392
  m142 --> m392
  m143 --> m392
  m144 --> m392
  m145 --> m392
  m146 --> m392
  m147 --> m392
  m148 --> m392
  m149 --> m392
  m150 --> m392
  m151 --> m392
  m152 --> m392
  m153 --> m392
  m154 --> m392
  m155 --> m392
  m156 --> m392
  m157 --> m392
  m158 --> m392
  m159 --> m392
  m160 --> m392
  m161 --> m392
  m162 --> m392
  m163 --> m392
  m164 --> m392
  m165 --> m392
  m166 --> m392
  m167 --> m392
  m168 --> m392
  m169 --> m392
  m171 --> m392
  m172 --> m392
  m173 --> m392
  m174 --> m392
  m175 --> m392
  m176 --> m392
  m178 --> m392
  m179 --> m392
  m180 --> m392
  m181 --> m392
  m182 --> m392
  m183 --> m392
  m184 --> m392
  m185 --> m392
  m186 --> m392
  m187 --> m392
  m188 --> m392
  m190 --> m392
  m191 --> m392
  m192 --> m392
  m193 --> m392
  m194 --> m392
  m195 --> m392
  m196 --> m392
  m197 --> m392
  m198 --> m392
  m200 --> m392
  m201 --> m392
  m202 --> m392
  m203 --> m392
  m204 --> m392
  m205 --> m392
  m207 --> m392
  m209 --> m392
  m211 --> m392
  m212 --> m392
  m213 --> m392
  m214 --> m392
  m215 --> m392
  m216 --> m392
  m217 --> m392
  m218 --> m392
  m219 --> m392
  m220 --> m392
  m221 --> m392
  m222 --> m392
  m223 --> m392
  m224 --> m392
  m225 --> m392
  m226 --> m392
  m227 --> m392
  m228 --> m392
  m229 --> m392
  m230 --> m392
  m231 --> m392
  m232 --> m392
  m233 --> m392
  m237 --> m392
  m238 --> m392
  m239 --> m392
  m240 --> m392
  m241 --> m392
  m242 --> m392
  m243 --> m392
  m244 --> m392
  m245 --> m392
  m246 --> m392
  m247 --> m392
  m248 --> m392
  m249 --> m392
  m250 --> m392
  m251 --> m392
  m252 --> m392
  m253 --> m392
  m254 --> m392
  m255 --> m392
  m256 --> m392
  m257 --> m392
  m258 --> m392
  m259 --> m392
  m260 --> m392
  m261 --> m392
  m262 --> m392
  m263 --> m392
  m264 --> m392
  m265 --> m392
  m266 --> m392
  m267 --> m392
  m268 --> m392
  m269 --> m392
  m270 --> m392
  m271 --> m392
  m272 --> m392
  m273 --> m392
  m274 --> m392
  m275 --> m392
  m276 --> m392
  m277 --> m392
  m278 --> m392
  m279 --> m392
  m280 --> m392
  m281 --> m392
  m282 --> m392
  m283 --> m392
  m284 --> m392
  m285 --> m392
  m286 --> m392
  m287 --> m392
  m288 --> m392
  m289 --> m392
  m290 --> m392
  m291 --> m392
  m292 --> m392
  m293 --> m392
  m294 --> m392
  m295 --> m392
  m296 --> m392
  m297 --> m392
  m298 --> m392
  m299 --> m392
  m301 --> m392
  m302 --> m392
  m303 --> m392
  m304 --> m392
  m305 --> m392
  m306 --> m392
  m307 --> m392
  m308 --> m392
  m309 --> m392
  m310 --> m392
  m312 --> m392
  m313 --> m392
  m314 --> m392
  m315 --> m392
  m316 --> m392
  m317 --> m392
  m318 --> m392
  m319 --> m392
  m320 --> m392
  m321 --> m392
  m322 --> m392
  m323 --> m392
  m324 --> m392
  m325 --> m392
  m326 --> m392
  m327 --> m392
  m328 --> m392
  m329 --> m392
  m330 --> m392
  m331 --> m392
  m332 --> m392
  m333 --> m392
  m334 --> m392
  m335 --> m392
  m336 --> m392
  m337 --> m392
  m338 --> m392
  m339 --> m392
  m340 --> m392
  m341 --> m392
  m342 --> m392
  m343 --> m392
  m344 --> m392
  m345 --> m392
  m346 --> m392
  m347 --> m392
  m348 --> m392
  m349 --> m392
  m350 --> m392
  m351 --> m392
  m352 --> m392
  m353 --> m392
  m354 --> m392
  m355 --> m392
  m356 --> m392
  m357 --> m392
  m358 --> m392
  m359 --> m392
  m360 --> m392
  m361 --> m392
  m362 --> m392
  m363 --> m392
  m364 --> m392
  m365 --> m392
  m366 --> m392
  m367 --> m392
  m368 --> m392
  m137 --> m392
  m138 --> m392
  m369 --> m392
  m370 --> m392
  m373 --> m392
  m16 --> m393
  m374 --> m393
  m25 --> m393
  m371 --> m393
  m42 --> m393
  m16 --> m394
  m17 --> m394
  m375 --> m394
  m371 --> m394
  m16 --> m395
  m17 --> m395
  m376 --> m395
  m371 --> m395
  m16 --> m396
  m377 --> m396
  m371 --> m396
  m16 --> m397
  m378 --> m397
  m16 --> m398
  m379 --> m398
  m16 --> m399
  m380 --> m399
  m16 --> m400
  m381 --> m400
  m16 --> m401
  m382 --> m401
  m16 --> m402
  m383 --> m402
  m16 --> m403
  m384 --> m403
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
  m392 --> m411
  m393 --> m411
  m394 --> m411
  m395 --> m411
  m396 --> m411
  m410 --> m411
  m397 --> m411
  m398 --> m411
  m399 --> m411
  m400 --> m411
  m401 --> m411
  m402 --> m411
  m403 --> m411
  m404 --> m411
  m405 --> m411
  m406 --> m411
  m407 --> m411
  m408 --> m411
  m409 --> m411
  m22 --> m412
  m21 --> m412
  m371 --> m412
  m26 --> m412
  m374 --> m412
  m375 --> m412
  m376 --> m412
  m377 --> m412
  m31 --> m412
  m370 --> m412
  m46 --> m412
  m47 --> m412
  m49 --> m412
  m53 --> m412
  m61 --> m412
  m63 --> m412
  m98 --> m412
  m101 --> m412
  m102 --> m412
  m103 --> m412
  m104 --> m412
  m105 --> m412
  m108 --> m412
  m109 --> m412
  m110 --> m412
  m111 --> m412
  m112 --> m412
  m113 --> m412
  m114 --> m412
  m115 --> m412
  m116 --> m412
  m118 --> m412
  m120 --> m412
  m121 --> m412
  m122 --> m412
  m123 --> m412
  m124 --> m412
  m125 --> m412
  m126 --> m412
  m127 --> m412
  m128 --> m412
  m129 --> m412
  m130 --> m412
  m131 --> m412
  m132 --> m412
  m133 --> m412
  m134 --> m412
  m135 --> m412
  m136 --> m412
  m137 --> m412
  m138 --> m412
  m139 --> m412
  m140 --> m412
  m141 --> m412
  m142 --> m412
  m143 --> m412
  m144 --> m412
  m145 --> m412
  m146 --> m412
  m147 --> m412
  m148 --> m412
  m149 --> m412
  m150 --> m412
  m151 --> m412
  m152 --> m412
  m153 --> m412
  m154 --> m412
  m155 --> m412
  m156 --> m412
  m157 --> m412
  m158 --> m412
  m159 --> m412
  m160 --> m412
  m161 --> m412
  m162 --> m412
  m163 --> m412
  m164 --> m412
  m165 --> m412
  m166 --> m412
  m167 --> m412
  m168 --> m412
  m169 --> m412
  m171 --> m412
  m172 --> m412
  m173 --> m412
  m174 --> m412
  m175 --> m412
  m176 --> m412
  m178 --> m412
  m179 --> m412
  m180 --> m412
  m181 --> m412
  m182 --> m412
  m183 --> m412
  m184 --> m412
  m185 --> m412
  m186 --> m412
  m187 --> m412
  m188 --> m412
  m190 --> m412
  m191 --> m412
  m192 --> m412
  m193 --> m412
  m194 --> m412
  m195 --> m412
  m196 --> m412
  m197 --> m412
  m198 --> m412
  m200 --> m412
  m201 --> m412
  m202 --> m412
  m203 --> m412
  m204 --> m412
  m205 --> m412
  m207 --> m412
  m209 --> m412
  m211 --> m412
  m212 --> m412
  m213 --> m412
  m214 --> m412
  m215 --> m412
  m216 --> m412
  m217 --> m412
  m218 --> m412
  m219 --> m412
  m220 --> m412
  m221 --> m412
  m222 --> m412
  m223 --> m412
  m224 --> m412
  m225 --> m412
  m226 --> m412
  m227 --> m412
  m228 --> m412
  m229 --> m412
  m230 --> m412
  m231 --> m412
  m232 --> m412
  m233 --> m412
  m237 --> m412
  m238 --> m412
  m239 --> m412
  m240 --> m412
  m241 --> m412
  m242 --> m412
  m243 --> m412
  m244 --> m412
  m245 --> m412
  m246 --> m412
  m247 --> m412
  m248 --> m412
  m249 --> m412
  m250 --> m412
  m251 --> m412
  m252 --> m412
  m253 --> m412
  m254 --> m412
  m255 --> m412
  m256 --> m412
  m257 --> m412
  m258 --> m412
  m259 --> m412
  m260 --> m412
  m261 --> m412
  m262 --> m412
  m263 --> m412
  m264 --> m412
  m265 --> m412
  m266 --> m412
  m267 --> m412
  m268 --> m412
  m269 --> m412
  m270 --> m412
  m271 --> m412
  m272 --> m412
  m273 --> m412
  m274 --> m412
  m275 --> m412
  m276 --> m412
  m277 --> m412
  m278 --> m412
  m279 --> m412
  m280 --> m412
  m281 --> m412
  m282 --> m412
  m283 --> m412
  m284 --> m412
  m285 --> m412
  m286 --> m412
  m287 --> m412
  m288 --> m412
  m289 --> m412
  m290 --> m412
  m291 --> m412
  m292 --> m412
  m293 --> m412
  m294 --> m412
  m295 --> m412
  m296 --> m412
  m297 --> m412
  m298 --> m412
  m299 --> m412
  m301 --> m412
  m302 --> m412
  m303 --> m412
  m304 --> m412
  m305 --> m412
  m306 --> m412
  m307 --> m412
  m308 --> m412
  m309 --> m412
  m310 --> m412
  m312 --> m412
  m313 --> m412
  m314 --> m412
  m315 --> m412
  m316 --> m412
  m317 --> m412
  m318 --> m412
  m319 --> m412
  m320 --> m412
  m321 --> m412
  m322 --> m412
  m323 --> m412
  m324 --> m412
  m325 --> m412
  m326 --> m412
  m327 --> m412
  m328 --> m412
  m329 --> m412
  m330 --> m412
  m331 --> m412
  m332 --> m412
  m333 --> m412
  m334 --> m412
  m335 --> m412
  m336 --> m412
  m337 --> m412
  m338 --> m412
  m339 --> m412
  m340 --> m412
  m341 --> m412
  m342 --> m412
  m343 --> m412
  m344 --> m412
  m345 --> m412
  m346 --> m412
  m347 --> m412
  m348 --> m412
  m349 --> m412
  m350 --> m412
  m351 --> m412
  m352 --> m412
  m353 --> m412
  m354 --> m412
  m355 --> m412
  m356 --> m412
  m357 --> m412
  m358 --> m412
  m359 --> m412
  m360 --> m412
  m361 --> m412
  m362 --> m412
  m363 --> m412
  m364 --> m412
  m365 --> m412
  m366 --> m412
  m367 --> m412
  m368 --> m412
  m369 --> m412
  m386 --> m412
  m66 --> m412
  m92 --> m412
  m93 --> m412
  m391 --> m412
  m378 --> m412
  m379 --> m412
  m381 --> m412
  m18 --> m413
  m20 --> m413
  m411 --> m413
  m412 --> m413
```
