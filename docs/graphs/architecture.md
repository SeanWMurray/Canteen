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
    m575["ITA.S3.CorporateYear"]
    m576["ITA.S50.BadDebtPersonalUse"]
    m577["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m578["Lemmas.SuperficialLoss"]
    m579["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m580["Transactions.SpouseRepurchase"]
    m581["Transactions.SiblingAndLateRepurchase"]
    m582["Transactions.TfsaContribution"]
    m583["Transactions.HoldcoRepurchase"]
    m584["Transactions.Crystallization"]
    m585["Transactions.SaleThroughHoldco"]
    m586["Transactions.PostMortemPipeline"]
    m587["Transactions.EstateFreeze"]
    m588["Transactions.FamilyTrustFreeze"]
    m589["Transactions.DonatingShares"]
    m590["Transactions.InvestmentIncomeIntegration"]
    m591["Transactions.EligibleDesignation"]
    m592["Transactions.CrystallizationMinimumTax"]
    m593["Transactions.DebtSwap"]
    m594["Transactions.AttendantCare"]
    m595["Transactions.PensionSplit"]
    m596["Transactions.SalaryOrDividend"]
    m597["Transactions.SupportArrears"]
    m598["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m599["Blueprints.SuperficialLoss"]
    m600["Blueprints.SpouseRepurchase"]
    m601["Blueprints.SiblingAndLateRepurchase"]
    m602["Blueprints.TfsaContribution"]
    m603["Blueprints.HoldcoRepurchase"]
    m604["Blueprints.Crystallization"]
    m605["Blueprints.SaleThroughHoldco"]
    m606["Blueprints.PostMortemPipeline"]
    m607["Blueprints.EstateFreeze"]
    m608["Blueprints.FamilyTrustFreeze"]
    m609["Blueprints.DonatingShares"]
    m610["Blueprints.InvestmentIncomeIntegration"]
    m611["Blueprints.EligibleDesignation"]
    m612["Blueprints.CrystallizationMinimumTax"]
    m613["Blueprints.DebtSwap"]
    m614["Blueprints.AttendantCare"]
    m615["Blueprints.PensionSplit"]
    m616["Blueprints.SalaryOrDividend"]
    m617["Blueprints.SupportArrears"]
    m618["Blueprints.SisterCompanyRepurchase"]
    m619["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m620["Graphs.All"]
  end
  subgraph Root["Root"]
    m621["Canteen"]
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
  m43 --> m575
  m44 --> m575
  m56 --> m575
  m106 --> m575
  m97 --> m575
  m107 --> m575
  m99 --> m575
  m59 --> m575
  m12 --> m576
  m10 --> m576
  m2 --> m576
  m23 --> m577
  m23 --> m578
  m37 --> m579
  m24 --> m580
  m578 --> m580
  m27 --> m580
  m28 --> m580
  m24 --> m581
  m28 --> m581
  m578 --> m581
  m36 --> m582
  m28 --> m582
  m36 --> m583
  m27 --> m583
  m29 --> m583
  m51 --> m584
  m52 --> m584
  m55 --> m584
  m27 --> m584
  m56 --> m585
  m59 --> m585
  m47 --> m586
  m51 --> m586
  m55 --> m586
  m60 --> m587
  m95 --> m587
  m60 --> m588
  m95 --> m588
  m122 --> m588
  m124 --> m588
  m125 --> m588
  m527 --> m588
  m100 --> m588
  m47 --> m588
  m100 --> m589
  m91 --> m590
  m97 --> m590
  m91 --> m591
  m99 --> m591
  m100 --> m592
  m100 --> m593
  m27 --> m593
  m100 --> m594
  m100 --> m595
  m100 --> m596
  m96 --> m596
  m100 --> m597
  m37 --> m598
  m29 --> m598
  m16 --> m599
  m578 --> m599
  m26 --> m599
  m27 --> m599
  m28 --> m599
  m31 --> m599
  m46 --> m599
  m47 --> m599
  m49 --> m599
  m53 --> m599
  m58 --> m599
  m60 --> m599
  m61 --> m599
  m62 --> m599
  m63 --> m599
  m64 --> m599
  m66 --> m599
  m67 --> m599
  m92 --> m599
  m93 --> m599
  m94 --> m599
  m95 --> m599
  m98 --> m599
  m100 --> m599
  m101 --> m599
  m102 --> m599
  m103 --> m599
  m104 --> m599
  m105 --> m599
  m108 --> m599
  m109 --> m599
  m110 --> m599
  m111 --> m599
  m112 --> m599
  m113 --> m599
  m114 --> m599
  m115 --> m599
  m118 --> m599
  m120 --> m599
  m121 --> m599
  m122 --> m599
  m123 --> m599
  m124 --> m599
  m125 --> m599
  m126 --> m599
  m127 --> m599
  m128 --> m599
  m131 --> m599
  m132 --> m599
  m133 --> m599
  m134 --> m599
  m136 --> m599
  m139 --> m599
  m140 --> m599
  m141 --> m599
  m143 --> m599
  m144 --> m599
  m145 --> m599
  m146 --> m599
  m147 --> m599
  m148 --> m599
  m149 --> m599
  m150 --> m599
  m151 --> m599
  m152 --> m599
  m153 --> m599
  m155 --> m599
  m156 --> m599
  m157 --> m599
  m158 --> m599
  m159 --> m599
  m160 --> m599
  m161 --> m599
  m162 --> m599
  m163 --> m599
  m164 --> m599
  m165 --> m599
  m166 --> m599
  m167 --> m599
  m168 --> m599
  m169 --> m599
  m171 --> m599
  m172 --> m599
  m173 --> m599
  m174 --> m599
  m175 --> m599
  m176 --> m599
  m178 --> m599
  m179 --> m599
  m180 --> m599
  m182 --> m599
  m183 --> m599
  m184 --> m599
  m185 --> m599
  m186 --> m599
  m187 --> m599
  m188 --> m599
  m190 --> m599
  m191 --> m599
  m192 --> m599
  m193 --> m599
  m194 --> m599
  m195 --> m599
  m196 --> m599
  m197 --> m599
  m198 --> m599
  m200 --> m599
  m203 --> m599
  m204 --> m599
  m205 --> m599
  m209 --> m599
  m212 --> m599
  m213 --> m599
  m214 --> m599
  m215 --> m599
  m216 --> m599
  m217 --> m599
  m218 --> m599
  m219 --> m599
  m220 --> m599
  m221 --> m599
  m222 --> m599
  m223 --> m599
  m224 --> m599
  m225 --> m599
  m226 --> m599
  m227 --> m599
  m228 --> m599
  m229 --> m599
  m230 --> m599
  m231 --> m599
  m233 --> m599
  m237 --> m599
  m238 --> m599
  m240 --> m599
  m241 --> m599
  m242 --> m599
  m243 --> m599
  m245 --> m599
  m246 --> m599
  m247 --> m599
  m248 --> m599
  m250 --> m599
  m251 --> m599
  m252 --> m599
  m253 --> m599
  m255 --> m599
  m257 --> m599
  m258 --> m599
  m260 --> m599
  m262 --> m599
  m263 --> m599
  m266 --> m599
  m267 --> m599
  m268 --> m599
  m269 --> m599
  m270 --> m599
  m271 --> m599
  m272 --> m599
  m273 --> m599
  m277 --> m599
  m278 --> m599
  m279 --> m599
  m280 --> m599
  m281 --> m599
  m283 --> m599
  m284 --> m599
  m285 --> m599
  m286 --> m599
  m287 --> m599
  m288 --> m599
  m289 --> m599
  m290 --> m599
  m291 --> m599
  m292 --> m599
  m293 --> m599
  m294 --> m599
  m295 --> m599
  m296 --> m599
  m297 --> m599
  m298 --> m599
  m299 --> m599
  m301 --> m599
  m302 --> m599
  m303 --> m599
  m304 --> m599
  m305 --> m599
  m306 --> m599
  m307 --> m599
  m308 --> m599
  m309 --> m599
  m310 --> m599
  m312 --> m599
  m313 --> m599
  m314 --> m599
  m316 --> m599
  m317 --> m599
  m318 --> m599
  m319 --> m599
  m320 --> m599
  m321 --> m599
  m322 --> m599
  m323 --> m599
  m324 --> m599
  m326 --> m599
  m327 --> m599
  m328 --> m599
  m329 --> m599
  m330 --> m599
  m331 --> m599
  m332 --> m599
  m333 --> m599
  m334 --> m599
  m335 --> m599
  m336 --> m599
  m337 --> m599
  m338 --> m599
  m340 --> m599
  m341 --> m599
  m342 --> m599
  m343 --> m599
  m344 --> m599
  m345 --> m599
  m346 --> m599
  m347 --> m599
  m348 --> m599
  m349 --> m599
  m350 --> m599
  m351 --> m599
  m352 --> m599
  m353 --> m599
  m354 --> m599
  m355 --> m599
  m356 --> m599
  m357 --> m599
  m358 --> m599
  m359 --> m599
  m360 --> m599
  m361 --> m599
  m362 --> m599
  m363 --> m599
  m364 --> m599
  m365 --> m599
  m366 --> m599
  m367 --> m599
  m368 --> m599
  m369 --> m599
  m370 --> m599
  m371 --> m599
  m372 --> m599
  m374 --> m599
  m375 --> m599
  m376 --> m599
  m377 --> m599
  m378 --> m599
  m379 --> m599
  m380 --> m599
  m381 --> m599
  m382 --> m599
  m383 --> m599
  m384 --> m599
  m385 --> m599
  m386 --> m599
  m387 --> m599
  m388 --> m599
  m389 --> m599
  m390 --> m599
  m391 --> m599
  m392 --> m599
  m393 --> m599
  m394 --> m599
  m395 --> m599
  m396 --> m599
  m397 --> m599
  m398 --> m599
  m400 --> m599
  m401 --> m599
  m402 --> m599
  m403 --> m599
  m404 --> m599
  m405 --> m599
  m406 --> m599
  m407 --> m599
  m409 --> m599
  m410 --> m599
  m413 --> m599
  m414 --> m599
  m415 --> m599
  m416 --> m599
  m417 --> m599
  m418 --> m599
  m419 --> m599
  m420 --> m599
  m421 --> m599
  m422 --> m599
  m423 --> m599
  m424 --> m599
  m425 --> m599
  m426 --> m599
  m427 --> m599
  m428 --> m599
  m429 --> m599
  m430 --> m599
  m431 --> m599
  m432 --> m599
  m433 --> m599
  m434 --> m599
  m435 --> m599
  m436 --> m599
  m437 --> m599
  m438 --> m599
  m439 --> m599
  m440 --> m599
  m441 --> m599
  m442 --> m599
  m443 --> m599
  m444 --> m599
  m445 --> m599
  m446 --> m599
  m447 --> m599
  m448 --> m599
  m449 --> m599
  m450 --> m599
  m451 --> m599
  m452 --> m599
  m453 --> m599
  m454 --> m599
  m455 --> m599
  m456 --> m599
  m457 --> m599
  m459 --> m599
  m460 --> m599
  m461 --> m599
  m462 --> m599
  m464 --> m599
  m465 --> m599
  m466 --> m599
  m467 --> m599
  m468 --> m599
  m469 --> m599
  m470 --> m599
  m471 --> m599
  m472 --> m599
  m473 --> m599
  m474 --> m599
  m475 --> m599
  m476 --> m599
  m477 --> m599
  m478 --> m599
  m479 --> m599
  m480 --> m599
  m481 --> m599
  m482 --> m599
  m483 --> m599
  m484 --> m599
  m485 --> m599
  m486 --> m599
  m487 --> m599
  m488 --> m599
  m489 --> m599
  m490 --> m599
  m491 --> m599
  m492 --> m599
  m493 --> m599
  m494 --> m599
  m495 --> m599
  m496 --> m599
  m497 --> m599
  m498 --> m599
  m499 --> m599
  m500 --> m599
  m501 --> m599
  m502 --> m599
  m503 --> m599
  m504 --> m599
  m505 --> m599
  m506 --> m599
  m507 --> m599
  m508 --> m599
  m510 --> m599
  m511 --> m599
  m512 --> m599
  m513 --> m599
  m514 --> m599
  m515 --> m599
  m517 --> m599
  m519 --> m599
  m520 --> m599
  m521 --> m599
  m522 --> m599
  m523 --> m599
  m524 --> m599
  m525 --> m599
  m528 --> m599
  m529 --> m599
  m530 --> m599
  m531 --> m599
  m532 --> m599
  m533 --> m599
  m534 --> m599
  m535 --> m599
  m536 --> m599
  m537 --> m599
  m538 --> m599
  m539 --> m599
  m540 --> m599
  m541 --> m599
  m542 --> m599
  m543 --> m599
  m544 --> m599
  m545 --> m599
  m546 --> m599
  m547 --> m599
  m548 --> m599
  m549 --> m599
  m550 --> m599
  m551 --> m599
  m552 --> m599
  m553 --> m599
  m554 --> m599
  m555 --> m599
  m556 --> m599
  m557 --> m599
  m558 --> m599
  m559 --> m599
  m560 --> m599
  m561 --> m599
  m562 --> m599
  m563 --> m599
  m564 --> m599
  m565 --> m599
  m566 --> m599
  m567 --> m599
  m568 --> m599
  m569 --> m599
  m570 --> m599
  m571 --> m599
  m572 --> m599
  m573 --> m599
  m574 --> m599
  m527 --> m599
  m137 --> m599
  m138 --> m599
  m575 --> m599
  m576 --> m599
  m579 --> m599
  m16 --> m600
  m580 --> m600
  m25 --> m600
  m577 --> m600
  m42 --> m600
  m16 --> m601
  m17 --> m601
  m581 --> m601
  m577 --> m601
  m16 --> m602
  m17 --> m602
  m582 --> m602
  m577 --> m602
  m16 --> m603
  m583 --> m603
  m577 --> m603
  m16 --> m604
  m584 --> m604
  m16 --> m605
  m585 --> m605
  m16 --> m606
  m586 --> m606
  m16 --> m607
  m587 --> m607
  m16 --> m608
  m588 --> m608
  m16 --> m609
  m589 --> m609
  m16 --> m610
  m590 --> m610
  m16 --> m611
  m591 --> m611
  m16 --> m612
  m592 --> m612
  m16 --> m613
  m593 --> m613
  m16 --> m614
  m594 --> m614
  m16 --> m615
  m595 --> m615
  m16 --> m616
  m596 --> m616
  m16 --> m617
  m597 --> m617
  m16 --> m618
  m598 --> m618
  m599 --> m619
  m600 --> m619
  m601 --> m619
  m602 --> m619
  m603 --> m619
  m618 --> m619
  m604 --> m619
  m605 --> m619
  m606 --> m619
  m607 --> m619
  m608 --> m619
  m609 --> m619
  m610 --> m619
  m611 --> m619
  m612 --> m619
  m613 --> m619
  m614 --> m619
  m615 --> m619
  m616 --> m619
  m617 --> m619
  m22 --> m620
  m21 --> m620
  m577 --> m620
  m26 --> m620
  m580 --> m620
  m581 --> m620
  m582 --> m620
  m583 --> m620
  m31 --> m620
  m576 --> m620
  m46 --> m620
  m49 --> m620
  m53 --> m620
  m61 --> m620
  m63 --> m620
  m98 --> m620
  m101 --> m620
  m102 --> m620
  m103 --> m620
  m104 --> m620
  m105 --> m620
  m108 --> m620
  m109 --> m620
  m110 --> m620
  m111 --> m620
  m112 --> m620
  m113 --> m620
  m114 --> m620
  m115 --> m620
  m118 --> m620
  m120 --> m620
  m121 --> m620
  m123 --> m620
  m126 --> m620
  m127 --> m620
  m128 --> m620
  m131 --> m620
  m132 --> m620
  m133 --> m620
  m134 --> m620
  m136 --> m620
  m137 --> m620
  m138 --> m620
  m139 --> m620
  m140 --> m620
  m141 --> m620
  m143 --> m620
  m144 --> m620
  m145 --> m620
  m146 --> m620
  m147 --> m620
  m148 --> m620
  m149 --> m620
  m150 --> m620
  m151 --> m620
  m152 --> m620
  m153 --> m620
  m155 --> m620
  m156 --> m620
  m157 --> m620
  m158 --> m620
  m159 --> m620
  m160 --> m620
  m161 --> m620
  m162 --> m620
  m163 --> m620
  m164 --> m620
  m165 --> m620
  m166 --> m620
  m167 --> m620
  m168 --> m620
  m169 --> m620
  m171 --> m620
  m172 --> m620
  m173 --> m620
  m174 --> m620
  m175 --> m620
  m176 --> m620
  m178 --> m620
  m179 --> m620
  m180 --> m620
  m182 --> m620
  m183 --> m620
  m184 --> m620
  m185 --> m620
  m186 --> m620
  m187 --> m620
  m188 --> m620
  m190 --> m620
  m191 --> m620
  m192 --> m620
  m193 --> m620
  m194 --> m620
  m195 --> m620
  m196 --> m620
  m197 --> m620
  m198 --> m620
  m200 --> m620
  m203 --> m620
  m204 --> m620
  m205 --> m620
  m209 --> m620
  m212 --> m620
  m213 --> m620
  m214 --> m620
  m215 --> m620
  m216 --> m620
  m217 --> m620
  m218 --> m620
  m219 --> m620
  m220 --> m620
  m221 --> m620
  m222 --> m620
  m223 --> m620
  m224 --> m620
  m225 --> m620
  m226 --> m620
  m227 --> m620
  m228 --> m620
  m229 --> m620
  m230 --> m620
  m231 --> m620
  m233 --> m620
  m237 --> m620
  m238 --> m620
  m240 --> m620
  m241 --> m620
  m242 --> m620
  m243 --> m620
  m245 --> m620
  m246 --> m620
  m247 --> m620
  m248 --> m620
  m250 --> m620
  m251 --> m620
  m252 --> m620
  m253 --> m620
  m255 --> m620
  m257 --> m620
  m258 --> m620
  m260 --> m620
  m262 --> m620
  m263 --> m620
  m266 --> m620
  m267 --> m620
  m268 --> m620
  m269 --> m620
  m270 --> m620
  m271 --> m620
  m272 --> m620
  m273 --> m620
  m277 --> m620
  m278 --> m620
  m279 --> m620
  m280 --> m620
  m281 --> m620
  m283 --> m620
  m284 --> m620
  m285 --> m620
  m286 --> m620
  m287 --> m620
  m288 --> m620
  m289 --> m620
  m290 --> m620
  m291 --> m620
  m292 --> m620
  m293 --> m620
  m294 --> m620
  m295 --> m620
  m296 --> m620
  m297 --> m620
  m298 --> m620
  m299 --> m620
  m301 --> m620
  m302 --> m620
  m303 --> m620
  m304 --> m620
  m305 --> m620
  m306 --> m620
  m307 --> m620
  m308 --> m620
  m309 --> m620
  m310 --> m620
  m312 --> m620
  m313 --> m620
  m314 --> m620
  m316 --> m620
  m317 --> m620
  m318 --> m620
  m319 --> m620
  m320 --> m620
  m321 --> m620
  m322 --> m620
  m323 --> m620
  m324 --> m620
  m326 --> m620
  m327 --> m620
  m328 --> m620
  m329 --> m620
  m330 --> m620
  m331 --> m620
  m332 --> m620
  m333 --> m620
  m334 --> m620
  m335 --> m620
  m336 --> m620
  m337 --> m620
  m338 --> m620
  m340 --> m620
  m341 --> m620
  m342 --> m620
  m343 --> m620
  m344 --> m620
  m345 --> m620
  m346 --> m620
  m347 --> m620
  m348 --> m620
  m349 --> m620
  m350 --> m620
  m351 --> m620
  m352 --> m620
  m353 --> m620
  m354 --> m620
  m355 --> m620
  m356 --> m620
  m357 --> m620
  m358 --> m620
  m359 --> m620
  m360 --> m620
  m361 --> m620
  m362 --> m620
  m363 --> m620
  m364 --> m620
  m365 --> m620
  m366 --> m620
  m367 --> m620
  m368 --> m620
  m369 --> m620
  m370 --> m620
  m371 --> m620
  m372 --> m620
  m374 --> m620
  m375 --> m620
  m376 --> m620
  m377 --> m620
  m378 --> m620
  m379 --> m620
  m380 --> m620
  m381 --> m620
  m382 --> m620
  m383 --> m620
  m384 --> m620
  m385 --> m620
  m386 --> m620
  m387 --> m620
  m388 --> m620
  m389 --> m620
  m390 --> m620
  m391 --> m620
  m392 --> m620
  m393 --> m620
  m394 --> m620
  m395 --> m620
  m396 --> m620
  m397 --> m620
  m398 --> m620
  m400 --> m620
  m401 --> m620
  m402 --> m620
  m403 --> m620
  m404 --> m620
  m405 --> m620
  m406 --> m620
  m407 --> m620
  m409 --> m620
  m410 --> m620
  m413 --> m620
  m414 --> m620
  m415 --> m620
  m416 --> m620
  m417 --> m620
  m418 --> m620
  m419 --> m620
  m420 --> m620
  m421 --> m620
  m422 --> m620
  m423 --> m620
  m424 --> m620
  m425 --> m620
  m426 --> m620
  m427 --> m620
  m428 --> m620
  m429 --> m620
  m430 --> m620
  m431 --> m620
  m432 --> m620
  m433 --> m620
  m434 --> m620
  m435 --> m620
  m436 --> m620
  m437 --> m620
  m438 --> m620
  m439 --> m620
  m440 --> m620
  m441 --> m620
  m442 --> m620
  m443 --> m620
  m444 --> m620
  m445 --> m620
  m446 --> m620
  m447 --> m620
  m448 --> m620
  m449 --> m620
  m450 --> m620
  m451 --> m620
  m452 --> m620
  m453 --> m620
  m454 --> m620
  m455 --> m620
  m456 --> m620
  m457 --> m620
  m459 --> m620
  m460 --> m620
  m461 --> m620
  m462 --> m620
  m464 --> m620
  m465 --> m620
  m466 --> m620
  m467 --> m620
  m468 --> m620
  m469 --> m620
  m470 --> m620
  m471 --> m620
  m472 --> m620
  m473 --> m620
  m474 --> m620
  m475 --> m620
  m476 --> m620
  m477 --> m620
  m478 --> m620
  m479 --> m620
  m480 --> m620
  m481 --> m620
  m482 --> m620
  m483 --> m620
  m484 --> m620
  m485 --> m620
  m486 --> m620
  m487 --> m620
  m488 --> m620
  m489 --> m620
  m490 --> m620
  m491 --> m620
  m492 --> m620
  m493 --> m620
  m494 --> m620
  m495 --> m620
  m496 --> m620
  m497 --> m620
  m498 --> m620
  m499 --> m620
  m500 --> m620
  m501 --> m620
  m502 --> m620
  m503 --> m620
  m504 --> m620
  m505 --> m620
  m506 --> m620
  m507 --> m620
  m508 --> m620
  m510 --> m620
  m511 --> m620
  m512 --> m620
  m513 --> m620
  m514 --> m620
  m515 --> m620
  m517 --> m620
  m519 --> m620
  m520 --> m620
  m521 --> m620
  m522 --> m620
  m523 --> m620
  m524 --> m620
  m525 --> m620
  m528 --> m620
  m529 --> m620
  m530 --> m620
  m531 --> m620
  m532 --> m620
  m533 --> m620
  m534 --> m620
  m535 --> m620
  m536 --> m620
  m537 --> m620
  m538 --> m620
  m539 --> m620
  m540 --> m620
  m541 --> m620
  m542 --> m620
  m543 --> m620
  m544 --> m620
  m545 --> m620
  m546 --> m620
  m547 --> m620
  m548 --> m620
  m549 --> m620
  m550 --> m620
  m551 --> m620
  m552 --> m620
  m553 --> m620
  m554 --> m620
  m555 --> m620
  m556 --> m620
  m557 --> m620
  m558 --> m620
  m559 --> m620
  m560 --> m620
  m561 --> m620
  m562 --> m620
  m563 --> m620
  m564 --> m620
  m565 --> m620
  m566 --> m620
  m567 --> m620
  m568 --> m620
  m569 --> m620
  m570 --> m620
  m571 --> m620
  m572 --> m620
  m573 --> m620
  m574 --> m620
  m575 --> m620
  m593 --> m620
  m66 --> m620
  m92 --> m620
  m93 --> m620
  m598 --> m620
  m584 --> m620
  m585 --> m620
  m587 --> m620
  m588 --> m620
  m18 --> m621
  m20 --> m621
  m619 --> m621
  m620 --> m621
```
