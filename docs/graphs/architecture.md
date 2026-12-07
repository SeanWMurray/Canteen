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
    m429["ITA.S138_1.SegregatedFundMergers"]
    m430["ITA.S128_2.CorporateMigration"]
    m431["ITA.S110_6.ExemptionLimits"]
    m432["ITA.S248.SalesTaxCredits"]
    m433["ITA.S248.GeneralRules"]
    m434["ITA.S248.SubstitutionAndSeries"]
    m435["ITA.S239.Offences"]
    m436["ITA.S244.Procedure"]
    m437["ITA.S127.FarmFuelCharge"]
    m438["ITA.S127.AirQualityCredit"]
    m439["ITA.S185.ShareholderLiability"]
    m440["ITA.S3.CorporateYear"]
    m441["ITA.S50.BadDebtPersonalUse"]
    m442["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m443["Lemmas.SuperficialLoss"]
    m444["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m445["Transactions.SpouseRepurchase"]
    m446["Transactions.SiblingAndLateRepurchase"]
    m447["Transactions.TfsaContribution"]
    m448["Transactions.HoldcoRepurchase"]
    m449["Transactions.Crystallization"]
    m450["Transactions.SaleThroughHoldco"]
    m451["Transactions.PostMortemPipeline"]
    m452["Transactions.EstateFreeze"]
    m453["Transactions.DonatingShares"]
    m454["Transactions.InvestmentIncomeIntegration"]
    m455["Transactions.EligibleDesignation"]
    m456["Transactions.CrystallizationMinimumTax"]
    m457["Transactions.DebtSwap"]
    m458["Transactions.AttendantCare"]
    m459["Transactions.PensionSplit"]
    m460["Transactions.SalaryOrDividend"]
    m461["Transactions.SupportArrears"]
    m462["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m463["Blueprints.SuperficialLoss"]
    m464["Blueprints.SpouseRepurchase"]
    m465["Blueprints.SiblingAndLateRepurchase"]
    m466["Blueprints.TfsaContribution"]
    m467["Blueprints.HoldcoRepurchase"]
    m468["Blueprints.Crystallization"]
    m469["Blueprints.SaleThroughHoldco"]
    m470["Blueprints.PostMortemPipeline"]
    m471["Blueprints.EstateFreeze"]
    m472["Blueprints.DonatingShares"]
    m473["Blueprints.InvestmentIncomeIntegration"]
    m474["Blueprints.EligibleDesignation"]
    m475["Blueprints.CrystallizationMinimumTax"]
    m476["Blueprints.DebtSwap"]
    m477["Blueprints.AttendantCare"]
    m478["Blueprints.PensionSplit"]
    m479["Blueprints.SalaryOrDividend"]
    m480["Blueprints.SupportArrears"]
    m481["Blueprints.SisterCompanyRepurchase"]
    m482["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m483["Graphs.All"]
  end
  subgraph Root["Root"]
    m484["Canteen"]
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
  m2 --> m429
  m411 --> m429
  m249 --> m430
  m2 --> m431
  m4 --> m431
  m2 --> m432
  m1 --> m432
  m4 --> m432
  m2 --> m433
  m4 --> m433
  m2 --> m434
  m4 --> m434
  m2 --> m435
  m4 --> m435
  m411 --> m436
  m2 --> m437
  m1 --> m437
  m4 --> m437
  m2 --> m438
  m1 --> m438
  m4 --> m438
  m2 --> m439
  m1 --> m439
  m4 --> m439
  m43 --> m440
  m44 --> m440
  m56 --> m440
  m106 --> m440
  m97 --> m440
  m107 --> m440
  m99 --> m440
  m59 --> m440
  m12 --> m441
  m10 --> m441
  m2 --> m441
  m23 --> m442
  m23 --> m443
  m37 --> m444
  m24 --> m445
  m443 --> m445
  m27 --> m445
  m28 --> m445
  m24 --> m446
  m28 --> m446
  m443 --> m446
  m36 --> m447
  m28 --> m447
  m36 --> m448
  m27 --> m448
  m29 --> m448
  m51 --> m449
  m52 --> m449
  m55 --> m449
  m27 --> m449
  m56 --> m450
  m59 --> m450
  m47 --> m451
  m51 --> m451
  m55 --> m451
  m60 --> m452
  m95 --> m452
  m100 --> m453
  m91 --> m454
  m97 --> m454
  m91 --> m455
  m99 --> m455
  m100 --> m456
  m100 --> m457
  m27 --> m457
  m100 --> m458
  m100 --> m459
  m100 --> m460
  m96 --> m460
  m100 --> m461
  m37 --> m462
  m29 --> m462
  m16 --> m463
  m443 --> m463
  m26 --> m463
  m27 --> m463
  m28 --> m463
  m31 --> m463
  m46 --> m463
  m47 --> m463
  m49 --> m463
  m53 --> m463
  m58 --> m463
  m60 --> m463
  m61 --> m463
  m62 --> m463
  m63 --> m463
  m64 --> m463
  m66 --> m463
  m67 --> m463
  m92 --> m463
  m93 --> m463
  m94 --> m463
  m95 --> m463
  m98 --> m463
  m100 --> m463
  m101 --> m463
  m102 --> m463
  m103 --> m463
  m104 --> m463
  m105 --> m463
  m108 --> m463
  m109 --> m463
  m110 --> m463
  m111 --> m463
  m112 --> m463
  m113 --> m463
  m114 --> m463
  m115 --> m463
  m116 --> m463
  m118 --> m463
  m120 --> m463
  m121 --> m463
  m122 --> m463
  m123 --> m463
  m124 --> m463
  m125 --> m463
  m126 --> m463
  m127 --> m463
  m128 --> m463
  m129 --> m463
  m130 --> m463
  m131 --> m463
  m132 --> m463
  m133 --> m463
  m134 --> m463
  m135 --> m463
  m136 --> m463
  m139 --> m463
  m140 --> m463
  m141 --> m463
  m143 --> m463
  m144 --> m463
  m145 --> m463
  m146 --> m463
  m147 --> m463
  m148 --> m463
  m149 --> m463
  m150 --> m463
  m151 --> m463
  m152 --> m463
  m153 --> m463
  m154 --> m463
  m155 --> m463
  m156 --> m463
  m157 --> m463
  m158 --> m463
  m159 --> m463
  m160 --> m463
  m161 --> m463
  m162 --> m463
  m163 --> m463
  m164 --> m463
  m165 --> m463
  m166 --> m463
  m167 --> m463
  m168 --> m463
  m169 --> m463
  m171 --> m463
  m172 --> m463
  m173 --> m463
  m174 --> m463
  m175 --> m463
  m176 --> m463
  m178 --> m463
  m179 --> m463
  m180 --> m463
  m181 --> m463
  m182 --> m463
  m183 --> m463
  m184 --> m463
  m185 --> m463
  m186 --> m463
  m187 --> m463
  m188 --> m463
  m190 --> m463
  m191 --> m463
  m192 --> m463
  m193 --> m463
  m194 --> m463
  m195 --> m463
  m196 --> m463
  m197 --> m463
  m198 --> m463
  m200 --> m463
  m201 --> m463
  m202 --> m463
  m203 --> m463
  m204 --> m463
  m205 --> m463
  m207 --> m463
  m209 --> m463
  m211 --> m463
  m212 --> m463
  m213 --> m463
  m214 --> m463
  m215 --> m463
  m216 --> m463
  m217 --> m463
  m218 --> m463
  m219 --> m463
  m220 --> m463
  m221 --> m463
  m222 --> m463
  m223 --> m463
  m224 --> m463
  m225 --> m463
  m226 --> m463
  m227 --> m463
  m228 --> m463
  m229 --> m463
  m230 --> m463
  m231 --> m463
  m233 --> m463
  m237 --> m463
  m238 --> m463
  m239 --> m463
  m240 --> m463
  m241 --> m463
  m242 --> m463
  m243 --> m463
  m244 --> m463
  m245 --> m463
  m246 --> m463
  m247 --> m463
  m248 --> m463
  m250 --> m463
  m251 --> m463
  m252 --> m463
  m253 --> m463
  m254 --> m463
  m255 --> m463
  m257 --> m463
  m258 --> m463
  m259 --> m463
  m260 --> m463
  m261 --> m463
  m262 --> m463
  m263 --> m463
  m264 --> m463
  m265 --> m463
  m266 --> m463
  m267 --> m463
  m268 --> m463
  m269 --> m463
  m270 --> m463
  m271 --> m463
  m272 --> m463
  m273 --> m463
  m274 --> m463
  m275 --> m463
  m276 --> m463
  m277 --> m463
  m278 --> m463
  m279 --> m463
  m280 --> m463
  m281 --> m463
  m283 --> m463
  m284 --> m463
  m285 --> m463
  m286 --> m463
  m287 --> m463
  m288 --> m463
  m289 --> m463
  m290 --> m463
  m291 --> m463
  m292 --> m463
  m293 --> m463
  m294 --> m463
  m295 --> m463
  m296 --> m463
  m297 --> m463
  m298 --> m463
  m299 --> m463
  m301 --> m463
  m302 --> m463
  m303 --> m463
  m304 --> m463
  m305 --> m463
  m306 --> m463
  m307 --> m463
  m308 --> m463
  m309 --> m463
  m310 --> m463
  m312 --> m463
  m313 --> m463
  m314 --> m463
  m315 --> m463
  m316 --> m463
  m317 --> m463
  m318 --> m463
  m319 --> m463
  m320 --> m463
  m321 --> m463
  m322 --> m463
  m323 --> m463
  m324 --> m463
  m325 --> m463
  m326 --> m463
  m327 --> m463
  m328 --> m463
  m329 --> m463
  m330 --> m463
  m331 --> m463
  m332 --> m463
  m333 --> m463
  m334 --> m463
  m335 --> m463
  m336 --> m463
  m337 --> m463
  m338 --> m463
  m339 --> m463
  m340 --> m463
  m341 --> m463
  m342 --> m463
  m343 --> m463
  m344 --> m463
  m345 --> m463
  m346 --> m463
  m347 --> m463
  m348 --> m463
  m349 --> m463
  m350 --> m463
  m351 --> m463
  m352 --> m463
  m353 --> m463
  m354 --> m463
  m355 --> m463
  m356 --> m463
  m357 --> m463
  m358 --> m463
  m359 --> m463
  m360 --> m463
  m361 --> m463
  m362 --> m463
  m363 --> m463
  m364 --> m463
  m365 --> m463
  m366 --> m463
  m367 --> m463
  m368 --> m463
  m369 --> m463
  m370 --> m463
  m371 --> m463
  m372 --> m463
  m373 --> m463
  m374 --> m463
  m375 --> m463
  m376 --> m463
  m377 --> m463
  m378 --> m463
  m379 --> m463
  m380 --> m463
  m381 --> m463
  m382 --> m463
  m383 --> m463
  m384 --> m463
  m385 --> m463
  m386 --> m463
  m387 --> m463
  m388 --> m463
  m389 --> m463
  m390 --> m463
  m391 --> m463
  m392 --> m463
  m393 --> m463
  m394 --> m463
  m395 --> m463
  m396 --> m463
  m397 --> m463
  m398 --> m463
  m400 --> m463
  m401 --> m463
  m402 --> m463
  m403 --> m463
  m404 --> m463
  m405 --> m463
  m406 --> m463
  m407 --> m463
  m408 --> m463
  m409 --> m463
  m410 --> m463
  m413 --> m463
  m414 --> m463
  m415 --> m463
  m416 --> m463
  m417 --> m463
  m418 --> m463
  m419 --> m463
  m420 --> m463
  m421 --> m463
  m422 --> m463
  m423 --> m463
  m424 --> m463
  m425 --> m463
  m426 --> m463
  m427 --> m463
  m428 --> m463
  m429 --> m463
  m430 --> m463
  m431 --> m463
  m432 --> m463
  m433 --> m463
  m434 --> m463
  m435 --> m463
  m436 --> m463
  m437 --> m463
  m438 --> m463
  m439 --> m463
  m137 --> m463
  m138 --> m463
  m440 --> m463
  m441 --> m463
  m444 --> m463
  m16 --> m464
  m445 --> m464
  m25 --> m464
  m442 --> m464
  m42 --> m464
  m16 --> m465
  m17 --> m465
  m446 --> m465
  m442 --> m465
  m16 --> m466
  m17 --> m466
  m447 --> m466
  m442 --> m466
  m16 --> m467
  m448 --> m467
  m442 --> m467
  m16 --> m468
  m449 --> m468
  m16 --> m469
  m450 --> m469
  m16 --> m470
  m451 --> m470
  m16 --> m471
  m452 --> m471
  m16 --> m472
  m453 --> m472
  m16 --> m473
  m454 --> m473
  m16 --> m474
  m455 --> m474
  m16 --> m475
  m456 --> m475
  m16 --> m476
  m457 --> m476
  m16 --> m477
  m458 --> m477
  m16 --> m478
  m459 --> m478
  m16 --> m479
  m460 --> m479
  m16 --> m480
  m461 --> m480
  m16 --> m481
  m462 --> m481
  m463 --> m482
  m464 --> m482
  m465 --> m482
  m466 --> m482
  m467 --> m482
  m481 --> m482
  m468 --> m482
  m469 --> m482
  m470 --> m482
  m471 --> m482
  m472 --> m482
  m473 --> m482
  m474 --> m482
  m475 --> m482
  m476 --> m482
  m477 --> m482
  m478 --> m482
  m479 --> m482
  m480 --> m482
  m22 --> m483
  m21 --> m483
  m442 --> m483
  m26 --> m483
  m445 --> m483
  m446 --> m483
  m447 --> m483
  m448 --> m483
  m31 --> m483
  m441 --> m483
  m46 --> m483
  m47 --> m483
  m49 --> m483
  m53 --> m483
  m61 --> m483
  m63 --> m483
  m98 --> m483
  m101 --> m483
  m102 --> m483
  m103 --> m483
  m104 --> m483
  m105 --> m483
  m108 --> m483
  m109 --> m483
  m110 --> m483
  m111 --> m483
  m112 --> m483
  m113 --> m483
  m114 --> m483
  m115 --> m483
  m116 --> m483
  m118 --> m483
  m120 --> m483
  m121 --> m483
  m122 --> m483
  m123 --> m483
  m124 --> m483
  m125 --> m483
  m126 --> m483
  m127 --> m483
  m128 --> m483
  m129 --> m483
  m130 --> m483
  m131 --> m483
  m132 --> m483
  m133 --> m483
  m134 --> m483
  m135 --> m483
  m136 --> m483
  m137 --> m483
  m138 --> m483
  m139 --> m483
  m140 --> m483
  m141 --> m483
  m143 --> m483
  m144 --> m483
  m145 --> m483
  m146 --> m483
  m147 --> m483
  m148 --> m483
  m149 --> m483
  m150 --> m483
  m151 --> m483
  m152 --> m483
  m153 --> m483
  m154 --> m483
  m155 --> m483
  m156 --> m483
  m157 --> m483
  m158 --> m483
  m159 --> m483
  m160 --> m483
  m161 --> m483
  m162 --> m483
  m163 --> m483
  m164 --> m483
  m165 --> m483
  m166 --> m483
  m167 --> m483
  m168 --> m483
  m169 --> m483
  m171 --> m483
  m172 --> m483
  m173 --> m483
  m174 --> m483
  m175 --> m483
  m176 --> m483
  m178 --> m483
  m179 --> m483
  m180 --> m483
  m181 --> m483
  m182 --> m483
  m183 --> m483
  m184 --> m483
  m185 --> m483
  m186 --> m483
  m187 --> m483
  m188 --> m483
  m190 --> m483
  m191 --> m483
  m192 --> m483
  m193 --> m483
  m194 --> m483
  m195 --> m483
  m196 --> m483
  m197 --> m483
  m198 --> m483
  m200 --> m483
  m201 --> m483
  m202 --> m483
  m203 --> m483
  m204 --> m483
  m205 --> m483
  m207 --> m483
  m209 --> m483
  m211 --> m483
  m212 --> m483
  m213 --> m483
  m214 --> m483
  m215 --> m483
  m216 --> m483
  m217 --> m483
  m218 --> m483
  m219 --> m483
  m220 --> m483
  m221 --> m483
  m222 --> m483
  m223 --> m483
  m224 --> m483
  m225 --> m483
  m226 --> m483
  m227 --> m483
  m228 --> m483
  m229 --> m483
  m230 --> m483
  m231 --> m483
  m233 --> m483
  m237 --> m483
  m238 --> m483
  m239 --> m483
  m240 --> m483
  m241 --> m483
  m242 --> m483
  m243 --> m483
  m244 --> m483
  m245 --> m483
  m246 --> m483
  m247 --> m483
  m248 --> m483
  m250 --> m483
  m251 --> m483
  m252 --> m483
  m253 --> m483
  m254 --> m483
  m255 --> m483
  m257 --> m483
  m258 --> m483
  m259 --> m483
  m260 --> m483
  m261 --> m483
  m262 --> m483
  m263 --> m483
  m264 --> m483
  m265 --> m483
  m266 --> m483
  m267 --> m483
  m268 --> m483
  m269 --> m483
  m270 --> m483
  m271 --> m483
  m272 --> m483
  m273 --> m483
  m274 --> m483
  m275 --> m483
  m276 --> m483
  m277 --> m483
  m278 --> m483
  m279 --> m483
  m280 --> m483
  m281 --> m483
  m283 --> m483
  m284 --> m483
  m285 --> m483
  m286 --> m483
  m287 --> m483
  m288 --> m483
  m289 --> m483
  m290 --> m483
  m291 --> m483
  m292 --> m483
  m293 --> m483
  m294 --> m483
  m295 --> m483
  m296 --> m483
  m297 --> m483
  m298 --> m483
  m299 --> m483
  m301 --> m483
  m302 --> m483
  m303 --> m483
  m304 --> m483
  m305 --> m483
  m306 --> m483
  m307 --> m483
  m308 --> m483
  m309 --> m483
  m310 --> m483
  m312 --> m483
  m313 --> m483
  m314 --> m483
  m315 --> m483
  m316 --> m483
  m317 --> m483
  m318 --> m483
  m319 --> m483
  m320 --> m483
  m321 --> m483
  m322 --> m483
  m323 --> m483
  m324 --> m483
  m325 --> m483
  m326 --> m483
  m327 --> m483
  m328 --> m483
  m329 --> m483
  m330 --> m483
  m331 --> m483
  m332 --> m483
  m333 --> m483
  m334 --> m483
  m335 --> m483
  m336 --> m483
  m337 --> m483
  m338 --> m483
  m339 --> m483
  m340 --> m483
  m341 --> m483
  m342 --> m483
  m343 --> m483
  m344 --> m483
  m345 --> m483
  m346 --> m483
  m347 --> m483
  m348 --> m483
  m349 --> m483
  m350 --> m483
  m351 --> m483
  m352 --> m483
  m353 --> m483
  m354 --> m483
  m355 --> m483
  m356 --> m483
  m357 --> m483
  m358 --> m483
  m359 --> m483
  m360 --> m483
  m361 --> m483
  m362 --> m483
  m363 --> m483
  m364 --> m483
  m365 --> m483
  m366 --> m483
  m367 --> m483
  m368 --> m483
  m369 --> m483
  m370 --> m483
  m371 --> m483
  m372 --> m483
  m373 --> m483
  m374 --> m483
  m375 --> m483
  m376 --> m483
  m377 --> m483
  m378 --> m483
  m379 --> m483
  m380 --> m483
  m381 --> m483
  m382 --> m483
  m383 --> m483
  m384 --> m483
  m385 --> m483
  m386 --> m483
  m387 --> m483
  m388 --> m483
  m389 --> m483
  m390 --> m483
  m391 --> m483
  m392 --> m483
  m393 --> m483
  m394 --> m483
  m395 --> m483
  m396 --> m483
  m397 --> m483
  m398 --> m483
  m400 --> m483
  m401 --> m483
  m402 --> m483
  m403 --> m483
  m404 --> m483
  m405 --> m483
  m406 --> m483
  m407 --> m483
  m408 --> m483
  m409 --> m483
  m410 --> m483
  m413 --> m483
  m414 --> m483
  m415 --> m483
  m416 --> m483
  m417 --> m483
  m418 --> m483
  m419 --> m483
  m420 --> m483
  m421 --> m483
  m422 --> m483
  m423 --> m483
  m424 --> m483
  m425 --> m483
  m426 --> m483
  m427 --> m483
  m428 --> m483
  m429 --> m483
  m430 --> m483
  m431 --> m483
  m432 --> m483
  m433 --> m483
  m434 --> m483
  m435 --> m483
  m436 --> m483
  m437 --> m483
  m438 --> m483
  m439 --> m483
  m440 --> m483
  m457 --> m483
  m66 --> m483
  m92 --> m483
  m93 --> m483
  m462 --> m483
  m449 --> m483
  m450 --> m483
  m452 --> m483
  m18 --> m484
  m20 --> m484
  m482 --> m484
  m483 --> m484
```
