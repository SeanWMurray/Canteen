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
    m440["ITA.S149.ExemptEntities"]
    m441["ITA.S149.ExemptStatus"]
    m442["ITA.S169.Appeals"]
    m443["ITA.S150.ReturnFiling"]
    m444["ITA.S160_4.RefundsAndTransfers"]
    m445["ITA.S150_1.ElectronicFiling"]
    m446["ITA.S248.InterpretationRules"]
    m447["ITA.S251_2.TrustLossRestriction"]
    m448["ITA.S256.ControlExceptions"]
    m449["ITA.S88.AffiliateLiquidation"]
    m450["ITA.S88.WindingUpRules"]
    m451["ITA.S87.ForeignMergerRules"]
    m452["ITA.S112.FinancialInstitutionShares"]
    m453["ITA.S84_1.SurplusStrippingRules"]
    m454["ITA.S186.PartIVRules"]
    m455["ITA.S111.ForeignCurrencyDebtLoss"]
    m456["ITA.S125.PassiveGrindAssociation"]
    m457["ITA.S15.LoanBenefitRules"]
    m458["ITA.S39.CapitalLossRules"]
    m459["ITA.S40.NegativeCostRules"]
    m460["ITA.S52.CostRules"]
    m461["ITA.S127.CreditOrdering"]
    m462["ITA.S258.ForeignPreferredDividends"]
    m463["ITA.S20.ReserveRecoveryRules"]
    m464["ITA.S88.WindUpInterestCapacity"]
    m465["ITA.S13.VesselClasses"]
    m466["ITA.S253_1.LimitedPartnerRules"]
    m467["ITA.S70.FarmTrustRollovers"]
    m468["ITA.S107.TrustInterestLosses"]
    m469["ITA.S107.DistributionExceptions"]
    m470["ITA.S107.SiftWindUps"]
    m471["ITA.S94.NonResidentTrusts"]
    m472["ITA.S94.DeemedContributions"]
    m473["ITA.S94.ElectingContributors"]
    m474["ITA.S110_6.FlowThroughGains2025"]
    m475["ITA.S212.BackToBackLinks"]
    m476["ITA.S218.ParentLendingSubsidiary"]
    m477["ITA.S212.StrippingConduits"]
    m478["ITA.S80.ForgivenessRemnants"]
    m479["ITA.S142.InsurerTransition"]
    m480["ITA.S85.RolloverElections"]
    m481["ITA.S94.NonResidentTrustLimits"]
    m482["ITA.S15.ForeignDivisions"]
    m483["ITA.S85.CostContinuity"]
    m484["ITA.S80.SyntheticDispositions"]
    m485["ITA.S218_3.PropertyFundInvestors"]
    m486["ITA.S48_1.GoingPublicElection"]
    m487["ITA.S73.FamilyFarmRules"]
    m488["ITA.S67_7.RentalRelief2024"]
    m489["ITA.S127.RefundAssociation"]
    m490["ITA.S88.WindUpPartnerships"]
    m491["ITA.S212.RoyaltyWithholding"]
    m492["ITA.S20.WarrantyReserves"]
    m493["ITA.S125.BusinessLimitAllocation"]
    m494["ITA.S89.GripRemnants"]
    m495["ITA.S18.PrepaidResearch"]
    m496["ITA.S7.OptionDispositions"]
    m497["ITA.S82.DividendAdjustments"]
    m498["ITA.S216.CorporateRentalElection"]
    m499["ITA.S68.ConsiderationAllocation"]
    m500["ITA.S34_2.StubShortfall"]
    m501["ITA.S67.JointVehiclesAndFines"]
    m502["ITA.S101.PartnershipFarmland"]
    m503["ITA.S256.ControlAcquisition"]
    m504["ITA.S96.AtRiskReductions"]
    m505["ITA.S212.OtherBusinessWithholding"]
    m506["ITA.S97.PartnershipTransferBenefit"]
    m507["ITA.S214.InterestDividendDesignation"]
    m508["ITA.S12.BadDebtRecovery"]
    m509["ITA.S13.ReacceleratedIncentive"]
    m510["ITA.S13.VehicleDisposition"]
    m511["ITA.S13.CostStepAndTerminalLoss"]
    m512["ITA.S191.LiabilityTransfer"]
    m513["ITA.S66.ResourceControlTiming"]
    m514["ITA.S66.ForeignExplorationDeduction"]
    m515["ITA.S190.InsurerAndForeignBankCapital"]
    m516["ITA.S95.ParticipatingPercentage"]
    m517["ITA.Reg5900.AffiliateBusinessLocation"]
    m518["ITA.Reg5900.SurplusEntitlement"]
    m519["ITA.S95.QualifyingParticipants"]
    m520["ITA.S95.IntraGroupCurrency"]
    m521["ITA.S95.AffiliateRegulatedBusiness"]
    m522["ITA.Reg5900.ElectedDividend"]
    m523["ITA.Reg5900.SurplusReorganizations"]
    m524["ITA.Reg5900.SurplusMergers"]
    m525["ITA.Reg5900.AffiliatesThroughPartnerships"]
    m526["ITA.S127.PrescribedInvestmentProperty"]
    m527["ITA.S104.EligibleGains"]
    m528["ITA.S12.DerivativeForwards"]
    m529["ITA.S20.IncomeAndDeductionItems"]
    m530["ITA.S110_6.EmployeeOwnershipExemption"]
    m531["ITA.S157.InstalmentBases"]
    m532["ITA.Reg400.PermanentEstablishment"]
    m533["ITA.S248.PreferredShareDefinitions"]
    m534["ITA.S248.DispositionAndCostAmount"]
    m535["ITA.S112.DividendRentalArrangements"]
    m536["ITA.S66.ResourceExpenseKinds"]
    m537["ITA.S127.MiningExplorationCredits"]
    m538["ITA.S18.HybridDefinitions"]
    m539["ITA.S18.AdjustedTaxableIncome"]
    m540["ITA.S129.ForeignInvestmentIncome"]
    m541["ITA.S18.ExcludedInterest"]
    m542["ITA.S95.SpecifiedPersons"]
    m543["ITA.S66.AcceleratedExpenses"]
    m544["ITA.S125_1.ManufacturingAdjustments"]
    m545["ITA.S13.PropertyInClasses"]
    m546["ITA.S13.ClassElections"]
    m547["ITA.S127.QualifiedProperty"]
    m548["ITA.S66.FlowThroughShareDefinition"]
    m549["ITA.S125_4.CanadianProduction"]
    m550["ITA.S13.ExemptLeasingProperty"]
    m551["ITA.S110_6.PrescribedShares"]
    m552["ITA.S17.PertinentLoans"]
    m553["ITA.S22.CeasingBusiness"]
    m554["ITA.S32.AgentsAndProspectors"]
    m555["ITA.S12.PrescribedDebtAccrual"]
    m556["ITA.S130.SpecialCorporations"]
    m557["ITA.S89.CorporationClasses"]
    m558["ITA.S20.MiningTaxes"]
    m559["ITA.S138.InsurerCarryingCost"]
    m560["ITA.S18.AutomobileAllowances"]
    m561["ITA.S20.SurveyReserve"]
    m562["ITA.S95.InsuranceSwaps"]
    m563["ITA.S126.ForeignOilGas"]
    m564["ITA.S142.ResidualAmortization"]
    m565["ITA.S142.PrescribedMarkToMarket"]
    m566["ITA.S142.DebtAccrualAdjustments"]
    m567["ITA.S20.DesignatedCountryReserve"]
    m568["ITA.S10.PrescribedInventory"]
    m569["ITA.S95.AffiliateComputation"]
    m570["ITA.S13.HalfYearTransfers"]
    m571["ITA.S13.SpecifiedEnergyProperty"]
    m572["ITA.S13.LeasingPropertyRules"]
    m573["ITA.S13.LeaseholdsAndLimitedLife"]
    m574["ITA.S12.ResidualBusinessRules"]
    m575["ITA.S13.UnitsOfProduction"]
    m576["ITA.S110_1.CorporateGiftRules"]
    m577["ITA.S128.CorporateBankruptcy"]
    m578["ITA.S88.AmalgamationControl"]
    m579["ITA.S159.LegalRepresentatives"]
    m580["ITA.S186.PartIVExemptions"]
    m581["ITA.S66.RenewableConservation"]
    m582["ITA.S54.ResidualCorporateRules"]
    m583["ITA.S80.SettlementRules"]
    m584["ITA.S87.ContinuityDeemings"]
    m585["ITA.S53.ShareCostBase"]
    m586["ITA.S125.SpecifiedCorporateIncome"]
    m587["ITA.S129.RefundablePortion"]
    m588["ITA.S18.EifelLossesAndLeases"]
    m589["ITA.S95.NonQualifyingBusiness"]
    m590["ITA.S3.CorporateYear"]
    m591["ITA.S50.BadDebtPersonalUse"]
    m592["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m593["Lemmas.SuperficialLoss"]
    m594["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m595["Transactions.SpouseRepurchase"]
    m596["Transactions.SiblingAndLateRepurchase"]
    m597["Transactions.TfsaContribution"]
    m598["Transactions.HoldcoRepurchase"]
    m599["Transactions.Crystallization"]
    m600["Transactions.SaleThroughHoldco"]
    m601["Transactions.PostMortemPipeline"]
    m602["Transactions.EstateFreeze"]
    m603["Transactions.FamilyTrustFreeze"]
    m604["Transactions.DonatingShares"]
    m605["Transactions.InvestmentIncomeIntegration"]
    m606["Transactions.EligibleDesignation"]
    m607["Transactions.CrystallizationMinimumTax"]
    m608["Transactions.DebtSwap"]
    m609["Transactions.AttendantCare"]
    m610["Transactions.PensionSplit"]
    m611["Transactions.SalaryOrDividend"]
    m612["Transactions.SupportArrears"]
    m613["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m614["Blueprints.SuperficialLoss"]
    m615["Blueprints.SpouseRepurchase"]
    m616["Blueprints.SiblingAndLateRepurchase"]
    m617["Blueprints.TfsaContribution"]
    m618["Blueprints.HoldcoRepurchase"]
    m619["Blueprints.Crystallization"]
    m620["Blueprints.SaleThroughHoldco"]
    m621["Blueprints.PostMortemPipeline"]
    m622["Blueprints.EstateFreeze"]
    m623["Blueprints.FamilyTrustFreeze"]
    m624["Blueprints.DonatingShares"]
    m625["Blueprints.InvestmentIncomeIntegration"]
    m626["Blueprints.EligibleDesignation"]
    m627["Blueprints.CrystallizationMinimumTax"]
    m628["Blueprints.DebtSwap"]
    m629["Blueprints.AttendantCare"]
    m630["Blueprints.PensionSplit"]
    m631["Blueprints.SalaryOrDividend"]
    m632["Blueprints.SupportArrears"]
    m633["Blueprints.SisterCompanyRepurchase"]
    m634["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m635["Graphs.All"]
  end
  subgraph Root["Root"]
    m636["Canteen"]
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
  m2 --> m440
  m4 --> m440
  m2 --> m441
  m411 --> m441
  m2 --> m442
  m411 --> m442
  m2 --> m443
  m411 --> m443
  m2 --> m444
  m1 --> m444
  m4 --> m444
  m2 --> m445
  m1 --> m445
  m4 --> m445
  m2 --> m446
  m1 --> m446
  m4 --> m446
  m2 --> m447
  m1 --> m447
  m4 --> m447
  m2 --> m448
  m4 --> m448
  m2 --> m449
  m4 --> m449
  m2 --> m450
  m411 --> m450
  m2 --> m451
  m1 --> m451
  m4 --> m451
  m2 --> m452
  m4 --> m452
  m2 --> m453
  m4 --> m453
  m2 --> m454
  m4 --> m454
  m2 --> m455
  m4 --> m455
  m2 --> m456
  m4 --> m456
  m2 --> m457
  m1 --> m457
  m4 --> m457
  m2 --> m458
  m4 --> m458
  m2 --> m459
  m4 --> m459
  m2 --> m460
  m4 --> m460
  m2 --> m461
  m4 --> m461
  m2 --> m462
  m4 --> m462
  m2 --> m463
  m1 --> m463
  m4 --> m463
  m2 --> m464
  m4 --> m464
  m2 --> m465
  m1 --> m465
  m4 --> m465
  m2 --> m466
  m4 --> m466
  m2 --> m467
  m4 --> m467
  m2 --> m468
  m4 --> m468
  m2 --> m469
  m4 --> m469
  m2 --> m470
  m4 --> m470
  m2 --> m471
  m4 --> m471
  m2 --> m472
  m4 --> m472
  m2 --> m473
  m4 --> m473
  m2 --> m474
  m4 --> m474
  m2 --> m475
  m4 --> m475
  m2 --> m476
  m4 --> m476
  m2 --> m477
  m4 --> m477
  m2 --> m478
  m4 --> m478
  m2 --> m479
  m4 --> m479
  m2 --> m480
  m4 --> m480
  m2 --> m481
  m4 --> m481
  m2 --> m482
  m4 --> m482
  m2 --> m483
  m4 --> m483
  m2 --> m484
  m4 --> m484
  m2 --> m485
  m4 --> m485
  m2 --> m486
  m4 --> m486
  m2 --> m487
  m4 --> m487
  m2 --> m488
  m4 --> m488
  m2 --> m489
  m4 --> m489
  m2 --> m490
  m4 --> m490
  m2 --> m491
  m4 --> m491
  m2 --> m492
  m4 --> m492
  m2 --> m493
  m4 --> m493
  m2 --> m494
  m4 --> m494
  m2 --> m495
  m4 --> m495
  m2 --> m496
  m4 --> m496
  m2 --> m497
  m4 --> m497
  m96 --> m498
  m211 --> m498
  m2 --> m499
  m4 --> m499
  m2 --> m500
  m4 --> m500
  m130 --> m501
  m2 --> m502
  m4 --> m502
  m2 --> m503
  m4 --> m503
  m2 --> m504
  m4 --> m504
  m2 --> m505
  m4 --> m505
  m135 --> m506
  m116 --> m507
  m458 --> m508
  m463 --> m508
  m1 --> m509
  m129 --> m509
  m130 --> m510
  m154 --> m511
  m142 --> m511
  m315 --> m512
  m1 --> m513
  m2 --> m513
  m4 --> m513
  m2 --> m514
  m4 --> m514
  m408 --> m515
  m264 --> m515
  m325 --> m516
  m206 --> m516
  m1 --> m517
  m265 --> m517
  m516 --> m518
  m265 --> m518
  m2 --> m519
  m4 --> m519
  m2 --> m520
  m4 --> m520
  m2 --> m521
  m4 --> m521
  m1 --> m522
  m254 --> m522
  m265 --> m522
  m518 --> m523
  m518 --> m524
  m2 --> m525
  m4 --> m525
  m239 --> m526
  m2 --> m527
  m4 --> m527
  m2 --> m528
  m4 --> m528
  m199 --> m529
  m2 --> m530
  m4 --> m530
  m2 --> m531
  m4 --> m531
  m4 --> m532
  m1 --> m533
  m4 --> m533
  m2 --> m534
  m4 --> m534
  m2 --> m535
  m4 --> m535
  m2 --> m536
  m1 --> m536
  m4 --> m536
  m2 --> m537
  m1 --> m537
  m4 --> m537
  m2 --> m538
  m4 --> m538
  m2 --> m539
  m1 --> m539
  m4 --> m539
  m97 --> m540
  m2 --> m541
  m1 --> m541
  m4 --> m541
  m2 --> m542
  m1 --> m542
  m4 --> m542
  m1 --> m543
  m202 --> m543
  m201 --> m544
  m2 --> m545
  m1 --> m545
  m4 --> m545
  m2 --> m546
  m1 --> m546
  m4 --> m546
  m1 --> m547
  m526 --> m547
  m2 --> m548
  m1 --> m548
  m4 --> m548
  m2 --> m549
  m4 --> m549
  m1 --> m550
  m244 --> m550
  m4 --> m551
  m2 --> m552
  m1 --> m552
  m4 --> m552
  m2 --> m553
  m1 --> m553
  m4 --> m553
  m2 --> m554
  m4 --> m554
  m2 --> m555
  m4 --> m555
  m2 --> m556
  m4 --> m556
  m2 --> m557
  m4 --> m557
  m2 --> m558
  m411 --> m558
  m373 --> m559
  m2 --> m560
  m4 --> m560
  m2 --> m561
  m4 --> m561
  m259 --> m562
  m207 --> m563
  m411 --> m564
  m274 --> m564
  m411 --> m565
  m276 --> m565
  m275 --> m566
  m339 --> m567
  m181 --> m568
  m261 --> m569
  m509 --> m570
  m1 --> m571
  m2 --> m571
  m4 --> m571
  m2 --> m572
  m4 --> m572
  m1 --> m573
  m2 --> m573
  m4 --> m573
  m2 --> m574
  m4 --> m574
  m2 --> m575
  m4 --> m575
  m1 --> m576
  m160 --> m576
  m161 --> m576
  m2 --> m577
  m4 --> m577
  m1 --> m577
  m191 --> m578
  m2 --> m579
  m4 --> m579
  m2 --> m580
  m4 --> m580
  m2 --> m581
  m4 --> m581
  m2 --> m582
  m4 --> m582
  m2 --> m583
  m4 --> m583
  m364 --> m584
  m2 --> m585
  m4 --> m585
  m169 --> m586
  m97 --> m587
  m464 --> m588
  m2 --> m589
  m4 --> m589
  m43 --> m590
  m44 --> m590
  m56 --> m590
  m106 --> m590
  m97 --> m590
  m107 --> m590
  m99 --> m590
  m59 --> m590
  m12 --> m591
  m10 --> m591
  m2 --> m591
  m23 --> m592
  m23 --> m593
  m37 --> m594
  m24 --> m595
  m593 --> m595
  m27 --> m595
  m28 --> m595
  m24 --> m596
  m28 --> m596
  m593 --> m596
  m36 --> m597
  m28 --> m597
  m36 --> m598
  m27 --> m598
  m29 --> m598
  m51 --> m599
  m52 --> m599
  m55 --> m599
  m27 --> m599
  m56 --> m600
  m59 --> m600
  m47 --> m601
  m51 --> m601
  m55 --> m601
  m60 --> m602
  m95 --> m602
  m60 --> m603
  m95 --> m603
  m122 --> m603
  m124 --> m603
  m125 --> m603
  m527 --> m603
  m100 --> m603
  m47 --> m603
  m100 --> m604
  m91 --> m605
  m97 --> m605
  m91 --> m606
  m99 --> m606
  m100 --> m607
  m100 --> m608
  m27 --> m608
  m100 --> m609
  m100 --> m610
  m100 --> m611
  m96 --> m611
  m100 --> m612
  m37 --> m613
  m29 --> m613
  m16 --> m614
  m593 --> m614
  m26 --> m614
  m27 --> m614
  m28 --> m614
  m31 --> m614
  m46 --> m614
  m47 --> m614
  m49 --> m614
  m53 --> m614
  m58 --> m614
  m60 --> m614
  m61 --> m614
  m62 --> m614
  m63 --> m614
  m64 --> m614
  m66 --> m614
  m67 --> m614
  m92 --> m614
  m93 --> m614
  m94 --> m614
  m95 --> m614
  m98 --> m614
  m100 --> m614
  m101 --> m614
  m102 --> m614
  m103 --> m614
  m104 --> m614
  m105 --> m614
  m108 --> m614
  m109 --> m614
  m110 --> m614
  m111 --> m614
  m112 --> m614
  m113 --> m614
  m114 --> m614
  m115 --> m614
  m118 --> m614
  m120 --> m614
  m121 --> m614
  m122 --> m614
  m123 --> m614
  m124 --> m614
  m125 --> m614
  m126 --> m614
  m127 --> m614
  m128 --> m614
  m131 --> m614
  m132 --> m614
  m133 --> m614
  m134 --> m614
  m136 --> m614
  m139 --> m614
  m140 --> m614
  m141 --> m614
  m143 --> m614
  m144 --> m614
  m145 --> m614
  m146 --> m614
  m147 --> m614
  m148 --> m614
  m149 --> m614
  m150 --> m614
  m151 --> m614
  m152 --> m614
  m153 --> m614
  m155 --> m614
  m156 --> m614
  m157 --> m614
  m158 --> m614
  m159 --> m614
  m162 --> m614
  m163 --> m614
  m164 --> m614
  m165 --> m614
  m166 --> m614
  m167 --> m614
  m168 --> m614
  m171 --> m614
  m172 --> m614
  m173 --> m614
  m174 --> m614
  m175 --> m614
  m176 --> m614
  m178 --> m614
  m179 --> m614
  m180 --> m614
  m182 --> m614
  m183 --> m614
  m184 --> m614
  m185 --> m614
  m186 --> m614
  m187 --> m614
  m188 --> m614
  m190 --> m614
  m192 --> m614
  m193 --> m614
  m194 --> m614
  m195 --> m614
  m196 --> m614
  m197 --> m614
  m198 --> m614
  m200 --> m614
  m203 --> m614
  m204 --> m614
  m205 --> m614
  m209 --> m614
  m212 --> m614
  m213 --> m614
  m214 --> m614
  m215 --> m614
  m216 --> m614
  m217 --> m614
  m218 --> m614
  m219 --> m614
  m220 --> m614
  m221 --> m614
  m222 --> m614
  m223 --> m614
  m224 --> m614
  m225 --> m614
  m226 --> m614
  m227 --> m614
  m228 --> m614
  m229 --> m614
  m230 --> m614
  m231 --> m614
  m233 --> m614
  m237 --> m614
  m238 --> m614
  m240 --> m614
  m241 --> m614
  m242 --> m614
  m243 --> m614
  m245 --> m614
  m246 --> m614
  m247 --> m614
  m248 --> m614
  m250 --> m614
  m251 --> m614
  m252 --> m614
  m253 --> m614
  m255 --> m614
  m257 --> m614
  m258 --> m614
  m260 --> m614
  m262 --> m614
  m263 --> m614
  m266 --> m614
  m267 --> m614
  m268 --> m614
  m269 --> m614
  m270 --> m614
  m271 --> m614
  m272 --> m614
  m273 --> m614
  m277 --> m614
  m278 --> m614
  m279 --> m614
  m280 --> m614
  m281 --> m614
  m283 --> m614
  m284 --> m614
  m285 --> m614
  m286 --> m614
  m287 --> m614
  m288 --> m614
  m289 --> m614
  m290 --> m614
  m291 --> m614
  m292 --> m614
  m293 --> m614
  m294 --> m614
  m295 --> m614
  m296 --> m614
  m297 --> m614
  m298 --> m614
  m299 --> m614
  m301 --> m614
  m302 --> m614
  m303 --> m614
  m304 --> m614
  m305 --> m614
  m306 --> m614
  m307 --> m614
  m308 --> m614
  m309 --> m614
  m310 --> m614
  m312 --> m614
  m313 --> m614
  m314 --> m614
  m316 --> m614
  m317 --> m614
  m318 --> m614
  m319 --> m614
  m320 --> m614
  m321 --> m614
  m322 --> m614
  m323 --> m614
  m324 --> m614
  m326 --> m614
  m327 --> m614
  m328 --> m614
  m329 --> m614
  m330 --> m614
  m331 --> m614
  m332 --> m614
  m333 --> m614
  m334 --> m614
  m335 --> m614
  m336 --> m614
  m337 --> m614
  m338 --> m614
  m340 --> m614
  m341 --> m614
  m342 --> m614
  m343 --> m614
  m344 --> m614
  m345 --> m614
  m346 --> m614
  m347 --> m614
  m348 --> m614
  m349 --> m614
  m350 --> m614
  m351 --> m614
  m352 --> m614
  m353 --> m614
  m354 --> m614
  m355 --> m614
  m356 --> m614
  m357 --> m614
  m358 --> m614
  m359 --> m614
  m360 --> m614
  m361 --> m614
  m362 --> m614
  m363 --> m614
  m365 --> m614
  m366 --> m614
  m367 --> m614
  m368 --> m614
  m369 --> m614
  m370 --> m614
  m371 --> m614
  m372 --> m614
  m374 --> m614
  m375 --> m614
  m376 --> m614
  m377 --> m614
  m378 --> m614
  m379 --> m614
  m380 --> m614
  m381 --> m614
  m382 --> m614
  m383 --> m614
  m384 --> m614
  m385 --> m614
  m386 --> m614
  m387 --> m614
  m388 --> m614
  m389 --> m614
  m390 --> m614
  m391 --> m614
  m392 --> m614
  m393 --> m614
  m394 --> m614
  m395 --> m614
  m396 --> m614
  m397 --> m614
  m398 --> m614
  m400 --> m614
  m401 --> m614
  m402 --> m614
  m403 --> m614
  m404 --> m614
  m405 --> m614
  m406 --> m614
  m407 --> m614
  m409 --> m614
  m410 --> m614
  m413 --> m614
  m414 --> m614
  m415 --> m614
  m416 --> m614
  m417 --> m614
  m418 --> m614
  m419 --> m614
  m420 --> m614
  m421 --> m614
  m422 --> m614
  m423 --> m614
  m424 --> m614
  m425 --> m614
  m426 --> m614
  m427 --> m614
  m428 --> m614
  m429 --> m614
  m430 --> m614
  m431 --> m614
  m432 --> m614
  m433 --> m614
  m434 --> m614
  m435 --> m614
  m436 --> m614
  m437 --> m614
  m438 --> m614
  m439 --> m614
  m440 --> m614
  m441 --> m614
  m442 --> m614
  m443 --> m614
  m444 --> m614
  m445 --> m614
  m446 --> m614
  m447 --> m614
  m448 --> m614
  m449 --> m614
  m450 --> m614
  m451 --> m614
  m452 --> m614
  m453 --> m614
  m454 --> m614
  m455 --> m614
  m456 --> m614
  m457 --> m614
  m459 --> m614
  m460 --> m614
  m461 --> m614
  m462 --> m614
  m465 --> m614
  m466 --> m614
  m467 --> m614
  m468 --> m614
  m469 --> m614
  m470 --> m614
  m471 --> m614
  m472 --> m614
  m473 --> m614
  m474 --> m614
  m475 --> m614
  m476 --> m614
  m477 --> m614
  m478 --> m614
  m479 --> m614
  m480 --> m614
  m481 --> m614
  m482 --> m614
  m483 --> m614
  m484 --> m614
  m485 --> m614
  m486 --> m614
  m487 --> m614
  m488 --> m614
  m489 --> m614
  m490 --> m614
  m491 --> m614
  m492 --> m614
  m493 --> m614
  m494 --> m614
  m495 --> m614
  m496 --> m614
  m497 --> m614
  m498 --> m614
  m499 --> m614
  m500 --> m614
  m501 --> m614
  m502 --> m614
  m503 --> m614
  m504 --> m614
  m505 --> m614
  m506 --> m614
  m507 --> m614
  m508 --> m614
  m510 --> m614
  m511 --> m614
  m512 --> m614
  m513 --> m614
  m514 --> m614
  m515 --> m614
  m517 --> m614
  m519 --> m614
  m520 --> m614
  m521 --> m614
  m522 --> m614
  m523 --> m614
  m524 --> m614
  m525 --> m614
  m528 --> m614
  m529 --> m614
  m530 --> m614
  m531 --> m614
  m532 --> m614
  m533 --> m614
  m534 --> m614
  m535 --> m614
  m536 --> m614
  m537 --> m614
  m538 --> m614
  m539 --> m614
  m540 --> m614
  m541 --> m614
  m542 --> m614
  m543 --> m614
  m544 --> m614
  m545 --> m614
  m546 --> m614
  m547 --> m614
  m548 --> m614
  m549 --> m614
  m550 --> m614
  m551 --> m614
  m552 --> m614
  m553 --> m614
  m554 --> m614
  m555 --> m614
  m556 --> m614
  m557 --> m614
  m558 --> m614
  m559 --> m614
  m560 --> m614
  m561 --> m614
  m562 --> m614
  m563 --> m614
  m564 --> m614
  m565 --> m614
  m566 --> m614
  m567 --> m614
  m568 --> m614
  m569 --> m614
  m570 --> m614
  m571 --> m614
  m572 --> m614
  m573 --> m614
  m574 --> m614
  m575 --> m614
  m527 --> m614
  m576 --> m614
  m577 --> m614
  m578 --> m614
  m579 --> m614
  m580 --> m614
  m581 --> m614
  m582 --> m614
  m583 --> m614
  m584 --> m614
  m585 --> m614
  m586 --> m614
  m587 --> m614
  m588 --> m614
  m589 --> m614
  m137 --> m614
  m138 --> m614
  m590 --> m614
  m591 --> m614
  m594 --> m614
  m16 --> m615
  m595 --> m615
  m25 --> m615
  m592 --> m615
  m42 --> m615
  m16 --> m616
  m17 --> m616
  m596 --> m616
  m592 --> m616
  m16 --> m617
  m17 --> m617
  m597 --> m617
  m592 --> m617
  m16 --> m618
  m598 --> m618
  m592 --> m618
  m16 --> m619
  m599 --> m619
  m16 --> m620
  m600 --> m620
  m16 --> m621
  m601 --> m621
  m16 --> m622
  m602 --> m622
  m16 --> m623
  m603 --> m623
  m16 --> m624
  m604 --> m624
  m16 --> m625
  m605 --> m625
  m16 --> m626
  m606 --> m626
  m16 --> m627
  m607 --> m627
  m16 --> m628
  m608 --> m628
  m16 --> m629
  m609 --> m629
  m16 --> m630
  m610 --> m630
  m16 --> m631
  m611 --> m631
  m16 --> m632
  m612 --> m632
  m16 --> m633
  m613 --> m633
  m614 --> m634
  m615 --> m634
  m616 --> m634
  m617 --> m634
  m618 --> m634
  m633 --> m634
  m619 --> m634
  m620 --> m634
  m621 --> m634
  m622 --> m634
  m623 --> m634
  m624 --> m634
  m625 --> m634
  m626 --> m634
  m627 --> m634
  m628 --> m634
  m629 --> m634
  m630 --> m634
  m631 --> m634
  m632 --> m634
  m22 --> m635
  m21 --> m635
  m592 --> m635
  m26 --> m635
  m595 --> m635
  m596 --> m635
  m597 --> m635
  m598 --> m635
  m31 --> m635
  m591 --> m635
  m46 --> m635
  m49 --> m635
  m53 --> m635
  m61 --> m635
  m63 --> m635
  m98 --> m635
  m101 --> m635
  m102 --> m635
  m103 --> m635
  m104 --> m635
  m105 --> m635
  m108 --> m635
  m109 --> m635
  m110 --> m635
  m111 --> m635
  m112 --> m635
  m113 --> m635
  m114 --> m635
  m115 --> m635
  m118 --> m635
  m120 --> m635
  m121 --> m635
  m123 --> m635
  m126 --> m635
  m127 --> m635
  m128 --> m635
  m131 --> m635
  m132 --> m635
  m133 --> m635
  m134 --> m635
  m136 --> m635
  m137 --> m635
  m138 --> m635
  m139 --> m635
  m140 --> m635
  m141 --> m635
  m143 --> m635
  m144 --> m635
  m145 --> m635
  m146 --> m635
  m147 --> m635
  m148 --> m635
  m149 --> m635
  m150 --> m635
  m151 --> m635
  m152 --> m635
  m153 --> m635
  m155 --> m635
  m156 --> m635
  m157 --> m635
  m158 --> m635
  m159 --> m635
  m162 --> m635
  m163 --> m635
  m164 --> m635
  m165 --> m635
  m166 --> m635
  m167 --> m635
  m168 --> m635
  m171 --> m635
  m172 --> m635
  m173 --> m635
  m174 --> m635
  m175 --> m635
  m176 --> m635
  m178 --> m635
  m179 --> m635
  m180 --> m635
  m182 --> m635
  m183 --> m635
  m184 --> m635
  m185 --> m635
  m186 --> m635
  m187 --> m635
  m188 --> m635
  m190 --> m635
  m192 --> m635
  m193 --> m635
  m194 --> m635
  m195 --> m635
  m196 --> m635
  m197 --> m635
  m198 --> m635
  m200 --> m635
  m203 --> m635
  m204 --> m635
  m205 --> m635
  m209 --> m635
  m212 --> m635
  m213 --> m635
  m214 --> m635
  m215 --> m635
  m216 --> m635
  m217 --> m635
  m218 --> m635
  m219 --> m635
  m220 --> m635
  m221 --> m635
  m222 --> m635
  m223 --> m635
  m224 --> m635
  m225 --> m635
  m226 --> m635
  m227 --> m635
  m228 --> m635
  m229 --> m635
  m230 --> m635
  m231 --> m635
  m233 --> m635
  m237 --> m635
  m238 --> m635
  m240 --> m635
  m241 --> m635
  m242 --> m635
  m243 --> m635
  m245 --> m635
  m246 --> m635
  m247 --> m635
  m248 --> m635
  m250 --> m635
  m251 --> m635
  m252 --> m635
  m253 --> m635
  m255 --> m635
  m257 --> m635
  m258 --> m635
  m260 --> m635
  m262 --> m635
  m263 --> m635
  m266 --> m635
  m267 --> m635
  m268 --> m635
  m269 --> m635
  m270 --> m635
  m271 --> m635
  m272 --> m635
  m273 --> m635
  m277 --> m635
  m278 --> m635
  m279 --> m635
  m280 --> m635
  m281 --> m635
  m283 --> m635
  m284 --> m635
  m285 --> m635
  m286 --> m635
  m287 --> m635
  m288 --> m635
  m289 --> m635
  m290 --> m635
  m291 --> m635
  m292 --> m635
  m293 --> m635
  m294 --> m635
  m295 --> m635
  m296 --> m635
  m297 --> m635
  m298 --> m635
  m299 --> m635
  m301 --> m635
  m302 --> m635
  m303 --> m635
  m304 --> m635
  m305 --> m635
  m306 --> m635
  m307 --> m635
  m308 --> m635
  m309 --> m635
  m310 --> m635
  m312 --> m635
  m313 --> m635
  m314 --> m635
  m316 --> m635
  m317 --> m635
  m318 --> m635
  m319 --> m635
  m320 --> m635
  m321 --> m635
  m322 --> m635
  m323 --> m635
  m324 --> m635
  m326 --> m635
  m327 --> m635
  m328 --> m635
  m329 --> m635
  m330 --> m635
  m331 --> m635
  m332 --> m635
  m333 --> m635
  m334 --> m635
  m335 --> m635
  m336 --> m635
  m337 --> m635
  m338 --> m635
  m340 --> m635
  m341 --> m635
  m342 --> m635
  m343 --> m635
  m344 --> m635
  m345 --> m635
  m346 --> m635
  m347 --> m635
  m348 --> m635
  m349 --> m635
  m350 --> m635
  m351 --> m635
  m352 --> m635
  m353 --> m635
  m354 --> m635
  m355 --> m635
  m356 --> m635
  m357 --> m635
  m358 --> m635
  m359 --> m635
  m360 --> m635
  m361 --> m635
  m362 --> m635
  m363 --> m635
  m365 --> m635
  m366 --> m635
  m367 --> m635
  m368 --> m635
  m369 --> m635
  m370 --> m635
  m371 --> m635
  m372 --> m635
  m374 --> m635
  m375 --> m635
  m376 --> m635
  m377 --> m635
  m378 --> m635
  m379 --> m635
  m380 --> m635
  m381 --> m635
  m382 --> m635
  m383 --> m635
  m384 --> m635
  m385 --> m635
  m386 --> m635
  m387 --> m635
  m388 --> m635
  m389 --> m635
  m390 --> m635
  m391 --> m635
  m392 --> m635
  m393 --> m635
  m394 --> m635
  m395 --> m635
  m396 --> m635
  m397 --> m635
  m398 --> m635
  m400 --> m635
  m401 --> m635
  m402 --> m635
  m403 --> m635
  m404 --> m635
  m405 --> m635
  m406 --> m635
  m407 --> m635
  m409 --> m635
  m410 --> m635
  m413 --> m635
  m414 --> m635
  m415 --> m635
  m416 --> m635
  m417 --> m635
  m418 --> m635
  m419 --> m635
  m420 --> m635
  m421 --> m635
  m422 --> m635
  m423 --> m635
  m424 --> m635
  m425 --> m635
  m426 --> m635
  m427 --> m635
  m428 --> m635
  m429 --> m635
  m430 --> m635
  m431 --> m635
  m432 --> m635
  m433 --> m635
  m434 --> m635
  m435 --> m635
  m436 --> m635
  m437 --> m635
  m438 --> m635
  m439 --> m635
  m440 --> m635
  m441 --> m635
  m442 --> m635
  m443 --> m635
  m444 --> m635
  m445 --> m635
  m446 --> m635
  m447 --> m635
  m448 --> m635
  m449 --> m635
  m450 --> m635
  m451 --> m635
  m452 --> m635
  m453 --> m635
  m454 --> m635
  m455 --> m635
  m456 --> m635
  m457 --> m635
  m459 --> m635
  m460 --> m635
  m461 --> m635
  m462 --> m635
  m465 --> m635
  m466 --> m635
  m467 --> m635
  m468 --> m635
  m469 --> m635
  m470 --> m635
  m471 --> m635
  m472 --> m635
  m473 --> m635
  m474 --> m635
  m475 --> m635
  m476 --> m635
  m477 --> m635
  m478 --> m635
  m479 --> m635
  m480 --> m635
  m481 --> m635
  m482 --> m635
  m483 --> m635
  m484 --> m635
  m485 --> m635
  m486 --> m635
  m487 --> m635
  m488 --> m635
  m489 --> m635
  m490 --> m635
  m491 --> m635
  m492 --> m635
  m493 --> m635
  m494 --> m635
  m495 --> m635
  m496 --> m635
  m497 --> m635
  m498 --> m635
  m499 --> m635
  m500 --> m635
  m501 --> m635
  m502 --> m635
  m503 --> m635
  m504 --> m635
  m505 --> m635
  m506 --> m635
  m507 --> m635
  m508 --> m635
  m510 --> m635
  m511 --> m635
  m512 --> m635
  m513 --> m635
  m514 --> m635
  m515 --> m635
  m517 --> m635
  m519 --> m635
  m520 --> m635
  m521 --> m635
  m522 --> m635
  m523 --> m635
  m524 --> m635
  m525 --> m635
  m528 --> m635
  m529 --> m635
  m530 --> m635
  m531 --> m635
  m532 --> m635
  m533 --> m635
  m534 --> m635
  m535 --> m635
  m536 --> m635
  m537 --> m635
  m538 --> m635
  m539 --> m635
  m540 --> m635
  m541 --> m635
  m542 --> m635
  m543 --> m635
  m544 --> m635
  m545 --> m635
  m546 --> m635
  m547 --> m635
  m548 --> m635
  m549 --> m635
  m550 --> m635
  m551 --> m635
  m552 --> m635
  m553 --> m635
  m554 --> m635
  m555 --> m635
  m556 --> m635
  m557 --> m635
  m558 --> m635
  m559 --> m635
  m560 --> m635
  m561 --> m635
  m562 --> m635
  m563 --> m635
  m564 --> m635
  m565 --> m635
  m566 --> m635
  m567 --> m635
  m568 --> m635
  m569 --> m635
  m570 --> m635
  m571 --> m635
  m572 --> m635
  m573 --> m635
  m574 --> m635
  m575 --> m635
  m576 --> m635
  m577 --> m635
  m578 --> m635
  m579 --> m635
  m580 --> m635
  m581 --> m635
  m582 --> m635
  m583 --> m635
  m584 --> m635
  m585 --> m635
  m586 --> m635
  m587 --> m635
  m588 --> m635
  m589 --> m635
  m590 --> m635
  m608 --> m635
  m66 --> m635
  m92 --> m635
  m93 --> m635
  m613 --> m635
  m599 --> m635
  m600 --> m635
  m602 --> m635
  m603 --> m635
  m18 --> m636
  m20 --> m636
  m634 --> m636
  m635 --> m636
```
