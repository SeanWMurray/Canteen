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
    m518["ITA.S3.CorporateYear"]
    m519["ITA.S50.BadDebtPersonalUse"]
    m520["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m521["Lemmas.SuperficialLoss"]
    m522["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m523["Transactions.SpouseRepurchase"]
    m524["Transactions.SiblingAndLateRepurchase"]
    m525["Transactions.TfsaContribution"]
    m526["Transactions.HoldcoRepurchase"]
    m527["Transactions.Crystallization"]
    m528["Transactions.SaleThroughHoldco"]
    m529["Transactions.PostMortemPipeline"]
    m530["Transactions.EstateFreeze"]
    m531["Transactions.DonatingShares"]
    m532["Transactions.InvestmentIncomeIntegration"]
    m533["Transactions.EligibleDesignation"]
    m534["Transactions.CrystallizationMinimumTax"]
    m535["Transactions.DebtSwap"]
    m536["Transactions.AttendantCare"]
    m537["Transactions.PensionSplit"]
    m538["Transactions.SalaryOrDividend"]
    m539["Transactions.SupportArrears"]
    m540["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m541["Blueprints.SuperficialLoss"]
    m542["Blueprints.SpouseRepurchase"]
    m543["Blueprints.SiblingAndLateRepurchase"]
    m544["Blueprints.TfsaContribution"]
    m545["Blueprints.HoldcoRepurchase"]
    m546["Blueprints.Crystallization"]
    m547["Blueprints.SaleThroughHoldco"]
    m548["Blueprints.PostMortemPipeline"]
    m549["Blueprints.EstateFreeze"]
    m550["Blueprints.DonatingShares"]
    m551["Blueprints.InvestmentIncomeIntegration"]
    m552["Blueprints.EligibleDesignation"]
    m553["Blueprints.CrystallizationMinimumTax"]
    m554["Blueprints.DebtSwap"]
    m555["Blueprints.AttendantCare"]
    m556["Blueprints.PensionSplit"]
    m557["Blueprints.SalaryOrDividend"]
    m558["Blueprints.SupportArrears"]
    m559["Blueprints.SisterCompanyRepurchase"]
    m560["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m561["Graphs.All"]
  end
  subgraph Root["Root"]
    m562["Canteen"]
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
  m43 --> m518
  m44 --> m518
  m56 --> m518
  m106 --> m518
  m97 --> m518
  m107 --> m518
  m99 --> m518
  m59 --> m518
  m12 --> m519
  m10 --> m519
  m2 --> m519
  m23 --> m520
  m23 --> m521
  m37 --> m522
  m24 --> m523
  m521 --> m523
  m27 --> m523
  m28 --> m523
  m24 --> m524
  m28 --> m524
  m521 --> m524
  m36 --> m525
  m28 --> m525
  m36 --> m526
  m27 --> m526
  m29 --> m526
  m51 --> m527
  m52 --> m527
  m55 --> m527
  m27 --> m527
  m56 --> m528
  m59 --> m528
  m47 --> m529
  m51 --> m529
  m55 --> m529
  m60 --> m530
  m95 --> m530
  m100 --> m531
  m91 --> m532
  m97 --> m532
  m91 --> m533
  m99 --> m533
  m100 --> m534
  m100 --> m535
  m27 --> m535
  m100 --> m536
  m100 --> m537
  m100 --> m538
  m96 --> m538
  m100 --> m539
  m37 --> m540
  m29 --> m540
  m16 --> m541
  m521 --> m541
  m26 --> m541
  m27 --> m541
  m28 --> m541
  m31 --> m541
  m46 --> m541
  m47 --> m541
  m49 --> m541
  m53 --> m541
  m58 --> m541
  m60 --> m541
  m61 --> m541
  m62 --> m541
  m63 --> m541
  m64 --> m541
  m66 --> m541
  m67 --> m541
  m92 --> m541
  m93 --> m541
  m94 --> m541
  m95 --> m541
  m98 --> m541
  m100 --> m541
  m101 --> m541
  m102 --> m541
  m103 --> m541
  m104 --> m541
  m105 --> m541
  m108 --> m541
  m109 --> m541
  m110 --> m541
  m111 --> m541
  m112 --> m541
  m113 --> m541
  m114 --> m541
  m115 --> m541
  m118 --> m541
  m120 --> m541
  m121 --> m541
  m122 --> m541
  m123 --> m541
  m124 --> m541
  m125 --> m541
  m126 --> m541
  m127 --> m541
  m128 --> m541
  m131 --> m541
  m132 --> m541
  m133 --> m541
  m134 --> m541
  m136 --> m541
  m139 --> m541
  m140 --> m541
  m141 --> m541
  m143 --> m541
  m144 --> m541
  m145 --> m541
  m146 --> m541
  m147 --> m541
  m148 --> m541
  m149 --> m541
  m150 --> m541
  m151 --> m541
  m152 --> m541
  m153 --> m541
  m155 --> m541
  m156 --> m541
  m157 --> m541
  m158 --> m541
  m159 --> m541
  m160 --> m541
  m161 --> m541
  m162 --> m541
  m163 --> m541
  m164 --> m541
  m165 --> m541
  m166 --> m541
  m167 --> m541
  m168 --> m541
  m169 --> m541
  m171 --> m541
  m172 --> m541
  m173 --> m541
  m174 --> m541
  m175 --> m541
  m176 --> m541
  m178 --> m541
  m179 --> m541
  m180 --> m541
  m181 --> m541
  m182 --> m541
  m183 --> m541
  m184 --> m541
  m185 --> m541
  m186 --> m541
  m187 --> m541
  m188 --> m541
  m190 --> m541
  m191 --> m541
  m192 --> m541
  m193 --> m541
  m194 --> m541
  m195 --> m541
  m196 --> m541
  m197 --> m541
  m198 --> m541
  m200 --> m541
  m201 --> m541
  m202 --> m541
  m203 --> m541
  m204 --> m541
  m205 --> m541
  m207 --> m541
  m209 --> m541
  m212 --> m541
  m213 --> m541
  m214 --> m541
  m215 --> m541
  m216 --> m541
  m217 --> m541
  m218 --> m541
  m219 --> m541
  m220 --> m541
  m221 --> m541
  m222 --> m541
  m223 --> m541
  m224 --> m541
  m225 --> m541
  m226 --> m541
  m227 --> m541
  m228 --> m541
  m229 --> m541
  m230 --> m541
  m231 --> m541
  m233 --> m541
  m237 --> m541
  m238 --> m541
  m239 --> m541
  m240 --> m541
  m241 --> m541
  m242 --> m541
  m243 --> m541
  m244 --> m541
  m245 --> m541
  m246 --> m541
  m247 --> m541
  m248 --> m541
  m250 --> m541
  m251 --> m541
  m252 --> m541
  m253 --> m541
  m254 --> m541
  m255 --> m541
  m257 --> m541
  m258 --> m541
  m259 --> m541
  m260 --> m541
  m261 --> m541
  m262 --> m541
  m263 --> m541
  m266 --> m541
  m267 --> m541
  m268 --> m541
  m269 --> m541
  m270 --> m541
  m271 --> m541
  m272 --> m541
  m273 --> m541
  m274 --> m541
  m275 --> m541
  m276 --> m541
  m277 --> m541
  m278 --> m541
  m279 --> m541
  m280 --> m541
  m281 --> m541
  m283 --> m541
  m284 --> m541
  m285 --> m541
  m286 --> m541
  m287 --> m541
  m288 --> m541
  m289 --> m541
  m290 --> m541
  m291 --> m541
  m292 --> m541
  m293 --> m541
  m294 --> m541
  m295 --> m541
  m296 --> m541
  m297 --> m541
  m298 --> m541
  m299 --> m541
  m301 --> m541
  m302 --> m541
  m303 --> m541
  m304 --> m541
  m305 --> m541
  m306 --> m541
  m307 --> m541
  m308 --> m541
  m309 --> m541
  m310 --> m541
  m312 --> m541
  m313 --> m541
  m314 --> m541
  m316 --> m541
  m317 --> m541
  m318 --> m541
  m319 --> m541
  m320 --> m541
  m321 --> m541
  m322 --> m541
  m323 --> m541
  m324 --> m541
  m326 --> m541
  m327 --> m541
  m328 --> m541
  m329 --> m541
  m330 --> m541
  m331 --> m541
  m332 --> m541
  m333 --> m541
  m334 --> m541
  m335 --> m541
  m336 --> m541
  m337 --> m541
  m338 --> m541
  m339 --> m541
  m340 --> m541
  m341 --> m541
  m342 --> m541
  m343 --> m541
  m344 --> m541
  m345 --> m541
  m346 --> m541
  m347 --> m541
  m348 --> m541
  m349 --> m541
  m350 --> m541
  m351 --> m541
  m352 --> m541
  m353 --> m541
  m354 --> m541
  m355 --> m541
  m356 --> m541
  m357 --> m541
  m358 --> m541
  m359 --> m541
  m360 --> m541
  m361 --> m541
  m362 --> m541
  m363 --> m541
  m364 --> m541
  m365 --> m541
  m366 --> m541
  m367 --> m541
  m368 --> m541
  m369 --> m541
  m370 --> m541
  m371 --> m541
  m372 --> m541
  m373 --> m541
  m374 --> m541
  m375 --> m541
  m376 --> m541
  m377 --> m541
  m378 --> m541
  m379 --> m541
  m380 --> m541
  m381 --> m541
  m382 --> m541
  m383 --> m541
  m384 --> m541
  m385 --> m541
  m386 --> m541
  m387 --> m541
  m388 --> m541
  m389 --> m541
  m390 --> m541
  m391 --> m541
  m392 --> m541
  m393 --> m541
  m394 --> m541
  m395 --> m541
  m396 --> m541
  m397 --> m541
  m398 --> m541
  m400 --> m541
  m401 --> m541
  m402 --> m541
  m403 --> m541
  m404 --> m541
  m405 --> m541
  m406 --> m541
  m407 --> m541
  m409 --> m541
  m410 --> m541
  m413 --> m541
  m414 --> m541
  m415 --> m541
  m416 --> m541
  m417 --> m541
  m418 --> m541
  m419 --> m541
  m420 --> m541
  m421 --> m541
  m422 --> m541
  m423 --> m541
  m424 --> m541
  m425 --> m541
  m426 --> m541
  m427 --> m541
  m428 --> m541
  m429 --> m541
  m430 --> m541
  m431 --> m541
  m432 --> m541
  m433 --> m541
  m434 --> m541
  m435 --> m541
  m436 --> m541
  m437 --> m541
  m438 --> m541
  m439 --> m541
  m440 --> m541
  m441 --> m541
  m442 --> m541
  m443 --> m541
  m444 --> m541
  m445 --> m541
  m446 --> m541
  m447 --> m541
  m448 --> m541
  m449 --> m541
  m450 --> m541
  m451 --> m541
  m452 --> m541
  m453 --> m541
  m454 --> m541
  m455 --> m541
  m456 --> m541
  m457 --> m541
  m459 --> m541
  m460 --> m541
  m461 --> m541
  m462 --> m541
  m464 --> m541
  m465 --> m541
  m466 --> m541
  m467 --> m541
  m468 --> m541
  m469 --> m541
  m470 --> m541
  m471 --> m541
  m472 --> m541
  m473 --> m541
  m474 --> m541
  m475 --> m541
  m476 --> m541
  m477 --> m541
  m478 --> m541
  m479 --> m541
  m480 --> m541
  m481 --> m541
  m482 --> m541
  m483 --> m541
  m484 --> m541
  m485 --> m541
  m486 --> m541
  m487 --> m541
  m488 --> m541
  m489 --> m541
  m490 --> m541
  m491 --> m541
  m492 --> m541
  m493 --> m541
  m494 --> m541
  m495 --> m541
  m496 --> m541
  m497 --> m541
  m498 --> m541
  m499 --> m541
  m500 --> m541
  m501 --> m541
  m502 --> m541
  m503 --> m541
  m504 --> m541
  m505 --> m541
  m506 --> m541
  m507 --> m541
  m508 --> m541
  m509 --> m541
  m510 --> m541
  m511 --> m541
  m512 --> m541
  m513 --> m541
  m514 --> m541
  m515 --> m541
  m516 --> m541
  m517 --> m541
  m137 --> m541
  m138 --> m541
  m518 --> m541
  m519 --> m541
  m522 --> m541
  m16 --> m542
  m523 --> m542
  m25 --> m542
  m520 --> m542
  m42 --> m542
  m16 --> m543
  m17 --> m543
  m524 --> m543
  m520 --> m543
  m16 --> m544
  m17 --> m544
  m525 --> m544
  m520 --> m544
  m16 --> m545
  m526 --> m545
  m520 --> m545
  m16 --> m546
  m527 --> m546
  m16 --> m547
  m528 --> m547
  m16 --> m548
  m529 --> m548
  m16 --> m549
  m530 --> m549
  m16 --> m550
  m531 --> m550
  m16 --> m551
  m532 --> m551
  m16 --> m552
  m533 --> m552
  m16 --> m553
  m534 --> m553
  m16 --> m554
  m535 --> m554
  m16 --> m555
  m536 --> m555
  m16 --> m556
  m537 --> m556
  m16 --> m557
  m538 --> m557
  m16 --> m558
  m539 --> m558
  m16 --> m559
  m540 --> m559
  m541 --> m560
  m542 --> m560
  m543 --> m560
  m544 --> m560
  m545 --> m560
  m559 --> m560
  m546 --> m560
  m547 --> m560
  m548 --> m560
  m549 --> m560
  m550 --> m560
  m551 --> m560
  m552 --> m560
  m553 --> m560
  m554 --> m560
  m555 --> m560
  m556 --> m560
  m557 --> m560
  m558 --> m560
  m22 --> m561
  m21 --> m561
  m520 --> m561
  m26 --> m561
  m523 --> m561
  m524 --> m561
  m525 --> m561
  m526 --> m561
  m31 --> m561
  m519 --> m561
  m46 --> m561
  m47 --> m561
  m49 --> m561
  m53 --> m561
  m61 --> m561
  m63 --> m561
  m98 --> m561
  m101 --> m561
  m102 --> m561
  m103 --> m561
  m104 --> m561
  m105 --> m561
  m108 --> m561
  m109 --> m561
  m110 --> m561
  m111 --> m561
  m112 --> m561
  m113 --> m561
  m114 --> m561
  m115 --> m561
  m118 --> m561
  m120 --> m561
  m121 --> m561
  m122 --> m561
  m123 --> m561
  m124 --> m561
  m125 --> m561
  m126 --> m561
  m127 --> m561
  m128 --> m561
  m131 --> m561
  m132 --> m561
  m133 --> m561
  m134 --> m561
  m136 --> m561
  m137 --> m561
  m138 --> m561
  m139 --> m561
  m140 --> m561
  m141 --> m561
  m143 --> m561
  m144 --> m561
  m145 --> m561
  m146 --> m561
  m147 --> m561
  m148 --> m561
  m149 --> m561
  m150 --> m561
  m151 --> m561
  m152 --> m561
  m153 --> m561
  m155 --> m561
  m156 --> m561
  m157 --> m561
  m158 --> m561
  m159 --> m561
  m160 --> m561
  m161 --> m561
  m162 --> m561
  m163 --> m561
  m164 --> m561
  m165 --> m561
  m166 --> m561
  m167 --> m561
  m168 --> m561
  m169 --> m561
  m171 --> m561
  m172 --> m561
  m173 --> m561
  m174 --> m561
  m175 --> m561
  m176 --> m561
  m178 --> m561
  m179 --> m561
  m180 --> m561
  m181 --> m561
  m182 --> m561
  m183 --> m561
  m184 --> m561
  m185 --> m561
  m186 --> m561
  m187 --> m561
  m188 --> m561
  m190 --> m561
  m191 --> m561
  m192 --> m561
  m193 --> m561
  m194 --> m561
  m195 --> m561
  m196 --> m561
  m197 --> m561
  m198 --> m561
  m200 --> m561
  m201 --> m561
  m202 --> m561
  m203 --> m561
  m204 --> m561
  m205 --> m561
  m207 --> m561
  m209 --> m561
  m212 --> m561
  m213 --> m561
  m214 --> m561
  m215 --> m561
  m216 --> m561
  m217 --> m561
  m218 --> m561
  m219 --> m561
  m220 --> m561
  m221 --> m561
  m222 --> m561
  m223 --> m561
  m224 --> m561
  m225 --> m561
  m226 --> m561
  m227 --> m561
  m228 --> m561
  m229 --> m561
  m230 --> m561
  m231 --> m561
  m233 --> m561
  m237 --> m561
  m238 --> m561
  m239 --> m561
  m240 --> m561
  m241 --> m561
  m242 --> m561
  m243 --> m561
  m244 --> m561
  m245 --> m561
  m246 --> m561
  m247 --> m561
  m248 --> m561
  m250 --> m561
  m251 --> m561
  m252 --> m561
  m253 --> m561
  m254 --> m561
  m255 --> m561
  m257 --> m561
  m258 --> m561
  m259 --> m561
  m260 --> m561
  m261 --> m561
  m262 --> m561
  m263 --> m561
  m266 --> m561
  m267 --> m561
  m268 --> m561
  m269 --> m561
  m270 --> m561
  m271 --> m561
  m272 --> m561
  m273 --> m561
  m274 --> m561
  m275 --> m561
  m276 --> m561
  m277 --> m561
  m278 --> m561
  m279 --> m561
  m280 --> m561
  m281 --> m561
  m283 --> m561
  m284 --> m561
  m285 --> m561
  m286 --> m561
  m287 --> m561
  m288 --> m561
  m289 --> m561
  m290 --> m561
  m291 --> m561
  m292 --> m561
  m293 --> m561
  m294 --> m561
  m295 --> m561
  m296 --> m561
  m297 --> m561
  m298 --> m561
  m299 --> m561
  m301 --> m561
  m302 --> m561
  m303 --> m561
  m304 --> m561
  m305 --> m561
  m306 --> m561
  m307 --> m561
  m308 --> m561
  m309 --> m561
  m310 --> m561
  m312 --> m561
  m313 --> m561
  m314 --> m561
  m316 --> m561
  m317 --> m561
  m318 --> m561
  m319 --> m561
  m320 --> m561
  m321 --> m561
  m322 --> m561
  m323 --> m561
  m324 --> m561
  m326 --> m561
  m327 --> m561
  m328 --> m561
  m329 --> m561
  m330 --> m561
  m331 --> m561
  m332 --> m561
  m333 --> m561
  m334 --> m561
  m335 --> m561
  m336 --> m561
  m337 --> m561
  m338 --> m561
  m339 --> m561
  m340 --> m561
  m341 --> m561
  m342 --> m561
  m343 --> m561
  m344 --> m561
  m345 --> m561
  m346 --> m561
  m347 --> m561
  m348 --> m561
  m349 --> m561
  m350 --> m561
  m351 --> m561
  m352 --> m561
  m353 --> m561
  m354 --> m561
  m355 --> m561
  m356 --> m561
  m357 --> m561
  m358 --> m561
  m359 --> m561
  m360 --> m561
  m361 --> m561
  m362 --> m561
  m363 --> m561
  m364 --> m561
  m365 --> m561
  m366 --> m561
  m367 --> m561
  m368 --> m561
  m369 --> m561
  m370 --> m561
  m371 --> m561
  m372 --> m561
  m373 --> m561
  m374 --> m561
  m375 --> m561
  m376 --> m561
  m377 --> m561
  m378 --> m561
  m379 --> m561
  m380 --> m561
  m381 --> m561
  m382 --> m561
  m383 --> m561
  m384 --> m561
  m385 --> m561
  m386 --> m561
  m387 --> m561
  m388 --> m561
  m389 --> m561
  m390 --> m561
  m391 --> m561
  m392 --> m561
  m393 --> m561
  m394 --> m561
  m395 --> m561
  m396 --> m561
  m397 --> m561
  m398 --> m561
  m400 --> m561
  m401 --> m561
  m402 --> m561
  m403 --> m561
  m404 --> m561
  m405 --> m561
  m406 --> m561
  m407 --> m561
  m409 --> m561
  m410 --> m561
  m413 --> m561
  m414 --> m561
  m415 --> m561
  m416 --> m561
  m417 --> m561
  m418 --> m561
  m419 --> m561
  m420 --> m561
  m421 --> m561
  m422 --> m561
  m423 --> m561
  m424 --> m561
  m425 --> m561
  m426 --> m561
  m427 --> m561
  m428 --> m561
  m429 --> m561
  m430 --> m561
  m431 --> m561
  m432 --> m561
  m433 --> m561
  m434 --> m561
  m435 --> m561
  m436 --> m561
  m437 --> m561
  m438 --> m561
  m439 --> m561
  m440 --> m561
  m441 --> m561
  m442 --> m561
  m443 --> m561
  m444 --> m561
  m445 --> m561
  m446 --> m561
  m447 --> m561
  m448 --> m561
  m449 --> m561
  m450 --> m561
  m451 --> m561
  m452 --> m561
  m453 --> m561
  m454 --> m561
  m455 --> m561
  m456 --> m561
  m457 --> m561
  m459 --> m561
  m460 --> m561
  m461 --> m561
  m462 --> m561
  m464 --> m561
  m465 --> m561
  m466 --> m561
  m467 --> m561
  m468 --> m561
  m469 --> m561
  m470 --> m561
  m471 --> m561
  m472 --> m561
  m473 --> m561
  m474 --> m561
  m475 --> m561
  m476 --> m561
  m477 --> m561
  m478 --> m561
  m479 --> m561
  m480 --> m561
  m481 --> m561
  m482 --> m561
  m483 --> m561
  m484 --> m561
  m485 --> m561
  m486 --> m561
  m487 --> m561
  m488 --> m561
  m489 --> m561
  m490 --> m561
  m491 --> m561
  m492 --> m561
  m493 --> m561
  m494 --> m561
  m495 --> m561
  m496 --> m561
  m497 --> m561
  m498 --> m561
  m499 --> m561
  m500 --> m561
  m501 --> m561
  m502 --> m561
  m503 --> m561
  m504 --> m561
  m505 --> m561
  m506 --> m561
  m507 --> m561
  m508 --> m561
  m509 --> m561
  m510 --> m561
  m511 --> m561
  m512 --> m561
  m513 --> m561
  m514 --> m561
  m515 --> m561
  m516 --> m561
  m517 --> m561
  m518 --> m561
  m535 --> m561
  m66 --> m561
  m92 --> m561
  m93 --> m561
  m540 --> m561
  m527 --> m561
  m528 --> m561
  m530 --> m561
  m18 --> m562
  m20 --> m562
  m560 --> m562
  m561 --> m562
```
