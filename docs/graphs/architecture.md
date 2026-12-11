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
    m528["ITA.S3.CorporateYear"]
    m529["ITA.S50.BadDebtPersonalUse"]
    m530["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m531["Lemmas.SuperficialLoss"]
    m532["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m533["Transactions.SpouseRepurchase"]
    m534["Transactions.SiblingAndLateRepurchase"]
    m535["Transactions.TfsaContribution"]
    m536["Transactions.HoldcoRepurchase"]
    m537["Transactions.Crystallization"]
    m538["Transactions.SaleThroughHoldco"]
    m539["Transactions.PostMortemPipeline"]
    m540["Transactions.EstateFreeze"]
    m541["Transactions.FamilyTrustFreeze"]
    m542["Transactions.DonatingShares"]
    m543["Transactions.InvestmentIncomeIntegration"]
    m544["Transactions.EligibleDesignation"]
    m545["Transactions.CrystallizationMinimumTax"]
    m546["Transactions.DebtSwap"]
    m547["Transactions.AttendantCare"]
    m548["Transactions.PensionSplit"]
    m549["Transactions.SalaryOrDividend"]
    m550["Transactions.SupportArrears"]
    m551["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m552["Blueprints.SuperficialLoss"]
    m553["Blueprints.SpouseRepurchase"]
    m554["Blueprints.SiblingAndLateRepurchase"]
    m555["Blueprints.TfsaContribution"]
    m556["Blueprints.HoldcoRepurchase"]
    m557["Blueprints.Crystallization"]
    m558["Blueprints.SaleThroughHoldco"]
    m559["Blueprints.PostMortemPipeline"]
    m560["Blueprints.EstateFreeze"]
    m561["Blueprints.FamilyTrustFreeze"]
    m562["Blueprints.DonatingShares"]
    m563["Blueprints.InvestmentIncomeIntegration"]
    m564["Blueprints.EligibleDesignation"]
    m565["Blueprints.CrystallizationMinimumTax"]
    m566["Blueprints.DebtSwap"]
    m567["Blueprints.AttendantCare"]
    m568["Blueprints.PensionSplit"]
    m569["Blueprints.SalaryOrDividend"]
    m570["Blueprints.SupportArrears"]
    m571["Blueprints.SisterCompanyRepurchase"]
    m572["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m573["Graphs.All"]
  end
  subgraph Root["Root"]
    m574["Canteen"]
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
  m43 --> m528
  m44 --> m528
  m56 --> m528
  m106 --> m528
  m97 --> m528
  m107 --> m528
  m99 --> m528
  m59 --> m528
  m12 --> m529
  m10 --> m529
  m2 --> m529
  m23 --> m530
  m23 --> m531
  m37 --> m532
  m24 --> m533
  m531 --> m533
  m27 --> m533
  m28 --> m533
  m24 --> m534
  m28 --> m534
  m531 --> m534
  m36 --> m535
  m28 --> m535
  m36 --> m536
  m27 --> m536
  m29 --> m536
  m51 --> m537
  m52 --> m537
  m55 --> m537
  m27 --> m537
  m56 --> m538
  m59 --> m538
  m47 --> m539
  m51 --> m539
  m55 --> m539
  m60 --> m540
  m95 --> m540
  m60 --> m541
  m95 --> m541
  m122 --> m541
  m124 --> m541
  m125 --> m541
  m527 --> m541
  m100 --> m541
  m47 --> m541
  m100 --> m542
  m91 --> m543
  m97 --> m543
  m91 --> m544
  m99 --> m544
  m100 --> m545
  m100 --> m546
  m27 --> m546
  m100 --> m547
  m100 --> m548
  m100 --> m549
  m96 --> m549
  m100 --> m550
  m37 --> m551
  m29 --> m551
  m16 --> m552
  m531 --> m552
  m26 --> m552
  m27 --> m552
  m28 --> m552
  m31 --> m552
  m46 --> m552
  m47 --> m552
  m49 --> m552
  m53 --> m552
  m58 --> m552
  m60 --> m552
  m61 --> m552
  m62 --> m552
  m63 --> m552
  m64 --> m552
  m66 --> m552
  m67 --> m552
  m92 --> m552
  m93 --> m552
  m94 --> m552
  m95 --> m552
  m98 --> m552
  m100 --> m552
  m101 --> m552
  m102 --> m552
  m103 --> m552
  m104 --> m552
  m105 --> m552
  m108 --> m552
  m109 --> m552
  m110 --> m552
  m111 --> m552
  m112 --> m552
  m113 --> m552
  m114 --> m552
  m115 --> m552
  m118 --> m552
  m120 --> m552
  m121 --> m552
  m122 --> m552
  m123 --> m552
  m124 --> m552
  m125 --> m552
  m126 --> m552
  m127 --> m552
  m128 --> m552
  m131 --> m552
  m132 --> m552
  m133 --> m552
  m134 --> m552
  m136 --> m552
  m139 --> m552
  m140 --> m552
  m141 --> m552
  m143 --> m552
  m144 --> m552
  m145 --> m552
  m146 --> m552
  m147 --> m552
  m148 --> m552
  m149 --> m552
  m150 --> m552
  m151 --> m552
  m152 --> m552
  m153 --> m552
  m155 --> m552
  m156 --> m552
  m157 --> m552
  m158 --> m552
  m159 --> m552
  m160 --> m552
  m161 --> m552
  m162 --> m552
  m163 --> m552
  m164 --> m552
  m165 --> m552
  m166 --> m552
  m167 --> m552
  m168 --> m552
  m169 --> m552
  m171 --> m552
  m172 --> m552
  m173 --> m552
  m174 --> m552
  m175 --> m552
  m176 --> m552
  m178 --> m552
  m179 --> m552
  m180 --> m552
  m181 --> m552
  m182 --> m552
  m183 --> m552
  m184 --> m552
  m185 --> m552
  m186 --> m552
  m187 --> m552
  m188 --> m552
  m190 --> m552
  m191 --> m552
  m192 --> m552
  m193 --> m552
  m194 --> m552
  m195 --> m552
  m196 --> m552
  m197 --> m552
  m198 --> m552
  m200 --> m552
  m201 --> m552
  m202 --> m552
  m203 --> m552
  m204 --> m552
  m205 --> m552
  m207 --> m552
  m209 --> m552
  m212 --> m552
  m213 --> m552
  m214 --> m552
  m215 --> m552
  m216 --> m552
  m217 --> m552
  m218 --> m552
  m219 --> m552
  m220 --> m552
  m221 --> m552
  m222 --> m552
  m223 --> m552
  m224 --> m552
  m225 --> m552
  m226 --> m552
  m227 --> m552
  m228 --> m552
  m229 --> m552
  m230 --> m552
  m231 --> m552
  m233 --> m552
  m237 --> m552
  m238 --> m552
  m240 --> m552
  m241 --> m552
  m242 --> m552
  m243 --> m552
  m244 --> m552
  m245 --> m552
  m246 --> m552
  m247 --> m552
  m248 --> m552
  m250 --> m552
  m251 --> m552
  m252 --> m552
  m253 --> m552
  m255 --> m552
  m257 --> m552
  m258 --> m552
  m259 --> m552
  m260 --> m552
  m261 --> m552
  m262 --> m552
  m263 --> m552
  m266 --> m552
  m267 --> m552
  m268 --> m552
  m269 --> m552
  m270 --> m552
  m271 --> m552
  m272 --> m552
  m273 --> m552
  m274 --> m552
  m275 --> m552
  m276 --> m552
  m277 --> m552
  m278 --> m552
  m279 --> m552
  m280 --> m552
  m281 --> m552
  m283 --> m552
  m284 --> m552
  m285 --> m552
  m286 --> m552
  m287 --> m552
  m288 --> m552
  m289 --> m552
  m290 --> m552
  m291 --> m552
  m292 --> m552
  m293 --> m552
  m294 --> m552
  m295 --> m552
  m296 --> m552
  m297 --> m552
  m298 --> m552
  m299 --> m552
  m301 --> m552
  m302 --> m552
  m303 --> m552
  m304 --> m552
  m305 --> m552
  m306 --> m552
  m307 --> m552
  m308 --> m552
  m309 --> m552
  m310 --> m552
  m312 --> m552
  m313 --> m552
  m314 --> m552
  m316 --> m552
  m317 --> m552
  m318 --> m552
  m319 --> m552
  m320 --> m552
  m321 --> m552
  m322 --> m552
  m323 --> m552
  m324 --> m552
  m326 --> m552
  m327 --> m552
  m328 --> m552
  m329 --> m552
  m330 --> m552
  m331 --> m552
  m332 --> m552
  m333 --> m552
  m334 --> m552
  m335 --> m552
  m336 --> m552
  m337 --> m552
  m338 --> m552
  m339 --> m552
  m340 --> m552
  m341 --> m552
  m342 --> m552
  m343 --> m552
  m344 --> m552
  m345 --> m552
  m346 --> m552
  m347 --> m552
  m348 --> m552
  m349 --> m552
  m350 --> m552
  m351 --> m552
  m352 --> m552
  m353 --> m552
  m354 --> m552
  m355 --> m552
  m356 --> m552
  m357 --> m552
  m358 --> m552
  m359 --> m552
  m360 --> m552
  m361 --> m552
  m362 --> m552
  m363 --> m552
  m364 --> m552
  m365 --> m552
  m366 --> m552
  m367 --> m552
  m368 --> m552
  m369 --> m552
  m370 --> m552
  m371 --> m552
  m372 --> m552
  m373 --> m552
  m374 --> m552
  m375 --> m552
  m376 --> m552
  m377 --> m552
  m378 --> m552
  m379 --> m552
  m380 --> m552
  m381 --> m552
  m382 --> m552
  m383 --> m552
  m384 --> m552
  m385 --> m552
  m386 --> m552
  m387 --> m552
  m388 --> m552
  m389 --> m552
  m390 --> m552
  m391 --> m552
  m392 --> m552
  m393 --> m552
  m394 --> m552
  m395 --> m552
  m396 --> m552
  m397 --> m552
  m398 --> m552
  m400 --> m552
  m401 --> m552
  m402 --> m552
  m403 --> m552
  m404 --> m552
  m405 --> m552
  m406 --> m552
  m407 --> m552
  m409 --> m552
  m410 --> m552
  m413 --> m552
  m414 --> m552
  m415 --> m552
  m416 --> m552
  m417 --> m552
  m418 --> m552
  m419 --> m552
  m420 --> m552
  m421 --> m552
  m422 --> m552
  m423 --> m552
  m424 --> m552
  m425 --> m552
  m426 --> m552
  m427 --> m552
  m428 --> m552
  m429 --> m552
  m430 --> m552
  m431 --> m552
  m432 --> m552
  m433 --> m552
  m434 --> m552
  m435 --> m552
  m436 --> m552
  m437 --> m552
  m438 --> m552
  m439 --> m552
  m440 --> m552
  m441 --> m552
  m442 --> m552
  m443 --> m552
  m444 --> m552
  m445 --> m552
  m446 --> m552
  m447 --> m552
  m448 --> m552
  m449 --> m552
  m450 --> m552
  m451 --> m552
  m452 --> m552
  m453 --> m552
  m454 --> m552
  m455 --> m552
  m456 --> m552
  m457 --> m552
  m459 --> m552
  m460 --> m552
  m461 --> m552
  m462 --> m552
  m464 --> m552
  m465 --> m552
  m466 --> m552
  m467 --> m552
  m468 --> m552
  m469 --> m552
  m470 --> m552
  m471 --> m552
  m472 --> m552
  m473 --> m552
  m474 --> m552
  m475 --> m552
  m476 --> m552
  m477 --> m552
  m478 --> m552
  m479 --> m552
  m480 --> m552
  m481 --> m552
  m482 --> m552
  m483 --> m552
  m484 --> m552
  m485 --> m552
  m486 --> m552
  m487 --> m552
  m488 --> m552
  m489 --> m552
  m490 --> m552
  m491 --> m552
  m492 --> m552
  m493 --> m552
  m494 --> m552
  m495 --> m552
  m496 --> m552
  m497 --> m552
  m498 --> m552
  m499 --> m552
  m500 --> m552
  m501 --> m552
  m502 --> m552
  m503 --> m552
  m504 --> m552
  m505 --> m552
  m506 --> m552
  m507 --> m552
  m508 --> m552
  m509 --> m552
  m510 --> m552
  m511 --> m552
  m512 --> m552
  m513 --> m552
  m514 --> m552
  m515 --> m552
  m517 --> m552
  m519 --> m552
  m520 --> m552
  m521 --> m552
  m522 --> m552
  m523 --> m552
  m524 --> m552
  m525 --> m552
  m526 --> m552
  m527 --> m552
  m137 --> m552
  m138 --> m552
  m528 --> m552
  m529 --> m552
  m532 --> m552
  m16 --> m553
  m533 --> m553
  m25 --> m553
  m530 --> m553
  m42 --> m553
  m16 --> m554
  m17 --> m554
  m534 --> m554
  m530 --> m554
  m16 --> m555
  m17 --> m555
  m535 --> m555
  m530 --> m555
  m16 --> m556
  m536 --> m556
  m530 --> m556
  m16 --> m557
  m537 --> m557
  m16 --> m558
  m538 --> m558
  m16 --> m559
  m539 --> m559
  m16 --> m560
  m540 --> m560
  m16 --> m561
  m541 --> m561
  m16 --> m562
  m542 --> m562
  m16 --> m563
  m543 --> m563
  m16 --> m564
  m544 --> m564
  m16 --> m565
  m545 --> m565
  m16 --> m566
  m546 --> m566
  m16 --> m567
  m547 --> m567
  m16 --> m568
  m548 --> m568
  m16 --> m569
  m549 --> m569
  m16 --> m570
  m550 --> m570
  m16 --> m571
  m551 --> m571
  m552 --> m572
  m553 --> m572
  m554 --> m572
  m555 --> m572
  m556 --> m572
  m571 --> m572
  m557 --> m572
  m558 --> m572
  m559 --> m572
  m560 --> m572
  m561 --> m572
  m562 --> m572
  m563 --> m572
  m564 --> m572
  m565 --> m572
  m566 --> m572
  m567 --> m572
  m568 --> m572
  m569 --> m572
  m570 --> m572
  m22 --> m573
  m21 --> m573
  m530 --> m573
  m26 --> m573
  m533 --> m573
  m534 --> m573
  m535 --> m573
  m536 --> m573
  m31 --> m573
  m529 --> m573
  m46 --> m573
  m49 --> m573
  m53 --> m573
  m61 --> m573
  m63 --> m573
  m98 --> m573
  m101 --> m573
  m102 --> m573
  m103 --> m573
  m104 --> m573
  m105 --> m573
  m108 --> m573
  m109 --> m573
  m110 --> m573
  m111 --> m573
  m112 --> m573
  m113 --> m573
  m114 --> m573
  m115 --> m573
  m118 --> m573
  m120 --> m573
  m121 --> m573
  m123 --> m573
  m126 --> m573
  m127 --> m573
  m128 --> m573
  m131 --> m573
  m132 --> m573
  m133 --> m573
  m134 --> m573
  m136 --> m573
  m137 --> m573
  m138 --> m573
  m139 --> m573
  m140 --> m573
  m141 --> m573
  m143 --> m573
  m144 --> m573
  m145 --> m573
  m146 --> m573
  m147 --> m573
  m148 --> m573
  m149 --> m573
  m150 --> m573
  m151 --> m573
  m152 --> m573
  m153 --> m573
  m155 --> m573
  m156 --> m573
  m157 --> m573
  m158 --> m573
  m159 --> m573
  m160 --> m573
  m161 --> m573
  m162 --> m573
  m163 --> m573
  m164 --> m573
  m165 --> m573
  m166 --> m573
  m167 --> m573
  m168 --> m573
  m169 --> m573
  m171 --> m573
  m172 --> m573
  m173 --> m573
  m174 --> m573
  m175 --> m573
  m176 --> m573
  m178 --> m573
  m179 --> m573
  m180 --> m573
  m181 --> m573
  m182 --> m573
  m183 --> m573
  m184 --> m573
  m185 --> m573
  m186 --> m573
  m187 --> m573
  m188 --> m573
  m190 --> m573
  m191 --> m573
  m192 --> m573
  m193 --> m573
  m194 --> m573
  m195 --> m573
  m196 --> m573
  m197 --> m573
  m198 --> m573
  m200 --> m573
  m201 --> m573
  m202 --> m573
  m203 --> m573
  m204 --> m573
  m205 --> m573
  m207 --> m573
  m209 --> m573
  m212 --> m573
  m213 --> m573
  m214 --> m573
  m215 --> m573
  m216 --> m573
  m217 --> m573
  m218 --> m573
  m219 --> m573
  m220 --> m573
  m221 --> m573
  m222 --> m573
  m223 --> m573
  m224 --> m573
  m225 --> m573
  m226 --> m573
  m227 --> m573
  m228 --> m573
  m229 --> m573
  m230 --> m573
  m231 --> m573
  m233 --> m573
  m237 --> m573
  m238 --> m573
  m240 --> m573
  m241 --> m573
  m242 --> m573
  m243 --> m573
  m244 --> m573
  m245 --> m573
  m246 --> m573
  m247 --> m573
  m248 --> m573
  m250 --> m573
  m251 --> m573
  m252 --> m573
  m253 --> m573
  m255 --> m573
  m257 --> m573
  m258 --> m573
  m259 --> m573
  m260 --> m573
  m261 --> m573
  m262 --> m573
  m263 --> m573
  m266 --> m573
  m267 --> m573
  m268 --> m573
  m269 --> m573
  m270 --> m573
  m271 --> m573
  m272 --> m573
  m273 --> m573
  m274 --> m573
  m275 --> m573
  m276 --> m573
  m277 --> m573
  m278 --> m573
  m279 --> m573
  m280 --> m573
  m281 --> m573
  m283 --> m573
  m284 --> m573
  m285 --> m573
  m286 --> m573
  m287 --> m573
  m288 --> m573
  m289 --> m573
  m290 --> m573
  m291 --> m573
  m292 --> m573
  m293 --> m573
  m294 --> m573
  m295 --> m573
  m296 --> m573
  m297 --> m573
  m298 --> m573
  m299 --> m573
  m301 --> m573
  m302 --> m573
  m303 --> m573
  m304 --> m573
  m305 --> m573
  m306 --> m573
  m307 --> m573
  m308 --> m573
  m309 --> m573
  m310 --> m573
  m312 --> m573
  m313 --> m573
  m314 --> m573
  m316 --> m573
  m317 --> m573
  m318 --> m573
  m319 --> m573
  m320 --> m573
  m321 --> m573
  m322 --> m573
  m323 --> m573
  m324 --> m573
  m326 --> m573
  m327 --> m573
  m328 --> m573
  m329 --> m573
  m330 --> m573
  m331 --> m573
  m332 --> m573
  m333 --> m573
  m334 --> m573
  m335 --> m573
  m336 --> m573
  m337 --> m573
  m338 --> m573
  m339 --> m573
  m340 --> m573
  m341 --> m573
  m342 --> m573
  m343 --> m573
  m344 --> m573
  m345 --> m573
  m346 --> m573
  m347 --> m573
  m348 --> m573
  m349 --> m573
  m350 --> m573
  m351 --> m573
  m352 --> m573
  m353 --> m573
  m354 --> m573
  m355 --> m573
  m356 --> m573
  m357 --> m573
  m358 --> m573
  m359 --> m573
  m360 --> m573
  m361 --> m573
  m362 --> m573
  m363 --> m573
  m364 --> m573
  m365 --> m573
  m366 --> m573
  m367 --> m573
  m368 --> m573
  m369 --> m573
  m370 --> m573
  m371 --> m573
  m372 --> m573
  m373 --> m573
  m374 --> m573
  m375 --> m573
  m376 --> m573
  m377 --> m573
  m378 --> m573
  m379 --> m573
  m380 --> m573
  m381 --> m573
  m382 --> m573
  m383 --> m573
  m384 --> m573
  m385 --> m573
  m386 --> m573
  m387 --> m573
  m388 --> m573
  m389 --> m573
  m390 --> m573
  m391 --> m573
  m392 --> m573
  m393 --> m573
  m394 --> m573
  m395 --> m573
  m396 --> m573
  m397 --> m573
  m398 --> m573
  m400 --> m573
  m401 --> m573
  m402 --> m573
  m403 --> m573
  m404 --> m573
  m405 --> m573
  m406 --> m573
  m407 --> m573
  m409 --> m573
  m410 --> m573
  m413 --> m573
  m414 --> m573
  m415 --> m573
  m416 --> m573
  m417 --> m573
  m418 --> m573
  m419 --> m573
  m420 --> m573
  m421 --> m573
  m422 --> m573
  m423 --> m573
  m424 --> m573
  m425 --> m573
  m426 --> m573
  m427 --> m573
  m428 --> m573
  m429 --> m573
  m430 --> m573
  m431 --> m573
  m432 --> m573
  m433 --> m573
  m434 --> m573
  m435 --> m573
  m436 --> m573
  m437 --> m573
  m438 --> m573
  m439 --> m573
  m440 --> m573
  m441 --> m573
  m442 --> m573
  m443 --> m573
  m444 --> m573
  m445 --> m573
  m446 --> m573
  m447 --> m573
  m448 --> m573
  m449 --> m573
  m450 --> m573
  m451 --> m573
  m452 --> m573
  m453 --> m573
  m454 --> m573
  m455 --> m573
  m456 --> m573
  m457 --> m573
  m459 --> m573
  m460 --> m573
  m461 --> m573
  m462 --> m573
  m464 --> m573
  m465 --> m573
  m466 --> m573
  m467 --> m573
  m468 --> m573
  m469 --> m573
  m470 --> m573
  m471 --> m573
  m472 --> m573
  m473 --> m573
  m474 --> m573
  m475 --> m573
  m476 --> m573
  m477 --> m573
  m478 --> m573
  m479 --> m573
  m480 --> m573
  m481 --> m573
  m482 --> m573
  m483 --> m573
  m484 --> m573
  m485 --> m573
  m486 --> m573
  m487 --> m573
  m488 --> m573
  m489 --> m573
  m490 --> m573
  m491 --> m573
  m492 --> m573
  m493 --> m573
  m494 --> m573
  m495 --> m573
  m496 --> m573
  m497 --> m573
  m498 --> m573
  m499 --> m573
  m500 --> m573
  m501 --> m573
  m502 --> m573
  m503 --> m573
  m504 --> m573
  m505 --> m573
  m506 --> m573
  m507 --> m573
  m508 --> m573
  m509 --> m573
  m510 --> m573
  m511 --> m573
  m512 --> m573
  m513 --> m573
  m514 --> m573
  m515 --> m573
  m517 --> m573
  m519 --> m573
  m520 --> m573
  m521 --> m573
  m522 --> m573
  m523 --> m573
  m524 --> m573
  m525 --> m573
  m526 --> m573
  m528 --> m573
  m546 --> m573
  m66 --> m573
  m92 --> m573
  m93 --> m573
  m551 --> m573
  m537 --> m573
  m538 --> m573
  m540 --> m573
  m541 --> m573
  m18 --> m574
  m20 --> m574
  m572 --> m574
  m573 --> m574
```
