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
    m388["ITA.S237_1.TaxShelters"]
    m389["ITA.S97.PartnershipTransfers"]
    m390["ITA.S116.ClearanceCertificates"]
    m391["ITA.S215.PartXIIIRemittance"]
    m392["ITA.S132_2.MutualFundMergers"]
    m393["ITA.S132_11.FundYearEnd"]
    m394["ITA.S137_1.DepositInsurers"]
    m395["ITA.S210_2.DesignatedBeneficiaries"]
    m396["ITA.S227.WithholdingTrust"]
    m397["ITA.S153.SourceWithholding"]
    m398["ITA.S161.InstalmentInterest"]
    m399["ITA.S163.FalseStatements"]
    m400["ITA.S162.InformationReturnPenalties"]
    m401["ITA.S49.Options"]
    m402["ITA.S233_8.CountryByCountry"]
    m403["ITA.S144.ProfitSharing"]
    m404["ITA.S233_1.RelatedNonResidents"]
    m405["ITA.S20_01.PlanDeductions"]
    m406["ITA.S138_1.SegregatedFunds"]
    m407["ITA.S20_2.ForeignBankInterest"]
    m408["ITA.S181_3.FinancialInstitutionCapital"]
    m409["ITA.S143.Congregations"]
    m410["ITA.S261.CurrencyTransitions"]
    m411["ITA.S152.Reassessment"]
    m412["ITA.S165.Objections"]
    m413["ITA.S16.BlendedPayments"]
    m414["ITA.S59.ResourceDisposals"]
    m415["ITA.S132.MutualFundTrusts"]
    m416["ITA.S220.TaxpayerRelief"]
    m417["ITA.S3.CorporateYear"]
    m418["ITA.S50.BadDebtPersonalUse"]
    m419["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m420["Lemmas.SuperficialLoss"]
    m421["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m422["Transactions.SpouseRepurchase"]
    m423["Transactions.SiblingAndLateRepurchase"]
    m424["Transactions.TfsaContribution"]
    m425["Transactions.HoldcoRepurchase"]
    m426["Transactions.Crystallization"]
    m427["Transactions.SaleThroughHoldco"]
    m428["Transactions.PostMortemPipeline"]
    m429["Transactions.EstateFreeze"]
    m430["Transactions.DonatingShares"]
    m431["Transactions.InvestmentIncomeIntegration"]
    m432["Transactions.EligibleDesignation"]
    m433["Transactions.CrystallizationMinimumTax"]
    m434["Transactions.DebtSwap"]
    m435["Transactions.AttendantCare"]
    m436["Transactions.PensionSplit"]
    m437["Transactions.SalaryOrDividend"]
    m438["Transactions.SupportArrears"]
    m439["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m440["Blueprints.SuperficialLoss"]
    m441["Blueprints.SpouseRepurchase"]
    m442["Blueprints.SiblingAndLateRepurchase"]
    m443["Blueprints.TfsaContribution"]
    m444["Blueprints.HoldcoRepurchase"]
    m445["Blueprints.Crystallization"]
    m446["Blueprints.SaleThroughHoldco"]
    m447["Blueprints.PostMortemPipeline"]
    m448["Blueprints.EstateFreeze"]
    m449["Blueprints.DonatingShares"]
    m450["Blueprints.InvestmentIncomeIntegration"]
    m451["Blueprints.EligibleDesignation"]
    m452["Blueprints.CrystallizationMinimumTax"]
    m453["Blueprints.DebtSwap"]
    m454["Blueprints.AttendantCare"]
    m455["Blueprints.PensionSplit"]
    m456["Blueprints.SalaryOrDividend"]
    m457["Blueprints.SupportArrears"]
    m458["Blueprints.SisterCompanyRepurchase"]
    m459["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m460["Graphs.All"]
  end
  subgraph Root["Root"]
    m461["Canteen"]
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
  m2 --> m388
  m4 --> m388
  m2 --> m389
  m4 --> m389
  m2 --> m390
  m4 --> m390
  m2 --> m391
  m4 --> m391
  m2 --> m392
  m4 --> m392
  m2 --> m393
  m4 --> m393
  m2 --> m394
  m4 --> m394
  m2 --> m395
  m4 --> m395
  m2 --> m396
  m4 --> m396
  m2 --> m397
  m4 --> m397
  m2 --> m398
  m4 --> m398
  m2 --> m399
  m4 --> m399
  m2 --> m400
  m4 --> m400
  m2 --> m401
  m4 --> m401
  m1 --> m402
  m4 --> m402
  m2 --> m403
  m4 --> m403
  m2 --> m404
  m4 --> m404
  m2 --> m405
  m4 --> m405
  m2 --> m406
  m4 --> m406
  m2 --> m407
  m4 --> m407
  m2 --> m408
  m4 --> m408
  m2 --> m409
  m4 --> m409
  m256 --> m410
  m1 --> m411
  m4 --> m411
  m2 --> m412
  m411 --> m412
  m2 --> m413
  m4 --> m413
  m2 --> m414
  m4 --> m414
  m2 --> m415
  m4 --> m415
  m412 --> m416
  m43 --> m417
  m44 --> m417
  m56 --> m417
  m106 --> m417
  m97 --> m417
  m107 --> m417
  m99 --> m417
  m59 --> m417
  m12 --> m418
  m10 --> m418
  m2 --> m418
  m23 --> m419
  m23 --> m420
  m37 --> m421
  m24 --> m422
  m420 --> m422
  m27 --> m422
  m28 --> m422
  m24 --> m423
  m28 --> m423
  m420 --> m423
  m36 --> m424
  m28 --> m424
  m36 --> m425
  m27 --> m425
  m29 --> m425
  m51 --> m426
  m52 --> m426
  m55 --> m426
  m27 --> m426
  m56 --> m427
  m59 --> m427
  m47 --> m428
  m51 --> m428
  m55 --> m428
  m60 --> m429
  m95 --> m429
  m100 --> m430
  m91 --> m431
  m97 --> m431
  m91 --> m432
  m99 --> m432
  m100 --> m433
  m100 --> m434
  m27 --> m434
  m100 --> m435
  m100 --> m436
  m100 --> m437
  m96 --> m437
  m100 --> m438
  m37 --> m439
  m29 --> m439
  m16 --> m440
  m420 --> m440
  m26 --> m440
  m27 --> m440
  m28 --> m440
  m31 --> m440
  m46 --> m440
  m47 --> m440
  m49 --> m440
  m53 --> m440
  m58 --> m440
  m60 --> m440
  m61 --> m440
  m62 --> m440
  m63 --> m440
  m64 --> m440
  m66 --> m440
  m67 --> m440
  m92 --> m440
  m93 --> m440
  m94 --> m440
  m95 --> m440
  m98 --> m440
  m100 --> m440
  m101 --> m440
  m102 --> m440
  m103 --> m440
  m104 --> m440
  m105 --> m440
  m108 --> m440
  m109 --> m440
  m110 --> m440
  m111 --> m440
  m112 --> m440
  m113 --> m440
  m114 --> m440
  m115 --> m440
  m116 --> m440
  m118 --> m440
  m120 --> m440
  m121 --> m440
  m122 --> m440
  m123 --> m440
  m124 --> m440
  m125 --> m440
  m126 --> m440
  m127 --> m440
  m128 --> m440
  m129 --> m440
  m130 --> m440
  m131 --> m440
  m132 --> m440
  m133 --> m440
  m134 --> m440
  m135 --> m440
  m136 --> m440
  m139 --> m440
  m140 --> m440
  m141 --> m440
  m143 --> m440
  m144 --> m440
  m145 --> m440
  m146 --> m440
  m147 --> m440
  m148 --> m440
  m149 --> m440
  m150 --> m440
  m151 --> m440
  m152 --> m440
  m153 --> m440
  m154 --> m440
  m155 --> m440
  m156 --> m440
  m157 --> m440
  m158 --> m440
  m159 --> m440
  m160 --> m440
  m161 --> m440
  m162 --> m440
  m163 --> m440
  m164 --> m440
  m165 --> m440
  m166 --> m440
  m167 --> m440
  m168 --> m440
  m169 --> m440
  m171 --> m440
  m172 --> m440
  m173 --> m440
  m174 --> m440
  m175 --> m440
  m176 --> m440
  m178 --> m440
  m179 --> m440
  m180 --> m440
  m181 --> m440
  m182 --> m440
  m183 --> m440
  m184 --> m440
  m185 --> m440
  m186 --> m440
  m187 --> m440
  m188 --> m440
  m190 --> m440
  m191 --> m440
  m192 --> m440
  m193 --> m440
  m194 --> m440
  m195 --> m440
  m196 --> m440
  m197 --> m440
  m198 --> m440
  m200 --> m440
  m201 --> m440
  m202 --> m440
  m203 --> m440
  m204 --> m440
  m205 --> m440
  m207 --> m440
  m209 --> m440
  m211 --> m440
  m212 --> m440
  m213 --> m440
  m214 --> m440
  m215 --> m440
  m216 --> m440
  m217 --> m440
  m218 --> m440
  m219 --> m440
  m220 --> m440
  m221 --> m440
  m222 --> m440
  m223 --> m440
  m224 --> m440
  m225 --> m440
  m226 --> m440
  m227 --> m440
  m228 --> m440
  m229 --> m440
  m230 --> m440
  m231 --> m440
  m232 --> m440
  m233 --> m440
  m237 --> m440
  m238 --> m440
  m239 --> m440
  m240 --> m440
  m241 --> m440
  m242 --> m440
  m243 --> m440
  m244 --> m440
  m245 --> m440
  m246 --> m440
  m247 --> m440
  m248 --> m440
  m249 --> m440
  m250 --> m440
  m251 --> m440
  m252 --> m440
  m253 --> m440
  m254 --> m440
  m255 --> m440
  m257 --> m440
  m258 --> m440
  m259 --> m440
  m260 --> m440
  m261 --> m440
  m262 --> m440
  m263 --> m440
  m264 --> m440
  m265 --> m440
  m266 --> m440
  m267 --> m440
  m268 --> m440
  m269 --> m440
  m270 --> m440
  m271 --> m440
  m272 --> m440
  m273 --> m440
  m274 --> m440
  m275 --> m440
  m276 --> m440
  m277 --> m440
  m278 --> m440
  m279 --> m440
  m280 --> m440
  m281 --> m440
  m283 --> m440
  m284 --> m440
  m285 --> m440
  m286 --> m440
  m287 --> m440
  m288 --> m440
  m289 --> m440
  m290 --> m440
  m291 --> m440
  m292 --> m440
  m293 --> m440
  m294 --> m440
  m295 --> m440
  m296 --> m440
  m297 --> m440
  m298 --> m440
  m299 --> m440
  m301 --> m440
  m302 --> m440
  m303 --> m440
  m304 --> m440
  m305 --> m440
  m306 --> m440
  m307 --> m440
  m308 --> m440
  m309 --> m440
  m310 --> m440
  m312 --> m440
  m313 --> m440
  m314 --> m440
  m315 --> m440
  m316 --> m440
  m317 --> m440
  m318 --> m440
  m319 --> m440
  m320 --> m440
  m321 --> m440
  m322 --> m440
  m323 --> m440
  m324 --> m440
  m325 --> m440
  m326 --> m440
  m327 --> m440
  m328 --> m440
  m329 --> m440
  m330 --> m440
  m331 --> m440
  m332 --> m440
  m333 --> m440
  m334 --> m440
  m335 --> m440
  m336 --> m440
  m337 --> m440
  m338 --> m440
  m339 --> m440
  m340 --> m440
  m341 --> m440
  m342 --> m440
  m343 --> m440
  m344 --> m440
  m345 --> m440
  m346 --> m440
  m347 --> m440
  m348 --> m440
  m349 --> m440
  m350 --> m440
  m351 --> m440
  m352 --> m440
  m353 --> m440
  m354 --> m440
  m355 --> m440
  m356 --> m440
  m357 --> m440
  m358 --> m440
  m359 --> m440
  m360 --> m440
  m361 --> m440
  m362 --> m440
  m363 --> m440
  m364 --> m440
  m365 --> m440
  m366 --> m440
  m367 --> m440
  m368 --> m440
  m369 --> m440
  m370 --> m440
  m371 --> m440
  m372 --> m440
  m373 --> m440
  m374 --> m440
  m375 --> m440
  m376 --> m440
  m377 --> m440
  m378 --> m440
  m379 --> m440
  m380 --> m440
  m381 --> m440
  m382 --> m440
  m383 --> m440
  m384 --> m440
  m385 --> m440
  m386 --> m440
  m387 --> m440
  m388 --> m440
  m389 --> m440
  m390 --> m440
  m391 --> m440
  m392 --> m440
  m393 --> m440
  m394 --> m440
  m395 --> m440
  m396 --> m440
  m397 --> m440
  m398 --> m440
  m399 --> m440
  m400 --> m440
  m401 --> m440
  m402 --> m440
  m403 --> m440
  m404 --> m440
  m405 --> m440
  m406 --> m440
  m407 --> m440
  m408 --> m440
  m409 --> m440
  m410 --> m440
  m413 --> m440
  m414 --> m440
  m415 --> m440
  m416 --> m440
  m137 --> m440
  m138 --> m440
  m417 --> m440
  m418 --> m440
  m421 --> m440
  m16 --> m441
  m422 --> m441
  m25 --> m441
  m419 --> m441
  m42 --> m441
  m16 --> m442
  m17 --> m442
  m423 --> m442
  m419 --> m442
  m16 --> m443
  m17 --> m443
  m424 --> m443
  m419 --> m443
  m16 --> m444
  m425 --> m444
  m419 --> m444
  m16 --> m445
  m426 --> m445
  m16 --> m446
  m427 --> m446
  m16 --> m447
  m428 --> m447
  m16 --> m448
  m429 --> m448
  m16 --> m449
  m430 --> m449
  m16 --> m450
  m431 --> m450
  m16 --> m451
  m432 --> m451
  m16 --> m452
  m433 --> m452
  m16 --> m453
  m434 --> m453
  m16 --> m454
  m435 --> m454
  m16 --> m455
  m436 --> m455
  m16 --> m456
  m437 --> m456
  m16 --> m457
  m438 --> m457
  m16 --> m458
  m439 --> m458
  m440 --> m459
  m441 --> m459
  m442 --> m459
  m443 --> m459
  m444 --> m459
  m458 --> m459
  m445 --> m459
  m446 --> m459
  m447 --> m459
  m448 --> m459
  m449 --> m459
  m450 --> m459
  m451 --> m459
  m452 --> m459
  m453 --> m459
  m454 --> m459
  m455 --> m459
  m456 --> m459
  m457 --> m459
  m22 --> m460
  m21 --> m460
  m419 --> m460
  m26 --> m460
  m422 --> m460
  m423 --> m460
  m424 --> m460
  m425 --> m460
  m31 --> m460
  m418 --> m460
  m46 --> m460
  m47 --> m460
  m49 --> m460
  m53 --> m460
  m61 --> m460
  m63 --> m460
  m98 --> m460
  m101 --> m460
  m102 --> m460
  m103 --> m460
  m104 --> m460
  m105 --> m460
  m108 --> m460
  m109 --> m460
  m110 --> m460
  m111 --> m460
  m112 --> m460
  m113 --> m460
  m114 --> m460
  m115 --> m460
  m116 --> m460
  m118 --> m460
  m120 --> m460
  m121 --> m460
  m122 --> m460
  m123 --> m460
  m124 --> m460
  m125 --> m460
  m126 --> m460
  m127 --> m460
  m128 --> m460
  m129 --> m460
  m130 --> m460
  m131 --> m460
  m132 --> m460
  m133 --> m460
  m134 --> m460
  m135 --> m460
  m136 --> m460
  m137 --> m460
  m138 --> m460
  m139 --> m460
  m140 --> m460
  m141 --> m460
  m143 --> m460
  m144 --> m460
  m145 --> m460
  m146 --> m460
  m147 --> m460
  m148 --> m460
  m149 --> m460
  m150 --> m460
  m151 --> m460
  m152 --> m460
  m153 --> m460
  m154 --> m460
  m155 --> m460
  m156 --> m460
  m157 --> m460
  m158 --> m460
  m159 --> m460
  m160 --> m460
  m161 --> m460
  m162 --> m460
  m163 --> m460
  m164 --> m460
  m165 --> m460
  m166 --> m460
  m167 --> m460
  m168 --> m460
  m169 --> m460
  m171 --> m460
  m172 --> m460
  m173 --> m460
  m174 --> m460
  m175 --> m460
  m176 --> m460
  m178 --> m460
  m179 --> m460
  m180 --> m460
  m181 --> m460
  m182 --> m460
  m183 --> m460
  m184 --> m460
  m185 --> m460
  m186 --> m460
  m187 --> m460
  m188 --> m460
  m190 --> m460
  m191 --> m460
  m192 --> m460
  m193 --> m460
  m194 --> m460
  m195 --> m460
  m196 --> m460
  m197 --> m460
  m198 --> m460
  m200 --> m460
  m201 --> m460
  m202 --> m460
  m203 --> m460
  m204 --> m460
  m205 --> m460
  m207 --> m460
  m209 --> m460
  m211 --> m460
  m212 --> m460
  m213 --> m460
  m214 --> m460
  m215 --> m460
  m216 --> m460
  m217 --> m460
  m218 --> m460
  m219 --> m460
  m220 --> m460
  m221 --> m460
  m222 --> m460
  m223 --> m460
  m224 --> m460
  m225 --> m460
  m226 --> m460
  m227 --> m460
  m228 --> m460
  m229 --> m460
  m230 --> m460
  m231 --> m460
  m232 --> m460
  m233 --> m460
  m237 --> m460
  m238 --> m460
  m239 --> m460
  m240 --> m460
  m241 --> m460
  m242 --> m460
  m243 --> m460
  m244 --> m460
  m245 --> m460
  m246 --> m460
  m247 --> m460
  m248 --> m460
  m249 --> m460
  m250 --> m460
  m251 --> m460
  m252 --> m460
  m253 --> m460
  m254 --> m460
  m255 --> m460
  m257 --> m460
  m258 --> m460
  m259 --> m460
  m260 --> m460
  m261 --> m460
  m262 --> m460
  m263 --> m460
  m264 --> m460
  m265 --> m460
  m266 --> m460
  m267 --> m460
  m268 --> m460
  m269 --> m460
  m270 --> m460
  m271 --> m460
  m272 --> m460
  m273 --> m460
  m274 --> m460
  m275 --> m460
  m276 --> m460
  m277 --> m460
  m278 --> m460
  m279 --> m460
  m280 --> m460
  m281 --> m460
  m283 --> m460
  m284 --> m460
  m285 --> m460
  m286 --> m460
  m287 --> m460
  m288 --> m460
  m289 --> m460
  m290 --> m460
  m291 --> m460
  m292 --> m460
  m293 --> m460
  m294 --> m460
  m295 --> m460
  m296 --> m460
  m297 --> m460
  m298 --> m460
  m299 --> m460
  m301 --> m460
  m302 --> m460
  m303 --> m460
  m304 --> m460
  m305 --> m460
  m306 --> m460
  m307 --> m460
  m308 --> m460
  m309 --> m460
  m310 --> m460
  m312 --> m460
  m313 --> m460
  m314 --> m460
  m315 --> m460
  m316 --> m460
  m317 --> m460
  m318 --> m460
  m319 --> m460
  m320 --> m460
  m321 --> m460
  m322 --> m460
  m323 --> m460
  m324 --> m460
  m325 --> m460
  m326 --> m460
  m327 --> m460
  m328 --> m460
  m329 --> m460
  m330 --> m460
  m331 --> m460
  m332 --> m460
  m333 --> m460
  m334 --> m460
  m335 --> m460
  m336 --> m460
  m337 --> m460
  m338 --> m460
  m339 --> m460
  m340 --> m460
  m341 --> m460
  m342 --> m460
  m343 --> m460
  m344 --> m460
  m345 --> m460
  m346 --> m460
  m347 --> m460
  m348 --> m460
  m349 --> m460
  m350 --> m460
  m351 --> m460
  m352 --> m460
  m353 --> m460
  m354 --> m460
  m355 --> m460
  m356 --> m460
  m357 --> m460
  m358 --> m460
  m359 --> m460
  m360 --> m460
  m361 --> m460
  m362 --> m460
  m363 --> m460
  m364 --> m460
  m365 --> m460
  m366 --> m460
  m367 --> m460
  m368 --> m460
  m369 --> m460
  m370 --> m460
  m371 --> m460
  m372 --> m460
  m373 --> m460
  m374 --> m460
  m375 --> m460
  m376 --> m460
  m377 --> m460
  m378 --> m460
  m379 --> m460
  m380 --> m460
  m381 --> m460
  m382 --> m460
  m383 --> m460
  m384 --> m460
  m385 --> m460
  m386 --> m460
  m387 --> m460
  m388 --> m460
  m389 --> m460
  m390 --> m460
  m391 --> m460
  m392 --> m460
  m393 --> m460
  m394 --> m460
  m395 --> m460
  m396 --> m460
  m397 --> m460
  m398 --> m460
  m399 --> m460
  m400 --> m460
  m401 --> m460
  m402 --> m460
  m403 --> m460
  m404 --> m460
  m405 --> m460
  m406 --> m460
  m407 --> m460
  m408 --> m460
  m409 --> m460
  m410 --> m460
  m413 --> m460
  m414 --> m460
  m415 --> m460
  m416 --> m460
  m417 --> m460
  m434 --> m460
  m66 --> m460
  m92 --> m460
  m93 --> m460
  m439 --> m460
  m426 --> m460
  m427 --> m460
  m429 --> m460
  m18 --> m461
  m20 --> m461
  m459 --> m461
  m460 --> m461
```
