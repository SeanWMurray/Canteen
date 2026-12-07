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
    m428["ITA.S222.CollectionMeasures"]
    m429["ITA.S3.CorporateYear"]
    m430["ITA.S50.BadDebtPersonalUse"]
    m431["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m432["Lemmas.SuperficialLoss"]
    m433["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m434["Transactions.SpouseRepurchase"]
    m435["Transactions.SiblingAndLateRepurchase"]
    m436["Transactions.TfsaContribution"]
    m437["Transactions.HoldcoRepurchase"]
    m438["Transactions.Crystallization"]
    m439["Transactions.SaleThroughHoldco"]
    m440["Transactions.PostMortemPipeline"]
    m441["Transactions.EstateFreeze"]
    m442["Transactions.DonatingShares"]
    m443["Transactions.InvestmentIncomeIntegration"]
    m444["Transactions.EligibleDesignation"]
    m445["Transactions.CrystallizationMinimumTax"]
    m446["Transactions.DebtSwap"]
    m447["Transactions.AttendantCare"]
    m448["Transactions.PensionSplit"]
    m449["Transactions.SalaryOrDividend"]
    m450["Transactions.SupportArrears"]
    m451["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m452["Blueprints.SuperficialLoss"]
    m453["Blueprints.SpouseRepurchase"]
    m454["Blueprints.SiblingAndLateRepurchase"]
    m455["Blueprints.TfsaContribution"]
    m456["Blueprints.HoldcoRepurchase"]
    m457["Blueprints.Crystallization"]
    m458["Blueprints.SaleThroughHoldco"]
    m459["Blueprints.PostMortemPipeline"]
    m460["Blueprints.EstateFreeze"]
    m461["Blueprints.DonatingShares"]
    m462["Blueprints.InvestmentIncomeIntegration"]
    m463["Blueprints.EligibleDesignation"]
    m464["Blueprints.CrystallizationMinimumTax"]
    m465["Blueprints.DebtSwap"]
    m466["Blueprints.AttendantCare"]
    m467["Blueprints.PensionSplit"]
    m468["Blueprints.SalaryOrDividend"]
    m469["Blueprints.SupportArrears"]
    m470["Blueprints.SisterCompanyRepurchase"]
    m471["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m472["Graphs.All"]
  end
  subgraph Root["Root"]
    m473["Canteen"]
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
  m2 --> m428
  m1 --> m428
  m4 --> m428
  m43 --> m429
  m44 --> m429
  m56 --> m429
  m106 --> m429
  m97 --> m429
  m107 --> m429
  m99 --> m429
  m59 --> m429
  m12 --> m430
  m10 --> m430
  m2 --> m430
  m23 --> m431
  m23 --> m432
  m37 --> m433
  m24 --> m434
  m432 --> m434
  m27 --> m434
  m28 --> m434
  m24 --> m435
  m28 --> m435
  m432 --> m435
  m36 --> m436
  m28 --> m436
  m36 --> m437
  m27 --> m437
  m29 --> m437
  m51 --> m438
  m52 --> m438
  m55 --> m438
  m27 --> m438
  m56 --> m439
  m59 --> m439
  m47 --> m440
  m51 --> m440
  m55 --> m440
  m60 --> m441
  m95 --> m441
  m100 --> m442
  m91 --> m443
  m97 --> m443
  m91 --> m444
  m99 --> m444
  m100 --> m445
  m100 --> m446
  m27 --> m446
  m100 --> m447
  m100 --> m448
  m100 --> m449
  m96 --> m449
  m100 --> m450
  m37 --> m451
  m29 --> m451
  m16 --> m452
  m432 --> m452
  m26 --> m452
  m27 --> m452
  m28 --> m452
  m31 --> m452
  m46 --> m452
  m47 --> m452
  m49 --> m452
  m53 --> m452
  m58 --> m452
  m60 --> m452
  m61 --> m452
  m62 --> m452
  m63 --> m452
  m64 --> m452
  m66 --> m452
  m67 --> m452
  m92 --> m452
  m93 --> m452
  m94 --> m452
  m95 --> m452
  m98 --> m452
  m100 --> m452
  m101 --> m452
  m102 --> m452
  m103 --> m452
  m104 --> m452
  m105 --> m452
  m108 --> m452
  m109 --> m452
  m110 --> m452
  m111 --> m452
  m112 --> m452
  m113 --> m452
  m114 --> m452
  m115 --> m452
  m116 --> m452
  m118 --> m452
  m120 --> m452
  m121 --> m452
  m122 --> m452
  m123 --> m452
  m124 --> m452
  m125 --> m452
  m126 --> m452
  m127 --> m452
  m128 --> m452
  m129 --> m452
  m130 --> m452
  m131 --> m452
  m132 --> m452
  m133 --> m452
  m134 --> m452
  m135 --> m452
  m136 --> m452
  m139 --> m452
  m140 --> m452
  m141 --> m452
  m143 --> m452
  m144 --> m452
  m145 --> m452
  m146 --> m452
  m147 --> m452
  m148 --> m452
  m149 --> m452
  m150 --> m452
  m151 --> m452
  m152 --> m452
  m153 --> m452
  m154 --> m452
  m155 --> m452
  m156 --> m452
  m157 --> m452
  m158 --> m452
  m159 --> m452
  m160 --> m452
  m161 --> m452
  m162 --> m452
  m163 --> m452
  m164 --> m452
  m165 --> m452
  m166 --> m452
  m167 --> m452
  m168 --> m452
  m169 --> m452
  m171 --> m452
  m172 --> m452
  m173 --> m452
  m174 --> m452
  m175 --> m452
  m176 --> m452
  m178 --> m452
  m179 --> m452
  m180 --> m452
  m181 --> m452
  m182 --> m452
  m183 --> m452
  m184 --> m452
  m185 --> m452
  m186 --> m452
  m187 --> m452
  m188 --> m452
  m190 --> m452
  m191 --> m452
  m192 --> m452
  m193 --> m452
  m194 --> m452
  m195 --> m452
  m196 --> m452
  m197 --> m452
  m198 --> m452
  m200 --> m452
  m201 --> m452
  m202 --> m452
  m203 --> m452
  m204 --> m452
  m205 --> m452
  m207 --> m452
  m209 --> m452
  m211 --> m452
  m212 --> m452
  m213 --> m452
  m214 --> m452
  m215 --> m452
  m216 --> m452
  m217 --> m452
  m218 --> m452
  m219 --> m452
  m220 --> m452
  m221 --> m452
  m222 --> m452
  m223 --> m452
  m224 --> m452
  m225 --> m452
  m226 --> m452
  m227 --> m452
  m228 --> m452
  m229 --> m452
  m230 --> m452
  m231 --> m452
  m233 --> m452
  m237 --> m452
  m238 --> m452
  m239 --> m452
  m240 --> m452
  m241 --> m452
  m242 --> m452
  m243 --> m452
  m244 --> m452
  m245 --> m452
  m246 --> m452
  m247 --> m452
  m248 --> m452
  m249 --> m452
  m250 --> m452
  m251 --> m452
  m252 --> m452
  m253 --> m452
  m254 --> m452
  m255 --> m452
  m257 --> m452
  m258 --> m452
  m259 --> m452
  m260 --> m452
  m261 --> m452
  m262 --> m452
  m263 --> m452
  m264 --> m452
  m265 --> m452
  m266 --> m452
  m267 --> m452
  m268 --> m452
  m269 --> m452
  m270 --> m452
  m271 --> m452
  m272 --> m452
  m273 --> m452
  m274 --> m452
  m275 --> m452
  m276 --> m452
  m277 --> m452
  m278 --> m452
  m279 --> m452
  m280 --> m452
  m281 --> m452
  m283 --> m452
  m284 --> m452
  m285 --> m452
  m286 --> m452
  m287 --> m452
  m288 --> m452
  m289 --> m452
  m290 --> m452
  m291 --> m452
  m292 --> m452
  m293 --> m452
  m294 --> m452
  m295 --> m452
  m296 --> m452
  m297 --> m452
  m298 --> m452
  m299 --> m452
  m301 --> m452
  m302 --> m452
  m303 --> m452
  m304 --> m452
  m305 --> m452
  m306 --> m452
  m307 --> m452
  m308 --> m452
  m309 --> m452
  m310 --> m452
  m312 --> m452
  m313 --> m452
  m314 --> m452
  m315 --> m452
  m316 --> m452
  m317 --> m452
  m318 --> m452
  m319 --> m452
  m320 --> m452
  m321 --> m452
  m322 --> m452
  m323 --> m452
  m324 --> m452
  m325 --> m452
  m326 --> m452
  m327 --> m452
  m328 --> m452
  m329 --> m452
  m330 --> m452
  m331 --> m452
  m332 --> m452
  m333 --> m452
  m334 --> m452
  m335 --> m452
  m336 --> m452
  m337 --> m452
  m338 --> m452
  m339 --> m452
  m340 --> m452
  m341 --> m452
  m342 --> m452
  m343 --> m452
  m344 --> m452
  m345 --> m452
  m346 --> m452
  m347 --> m452
  m348 --> m452
  m349 --> m452
  m350 --> m452
  m351 --> m452
  m352 --> m452
  m353 --> m452
  m354 --> m452
  m355 --> m452
  m356 --> m452
  m357 --> m452
  m358 --> m452
  m359 --> m452
  m360 --> m452
  m361 --> m452
  m362 --> m452
  m363 --> m452
  m364 --> m452
  m365 --> m452
  m366 --> m452
  m367 --> m452
  m368 --> m452
  m369 --> m452
  m370 --> m452
  m371 --> m452
  m372 --> m452
  m373 --> m452
  m374 --> m452
  m375 --> m452
  m376 --> m452
  m377 --> m452
  m378 --> m452
  m379 --> m452
  m380 --> m452
  m381 --> m452
  m382 --> m452
  m383 --> m452
  m384 --> m452
  m385 --> m452
  m386 --> m452
  m387 --> m452
  m388 --> m452
  m389 --> m452
  m390 --> m452
  m391 --> m452
  m392 --> m452
  m393 --> m452
  m394 --> m452
  m395 --> m452
  m396 --> m452
  m397 --> m452
  m398 --> m452
  m400 --> m452
  m401 --> m452
  m402 --> m452
  m403 --> m452
  m404 --> m452
  m405 --> m452
  m406 --> m452
  m407 --> m452
  m408 --> m452
  m409 --> m452
  m410 --> m452
  m413 --> m452
  m414 --> m452
  m415 --> m452
  m416 --> m452
  m417 --> m452
  m418 --> m452
  m419 --> m452
  m420 --> m452
  m421 --> m452
  m422 --> m452
  m423 --> m452
  m424 --> m452
  m425 --> m452
  m426 --> m452
  m427 --> m452
  m428 --> m452
  m137 --> m452
  m138 --> m452
  m429 --> m452
  m430 --> m452
  m433 --> m452
  m16 --> m453
  m434 --> m453
  m25 --> m453
  m431 --> m453
  m42 --> m453
  m16 --> m454
  m17 --> m454
  m435 --> m454
  m431 --> m454
  m16 --> m455
  m17 --> m455
  m436 --> m455
  m431 --> m455
  m16 --> m456
  m437 --> m456
  m431 --> m456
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
  m16 --> m470
  m451 --> m470
  m452 --> m471
  m453 --> m471
  m454 --> m471
  m455 --> m471
  m456 --> m471
  m470 --> m471
  m457 --> m471
  m458 --> m471
  m459 --> m471
  m460 --> m471
  m461 --> m471
  m462 --> m471
  m463 --> m471
  m464 --> m471
  m465 --> m471
  m466 --> m471
  m467 --> m471
  m468 --> m471
  m469 --> m471
  m22 --> m472
  m21 --> m472
  m431 --> m472
  m26 --> m472
  m434 --> m472
  m435 --> m472
  m436 --> m472
  m437 --> m472
  m31 --> m472
  m430 --> m472
  m46 --> m472
  m47 --> m472
  m49 --> m472
  m53 --> m472
  m61 --> m472
  m63 --> m472
  m98 --> m472
  m101 --> m472
  m102 --> m472
  m103 --> m472
  m104 --> m472
  m105 --> m472
  m108 --> m472
  m109 --> m472
  m110 --> m472
  m111 --> m472
  m112 --> m472
  m113 --> m472
  m114 --> m472
  m115 --> m472
  m116 --> m472
  m118 --> m472
  m120 --> m472
  m121 --> m472
  m122 --> m472
  m123 --> m472
  m124 --> m472
  m125 --> m472
  m126 --> m472
  m127 --> m472
  m128 --> m472
  m129 --> m472
  m130 --> m472
  m131 --> m472
  m132 --> m472
  m133 --> m472
  m134 --> m472
  m135 --> m472
  m136 --> m472
  m137 --> m472
  m138 --> m472
  m139 --> m472
  m140 --> m472
  m141 --> m472
  m143 --> m472
  m144 --> m472
  m145 --> m472
  m146 --> m472
  m147 --> m472
  m148 --> m472
  m149 --> m472
  m150 --> m472
  m151 --> m472
  m152 --> m472
  m153 --> m472
  m154 --> m472
  m155 --> m472
  m156 --> m472
  m157 --> m472
  m158 --> m472
  m159 --> m472
  m160 --> m472
  m161 --> m472
  m162 --> m472
  m163 --> m472
  m164 --> m472
  m165 --> m472
  m166 --> m472
  m167 --> m472
  m168 --> m472
  m169 --> m472
  m171 --> m472
  m172 --> m472
  m173 --> m472
  m174 --> m472
  m175 --> m472
  m176 --> m472
  m178 --> m472
  m179 --> m472
  m180 --> m472
  m181 --> m472
  m182 --> m472
  m183 --> m472
  m184 --> m472
  m185 --> m472
  m186 --> m472
  m187 --> m472
  m188 --> m472
  m190 --> m472
  m191 --> m472
  m192 --> m472
  m193 --> m472
  m194 --> m472
  m195 --> m472
  m196 --> m472
  m197 --> m472
  m198 --> m472
  m200 --> m472
  m201 --> m472
  m202 --> m472
  m203 --> m472
  m204 --> m472
  m205 --> m472
  m207 --> m472
  m209 --> m472
  m211 --> m472
  m212 --> m472
  m213 --> m472
  m214 --> m472
  m215 --> m472
  m216 --> m472
  m217 --> m472
  m218 --> m472
  m219 --> m472
  m220 --> m472
  m221 --> m472
  m222 --> m472
  m223 --> m472
  m224 --> m472
  m225 --> m472
  m226 --> m472
  m227 --> m472
  m228 --> m472
  m229 --> m472
  m230 --> m472
  m231 --> m472
  m233 --> m472
  m237 --> m472
  m238 --> m472
  m239 --> m472
  m240 --> m472
  m241 --> m472
  m242 --> m472
  m243 --> m472
  m244 --> m472
  m245 --> m472
  m246 --> m472
  m247 --> m472
  m248 --> m472
  m249 --> m472
  m250 --> m472
  m251 --> m472
  m252 --> m472
  m253 --> m472
  m254 --> m472
  m255 --> m472
  m257 --> m472
  m258 --> m472
  m259 --> m472
  m260 --> m472
  m261 --> m472
  m262 --> m472
  m263 --> m472
  m264 --> m472
  m265 --> m472
  m266 --> m472
  m267 --> m472
  m268 --> m472
  m269 --> m472
  m270 --> m472
  m271 --> m472
  m272 --> m472
  m273 --> m472
  m274 --> m472
  m275 --> m472
  m276 --> m472
  m277 --> m472
  m278 --> m472
  m279 --> m472
  m280 --> m472
  m281 --> m472
  m283 --> m472
  m284 --> m472
  m285 --> m472
  m286 --> m472
  m287 --> m472
  m288 --> m472
  m289 --> m472
  m290 --> m472
  m291 --> m472
  m292 --> m472
  m293 --> m472
  m294 --> m472
  m295 --> m472
  m296 --> m472
  m297 --> m472
  m298 --> m472
  m299 --> m472
  m301 --> m472
  m302 --> m472
  m303 --> m472
  m304 --> m472
  m305 --> m472
  m306 --> m472
  m307 --> m472
  m308 --> m472
  m309 --> m472
  m310 --> m472
  m312 --> m472
  m313 --> m472
  m314 --> m472
  m315 --> m472
  m316 --> m472
  m317 --> m472
  m318 --> m472
  m319 --> m472
  m320 --> m472
  m321 --> m472
  m322 --> m472
  m323 --> m472
  m324 --> m472
  m325 --> m472
  m326 --> m472
  m327 --> m472
  m328 --> m472
  m329 --> m472
  m330 --> m472
  m331 --> m472
  m332 --> m472
  m333 --> m472
  m334 --> m472
  m335 --> m472
  m336 --> m472
  m337 --> m472
  m338 --> m472
  m339 --> m472
  m340 --> m472
  m341 --> m472
  m342 --> m472
  m343 --> m472
  m344 --> m472
  m345 --> m472
  m346 --> m472
  m347 --> m472
  m348 --> m472
  m349 --> m472
  m350 --> m472
  m351 --> m472
  m352 --> m472
  m353 --> m472
  m354 --> m472
  m355 --> m472
  m356 --> m472
  m357 --> m472
  m358 --> m472
  m359 --> m472
  m360 --> m472
  m361 --> m472
  m362 --> m472
  m363 --> m472
  m364 --> m472
  m365 --> m472
  m366 --> m472
  m367 --> m472
  m368 --> m472
  m369 --> m472
  m370 --> m472
  m371 --> m472
  m372 --> m472
  m373 --> m472
  m374 --> m472
  m375 --> m472
  m376 --> m472
  m377 --> m472
  m378 --> m472
  m379 --> m472
  m380 --> m472
  m381 --> m472
  m382 --> m472
  m383 --> m472
  m384 --> m472
  m385 --> m472
  m386 --> m472
  m387 --> m472
  m388 --> m472
  m389 --> m472
  m390 --> m472
  m391 --> m472
  m392 --> m472
  m393 --> m472
  m394 --> m472
  m395 --> m472
  m396 --> m472
  m397 --> m472
  m398 --> m472
  m400 --> m472
  m401 --> m472
  m402 --> m472
  m403 --> m472
  m404 --> m472
  m405 --> m472
  m406 --> m472
  m407 --> m472
  m408 --> m472
  m409 --> m472
  m410 --> m472
  m413 --> m472
  m414 --> m472
  m415 --> m472
  m416 --> m472
  m417 --> m472
  m418 --> m472
  m419 --> m472
  m420 --> m472
  m421 --> m472
  m422 --> m472
  m423 --> m472
  m424 --> m472
  m425 --> m472
  m426 --> m472
  m427 --> m472
  m428 --> m472
  m429 --> m472
  m446 --> m472
  m66 --> m472
  m92 --> m472
  m93 --> m472
  m451 --> m472
  m438 --> m472
  m439 --> m472
  m441 --> m472
  m18 --> m473
  m20 --> m473
  m471 --> m473
  m472 --> m473
```
