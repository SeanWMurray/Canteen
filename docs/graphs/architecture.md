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
    m417["ITA.S148.LifeInsurancePolicies"]
    m418["ITA.S12_2.PolicyAccrual"]
    m419["ITA.S164.Refunds"]
    m420["ITA.S230.BooksAndRecords"]
    m421["ITA.S222.Collections"]
    m422["ITA.S163_2.ThirdPartyPenalties"]
    m423["ITA.S152.Determinations"]
    m424["ITA.S7.OptionRules"]
    m425["ITA.S250.InternationalShipping"]
    m426["ITA.S156.IndividualInstalments"]
    m427["ITA.S125_4.FilmCreditRules"]
    m428["ITA.S3.CorporateYear"]
    m429["ITA.S50.BadDebtPersonalUse"]
    m430["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m431["Lemmas.SuperficialLoss"]
    m432["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m433["Transactions.SpouseRepurchase"]
    m434["Transactions.SiblingAndLateRepurchase"]
    m435["Transactions.TfsaContribution"]
    m436["Transactions.HoldcoRepurchase"]
    m437["Transactions.Crystallization"]
    m438["Transactions.SaleThroughHoldco"]
    m439["Transactions.PostMortemPipeline"]
    m440["Transactions.EstateFreeze"]
    m441["Transactions.DonatingShares"]
    m442["Transactions.InvestmentIncomeIntegration"]
    m443["Transactions.EligibleDesignation"]
    m444["Transactions.CrystallizationMinimumTax"]
    m445["Transactions.DebtSwap"]
    m446["Transactions.AttendantCare"]
    m447["Transactions.PensionSplit"]
    m448["Transactions.SalaryOrDividend"]
    m449["Transactions.SupportArrears"]
    m450["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m451["Blueprints.SuperficialLoss"]
    m452["Blueprints.SpouseRepurchase"]
    m453["Blueprints.SiblingAndLateRepurchase"]
    m454["Blueprints.TfsaContribution"]
    m455["Blueprints.HoldcoRepurchase"]
    m456["Blueprints.Crystallization"]
    m457["Blueprints.SaleThroughHoldco"]
    m458["Blueprints.PostMortemPipeline"]
    m459["Blueprints.EstateFreeze"]
    m460["Blueprints.DonatingShares"]
    m461["Blueprints.InvestmentIncomeIntegration"]
    m462["Blueprints.EligibleDesignation"]
    m463["Blueprints.CrystallizationMinimumTax"]
    m464["Blueprints.DebtSwap"]
    m465["Blueprints.AttendantCare"]
    m466["Blueprints.PensionSplit"]
    m467["Blueprints.SalaryOrDividend"]
    m468["Blueprints.SupportArrears"]
    m469["Blueprints.SisterCompanyRepurchase"]
    m470["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m471["Graphs.All"]
  end
  subgraph Root["Root"]
    m472["Canteen"]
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
  m2 --> m417
  m1 --> m417
  m4 --> m417
  m2 --> m418
  m411 --> m418
  m2 --> m419
  m411 --> m419
  m2 --> m420
  m411 --> m420
  m2 --> m421
  m411 --> m421
  m399 --> m422
  m2 --> m423
  m411 --> m423
  m2 --> m424
  m411 --> m424
  m2 --> m425
  m4 --> m425
  m2 --> m426
  m1 --> m426
  m4 --> m426
  m232 --> m427
  m43 --> m428
  m44 --> m428
  m56 --> m428
  m106 --> m428
  m97 --> m428
  m107 --> m428
  m99 --> m428
  m59 --> m428
  m12 --> m429
  m10 --> m429
  m2 --> m429
  m23 --> m430
  m23 --> m431
  m37 --> m432
  m24 --> m433
  m431 --> m433
  m27 --> m433
  m28 --> m433
  m24 --> m434
  m28 --> m434
  m431 --> m434
  m36 --> m435
  m28 --> m435
  m36 --> m436
  m27 --> m436
  m29 --> m436
  m51 --> m437
  m52 --> m437
  m55 --> m437
  m27 --> m437
  m56 --> m438
  m59 --> m438
  m47 --> m439
  m51 --> m439
  m55 --> m439
  m60 --> m440
  m95 --> m440
  m100 --> m441
  m91 --> m442
  m97 --> m442
  m91 --> m443
  m99 --> m443
  m100 --> m444
  m100 --> m445
  m27 --> m445
  m100 --> m446
  m100 --> m447
  m100 --> m448
  m96 --> m448
  m100 --> m449
  m37 --> m450
  m29 --> m450
  m16 --> m451
  m431 --> m451
  m26 --> m451
  m27 --> m451
  m28 --> m451
  m31 --> m451
  m46 --> m451
  m47 --> m451
  m49 --> m451
  m53 --> m451
  m58 --> m451
  m60 --> m451
  m61 --> m451
  m62 --> m451
  m63 --> m451
  m64 --> m451
  m66 --> m451
  m67 --> m451
  m92 --> m451
  m93 --> m451
  m94 --> m451
  m95 --> m451
  m98 --> m451
  m100 --> m451
  m101 --> m451
  m102 --> m451
  m103 --> m451
  m104 --> m451
  m105 --> m451
  m108 --> m451
  m109 --> m451
  m110 --> m451
  m111 --> m451
  m112 --> m451
  m113 --> m451
  m114 --> m451
  m115 --> m451
  m116 --> m451
  m118 --> m451
  m120 --> m451
  m121 --> m451
  m122 --> m451
  m123 --> m451
  m124 --> m451
  m125 --> m451
  m126 --> m451
  m127 --> m451
  m128 --> m451
  m129 --> m451
  m130 --> m451
  m131 --> m451
  m132 --> m451
  m133 --> m451
  m134 --> m451
  m135 --> m451
  m136 --> m451
  m139 --> m451
  m140 --> m451
  m141 --> m451
  m143 --> m451
  m144 --> m451
  m145 --> m451
  m146 --> m451
  m147 --> m451
  m148 --> m451
  m149 --> m451
  m150 --> m451
  m151 --> m451
  m152 --> m451
  m153 --> m451
  m154 --> m451
  m155 --> m451
  m156 --> m451
  m157 --> m451
  m158 --> m451
  m159 --> m451
  m160 --> m451
  m161 --> m451
  m162 --> m451
  m163 --> m451
  m164 --> m451
  m165 --> m451
  m166 --> m451
  m167 --> m451
  m168 --> m451
  m169 --> m451
  m171 --> m451
  m172 --> m451
  m173 --> m451
  m174 --> m451
  m175 --> m451
  m176 --> m451
  m178 --> m451
  m179 --> m451
  m180 --> m451
  m181 --> m451
  m182 --> m451
  m183 --> m451
  m184 --> m451
  m185 --> m451
  m186 --> m451
  m187 --> m451
  m188 --> m451
  m190 --> m451
  m191 --> m451
  m192 --> m451
  m193 --> m451
  m194 --> m451
  m195 --> m451
  m196 --> m451
  m197 --> m451
  m198 --> m451
  m200 --> m451
  m201 --> m451
  m202 --> m451
  m203 --> m451
  m204 --> m451
  m205 --> m451
  m207 --> m451
  m209 --> m451
  m211 --> m451
  m212 --> m451
  m213 --> m451
  m214 --> m451
  m215 --> m451
  m216 --> m451
  m217 --> m451
  m218 --> m451
  m219 --> m451
  m220 --> m451
  m221 --> m451
  m222 --> m451
  m223 --> m451
  m224 --> m451
  m225 --> m451
  m226 --> m451
  m227 --> m451
  m228 --> m451
  m229 --> m451
  m230 --> m451
  m231 --> m451
  m233 --> m451
  m237 --> m451
  m238 --> m451
  m239 --> m451
  m240 --> m451
  m241 --> m451
  m242 --> m451
  m243 --> m451
  m244 --> m451
  m245 --> m451
  m246 --> m451
  m247 --> m451
  m248 --> m451
  m249 --> m451
  m250 --> m451
  m251 --> m451
  m252 --> m451
  m253 --> m451
  m254 --> m451
  m255 --> m451
  m257 --> m451
  m258 --> m451
  m259 --> m451
  m260 --> m451
  m261 --> m451
  m262 --> m451
  m263 --> m451
  m264 --> m451
  m265 --> m451
  m266 --> m451
  m267 --> m451
  m268 --> m451
  m269 --> m451
  m270 --> m451
  m271 --> m451
  m272 --> m451
  m273 --> m451
  m274 --> m451
  m275 --> m451
  m276 --> m451
  m277 --> m451
  m278 --> m451
  m279 --> m451
  m280 --> m451
  m281 --> m451
  m283 --> m451
  m284 --> m451
  m285 --> m451
  m286 --> m451
  m287 --> m451
  m288 --> m451
  m289 --> m451
  m290 --> m451
  m291 --> m451
  m292 --> m451
  m293 --> m451
  m294 --> m451
  m295 --> m451
  m296 --> m451
  m297 --> m451
  m298 --> m451
  m299 --> m451
  m301 --> m451
  m302 --> m451
  m303 --> m451
  m304 --> m451
  m305 --> m451
  m306 --> m451
  m307 --> m451
  m308 --> m451
  m309 --> m451
  m310 --> m451
  m312 --> m451
  m313 --> m451
  m314 --> m451
  m315 --> m451
  m316 --> m451
  m317 --> m451
  m318 --> m451
  m319 --> m451
  m320 --> m451
  m321 --> m451
  m322 --> m451
  m323 --> m451
  m324 --> m451
  m325 --> m451
  m326 --> m451
  m327 --> m451
  m328 --> m451
  m329 --> m451
  m330 --> m451
  m331 --> m451
  m332 --> m451
  m333 --> m451
  m334 --> m451
  m335 --> m451
  m336 --> m451
  m337 --> m451
  m338 --> m451
  m339 --> m451
  m340 --> m451
  m341 --> m451
  m342 --> m451
  m343 --> m451
  m344 --> m451
  m345 --> m451
  m346 --> m451
  m347 --> m451
  m348 --> m451
  m349 --> m451
  m350 --> m451
  m351 --> m451
  m352 --> m451
  m353 --> m451
  m354 --> m451
  m355 --> m451
  m356 --> m451
  m357 --> m451
  m358 --> m451
  m359 --> m451
  m360 --> m451
  m361 --> m451
  m362 --> m451
  m363 --> m451
  m364 --> m451
  m365 --> m451
  m366 --> m451
  m367 --> m451
  m368 --> m451
  m369 --> m451
  m370 --> m451
  m371 --> m451
  m372 --> m451
  m373 --> m451
  m374 --> m451
  m375 --> m451
  m376 --> m451
  m377 --> m451
  m378 --> m451
  m379 --> m451
  m380 --> m451
  m381 --> m451
  m382 --> m451
  m383 --> m451
  m384 --> m451
  m385 --> m451
  m386 --> m451
  m387 --> m451
  m388 --> m451
  m389 --> m451
  m390 --> m451
  m391 --> m451
  m392 --> m451
  m393 --> m451
  m394 --> m451
  m395 --> m451
  m396 --> m451
  m397 --> m451
  m398 --> m451
  m400 --> m451
  m401 --> m451
  m402 --> m451
  m403 --> m451
  m404 --> m451
  m405 --> m451
  m406 --> m451
  m407 --> m451
  m408 --> m451
  m409 --> m451
  m410 --> m451
  m413 --> m451
  m414 --> m451
  m415 --> m451
  m416 --> m451
  m417 --> m451
  m418 --> m451
  m419 --> m451
  m420 --> m451
  m421 --> m451
  m422 --> m451
  m423 --> m451
  m424 --> m451
  m425 --> m451
  m426 --> m451
  m427 --> m451
  m137 --> m451
  m138 --> m451
  m428 --> m451
  m429 --> m451
  m432 --> m451
  m16 --> m452
  m433 --> m452
  m25 --> m452
  m430 --> m452
  m42 --> m452
  m16 --> m453
  m17 --> m453
  m434 --> m453
  m430 --> m453
  m16 --> m454
  m17 --> m454
  m435 --> m454
  m430 --> m454
  m16 --> m455
  m436 --> m455
  m430 --> m455
  m16 --> m456
  m437 --> m456
  m16 --> m457
  m438 --> m457
  m16 --> m458
  m439 --> m458
  m16 --> m459
  m440 --> m459
  m16 --> m460
  m441 --> m460
  m16 --> m461
  m442 --> m461
  m16 --> m462
  m443 --> m462
  m16 --> m463
  m444 --> m463
  m16 --> m464
  m445 --> m464
  m16 --> m465
  m446 --> m465
  m16 --> m466
  m447 --> m466
  m16 --> m467
  m448 --> m467
  m16 --> m468
  m449 --> m468
  m16 --> m469
  m450 --> m469
  m451 --> m470
  m452 --> m470
  m453 --> m470
  m454 --> m470
  m455 --> m470
  m469 --> m470
  m456 --> m470
  m457 --> m470
  m458 --> m470
  m459 --> m470
  m460 --> m470
  m461 --> m470
  m462 --> m470
  m463 --> m470
  m464 --> m470
  m465 --> m470
  m466 --> m470
  m467 --> m470
  m468 --> m470
  m22 --> m471
  m21 --> m471
  m430 --> m471
  m26 --> m471
  m433 --> m471
  m434 --> m471
  m435 --> m471
  m436 --> m471
  m31 --> m471
  m429 --> m471
  m46 --> m471
  m47 --> m471
  m49 --> m471
  m53 --> m471
  m61 --> m471
  m63 --> m471
  m98 --> m471
  m101 --> m471
  m102 --> m471
  m103 --> m471
  m104 --> m471
  m105 --> m471
  m108 --> m471
  m109 --> m471
  m110 --> m471
  m111 --> m471
  m112 --> m471
  m113 --> m471
  m114 --> m471
  m115 --> m471
  m116 --> m471
  m118 --> m471
  m120 --> m471
  m121 --> m471
  m122 --> m471
  m123 --> m471
  m124 --> m471
  m125 --> m471
  m126 --> m471
  m127 --> m471
  m128 --> m471
  m129 --> m471
  m130 --> m471
  m131 --> m471
  m132 --> m471
  m133 --> m471
  m134 --> m471
  m135 --> m471
  m136 --> m471
  m137 --> m471
  m138 --> m471
  m139 --> m471
  m140 --> m471
  m141 --> m471
  m143 --> m471
  m144 --> m471
  m145 --> m471
  m146 --> m471
  m147 --> m471
  m148 --> m471
  m149 --> m471
  m150 --> m471
  m151 --> m471
  m152 --> m471
  m153 --> m471
  m154 --> m471
  m155 --> m471
  m156 --> m471
  m157 --> m471
  m158 --> m471
  m159 --> m471
  m160 --> m471
  m161 --> m471
  m162 --> m471
  m163 --> m471
  m164 --> m471
  m165 --> m471
  m166 --> m471
  m167 --> m471
  m168 --> m471
  m169 --> m471
  m171 --> m471
  m172 --> m471
  m173 --> m471
  m174 --> m471
  m175 --> m471
  m176 --> m471
  m178 --> m471
  m179 --> m471
  m180 --> m471
  m181 --> m471
  m182 --> m471
  m183 --> m471
  m184 --> m471
  m185 --> m471
  m186 --> m471
  m187 --> m471
  m188 --> m471
  m190 --> m471
  m191 --> m471
  m192 --> m471
  m193 --> m471
  m194 --> m471
  m195 --> m471
  m196 --> m471
  m197 --> m471
  m198 --> m471
  m200 --> m471
  m201 --> m471
  m202 --> m471
  m203 --> m471
  m204 --> m471
  m205 --> m471
  m207 --> m471
  m209 --> m471
  m211 --> m471
  m212 --> m471
  m213 --> m471
  m214 --> m471
  m215 --> m471
  m216 --> m471
  m217 --> m471
  m218 --> m471
  m219 --> m471
  m220 --> m471
  m221 --> m471
  m222 --> m471
  m223 --> m471
  m224 --> m471
  m225 --> m471
  m226 --> m471
  m227 --> m471
  m228 --> m471
  m229 --> m471
  m230 --> m471
  m231 --> m471
  m233 --> m471
  m237 --> m471
  m238 --> m471
  m239 --> m471
  m240 --> m471
  m241 --> m471
  m242 --> m471
  m243 --> m471
  m244 --> m471
  m245 --> m471
  m246 --> m471
  m247 --> m471
  m248 --> m471
  m249 --> m471
  m250 --> m471
  m251 --> m471
  m252 --> m471
  m253 --> m471
  m254 --> m471
  m255 --> m471
  m257 --> m471
  m258 --> m471
  m259 --> m471
  m260 --> m471
  m261 --> m471
  m262 --> m471
  m263 --> m471
  m264 --> m471
  m265 --> m471
  m266 --> m471
  m267 --> m471
  m268 --> m471
  m269 --> m471
  m270 --> m471
  m271 --> m471
  m272 --> m471
  m273 --> m471
  m274 --> m471
  m275 --> m471
  m276 --> m471
  m277 --> m471
  m278 --> m471
  m279 --> m471
  m280 --> m471
  m281 --> m471
  m283 --> m471
  m284 --> m471
  m285 --> m471
  m286 --> m471
  m287 --> m471
  m288 --> m471
  m289 --> m471
  m290 --> m471
  m291 --> m471
  m292 --> m471
  m293 --> m471
  m294 --> m471
  m295 --> m471
  m296 --> m471
  m297 --> m471
  m298 --> m471
  m299 --> m471
  m301 --> m471
  m302 --> m471
  m303 --> m471
  m304 --> m471
  m305 --> m471
  m306 --> m471
  m307 --> m471
  m308 --> m471
  m309 --> m471
  m310 --> m471
  m312 --> m471
  m313 --> m471
  m314 --> m471
  m315 --> m471
  m316 --> m471
  m317 --> m471
  m318 --> m471
  m319 --> m471
  m320 --> m471
  m321 --> m471
  m322 --> m471
  m323 --> m471
  m324 --> m471
  m325 --> m471
  m326 --> m471
  m327 --> m471
  m328 --> m471
  m329 --> m471
  m330 --> m471
  m331 --> m471
  m332 --> m471
  m333 --> m471
  m334 --> m471
  m335 --> m471
  m336 --> m471
  m337 --> m471
  m338 --> m471
  m339 --> m471
  m340 --> m471
  m341 --> m471
  m342 --> m471
  m343 --> m471
  m344 --> m471
  m345 --> m471
  m346 --> m471
  m347 --> m471
  m348 --> m471
  m349 --> m471
  m350 --> m471
  m351 --> m471
  m352 --> m471
  m353 --> m471
  m354 --> m471
  m355 --> m471
  m356 --> m471
  m357 --> m471
  m358 --> m471
  m359 --> m471
  m360 --> m471
  m361 --> m471
  m362 --> m471
  m363 --> m471
  m364 --> m471
  m365 --> m471
  m366 --> m471
  m367 --> m471
  m368 --> m471
  m369 --> m471
  m370 --> m471
  m371 --> m471
  m372 --> m471
  m373 --> m471
  m374 --> m471
  m375 --> m471
  m376 --> m471
  m377 --> m471
  m378 --> m471
  m379 --> m471
  m380 --> m471
  m381 --> m471
  m382 --> m471
  m383 --> m471
  m384 --> m471
  m385 --> m471
  m386 --> m471
  m387 --> m471
  m388 --> m471
  m389 --> m471
  m390 --> m471
  m391 --> m471
  m392 --> m471
  m393 --> m471
  m394 --> m471
  m395 --> m471
  m396 --> m471
  m397 --> m471
  m398 --> m471
  m400 --> m471
  m401 --> m471
  m402 --> m471
  m403 --> m471
  m404 --> m471
  m405 --> m471
  m406 --> m471
  m407 --> m471
  m408 --> m471
  m409 --> m471
  m410 --> m471
  m413 --> m471
  m414 --> m471
  m415 --> m471
  m416 --> m471
  m417 --> m471
  m418 --> m471
  m419 --> m471
  m420 --> m471
  m421 --> m471
  m422 --> m471
  m423 --> m471
  m424 --> m471
  m425 --> m471
  m426 --> m471
  m427 --> m471
  m428 --> m471
  m445 --> m471
  m66 --> m471
  m92 --> m471
  m93 --> m471
  m450 --> m471
  m437 --> m471
  m438 --> m471
  m440 --> m471
  m18 --> m472
  m20 --> m472
  m470 --> m472
  m471 --> m472
```
