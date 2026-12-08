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
    m481["ITA.S3.CorporateYear"]
    m482["ITA.S50.BadDebtPersonalUse"]
    m483["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m484["Lemmas.SuperficialLoss"]
    m485["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m486["Transactions.SpouseRepurchase"]
    m487["Transactions.SiblingAndLateRepurchase"]
    m488["Transactions.TfsaContribution"]
    m489["Transactions.HoldcoRepurchase"]
    m490["Transactions.Crystallization"]
    m491["Transactions.SaleThroughHoldco"]
    m492["Transactions.PostMortemPipeline"]
    m493["Transactions.EstateFreeze"]
    m494["Transactions.DonatingShares"]
    m495["Transactions.InvestmentIncomeIntegration"]
    m496["Transactions.EligibleDesignation"]
    m497["Transactions.CrystallizationMinimumTax"]
    m498["Transactions.DebtSwap"]
    m499["Transactions.AttendantCare"]
    m500["Transactions.PensionSplit"]
    m501["Transactions.SalaryOrDividend"]
    m502["Transactions.SupportArrears"]
    m503["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m504["Blueprints.SuperficialLoss"]
    m505["Blueprints.SpouseRepurchase"]
    m506["Blueprints.SiblingAndLateRepurchase"]
    m507["Blueprints.TfsaContribution"]
    m508["Blueprints.HoldcoRepurchase"]
    m509["Blueprints.Crystallization"]
    m510["Blueprints.SaleThroughHoldco"]
    m511["Blueprints.PostMortemPipeline"]
    m512["Blueprints.EstateFreeze"]
    m513["Blueprints.DonatingShares"]
    m514["Blueprints.InvestmentIncomeIntegration"]
    m515["Blueprints.EligibleDesignation"]
    m516["Blueprints.CrystallizationMinimumTax"]
    m517["Blueprints.DebtSwap"]
    m518["Blueprints.AttendantCare"]
    m519["Blueprints.PensionSplit"]
    m520["Blueprints.SalaryOrDividend"]
    m521["Blueprints.SupportArrears"]
    m522["Blueprints.SisterCompanyRepurchase"]
    m523["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m524["Graphs.All"]
  end
  subgraph Root["Root"]
    m525["Canteen"]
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
  m43 --> m481
  m44 --> m481
  m56 --> m481
  m106 --> m481
  m97 --> m481
  m107 --> m481
  m99 --> m481
  m59 --> m481
  m12 --> m482
  m10 --> m482
  m2 --> m482
  m23 --> m483
  m23 --> m484
  m37 --> m485
  m24 --> m486
  m484 --> m486
  m27 --> m486
  m28 --> m486
  m24 --> m487
  m28 --> m487
  m484 --> m487
  m36 --> m488
  m28 --> m488
  m36 --> m489
  m27 --> m489
  m29 --> m489
  m51 --> m490
  m52 --> m490
  m55 --> m490
  m27 --> m490
  m56 --> m491
  m59 --> m491
  m47 --> m492
  m51 --> m492
  m55 --> m492
  m60 --> m493
  m95 --> m493
  m100 --> m494
  m91 --> m495
  m97 --> m495
  m91 --> m496
  m99 --> m496
  m100 --> m497
  m100 --> m498
  m27 --> m498
  m100 --> m499
  m100 --> m500
  m100 --> m501
  m96 --> m501
  m100 --> m502
  m37 --> m503
  m29 --> m503
  m16 --> m504
  m484 --> m504
  m26 --> m504
  m27 --> m504
  m28 --> m504
  m31 --> m504
  m46 --> m504
  m47 --> m504
  m49 --> m504
  m53 --> m504
  m58 --> m504
  m60 --> m504
  m61 --> m504
  m62 --> m504
  m63 --> m504
  m64 --> m504
  m66 --> m504
  m67 --> m504
  m92 --> m504
  m93 --> m504
  m94 --> m504
  m95 --> m504
  m98 --> m504
  m100 --> m504
  m101 --> m504
  m102 --> m504
  m103 --> m504
  m104 --> m504
  m105 --> m504
  m108 --> m504
  m109 --> m504
  m110 --> m504
  m111 --> m504
  m112 --> m504
  m113 --> m504
  m114 --> m504
  m115 --> m504
  m116 --> m504
  m118 --> m504
  m120 --> m504
  m121 --> m504
  m122 --> m504
  m123 --> m504
  m124 --> m504
  m125 --> m504
  m126 --> m504
  m127 --> m504
  m128 --> m504
  m129 --> m504
  m130 --> m504
  m131 --> m504
  m132 --> m504
  m133 --> m504
  m134 --> m504
  m135 --> m504
  m136 --> m504
  m139 --> m504
  m140 --> m504
  m141 --> m504
  m143 --> m504
  m144 --> m504
  m145 --> m504
  m146 --> m504
  m147 --> m504
  m148 --> m504
  m149 --> m504
  m150 --> m504
  m151 --> m504
  m152 --> m504
  m153 --> m504
  m154 --> m504
  m155 --> m504
  m156 --> m504
  m157 --> m504
  m158 --> m504
  m159 --> m504
  m160 --> m504
  m161 --> m504
  m162 --> m504
  m163 --> m504
  m164 --> m504
  m165 --> m504
  m166 --> m504
  m167 --> m504
  m168 --> m504
  m169 --> m504
  m171 --> m504
  m172 --> m504
  m173 --> m504
  m174 --> m504
  m175 --> m504
  m176 --> m504
  m178 --> m504
  m179 --> m504
  m180 --> m504
  m181 --> m504
  m182 --> m504
  m183 --> m504
  m184 --> m504
  m185 --> m504
  m186 --> m504
  m187 --> m504
  m188 --> m504
  m190 --> m504
  m191 --> m504
  m192 --> m504
  m193 --> m504
  m194 --> m504
  m195 --> m504
  m196 --> m504
  m197 --> m504
  m198 --> m504
  m200 --> m504
  m201 --> m504
  m202 --> m504
  m203 --> m504
  m204 --> m504
  m205 --> m504
  m207 --> m504
  m209 --> m504
  m211 --> m504
  m212 --> m504
  m213 --> m504
  m214 --> m504
  m215 --> m504
  m216 --> m504
  m217 --> m504
  m218 --> m504
  m219 --> m504
  m220 --> m504
  m221 --> m504
  m222 --> m504
  m223 --> m504
  m224 --> m504
  m225 --> m504
  m226 --> m504
  m227 --> m504
  m228 --> m504
  m229 --> m504
  m230 --> m504
  m231 --> m504
  m233 --> m504
  m237 --> m504
  m238 --> m504
  m239 --> m504
  m240 --> m504
  m241 --> m504
  m242 --> m504
  m243 --> m504
  m244 --> m504
  m245 --> m504
  m246 --> m504
  m247 --> m504
  m248 --> m504
  m250 --> m504
  m251 --> m504
  m252 --> m504
  m253 --> m504
  m254 --> m504
  m255 --> m504
  m257 --> m504
  m258 --> m504
  m259 --> m504
  m260 --> m504
  m261 --> m504
  m262 --> m504
  m263 --> m504
  m264 --> m504
  m265 --> m504
  m266 --> m504
  m267 --> m504
  m268 --> m504
  m269 --> m504
  m270 --> m504
  m271 --> m504
  m272 --> m504
  m273 --> m504
  m274 --> m504
  m275 --> m504
  m276 --> m504
  m277 --> m504
  m278 --> m504
  m279 --> m504
  m280 --> m504
  m281 --> m504
  m283 --> m504
  m284 --> m504
  m285 --> m504
  m286 --> m504
  m287 --> m504
  m288 --> m504
  m289 --> m504
  m290 --> m504
  m291 --> m504
  m292 --> m504
  m293 --> m504
  m294 --> m504
  m295 --> m504
  m296 --> m504
  m297 --> m504
  m298 --> m504
  m299 --> m504
  m301 --> m504
  m302 --> m504
  m303 --> m504
  m304 --> m504
  m305 --> m504
  m306 --> m504
  m307 --> m504
  m308 --> m504
  m309 --> m504
  m310 --> m504
  m312 --> m504
  m313 --> m504
  m314 --> m504
  m315 --> m504
  m316 --> m504
  m317 --> m504
  m318 --> m504
  m319 --> m504
  m320 --> m504
  m321 --> m504
  m322 --> m504
  m323 --> m504
  m324 --> m504
  m325 --> m504
  m326 --> m504
  m327 --> m504
  m328 --> m504
  m329 --> m504
  m330 --> m504
  m331 --> m504
  m332 --> m504
  m333 --> m504
  m334 --> m504
  m335 --> m504
  m336 --> m504
  m337 --> m504
  m338 --> m504
  m339 --> m504
  m340 --> m504
  m341 --> m504
  m342 --> m504
  m343 --> m504
  m344 --> m504
  m345 --> m504
  m346 --> m504
  m347 --> m504
  m348 --> m504
  m349 --> m504
  m350 --> m504
  m351 --> m504
  m352 --> m504
  m353 --> m504
  m354 --> m504
  m355 --> m504
  m356 --> m504
  m357 --> m504
  m358 --> m504
  m359 --> m504
  m360 --> m504
  m361 --> m504
  m362 --> m504
  m363 --> m504
  m364 --> m504
  m365 --> m504
  m366 --> m504
  m367 --> m504
  m368 --> m504
  m369 --> m504
  m370 --> m504
  m371 --> m504
  m372 --> m504
  m373 --> m504
  m374 --> m504
  m375 --> m504
  m376 --> m504
  m377 --> m504
  m378 --> m504
  m379 --> m504
  m380 --> m504
  m381 --> m504
  m382 --> m504
  m383 --> m504
  m384 --> m504
  m385 --> m504
  m386 --> m504
  m387 --> m504
  m388 --> m504
  m389 --> m504
  m390 --> m504
  m391 --> m504
  m392 --> m504
  m393 --> m504
  m394 --> m504
  m395 --> m504
  m396 --> m504
  m397 --> m504
  m398 --> m504
  m400 --> m504
  m401 --> m504
  m402 --> m504
  m403 --> m504
  m404 --> m504
  m405 --> m504
  m406 --> m504
  m407 --> m504
  m408 --> m504
  m409 --> m504
  m410 --> m504
  m413 --> m504
  m414 --> m504
  m415 --> m504
  m416 --> m504
  m417 --> m504
  m418 --> m504
  m419 --> m504
  m420 --> m504
  m421 --> m504
  m422 --> m504
  m423 --> m504
  m424 --> m504
  m425 --> m504
  m426 --> m504
  m427 --> m504
  m428 --> m504
  m429 --> m504
  m430 --> m504
  m431 --> m504
  m432 --> m504
  m433 --> m504
  m434 --> m504
  m435 --> m504
  m436 --> m504
  m437 --> m504
  m438 --> m504
  m439 --> m504
  m440 --> m504
  m441 --> m504
  m442 --> m504
  m443 --> m504
  m444 --> m504
  m445 --> m504
  m446 --> m504
  m447 --> m504
  m448 --> m504
  m449 --> m504
  m450 --> m504
  m451 --> m504
  m452 --> m504
  m453 --> m504
  m454 --> m504
  m455 --> m504
  m456 --> m504
  m457 --> m504
  m458 --> m504
  m459 --> m504
  m460 --> m504
  m461 --> m504
  m462 --> m504
  m463 --> m504
  m464 --> m504
  m465 --> m504
  m466 --> m504
  m467 --> m504
  m468 --> m504
  m469 --> m504
  m470 --> m504
  m471 --> m504
  m472 --> m504
  m473 --> m504
  m474 --> m504
  m475 --> m504
  m476 --> m504
  m477 --> m504
  m478 --> m504
  m479 --> m504
  m480 --> m504
  m137 --> m504
  m138 --> m504
  m481 --> m504
  m482 --> m504
  m485 --> m504
  m16 --> m505
  m486 --> m505
  m25 --> m505
  m483 --> m505
  m42 --> m505
  m16 --> m506
  m17 --> m506
  m487 --> m506
  m483 --> m506
  m16 --> m507
  m17 --> m507
  m488 --> m507
  m483 --> m507
  m16 --> m508
  m489 --> m508
  m483 --> m508
  m16 --> m509
  m490 --> m509
  m16 --> m510
  m491 --> m510
  m16 --> m511
  m492 --> m511
  m16 --> m512
  m493 --> m512
  m16 --> m513
  m494 --> m513
  m16 --> m514
  m495 --> m514
  m16 --> m515
  m496 --> m515
  m16 --> m516
  m497 --> m516
  m16 --> m517
  m498 --> m517
  m16 --> m518
  m499 --> m518
  m16 --> m519
  m500 --> m519
  m16 --> m520
  m501 --> m520
  m16 --> m521
  m502 --> m521
  m16 --> m522
  m503 --> m522
  m504 --> m523
  m505 --> m523
  m506 --> m523
  m507 --> m523
  m508 --> m523
  m522 --> m523
  m509 --> m523
  m510 --> m523
  m511 --> m523
  m512 --> m523
  m513 --> m523
  m514 --> m523
  m515 --> m523
  m516 --> m523
  m517 --> m523
  m518 --> m523
  m519 --> m523
  m520 --> m523
  m521 --> m523
  m22 --> m524
  m21 --> m524
  m483 --> m524
  m26 --> m524
  m486 --> m524
  m487 --> m524
  m488 --> m524
  m489 --> m524
  m31 --> m524
  m482 --> m524
  m46 --> m524
  m47 --> m524
  m49 --> m524
  m53 --> m524
  m61 --> m524
  m63 --> m524
  m98 --> m524
  m101 --> m524
  m102 --> m524
  m103 --> m524
  m104 --> m524
  m105 --> m524
  m108 --> m524
  m109 --> m524
  m110 --> m524
  m111 --> m524
  m112 --> m524
  m113 --> m524
  m114 --> m524
  m115 --> m524
  m116 --> m524
  m118 --> m524
  m120 --> m524
  m121 --> m524
  m122 --> m524
  m123 --> m524
  m124 --> m524
  m125 --> m524
  m126 --> m524
  m127 --> m524
  m128 --> m524
  m129 --> m524
  m130 --> m524
  m131 --> m524
  m132 --> m524
  m133 --> m524
  m134 --> m524
  m135 --> m524
  m136 --> m524
  m137 --> m524
  m138 --> m524
  m139 --> m524
  m140 --> m524
  m141 --> m524
  m143 --> m524
  m144 --> m524
  m145 --> m524
  m146 --> m524
  m147 --> m524
  m148 --> m524
  m149 --> m524
  m150 --> m524
  m151 --> m524
  m152 --> m524
  m153 --> m524
  m154 --> m524
  m155 --> m524
  m156 --> m524
  m157 --> m524
  m158 --> m524
  m159 --> m524
  m160 --> m524
  m161 --> m524
  m162 --> m524
  m163 --> m524
  m164 --> m524
  m165 --> m524
  m166 --> m524
  m167 --> m524
  m168 --> m524
  m169 --> m524
  m171 --> m524
  m172 --> m524
  m173 --> m524
  m174 --> m524
  m175 --> m524
  m176 --> m524
  m178 --> m524
  m179 --> m524
  m180 --> m524
  m181 --> m524
  m182 --> m524
  m183 --> m524
  m184 --> m524
  m185 --> m524
  m186 --> m524
  m187 --> m524
  m188 --> m524
  m190 --> m524
  m191 --> m524
  m192 --> m524
  m193 --> m524
  m194 --> m524
  m195 --> m524
  m196 --> m524
  m197 --> m524
  m198 --> m524
  m200 --> m524
  m201 --> m524
  m202 --> m524
  m203 --> m524
  m204 --> m524
  m205 --> m524
  m207 --> m524
  m209 --> m524
  m211 --> m524
  m212 --> m524
  m213 --> m524
  m214 --> m524
  m215 --> m524
  m216 --> m524
  m217 --> m524
  m218 --> m524
  m219 --> m524
  m220 --> m524
  m221 --> m524
  m222 --> m524
  m223 --> m524
  m224 --> m524
  m225 --> m524
  m226 --> m524
  m227 --> m524
  m228 --> m524
  m229 --> m524
  m230 --> m524
  m231 --> m524
  m233 --> m524
  m237 --> m524
  m238 --> m524
  m239 --> m524
  m240 --> m524
  m241 --> m524
  m242 --> m524
  m243 --> m524
  m244 --> m524
  m245 --> m524
  m246 --> m524
  m247 --> m524
  m248 --> m524
  m250 --> m524
  m251 --> m524
  m252 --> m524
  m253 --> m524
  m254 --> m524
  m255 --> m524
  m257 --> m524
  m258 --> m524
  m259 --> m524
  m260 --> m524
  m261 --> m524
  m262 --> m524
  m263 --> m524
  m264 --> m524
  m265 --> m524
  m266 --> m524
  m267 --> m524
  m268 --> m524
  m269 --> m524
  m270 --> m524
  m271 --> m524
  m272 --> m524
  m273 --> m524
  m274 --> m524
  m275 --> m524
  m276 --> m524
  m277 --> m524
  m278 --> m524
  m279 --> m524
  m280 --> m524
  m281 --> m524
  m283 --> m524
  m284 --> m524
  m285 --> m524
  m286 --> m524
  m287 --> m524
  m288 --> m524
  m289 --> m524
  m290 --> m524
  m291 --> m524
  m292 --> m524
  m293 --> m524
  m294 --> m524
  m295 --> m524
  m296 --> m524
  m297 --> m524
  m298 --> m524
  m299 --> m524
  m301 --> m524
  m302 --> m524
  m303 --> m524
  m304 --> m524
  m305 --> m524
  m306 --> m524
  m307 --> m524
  m308 --> m524
  m309 --> m524
  m310 --> m524
  m312 --> m524
  m313 --> m524
  m314 --> m524
  m315 --> m524
  m316 --> m524
  m317 --> m524
  m318 --> m524
  m319 --> m524
  m320 --> m524
  m321 --> m524
  m322 --> m524
  m323 --> m524
  m324 --> m524
  m325 --> m524
  m326 --> m524
  m327 --> m524
  m328 --> m524
  m329 --> m524
  m330 --> m524
  m331 --> m524
  m332 --> m524
  m333 --> m524
  m334 --> m524
  m335 --> m524
  m336 --> m524
  m337 --> m524
  m338 --> m524
  m339 --> m524
  m340 --> m524
  m341 --> m524
  m342 --> m524
  m343 --> m524
  m344 --> m524
  m345 --> m524
  m346 --> m524
  m347 --> m524
  m348 --> m524
  m349 --> m524
  m350 --> m524
  m351 --> m524
  m352 --> m524
  m353 --> m524
  m354 --> m524
  m355 --> m524
  m356 --> m524
  m357 --> m524
  m358 --> m524
  m359 --> m524
  m360 --> m524
  m361 --> m524
  m362 --> m524
  m363 --> m524
  m364 --> m524
  m365 --> m524
  m366 --> m524
  m367 --> m524
  m368 --> m524
  m369 --> m524
  m370 --> m524
  m371 --> m524
  m372 --> m524
  m373 --> m524
  m374 --> m524
  m375 --> m524
  m376 --> m524
  m377 --> m524
  m378 --> m524
  m379 --> m524
  m380 --> m524
  m381 --> m524
  m382 --> m524
  m383 --> m524
  m384 --> m524
  m385 --> m524
  m386 --> m524
  m387 --> m524
  m388 --> m524
  m389 --> m524
  m390 --> m524
  m391 --> m524
  m392 --> m524
  m393 --> m524
  m394 --> m524
  m395 --> m524
  m396 --> m524
  m397 --> m524
  m398 --> m524
  m400 --> m524
  m401 --> m524
  m402 --> m524
  m403 --> m524
  m404 --> m524
  m405 --> m524
  m406 --> m524
  m407 --> m524
  m408 --> m524
  m409 --> m524
  m410 --> m524
  m413 --> m524
  m414 --> m524
  m415 --> m524
  m416 --> m524
  m417 --> m524
  m418 --> m524
  m419 --> m524
  m420 --> m524
  m421 --> m524
  m422 --> m524
  m423 --> m524
  m424 --> m524
  m425 --> m524
  m426 --> m524
  m427 --> m524
  m428 --> m524
  m429 --> m524
  m430 --> m524
  m431 --> m524
  m432 --> m524
  m433 --> m524
  m434 --> m524
  m435 --> m524
  m436 --> m524
  m437 --> m524
  m438 --> m524
  m439 --> m524
  m440 --> m524
  m441 --> m524
  m442 --> m524
  m443 --> m524
  m444 --> m524
  m445 --> m524
  m446 --> m524
  m447 --> m524
  m448 --> m524
  m449 --> m524
  m450 --> m524
  m451 --> m524
  m452 --> m524
  m453 --> m524
  m454 --> m524
  m455 --> m524
  m456 --> m524
  m457 --> m524
  m458 --> m524
  m459 --> m524
  m460 --> m524
  m461 --> m524
  m462 --> m524
  m463 --> m524
  m464 --> m524
  m465 --> m524
  m466 --> m524
  m467 --> m524
  m468 --> m524
  m469 --> m524
  m470 --> m524
  m471 --> m524
  m472 --> m524
  m473 --> m524
  m474 --> m524
  m475 --> m524
  m476 --> m524
  m477 --> m524
  m478 --> m524
  m479 --> m524
  m480 --> m524
  m481 --> m524
  m498 --> m524
  m66 --> m524
  m92 --> m524
  m93 --> m524
  m503 --> m524
  m490 --> m524
  m491 --> m524
  m493 --> m524
  m18 --> m525
  m20 --> m525
  m523 --> m525
  m524 --> m525
```
