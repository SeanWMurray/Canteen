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
    m506["ITA.S3.CorporateYear"]
    m507["ITA.S50.BadDebtPersonalUse"]
    m508["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m509["Lemmas.SuperficialLoss"]
    m510["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m511["Transactions.SpouseRepurchase"]
    m512["Transactions.SiblingAndLateRepurchase"]
    m513["Transactions.TfsaContribution"]
    m514["Transactions.HoldcoRepurchase"]
    m515["Transactions.Crystallization"]
    m516["Transactions.SaleThroughHoldco"]
    m517["Transactions.PostMortemPipeline"]
    m518["Transactions.EstateFreeze"]
    m519["Transactions.DonatingShares"]
    m520["Transactions.InvestmentIncomeIntegration"]
    m521["Transactions.EligibleDesignation"]
    m522["Transactions.CrystallizationMinimumTax"]
    m523["Transactions.DebtSwap"]
    m524["Transactions.AttendantCare"]
    m525["Transactions.PensionSplit"]
    m526["Transactions.SalaryOrDividend"]
    m527["Transactions.SupportArrears"]
    m528["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m529["Blueprints.SuperficialLoss"]
    m530["Blueprints.SpouseRepurchase"]
    m531["Blueprints.SiblingAndLateRepurchase"]
    m532["Blueprints.TfsaContribution"]
    m533["Blueprints.HoldcoRepurchase"]
    m534["Blueprints.Crystallization"]
    m535["Blueprints.SaleThroughHoldco"]
    m536["Blueprints.PostMortemPipeline"]
    m537["Blueprints.EstateFreeze"]
    m538["Blueprints.DonatingShares"]
    m539["Blueprints.InvestmentIncomeIntegration"]
    m540["Blueprints.EligibleDesignation"]
    m541["Blueprints.CrystallizationMinimumTax"]
    m542["Blueprints.DebtSwap"]
    m543["Blueprints.AttendantCare"]
    m544["Blueprints.PensionSplit"]
    m545["Blueprints.SalaryOrDividend"]
    m546["Blueprints.SupportArrears"]
    m547["Blueprints.SisterCompanyRepurchase"]
    m548["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m549["Graphs.All"]
  end
  subgraph Root["Root"]
    m550["Canteen"]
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
  m43 --> m506
  m44 --> m506
  m56 --> m506
  m106 --> m506
  m97 --> m506
  m107 --> m506
  m99 --> m506
  m59 --> m506
  m12 --> m507
  m10 --> m507
  m2 --> m507
  m23 --> m508
  m23 --> m509
  m37 --> m510
  m24 --> m511
  m509 --> m511
  m27 --> m511
  m28 --> m511
  m24 --> m512
  m28 --> m512
  m509 --> m512
  m36 --> m513
  m28 --> m513
  m36 --> m514
  m27 --> m514
  m29 --> m514
  m51 --> m515
  m52 --> m515
  m55 --> m515
  m27 --> m515
  m56 --> m516
  m59 --> m516
  m47 --> m517
  m51 --> m517
  m55 --> m517
  m60 --> m518
  m95 --> m518
  m100 --> m519
  m91 --> m520
  m97 --> m520
  m91 --> m521
  m99 --> m521
  m100 --> m522
  m100 --> m523
  m27 --> m523
  m100 --> m524
  m100 --> m525
  m100 --> m526
  m96 --> m526
  m100 --> m527
  m37 --> m528
  m29 --> m528
  m16 --> m529
  m509 --> m529
  m26 --> m529
  m27 --> m529
  m28 --> m529
  m31 --> m529
  m46 --> m529
  m47 --> m529
  m49 --> m529
  m53 --> m529
  m58 --> m529
  m60 --> m529
  m61 --> m529
  m62 --> m529
  m63 --> m529
  m64 --> m529
  m66 --> m529
  m67 --> m529
  m92 --> m529
  m93 --> m529
  m94 --> m529
  m95 --> m529
  m98 --> m529
  m100 --> m529
  m101 --> m529
  m102 --> m529
  m103 --> m529
  m104 --> m529
  m105 --> m529
  m108 --> m529
  m109 --> m529
  m110 --> m529
  m111 --> m529
  m112 --> m529
  m113 --> m529
  m114 --> m529
  m115 --> m529
  m116 --> m529
  m118 --> m529
  m120 --> m529
  m121 --> m529
  m122 --> m529
  m123 --> m529
  m124 --> m529
  m125 --> m529
  m126 --> m529
  m127 --> m529
  m128 --> m529
  m129 --> m529
  m131 --> m529
  m132 --> m529
  m133 --> m529
  m134 --> m529
  m135 --> m529
  m136 --> m529
  m139 --> m529
  m140 --> m529
  m141 --> m529
  m143 --> m529
  m144 --> m529
  m145 --> m529
  m146 --> m529
  m147 --> m529
  m148 --> m529
  m149 --> m529
  m150 --> m529
  m151 --> m529
  m152 --> m529
  m153 --> m529
  m154 --> m529
  m155 --> m529
  m156 --> m529
  m157 --> m529
  m158 --> m529
  m159 --> m529
  m160 --> m529
  m161 --> m529
  m162 --> m529
  m163 --> m529
  m164 --> m529
  m165 --> m529
  m166 --> m529
  m167 --> m529
  m168 --> m529
  m169 --> m529
  m171 --> m529
  m172 --> m529
  m173 --> m529
  m174 --> m529
  m175 --> m529
  m176 --> m529
  m178 --> m529
  m179 --> m529
  m180 --> m529
  m181 --> m529
  m182 --> m529
  m183 --> m529
  m184 --> m529
  m185 --> m529
  m186 --> m529
  m187 --> m529
  m188 --> m529
  m190 --> m529
  m191 --> m529
  m192 --> m529
  m193 --> m529
  m194 --> m529
  m195 --> m529
  m196 --> m529
  m197 --> m529
  m198 --> m529
  m200 --> m529
  m201 --> m529
  m202 --> m529
  m203 --> m529
  m204 --> m529
  m205 --> m529
  m207 --> m529
  m209 --> m529
  m212 --> m529
  m213 --> m529
  m214 --> m529
  m215 --> m529
  m216 --> m529
  m217 --> m529
  m218 --> m529
  m219 --> m529
  m220 --> m529
  m221 --> m529
  m222 --> m529
  m223 --> m529
  m224 --> m529
  m225 --> m529
  m226 --> m529
  m227 --> m529
  m228 --> m529
  m229 --> m529
  m230 --> m529
  m231 --> m529
  m233 --> m529
  m237 --> m529
  m238 --> m529
  m239 --> m529
  m240 --> m529
  m241 --> m529
  m242 --> m529
  m243 --> m529
  m244 --> m529
  m245 --> m529
  m246 --> m529
  m247 --> m529
  m248 --> m529
  m250 --> m529
  m251 --> m529
  m252 --> m529
  m253 --> m529
  m254 --> m529
  m255 --> m529
  m257 --> m529
  m258 --> m529
  m259 --> m529
  m260 --> m529
  m261 --> m529
  m262 --> m529
  m263 --> m529
  m264 --> m529
  m265 --> m529
  m266 --> m529
  m267 --> m529
  m268 --> m529
  m269 --> m529
  m270 --> m529
  m271 --> m529
  m272 --> m529
  m273 --> m529
  m274 --> m529
  m275 --> m529
  m276 --> m529
  m277 --> m529
  m278 --> m529
  m279 --> m529
  m280 --> m529
  m281 --> m529
  m283 --> m529
  m284 --> m529
  m285 --> m529
  m286 --> m529
  m287 --> m529
  m288 --> m529
  m289 --> m529
  m290 --> m529
  m291 --> m529
  m292 --> m529
  m293 --> m529
  m294 --> m529
  m295 --> m529
  m296 --> m529
  m297 --> m529
  m298 --> m529
  m299 --> m529
  m301 --> m529
  m302 --> m529
  m303 --> m529
  m304 --> m529
  m305 --> m529
  m306 --> m529
  m307 --> m529
  m308 --> m529
  m309 --> m529
  m310 --> m529
  m312 --> m529
  m313 --> m529
  m314 --> m529
  m315 --> m529
  m316 --> m529
  m317 --> m529
  m318 --> m529
  m319 --> m529
  m320 --> m529
  m321 --> m529
  m322 --> m529
  m323 --> m529
  m324 --> m529
  m325 --> m529
  m326 --> m529
  m327 --> m529
  m328 --> m529
  m329 --> m529
  m330 --> m529
  m331 --> m529
  m332 --> m529
  m333 --> m529
  m334 --> m529
  m335 --> m529
  m336 --> m529
  m337 --> m529
  m338 --> m529
  m339 --> m529
  m340 --> m529
  m341 --> m529
  m342 --> m529
  m343 --> m529
  m344 --> m529
  m345 --> m529
  m346 --> m529
  m347 --> m529
  m348 --> m529
  m349 --> m529
  m350 --> m529
  m351 --> m529
  m352 --> m529
  m353 --> m529
  m354 --> m529
  m355 --> m529
  m356 --> m529
  m357 --> m529
  m358 --> m529
  m359 --> m529
  m360 --> m529
  m361 --> m529
  m362 --> m529
  m363 --> m529
  m364 --> m529
  m365 --> m529
  m366 --> m529
  m367 --> m529
  m368 --> m529
  m369 --> m529
  m370 --> m529
  m371 --> m529
  m372 --> m529
  m373 --> m529
  m374 --> m529
  m375 --> m529
  m376 --> m529
  m377 --> m529
  m378 --> m529
  m379 --> m529
  m380 --> m529
  m381 --> m529
  m382 --> m529
  m383 --> m529
  m384 --> m529
  m385 --> m529
  m386 --> m529
  m387 --> m529
  m388 --> m529
  m389 --> m529
  m390 --> m529
  m391 --> m529
  m392 --> m529
  m393 --> m529
  m394 --> m529
  m395 --> m529
  m396 --> m529
  m397 --> m529
  m398 --> m529
  m400 --> m529
  m401 --> m529
  m402 --> m529
  m403 --> m529
  m404 --> m529
  m405 --> m529
  m406 --> m529
  m407 --> m529
  m408 --> m529
  m409 --> m529
  m410 --> m529
  m413 --> m529
  m414 --> m529
  m415 --> m529
  m416 --> m529
  m417 --> m529
  m418 --> m529
  m419 --> m529
  m420 --> m529
  m421 --> m529
  m422 --> m529
  m423 --> m529
  m424 --> m529
  m425 --> m529
  m426 --> m529
  m427 --> m529
  m428 --> m529
  m429 --> m529
  m430 --> m529
  m431 --> m529
  m432 --> m529
  m433 --> m529
  m434 --> m529
  m435 --> m529
  m436 --> m529
  m437 --> m529
  m438 --> m529
  m439 --> m529
  m440 --> m529
  m441 --> m529
  m442 --> m529
  m443 --> m529
  m444 --> m529
  m445 --> m529
  m446 --> m529
  m447 --> m529
  m448 --> m529
  m449 --> m529
  m450 --> m529
  m451 --> m529
  m452 --> m529
  m453 --> m529
  m454 --> m529
  m455 --> m529
  m456 --> m529
  m457 --> m529
  m458 --> m529
  m459 --> m529
  m460 --> m529
  m461 --> m529
  m462 --> m529
  m463 --> m529
  m464 --> m529
  m465 --> m529
  m466 --> m529
  m467 --> m529
  m468 --> m529
  m469 --> m529
  m470 --> m529
  m471 --> m529
  m472 --> m529
  m473 --> m529
  m474 --> m529
  m475 --> m529
  m476 --> m529
  m477 --> m529
  m478 --> m529
  m479 --> m529
  m480 --> m529
  m481 --> m529
  m482 --> m529
  m483 --> m529
  m484 --> m529
  m485 --> m529
  m486 --> m529
  m487 --> m529
  m488 --> m529
  m489 --> m529
  m490 --> m529
  m491 --> m529
  m492 --> m529
  m493 --> m529
  m494 --> m529
  m495 --> m529
  m496 --> m529
  m497 --> m529
  m498 --> m529
  m499 --> m529
  m500 --> m529
  m501 --> m529
  m502 --> m529
  m503 --> m529
  m504 --> m529
  m505 --> m529
  m137 --> m529
  m138 --> m529
  m506 --> m529
  m507 --> m529
  m510 --> m529
  m16 --> m530
  m511 --> m530
  m25 --> m530
  m508 --> m530
  m42 --> m530
  m16 --> m531
  m17 --> m531
  m512 --> m531
  m508 --> m531
  m16 --> m532
  m17 --> m532
  m513 --> m532
  m508 --> m532
  m16 --> m533
  m514 --> m533
  m508 --> m533
  m16 --> m534
  m515 --> m534
  m16 --> m535
  m516 --> m535
  m16 --> m536
  m517 --> m536
  m16 --> m537
  m518 --> m537
  m16 --> m538
  m519 --> m538
  m16 --> m539
  m520 --> m539
  m16 --> m540
  m521 --> m540
  m16 --> m541
  m522 --> m541
  m16 --> m542
  m523 --> m542
  m16 --> m543
  m524 --> m543
  m16 --> m544
  m525 --> m544
  m16 --> m545
  m526 --> m545
  m16 --> m546
  m527 --> m546
  m16 --> m547
  m528 --> m547
  m529 --> m548
  m530 --> m548
  m531 --> m548
  m532 --> m548
  m533 --> m548
  m547 --> m548
  m534 --> m548
  m535 --> m548
  m536 --> m548
  m537 --> m548
  m538 --> m548
  m539 --> m548
  m540 --> m548
  m541 --> m548
  m542 --> m548
  m543 --> m548
  m544 --> m548
  m545 --> m548
  m546 --> m548
  m22 --> m549
  m21 --> m549
  m508 --> m549
  m26 --> m549
  m511 --> m549
  m512 --> m549
  m513 --> m549
  m514 --> m549
  m31 --> m549
  m507 --> m549
  m46 --> m549
  m47 --> m549
  m49 --> m549
  m53 --> m549
  m61 --> m549
  m63 --> m549
  m98 --> m549
  m101 --> m549
  m102 --> m549
  m103 --> m549
  m104 --> m549
  m105 --> m549
  m108 --> m549
  m109 --> m549
  m110 --> m549
  m111 --> m549
  m112 --> m549
  m113 --> m549
  m114 --> m549
  m115 --> m549
  m116 --> m549
  m118 --> m549
  m120 --> m549
  m121 --> m549
  m122 --> m549
  m123 --> m549
  m124 --> m549
  m125 --> m549
  m126 --> m549
  m127 --> m549
  m128 --> m549
  m129 --> m549
  m131 --> m549
  m132 --> m549
  m133 --> m549
  m134 --> m549
  m135 --> m549
  m136 --> m549
  m137 --> m549
  m138 --> m549
  m139 --> m549
  m140 --> m549
  m141 --> m549
  m143 --> m549
  m144 --> m549
  m145 --> m549
  m146 --> m549
  m147 --> m549
  m148 --> m549
  m149 --> m549
  m150 --> m549
  m151 --> m549
  m152 --> m549
  m153 --> m549
  m154 --> m549
  m155 --> m549
  m156 --> m549
  m157 --> m549
  m158 --> m549
  m159 --> m549
  m160 --> m549
  m161 --> m549
  m162 --> m549
  m163 --> m549
  m164 --> m549
  m165 --> m549
  m166 --> m549
  m167 --> m549
  m168 --> m549
  m169 --> m549
  m171 --> m549
  m172 --> m549
  m173 --> m549
  m174 --> m549
  m175 --> m549
  m176 --> m549
  m178 --> m549
  m179 --> m549
  m180 --> m549
  m181 --> m549
  m182 --> m549
  m183 --> m549
  m184 --> m549
  m185 --> m549
  m186 --> m549
  m187 --> m549
  m188 --> m549
  m190 --> m549
  m191 --> m549
  m192 --> m549
  m193 --> m549
  m194 --> m549
  m195 --> m549
  m196 --> m549
  m197 --> m549
  m198 --> m549
  m200 --> m549
  m201 --> m549
  m202 --> m549
  m203 --> m549
  m204 --> m549
  m205 --> m549
  m207 --> m549
  m209 --> m549
  m212 --> m549
  m213 --> m549
  m214 --> m549
  m215 --> m549
  m216 --> m549
  m217 --> m549
  m218 --> m549
  m219 --> m549
  m220 --> m549
  m221 --> m549
  m222 --> m549
  m223 --> m549
  m224 --> m549
  m225 --> m549
  m226 --> m549
  m227 --> m549
  m228 --> m549
  m229 --> m549
  m230 --> m549
  m231 --> m549
  m233 --> m549
  m237 --> m549
  m238 --> m549
  m239 --> m549
  m240 --> m549
  m241 --> m549
  m242 --> m549
  m243 --> m549
  m244 --> m549
  m245 --> m549
  m246 --> m549
  m247 --> m549
  m248 --> m549
  m250 --> m549
  m251 --> m549
  m252 --> m549
  m253 --> m549
  m254 --> m549
  m255 --> m549
  m257 --> m549
  m258 --> m549
  m259 --> m549
  m260 --> m549
  m261 --> m549
  m262 --> m549
  m263 --> m549
  m264 --> m549
  m265 --> m549
  m266 --> m549
  m267 --> m549
  m268 --> m549
  m269 --> m549
  m270 --> m549
  m271 --> m549
  m272 --> m549
  m273 --> m549
  m274 --> m549
  m275 --> m549
  m276 --> m549
  m277 --> m549
  m278 --> m549
  m279 --> m549
  m280 --> m549
  m281 --> m549
  m283 --> m549
  m284 --> m549
  m285 --> m549
  m286 --> m549
  m287 --> m549
  m288 --> m549
  m289 --> m549
  m290 --> m549
  m291 --> m549
  m292 --> m549
  m293 --> m549
  m294 --> m549
  m295 --> m549
  m296 --> m549
  m297 --> m549
  m298 --> m549
  m299 --> m549
  m301 --> m549
  m302 --> m549
  m303 --> m549
  m304 --> m549
  m305 --> m549
  m306 --> m549
  m307 --> m549
  m308 --> m549
  m309 --> m549
  m310 --> m549
  m312 --> m549
  m313 --> m549
  m314 --> m549
  m315 --> m549
  m316 --> m549
  m317 --> m549
  m318 --> m549
  m319 --> m549
  m320 --> m549
  m321 --> m549
  m322 --> m549
  m323 --> m549
  m324 --> m549
  m325 --> m549
  m326 --> m549
  m327 --> m549
  m328 --> m549
  m329 --> m549
  m330 --> m549
  m331 --> m549
  m332 --> m549
  m333 --> m549
  m334 --> m549
  m335 --> m549
  m336 --> m549
  m337 --> m549
  m338 --> m549
  m339 --> m549
  m340 --> m549
  m341 --> m549
  m342 --> m549
  m343 --> m549
  m344 --> m549
  m345 --> m549
  m346 --> m549
  m347 --> m549
  m348 --> m549
  m349 --> m549
  m350 --> m549
  m351 --> m549
  m352 --> m549
  m353 --> m549
  m354 --> m549
  m355 --> m549
  m356 --> m549
  m357 --> m549
  m358 --> m549
  m359 --> m549
  m360 --> m549
  m361 --> m549
  m362 --> m549
  m363 --> m549
  m364 --> m549
  m365 --> m549
  m366 --> m549
  m367 --> m549
  m368 --> m549
  m369 --> m549
  m370 --> m549
  m371 --> m549
  m372 --> m549
  m373 --> m549
  m374 --> m549
  m375 --> m549
  m376 --> m549
  m377 --> m549
  m378 --> m549
  m379 --> m549
  m380 --> m549
  m381 --> m549
  m382 --> m549
  m383 --> m549
  m384 --> m549
  m385 --> m549
  m386 --> m549
  m387 --> m549
  m388 --> m549
  m389 --> m549
  m390 --> m549
  m391 --> m549
  m392 --> m549
  m393 --> m549
  m394 --> m549
  m395 --> m549
  m396 --> m549
  m397 --> m549
  m398 --> m549
  m400 --> m549
  m401 --> m549
  m402 --> m549
  m403 --> m549
  m404 --> m549
  m405 --> m549
  m406 --> m549
  m407 --> m549
  m408 --> m549
  m409 --> m549
  m410 --> m549
  m413 --> m549
  m414 --> m549
  m415 --> m549
  m416 --> m549
  m417 --> m549
  m418 --> m549
  m419 --> m549
  m420 --> m549
  m421 --> m549
  m422 --> m549
  m423 --> m549
  m424 --> m549
  m425 --> m549
  m426 --> m549
  m427 --> m549
  m428 --> m549
  m429 --> m549
  m430 --> m549
  m431 --> m549
  m432 --> m549
  m433 --> m549
  m434 --> m549
  m435 --> m549
  m436 --> m549
  m437 --> m549
  m438 --> m549
  m439 --> m549
  m440 --> m549
  m441 --> m549
  m442 --> m549
  m443 --> m549
  m444 --> m549
  m445 --> m549
  m446 --> m549
  m447 --> m549
  m448 --> m549
  m449 --> m549
  m450 --> m549
  m451 --> m549
  m452 --> m549
  m453 --> m549
  m454 --> m549
  m455 --> m549
  m456 --> m549
  m457 --> m549
  m458 --> m549
  m459 --> m549
  m460 --> m549
  m461 --> m549
  m462 --> m549
  m463 --> m549
  m464 --> m549
  m465 --> m549
  m466 --> m549
  m467 --> m549
  m468 --> m549
  m469 --> m549
  m470 --> m549
  m471 --> m549
  m472 --> m549
  m473 --> m549
  m474 --> m549
  m475 --> m549
  m476 --> m549
  m477 --> m549
  m478 --> m549
  m479 --> m549
  m480 --> m549
  m481 --> m549
  m482 --> m549
  m483 --> m549
  m484 --> m549
  m485 --> m549
  m486 --> m549
  m487 --> m549
  m488 --> m549
  m489 --> m549
  m490 --> m549
  m491 --> m549
  m492 --> m549
  m493 --> m549
  m494 --> m549
  m495 --> m549
  m496 --> m549
  m497 --> m549
  m498 --> m549
  m499 --> m549
  m500 --> m549
  m501 --> m549
  m502 --> m549
  m503 --> m549
  m504 --> m549
  m505 --> m549
  m506 --> m549
  m523 --> m549
  m66 --> m549
  m92 --> m549
  m93 --> m549
  m528 --> m549
  m515 --> m549
  m516 --> m549
  m518 --> m549
  m18 --> m550
  m20 --> m550
  m548 --> m550
  m549 --> m550
```
