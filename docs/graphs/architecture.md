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
    m376["ITA.S93_4.ForeignAccrualBusinessIncome"]
    m377["ITA.S93_2.ForeignEntityShares"]
    m378["ITA.S209.CarvedOutIncome"]
    m379["ITA.S249.TaxationYear"]
    m380["ITA.S79.SurrenderDefinitions"]
    m381["ITA.S115_2.InvestmentServices"]
    m382["ITA.S19.Advertising"]
    m383["ITA.S80_1.ExpropriationAssets"]
    m384["ITA.S76.PaymentInKind"]
    m385["ITA.S67_7.DeniedOutlays"]
    m386["ITA.S9.BusinessIncome"]
    m387["ITA.S237_4.DisclosureFiling"]
    m388["ITA.S3.CorporateYear"]
    m389["ITA.S50.BadDebtPersonalUse"]
    m390["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m391["Lemmas.SuperficialLoss"]
    m392["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m393["Transactions.SpouseRepurchase"]
    m394["Transactions.SiblingAndLateRepurchase"]
    m395["Transactions.TfsaContribution"]
    m396["Transactions.HoldcoRepurchase"]
    m397["Transactions.Crystallization"]
    m398["Transactions.SaleThroughHoldco"]
    m399["Transactions.PostMortemPipeline"]
    m400["Transactions.EstateFreeze"]
    m401["Transactions.DonatingShares"]
    m402["Transactions.InvestmentIncomeIntegration"]
    m403["Transactions.EligibleDesignation"]
    m404["Transactions.CrystallizationMinimumTax"]
    m405["Transactions.DebtSwap"]
    m406["Transactions.AttendantCare"]
    m407["Transactions.PensionSplit"]
    m408["Transactions.SalaryOrDividend"]
    m409["Transactions.SupportArrears"]
    m410["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m411["Blueprints.SuperficialLoss"]
    m412["Blueprints.SpouseRepurchase"]
    m413["Blueprints.SiblingAndLateRepurchase"]
    m414["Blueprints.TfsaContribution"]
    m415["Blueprints.HoldcoRepurchase"]
    m416["Blueprints.Crystallization"]
    m417["Blueprints.SaleThroughHoldco"]
    m418["Blueprints.PostMortemPipeline"]
    m419["Blueprints.EstateFreeze"]
    m420["Blueprints.DonatingShares"]
    m421["Blueprints.InvestmentIncomeIntegration"]
    m422["Blueprints.EligibleDesignation"]
    m423["Blueprints.CrystallizationMinimumTax"]
    m424["Blueprints.DebtSwap"]
    m425["Blueprints.AttendantCare"]
    m426["Blueprints.PensionSplit"]
    m427["Blueprints.SalaryOrDividend"]
    m428["Blueprints.SupportArrears"]
    m429["Blueprints.SisterCompanyRepurchase"]
    m430["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m431["Graphs.All"]
  end
  subgraph Root["Root"]
    m432["Canteen"]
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
  m1 --> m376
  m206 --> m376
  m2 --> m377
  m4 --> m377
  m2 --> m378
  m10 --> m378
  m2 --> m379
  m4 --> m379
  m1 --> m379
  m2 --> m380
  m4 --> m380
  m2 --> m381
  m4 --> m381
  m2 --> m382
  m4 --> m382
  m2 --> m383
  m4 --> m383
  m2 --> m384
  m4 --> m384
  m2 --> m385
  m4 --> m385
  m2 --> m386
  m4 --> m386
  m2 --> m387
  m4 --> m387
  m43 --> m388
  m44 --> m388
  m56 --> m388
  m106 --> m388
  m97 --> m388
  m107 --> m388
  m99 --> m388
  m59 --> m388
  m12 --> m389
  m10 --> m389
  m2 --> m389
  m23 --> m390
  m23 --> m391
  m37 --> m392
  m24 --> m393
  m391 --> m393
  m27 --> m393
  m28 --> m393
  m24 --> m394
  m28 --> m394
  m391 --> m394
  m36 --> m395
  m28 --> m395
  m36 --> m396
  m27 --> m396
  m29 --> m396
  m51 --> m397
  m52 --> m397
  m55 --> m397
  m27 --> m397
  m56 --> m398
  m59 --> m398
  m47 --> m399
  m51 --> m399
  m55 --> m399
  m60 --> m400
  m95 --> m400
  m100 --> m401
  m91 --> m402
  m97 --> m402
  m91 --> m403
  m99 --> m403
  m100 --> m404
  m100 --> m405
  m27 --> m405
  m100 --> m406
  m100 --> m407
  m100 --> m408
  m96 --> m408
  m100 --> m409
  m37 --> m410
  m29 --> m410
  m16 --> m411
  m391 --> m411
  m26 --> m411
  m27 --> m411
  m28 --> m411
  m31 --> m411
  m46 --> m411
  m47 --> m411
  m49 --> m411
  m53 --> m411
  m58 --> m411
  m60 --> m411
  m61 --> m411
  m62 --> m411
  m63 --> m411
  m64 --> m411
  m66 --> m411
  m67 --> m411
  m92 --> m411
  m93 --> m411
  m94 --> m411
  m95 --> m411
  m98 --> m411
  m100 --> m411
  m101 --> m411
  m102 --> m411
  m103 --> m411
  m104 --> m411
  m105 --> m411
  m108 --> m411
  m109 --> m411
  m110 --> m411
  m111 --> m411
  m112 --> m411
  m113 --> m411
  m114 --> m411
  m115 --> m411
  m116 --> m411
  m118 --> m411
  m120 --> m411
  m121 --> m411
  m122 --> m411
  m123 --> m411
  m124 --> m411
  m125 --> m411
  m126 --> m411
  m127 --> m411
  m128 --> m411
  m129 --> m411
  m130 --> m411
  m131 --> m411
  m132 --> m411
  m133 --> m411
  m134 --> m411
  m135 --> m411
  m136 --> m411
  m139 --> m411
  m140 --> m411
  m141 --> m411
  m143 --> m411
  m144 --> m411
  m145 --> m411
  m146 --> m411
  m147 --> m411
  m148 --> m411
  m149 --> m411
  m150 --> m411
  m151 --> m411
  m152 --> m411
  m153 --> m411
  m154 --> m411
  m155 --> m411
  m156 --> m411
  m157 --> m411
  m158 --> m411
  m159 --> m411
  m160 --> m411
  m161 --> m411
  m162 --> m411
  m163 --> m411
  m164 --> m411
  m165 --> m411
  m166 --> m411
  m167 --> m411
  m168 --> m411
  m169 --> m411
  m171 --> m411
  m172 --> m411
  m173 --> m411
  m174 --> m411
  m175 --> m411
  m176 --> m411
  m178 --> m411
  m179 --> m411
  m180 --> m411
  m181 --> m411
  m182 --> m411
  m183 --> m411
  m184 --> m411
  m185 --> m411
  m186 --> m411
  m187 --> m411
  m188 --> m411
  m190 --> m411
  m191 --> m411
  m192 --> m411
  m193 --> m411
  m194 --> m411
  m195 --> m411
  m196 --> m411
  m197 --> m411
  m198 --> m411
  m200 --> m411
  m201 --> m411
  m202 --> m411
  m203 --> m411
  m204 --> m411
  m205 --> m411
  m207 --> m411
  m209 --> m411
  m211 --> m411
  m212 --> m411
  m213 --> m411
  m214 --> m411
  m215 --> m411
  m216 --> m411
  m217 --> m411
  m218 --> m411
  m219 --> m411
  m220 --> m411
  m221 --> m411
  m222 --> m411
  m223 --> m411
  m224 --> m411
  m225 --> m411
  m226 --> m411
  m227 --> m411
  m228 --> m411
  m229 --> m411
  m230 --> m411
  m231 --> m411
  m232 --> m411
  m233 --> m411
  m237 --> m411
  m238 --> m411
  m239 --> m411
  m240 --> m411
  m241 --> m411
  m242 --> m411
  m243 --> m411
  m244 --> m411
  m245 --> m411
  m246 --> m411
  m247 --> m411
  m248 --> m411
  m249 --> m411
  m250 --> m411
  m251 --> m411
  m252 --> m411
  m253 --> m411
  m254 --> m411
  m255 --> m411
  m256 --> m411
  m257 --> m411
  m258 --> m411
  m259 --> m411
  m260 --> m411
  m261 --> m411
  m262 --> m411
  m263 --> m411
  m264 --> m411
  m265 --> m411
  m266 --> m411
  m267 --> m411
  m268 --> m411
  m269 --> m411
  m270 --> m411
  m271 --> m411
  m272 --> m411
  m273 --> m411
  m274 --> m411
  m275 --> m411
  m276 --> m411
  m277 --> m411
  m278 --> m411
  m279 --> m411
  m280 --> m411
  m281 --> m411
  m283 --> m411
  m284 --> m411
  m285 --> m411
  m286 --> m411
  m287 --> m411
  m288 --> m411
  m289 --> m411
  m290 --> m411
  m291 --> m411
  m292 --> m411
  m293 --> m411
  m294 --> m411
  m295 --> m411
  m296 --> m411
  m297 --> m411
  m298 --> m411
  m299 --> m411
  m301 --> m411
  m302 --> m411
  m303 --> m411
  m304 --> m411
  m305 --> m411
  m306 --> m411
  m307 --> m411
  m308 --> m411
  m309 --> m411
  m310 --> m411
  m312 --> m411
  m313 --> m411
  m314 --> m411
  m315 --> m411
  m316 --> m411
  m317 --> m411
  m318 --> m411
  m319 --> m411
  m320 --> m411
  m321 --> m411
  m322 --> m411
  m323 --> m411
  m324 --> m411
  m325 --> m411
  m326 --> m411
  m327 --> m411
  m328 --> m411
  m329 --> m411
  m330 --> m411
  m331 --> m411
  m332 --> m411
  m333 --> m411
  m334 --> m411
  m335 --> m411
  m336 --> m411
  m337 --> m411
  m338 --> m411
  m339 --> m411
  m340 --> m411
  m341 --> m411
  m342 --> m411
  m343 --> m411
  m344 --> m411
  m345 --> m411
  m346 --> m411
  m347 --> m411
  m348 --> m411
  m349 --> m411
  m350 --> m411
  m351 --> m411
  m352 --> m411
  m353 --> m411
  m354 --> m411
  m355 --> m411
  m356 --> m411
  m357 --> m411
  m358 --> m411
  m359 --> m411
  m360 --> m411
  m361 --> m411
  m362 --> m411
  m363 --> m411
  m364 --> m411
  m365 --> m411
  m366 --> m411
  m367 --> m411
  m368 --> m411
  m369 --> m411
  m370 --> m411
  m371 --> m411
  m372 --> m411
  m373 --> m411
  m374 --> m411
  m375 --> m411
  m376 --> m411
  m377 --> m411
  m378 --> m411
  m379 --> m411
  m380 --> m411
  m381 --> m411
  m382 --> m411
  m383 --> m411
  m384 --> m411
  m385 --> m411
  m386 --> m411
  m387 --> m411
  m137 --> m411
  m138 --> m411
  m388 --> m411
  m389 --> m411
  m392 --> m411
  m16 --> m412
  m393 --> m412
  m25 --> m412
  m390 --> m412
  m42 --> m412
  m16 --> m413
  m17 --> m413
  m394 --> m413
  m390 --> m413
  m16 --> m414
  m17 --> m414
  m395 --> m414
  m390 --> m414
  m16 --> m415
  m396 --> m415
  m390 --> m415
  m16 --> m416
  m397 --> m416
  m16 --> m417
  m398 --> m417
  m16 --> m418
  m399 --> m418
  m16 --> m419
  m400 --> m419
  m16 --> m420
  m401 --> m420
  m16 --> m421
  m402 --> m421
  m16 --> m422
  m403 --> m422
  m16 --> m423
  m404 --> m423
  m16 --> m424
  m405 --> m424
  m16 --> m425
  m406 --> m425
  m16 --> m426
  m407 --> m426
  m16 --> m427
  m408 --> m427
  m16 --> m428
  m409 --> m428
  m16 --> m429
  m410 --> m429
  m411 --> m430
  m412 --> m430
  m413 --> m430
  m414 --> m430
  m415 --> m430
  m429 --> m430
  m416 --> m430
  m417 --> m430
  m418 --> m430
  m419 --> m430
  m420 --> m430
  m421 --> m430
  m422 --> m430
  m423 --> m430
  m424 --> m430
  m425 --> m430
  m426 --> m430
  m427 --> m430
  m428 --> m430
  m22 --> m431
  m21 --> m431
  m390 --> m431
  m26 --> m431
  m393 --> m431
  m394 --> m431
  m395 --> m431
  m396 --> m431
  m31 --> m431
  m389 --> m431
  m46 --> m431
  m47 --> m431
  m49 --> m431
  m53 --> m431
  m61 --> m431
  m63 --> m431
  m98 --> m431
  m101 --> m431
  m102 --> m431
  m103 --> m431
  m104 --> m431
  m105 --> m431
  m108 --> m431
  m109 --> m431
  m110 --> m431
  m111 --> m431
  m112 --> m431
  m113 --> m431
  m114 --> m431
  m115 --> m431
  m116 --> m431
  m118 --> m431
  m120 --> m431
  m121 --> m431
  m122 --> m431
  m123 --> m431
  m124 --> m431
  m125 --> m431
  m126 --> m431
  m127 --> m431
  m128 --> m431
  m129 --> m431
  m130 --> m431
  m131 --> m431
  m132 --> m431
  m133 --> m431
  m134 --> m431
  m135 --> m431
  m136 --> m431
  m137 --> m431
  m138 --> m431
  m139 --> m431
  m140 --> m431
  m141 --> m431
  m143 --> m431
  m144 --> m431
  m145 --> m431
  m146 --> m431
  m147 --> m431
  m148 --> m431
  m149 --> m431
  m150 --> m431
  m151 --> m431
  m152 --> m431
  m153 --> m431
  m154 --> m431
  m155 --> m431
  m156 --> m431
  m157 --> m431
  m158 --> m431
  m159 --> m431
  m160 --> m431
  m161 --> m431
  m162 --> m431
  m163 --> m431
  m164 --> m431
  m165 --> m431
  m166 --> m431
  m167 --> m431
  m168 --> m431
  m169 --> m431
  m171 --> m431
  m172 --> m431
  m173 --> m431
  m174 --> m431
  m175 --> m431
  m176 --> m431
  m178 --> m431
  m179 --> m431
  m180 --> m431
  m181 --> m431
  m182 --> m431
  m183 --> m431
  m184 --> m431
  m185 --> m431
  m186 --> m431
  m187 --> m431
  m188 --> m431
  m190 --> m431
  m191 --> m431
  m192 --> m431
  m193 --> m431
  m194 --> m431
  m195 --> m431
  m196 --> m431
  m197 --> m431
  m198 --> m431
  m200 --> m431
  m201 --> m431
  m202 --> m431
  m203 --> m431
  m204 --> m431
  m205 --> m431
  m207 --> m431
  m209 --> m431
  m211 --> m431
  m212 --> m431
  m213 --> m431
  m214 --> m431
  m215 --> m431
  m216 --> m431
  m217 --> m431
  m218 --> m431
  m219 --> m431
  m220 --> m431
  m221 --> m431
  m222 --> m431
  m223 --> m431
  m224 --> m431
  m225 --> m431
  m226 --> m431
  m227 --> m431
  m228 --> m431
  m229 --> m431
  m230 --> m431
  m231 --> m431
  m232 --> m431
  m233 --> m431
  m237 --> m431
  m238 --> m431
  m239 --> m431
  m240 --> m431
  m241 --> m431
  m242 --> m431
  m243 --> m431
  m244 --> m431
  m245 --> m431
  m246 --> m431
  m247 --> m431
  m248 --> m431
  m249 --> m431
  m250 --> m431
  m251 --> m431
  m252 --> m431
  m253 --> m431
  m254 --> m431
  m255 --> m431
  m256 --> m431
  m257 --> m431
  m258 --> m431
  m259 --> m431
  m260 --> m431
  m261 --> m431
  m262 --> m431
  m263 --> m431
  m264 --> m431
  m265 --> m431
  m266 --> m431
  m267 --> m431
  m268 --> m431
  m269 --> m431
  m270 --> m431
  m271 --> m431
  m272 --> m431
  m273 --> m431
  m274 --> m431
  m275 --> m431
  m276 --> m431
  m277 --> m431
  m278 --> m431
  m279 --> m431
  m280 --> m431
  m281 --> m431
  m283 --> m431
  m284 --> m431
  m285 --> m431
  m286 --> m431
  m287 --> m431
  m288 --> m431
  m289 --> m431
  m290 --> m431
  m291 --> m431
  m292 --> m431
  m293 --> m431
  m294 --> m431
  m295 --> m431
  m296 --> m431
  m297 --> m431
  m298 --> m431
  m299 --> m431
  m301 --> m431
  m302 --> m431
  m303 --> m431
  m304 --> m431
  m305 --> m431
  m306 --> m431
  m307 --> m431
  m308 --> m431
  m309 --> m431
  m310 --> m431
  m312 --> m431
  m313 --> m431
  m314 --> m431
  m315 --> m431
  m316 --> m431
  m317 --> m431
  m318 --> m431
  m319 --> m431
  m320 --> m431
  m321 --> m431
  m322 --> m431
  m323 --> m431
  m324 --> m431
  m325 --> m431
  m326 --> m431
  m327 --> m431
  m328 --> m431
  m329 --> m431
  m330 --> m431
  m331 --> m431
  m332 --> m431
  m333 --> m431
  m334 --> m431
  m335 --> m431
  m336 --> m431
  m337 --> m431
  m338 --> m431
  m339 --> m431
  m340 --> m431
  m341 --> m431
  m342 --> m431
  m343 --> m431
  m344 --> m431
  m345 --> m431
  m346 --> m431
  m347 --> m431
  m348 --> m431
  m349 --> m431
  m350 --> m431
  m351 --> m431
  m352 --> m431
  m353 --> m431
  m354 --> m431
  m355 --> m431
  m356 --> m431
  m357 --> m431
  m358 --> m431
  m359 --> m431
  m360 --> m431
  m361 --> m431
  m362 --> m431
  m363 --> m431
  m364 --> m431
  m365 --> m431
  m366 --> m431
  m367 --> m431
  m368 --> m431
  m369 --> m431
  m370 --> m431
  m371 --> m431
  m372 --> m431
  m373 --> m431
  m374 --> m431
  m375 --> m431
  m376 --> m431
  m377 --> m431
  m378 --> m431
  m379 --> m431
  m380 --> m431
  m381 --> m431
  m382 --> m431
  m383 --> m431
  m384 --> m431
  m385 --> m431
  m386 --> m431
  m387 --> m431
  m388 --> m431
  m405 --> m431
  m66 --> m431
  m92 --> m431
  m93 --> m431
  m410 --> m431
  m397 --> m431
  m398 --> m431
  m400 --> m431
  m18 --> m432
  m20 --> m432
  m430 --> m432
  m431 --> m432
```
