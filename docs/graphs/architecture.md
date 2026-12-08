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
    m495["ITA.S3.CorporateYear"]
    m496["ITA.S50.BadDebtPersonalUse"]
    m497["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m498["Lemmas.SuperficialLoss"]
    m499["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m500["Transactions.SpouseRepurchase"]
    m501["Transactions.SiblingAndLateRepurchase"]
    m502["Transactions.TfsaContribution"]
    m503["Transactions.HoldcoRepurchase"]
    m504["Transactions.Crystallization"]
    m505["Transactions.SaleThroughHoldco"]
    m506["Transactions.PostMortemPipeline"]
    m507["Transactions.EstateFreeze"]
    m508["Transactions.DonatingShares"]
    m509["Transactions.InvestmentIncomeIntegration"]
    m510["Transactions.EligibleDesignation"]
    m511["Transactions.CrystallizationMinimumTax"]
    m512["Transactions.DebtSwap"]
    m513["Transactions.AttendantCare"]
    m514["Transactions.PensionSplit"]
    m515["Transactions.SalaryOrDividend"]
    m516["Transactions.SupportArrears"]
    m517["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m518["Blueprints.SuperficialLoss"]
    m519["Blueprints.SpouseRepurchase"]
    m520["Blueprints.SiblingAndLateRepurchase"]
    m521["Blueprints.TfsaContribution"]
    m522["Blueprints.HoldcoRepurchase"]
    m523["Blueprints.Crystallization"]
    m524["Blueprints.SaleThroughHoldco"]
    m525["Blueprints.PostMortemPipeline"]
    m526["Blueprints.EstateFreeze"]
    m527["Blueprints.DonatingShares"]
    m528["Blueprints.InvestmentIncomeIntegration"]
    m529["Blueprints.EligibleDesignation"]
    m530["Blueprints.CrystallizationMinimumTax"]
    m531["Blueprints.DebtSwap"]
    m532["Blueprints.AttendantCare"]
    m533["Blueprints.PensionSplit"]
    m534["Blueprints.SalaryOrDividend"]
    m535["Blueprints.SupportArrears"]
    m536["Blueprints.SisterCompanyRepurchase"]
    m537["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m538["Graphs.All"]
  end
  subgraph Root["Root"]
    m539["Canteen"]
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
  m43 --> m495
  m44 --> m495
  m56 --> m495
  m106 --> m495
  m97 --> m495
  m107 --> m495
  m99 --> m495
  m59 --> m495
  m12 --> m496
  m10 --> m496
  m2 --> m496
  m23 --> m497
  m23 --> m498
  m37 --> m499
  m24 --> m500
  m498 --> m500
  m27 --> m500
  m28 --> m500
  m24 --> m501
  m28 --> m501
  m498 --> m501
  m36 --> m502
  m28 --> m502
  m36 --> m503
  m27 --> m503
  m29 --> m503
  m51 --> m504
  m52 --> m504
  m55 --> m504
  m27 --> m504
  m56 --> m505
  m59 --> m505
  m47 --> m506
  m51 --> m506
  m55 --> m506
  m60 --> m507
  m95 --> m507
  m100 --> m508
  m91 --> m509
  m97 --> m509
  m91 --> m510
  m99 --> m510
  m100 --> m511
  m100 --> m512
  m27 --> m512
  m100 --> m513
  m100 --> m514
  m100 --> m515
  m96 --> m515
  m100 --> m516
  m37 --> m517
  m29 --> m517
  m16 --> m518
  m498 --> m518
  m26 --> m518
  m27 --> m518
  m28 --> m518
  m31 --> m518
  m46 --> m518
  m47 --> m518
  m49 --> m518
  m53 --> m518
  m58 --> m518
  m60 --> m518
  m61 --> m518
  m62 --> m518
  m63 --> m518
  m64 --> m518
  m66 --> m518
  m67 --> m518
  m92 --> m518
  m93 --> m518
  m94 --> m518
  m95 --> m518
  m98 --> m518
  m100 --> m518
  m101 --> m518
  m102 --> m518
  m103 --> m518
  m104 --> m518
  m105 --> m518
  m108 --> m518
  m109 --> m518
  m110 --> m518
  m111 --> m518
  m112 --> m518
  m113 --> m518
  m114 --> m518
  m115 --> m518
  m116 --> m518
  m118 --> m518
  m120 --> m518
  m121 --> m518
  m122 --> m518
  m123 --> m518
  m124 --> m518
  m125 --> m518
  m126 --> m518
  m127 --> m518
  m128 --> m518
  m129 --> m518
  m130 --> m518
  m131 --> m518
  m132 --> m518
  m133 --> m518
  m134 --> m518
  m135 --> m518
  m136 --> m518
  m139 --> m518
  m140 --> m518
  m141 --> m518
  m143 --> m518
  m144 --> m518
  m145 --> m518
  m146 --> m518
  m147 --> m518
  m148 --> m518
  m149 --> m518
  m150 --> m518
  m151 --> m518
  m152 --> m518
  m153 --> m518
  m154 --> m518
  m155 --> m518
  m156 --> m518
  m157 --> m518
  m158 --> m518
  m159 --> m518
  m160 --> m518
  m161 --> m518
  m162 --> m518
  m163 --> m518
  m164 --> m518
  m165 --> m518
  m166 --> m518
  m167 --> m518
  m168 --> m518
  m169 --> m518
  m171 --> m518
  m172 --> m518
  m173 --> m518
  m174 --> m518
  m175 --> m518
  m176 --> m518
  m178 --> m518
  m179 --> m518
  m180 --> m518
  m181 --> m518
  m182 --> m518
  m183 --> m518
  m184 --> m518
  m185 --> m518
  m186 --> m518
  m187 --> m518
  m188 --> m518
  m190 --> m518
  m191 --> m518
  m192 --> m518
  m193 --> m518
  m194 --> m518
  m195 --> m518
  m196 --> m518
  m197 --> m518
  m198 --> m518
  m200 --> m518
  m201 --> m518
  m202 --> m518
  m203 --> m518
  m204 --> m518
  m205 --> m518
  m207 --> m518
  m209 --> m518
  m211 --> m518
  m212 --> m518
  m213 --> m518
  m214 --> m518
  m215 --> m518
  m216 --> m518
  m217 --> m518
  m218 --> m518
  m219 --> m518
  m220 --> m518
  m221 --> m518
  m222 --> m518
  m223 --> m518
  m224 --> m518
  m225 --> m518
  m226 --> m518
  m227 --> m518
  m228 --> m518
  m229 --> m518
  m230 --> m518
  m231 --> m518
  m233 --> m518
  m237 --> m518
  m238 --> m518
  m239 --> m518
  m240 --> m518
  m241 --> m518
  m242 --> m518
  m243 --> m518
  m244 --> m518
  m245 --> m518
  m246 --> m518
  m247 --> m518
  m248 --> m518
  m250 --> m518
  m251 --> m518
  m252 --> m518
  m253 --> m518
  m254 --> m518
  m255 --> m518
  m257 --> m518
  m258 --> m518
  m259 --> m518
  m260 --> m518
  m261 --> m518
  m262 --> m518
  m263 --> m518
  m264 --> m518
  m265 --> m518
  m266 --> m518
  m267 --> m518
  m268 --> m518
  m269 --> m518
  m270 --> m518
  m271 --> m518
  m272 --> m518
  m273 --> m518
  m274 --> m518
  m275 --> m518
  m276 --> m518
  m277 --> m518
  m278 --> m518
  m279 --> m518
  m280 --> m518
  m281 --> m518
  m283 --> m518
  m284 --> m518
  m285 --> m518
  m286 --> m518
  m287 --> m518
  m288 --> m518
  m289 --> m518
  m290 --> m518
  m291 --> m518
  m292 --> m518
  m293 --> m518
  m294 --> m518
  m295 --> m518
  m296 --> m518
  m297 --> m518
  m298 --> m518
  m299 --> m518
  m301 --> m518
  m302 --> m518
  m303 --> m518
  m304 --> m518
  m305 --> m518
  m306 --> m518
  m307 --> m518
  m308 --> m518
  m309 --> m518
  m310 --> m518
  m312 --> m518
  m313 --> m518
  m314 --> m518
  m315 --> m518
  m316 --> m518
  m317 --> m518
  m318 --> m518
  m319 --> m518
  m320 --> m518
  m321 --> m518
  m322 --> m518
  m323 --> m518
  m324 --> m518
  m325 --> m518
  m326 --> m518
  m327 --> m518
  m328 --> m518
  m329 --> m518
  m330 --> m518
  m331 --> m518
  m332 --> m518
  m333 --> m518
  m334 --> m518
  m335 --> m518
  m336 --> m518
  m337 --> m518
  m338 --> m518
  m339 --> m518
  m340 --> m518
  m341 --> m518
  m342 --> m518
  m343 --> m518
  m344 --> m518
  m345 --> m518
  m346 --> m518
  m347 --> m518
  m348 --> m518
  m349 --> m518
  m350 --> m518
  m351 --> m518
  m352 --> m518
  m353 --> m518
  m354 --> m518
  m355 --> m518
  m356 --> m518
  m357 --> m518
  m358 --> m518
  m359 --> m518
  m360 --> m518
  m361 --> m518
  m362 --> m518
  m363 --> m518
  m364 --> m518
  m365 --> m518
  m366 --> m518
  m367 --> m518
  m368 --> m518
  m369 --> m518
  m370 --> m518
  m371 --> m518
  m372 --> m518
  m373 --> m518
  m374 --> m518
  m375 --> m518
  m376 --> m518
  m377 --> m518
  m378 --> m518
  m379 --> m518
  m380 --> m518
  m381 --> m518
  m382 --> m518
  m383 --> m518
  m384 --> m518
  m385 --> m518
  m386 --> m518
  m387 --> m518
  m388 --> m518
  m389 --> m518
  m390 --> m518
  m391 --> m518
  m392 --> m518
  m393 --> m518
  m394 --> m518
  m395 --> m518
  m396 --> m518
  m397 --> m518
  m398 --> m518
  m400 --> m518
  m401 --> m518
  m402 --> m518
  m403 --> m518
  m404 --> m518
  m405 --> m518
  m406 --> m518
  m407 --> m518
  m408 --> m518
  m409 --> m518
  m410 --> m518
  m413 --> m518
  m414 --> m518
  m415 --> m518
  m416 --> m518
  m417 --> m518
  m418 --> m518
  m419 --> m518
  m420 --> m518
  m421 --> m518
  m422 --> m518
  m423 --> m518
  m424 --> m518
  m425 --> m518
  m426 --> m518
  m427 --> m518
  m428 --> m518
  m429 --> m518
  m430 --> m518
  m431 --> m518
  m432 --> m518
  m433 --> m518
  m434 --> m518
  m435 --> m518
  m436 --> m518
  m437 --> m518
  m438 --> m518
  m439 --> m518
  m440 --> m518
  m441 --> m518
  m442 --> m518
  m443 --> m518
  m444 --> m518
  m445 --> m518
  m446 --> m518
  m447 --> m518
  m448 --> m518
  m449 --> m518
  m450 --> m518
  m451 --> m518
  m452 --> m518
  m453 --> m518
  m454 --> m518
  m455 --> m518
  m456 --> m518
  m457 --> m518
  m458 --> m518
  m459 --> m518
  m460 --> m518
  m461 --> m518
  m462 --> m518
  m463 --> m518
  m464 --> m518
  m465 --> m518
  m466 --> m518
  m467 --> m518
  m468 --> m518
  m469 --> m518
  m470 --> m518
  m471 --> m518
  m472 --> m518
  m473 --> m518
  m474 --> m518
  m475 --> m518
  m476 --> m518
  m477 --> m518
  m478 --> m518
  m479 --> m518
  m480 --> m518
  m481 --> m518
  m482 --> m518
  m483 --> m518
  m484 --> m518
  m485 --> m518
  m486 --> m518
  m487 --> m518
  m488 --> m518
  m489 --> m518
  m490 --> m518
  m491 --> m518
  m492 --> m518
  m493 --> m518
  m494 --> m518
  m137 --> m518
  m138 --> m518
  m495 --> m518
  m496 --> m518
  m499 --> m518
  m16 --> m519
  m500 --> m519
  m25 --> m519
  m497 --> m519
  m42 --> m519
  m16 --> m520
  m17 --> m520
  m501 --> m520
  m497 --> m520
  m16 --> m521
  m17 --> m521
  m502 --> m521
  m497 --> m521
  m16 --> m522
  m503 --> m522
  m497 --> m522
  m16 --> m523
  m504 --> m523
  m16 --> m524
  m505 --> m524
  m16 --> m525
  m506 --> m525
  m16 --> m526
  m507 --> m526
  m16 --> m527
  m508 --> m527
  m16 --> m528
  m509 --> m528
  m16 --> m529
  m510 --> m529
  m16 --> m530
  m511 --> m530
  m16 --> m531
  m512 --> m531
  m16 --> m532
  m513 --> m532
  m16 --> m533
  m514 --> m533
  m16 --> m534
  m515 --> m534
  m16 --> m535
  m516 --> m535
  m16 --> m536
  m517 --> m536
  m518 --> m537
  m519 --> m537
  m520 --> m537
  m521 --> m537
  m522 --> m537
  m536 --> m537
  m523 --> m537
  m524 --> m537
  m525 --> m537
  m526 --> m537
  m527 --> m537
  m528 --> m537
  m529 --> m537
  m530 --> m537
  m531 --> m537
  m532 --> m537
  m533 --> m537
  m534 --> m537
  m535 --> m537
  m22 --> m538
  m21 --> m538
  m497 --> m538
  m26 --> m538
  m500 --> m538
  m501 --> m538
  m502 --> m538
  m503 --> m538
  m31 --> m538
  m496 --> m538
  m46 --> m538
  m47 --> m538
  m49 --> m538
  m53 --> m538
  m61 --> m538
  m63 --> m538
  m98 --> m538
  m101 --> m538
  m102 --> m538
  m103 --> m538
  m104 --> m538
  m105 --> m538
  m108 --> m538
  m109 --> m538
  m110 --> m538
  m111 --> m538
  m112 --> m538
  m113 --> m538
  m114 --> m538
  m115 --> m538
  m116 --> m538
  m118 --> m538
  m120 --> m538
  m121 --> m538
  m122 --> m538
  m123 --> m538
  m124 --> m538
  m125 --> m538
  m126 --> m538
  m127 --> m538
  m128 --> m538
  m129 --> m538
  m130 --> m538
  m131 --> m538
  m132 --> m538
  m133 --> m538
  m134 --> m538
  m135 --> m538
  m136 --> m538
  m137 --> m538
  m138 --> m538
  m139 --> m538
  m140 --> m538
  m141 --> m538
  m143 --> m538
  m144 --> m538
  m145 --> m538
  m146 --> m538
  m147 --> m538
  m148 --> m538
  m149 --> m538
  m150 --> m538
  m151 --> m538
  m152 --> m538
  m153 --> m538
  m154 --> m538
  m155 --> m538
  m156 --> m538
  m157 --> m538
  m158 --> m538
  m159 --> m538
  m160 --> m538
  m161 --> m538
  m162 --> m538
  m163 --> m538
  m164 --> m538
  m165 --> m538
  m166 --> m538
  m167 --> m538
  m168 --> m538
  m169 --> m538
  m171 --> m538
  m172 --> m538
  m173 --> m538
  m174 --> m538
  m175 --> m538
  m176 --> m538
  m178 --> m538
  m179 --> m538
  m180 --> m538
  m181 --> m538
  m182 --> m538
  m183 --> m538
  m184 --> m538
  m185 --> m538
  m186 --> m538
  m187 --> m538
  m188 --> m538
  m190 --> m538
  m191 --> m538
  m192 --> m538
  m193 --> m538
  m194 --> m538
  m195 --> m538
  m196 --> m538
  m197 --> m538
  m198 --> m538
  m200 --> m538
  m201 --> m538
  m202 --> m538
  m203 --> m538
  m204 --> m538
  m205 --> m538
  m207 --> m538
  m209 --> m538
  m211 --> m538
  m212 --> m538
  m213 --> m538
  m214 --> m538
  m215 --> m538
  m216 --> m538
  m217 --> m538
  m218 --> m538
  m219 --> m538
  m220 --> m538
  m221 --> m538
  m222 --> m538
  m223 --> m538
  m224 --> m538
  m225 --> m538
  m226 --> m538
  m227 --> m538
  m228 --> m538
  m229 --> m538
  m230 --> m538
  m231 --> m538
  m233 --> m538
  m237 --> m538
  m238 --> m538
  m239 --> m538
  m240 --> m538
  m241 --> m538
  m242 --> m538
  m243 --> m538
  m244 --> m538
  m245 --> m538
  m246 --> m538
  m247 --> m538
  m248 --> m538
  m250 --> m538
  m251 --> m538
  m252 --> m538
  m253 --> m538
  m254 --> m538
  m255 --> m538
  m257 --> m538
  m258 --> m538
  m259 --> m538
  m260 --> m538
  m261 --> m538
  m262 --> m538
  m263 --> m538
  m264 --> m538
  m265 --> m538
  m266 --> m538
  m267 --> m538
  m268 --> m538
  m269 --> m538
  m270 --> m538
  m271 --> m538
  m272 --> m538
  m273 --> m538
  m274 --> m538
  m275 --> m538
  m276 --> m538
  m277 --> m538
  m278 --> m538
  m279 --> m538
  m280 --> m538
  m281 --> m538
  m283 --> m538
  m284 --> m538
  m285 --> m538
  m286 --> m538
  m287 --> m538
  m288 --> m538
  m289 --> m538
  m290 --> m538
  m291 --> m538
  m292 --> m538
  m293 --> m538
  m294 --> m538
  m295 --> m538
  m296 --> m538
  m297 --> m538
  m298 --> m538
  m299 --> m538
  m301 --> m538
  m302 --> m538
  m303 --> m538
  m304 --> m538
  m305 --> m538
  m306 --> m538
  m307 --> m538
  m308 --> m538
  m309 --> m538
  m310 --> m538
  m312 --> m538
  m313 --> m538
  m314 --> m538
  m315 --> m538
  m316 --> m538
  m317 --> m538
  m318 --> m538
  m319 --> m538
  m320 --> m538
  m321 --> m538
  m322 --> m538
  m323 --> m538
  m324 --> m538
  m325 --> m538
  m326 --> m538
  m327 --> m538
  m328 --> m538
  m329 --> m538
  m330 --> m538
  m331 --> m538
  m332 --> m538
  m333 --> m538
  m334 --> m538
  m335 --> m538
  m336 --> m538
  m337 --> m538
  m338 --> m538
  m339 --> m538
  m340 --> m538
  m341 --> m538
  m342 --> m538
  m343 --> m538
  m344 --> m538
  m345 --> m538
  m346 --> m538
  m347 --> m538
  m348 --> m538
  m349 --> m538
  m350 --> m538
  m351 --> m538
  m352 --> m538
  m353 --> m538
  m354 --> m538
  m355 --> m538
  m356 --> m538
  m357 --> m538
  m358 --> m538
  m359 --> m538
  m360 --> m538
  m361 --> m538
  m362 --> m538
  m363 --> m538
  m364 --> m538
  m365 --> m538
  m366 --> m538
  m367 --> m538
  m368 --> m538
  m369 --> m538
  m370 --> m538
  m371 --> m538
  m372 --> m538
  m373 --> m538
  m374 --> m538
  m375 --> m538
  m376 --> m538
  m377 --> m538
  m378 --> m538
  m379 --> m538
  m380 --> m538
  m381 --> m538
  m382 --> m538
  m383 --> m538
  m384 --> m538
  m385 --> m538
  m386 --> m538
  m387 --> m538
  m388 --> m538
  m389 --> m538
  m390 --> m538
  m391 --> m538
  m392 --> m538
  m393 --> m538
  m394 --> m538
  m395 --> m538
  m396 --> m538
  m397 --> m538
  m398 --> m538
  m400 --> m538
  m401 --> m538
  m402 --> m538
  m403 --> m538
  m404 --> m538
  m405 --> m538
  m406 --> m538
  m407 --> m538
  m408 --> m538
  m409 --> m538
  m410 --> m538
  m413 --> m538
  m414 --> m538
  m415 --> m538
  m416 --> m538
  m417 --> m538
  m418 --> m538
  m419 --> m538
  m420 --> m538
  m421 --> m538
  m422 --> m538
  m423 --> m538
  m424 --> m538
  m425 --> m538
  m426 --> m538
  m427 --> m538
  m428 --> m538
  m429 --> m538
  m430 --> m538
  m431 --> m538
  m432 --> m538
  m433 --> m538
  m434 --> m538
  m435 --> m538
  m436 --> m538
  m437 --> m538
  m438 --> m538
  m439 --> m538
  m440 --> m538
  m441 --> m538
  m442 --> m538
  m443 --> m538
  m444 --> m538
  m445 --> m538
  m446 --> m538
  m447 --> m538
  m448 --> m538
  m449 --> m538
  m450 --> m538
  m451 --> m538
  m452 --> m538
  m453 --> m538
  m454 --> m538
  m455 --> m538
  m456 --> m538
  m457 --> m538
  m458 --> m538
  m459 --> m538
  m460 --> m538
  m461 --> m538
  m462 --> m538
  m463 --> m538
  m464 --> m538
  m465 --> m538
  m466 --> m538
  m467 --> m538
  m468 --> m538
  m469 --> m538
  m470 --> m538
  m471 --> m538
  m472 --> m538
  m473 --> m538
  m474 --> m538
  m475 --> m538
  m476 --> m538
  m477 --> m538
  m478 --> m538
  m479 --> m538
  m480 --> m538
  m481 --> m538
  m482 --> m538
  m483 --> m538
  m484 --> m538
  m485 --> m538
  m486 --> m538
  m487 --> m538
  m488 --> m538
  m489 --> m538
  m490 --> m538
  m491 --> m538
  m492 --> m538
  m493 --> m538
  m494 --> m538
  m495 --> m538
  m512 --> m538
  m66 --> m538
  m92 --> m538
  m93 --> m538
  m517 --> m538
  m504 --> m538
  m505 --> m538
  m507 --> m538
  m18 --> m539
  m20 --> m539
  m537 --> m539
  m538 --> m539
```
