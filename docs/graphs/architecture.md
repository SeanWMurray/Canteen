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
    m508["ITA.S3.CorporateYear"]
    m509["ITA.S50.BadDebtPersonalUse"]
    m510["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m511["Lemmas.SuperficialLoss"]
    m512["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m513["Transactions.SpouseRepurchase"]
    m514["Transactions.SiblingAndLateRepurchase"]
    m515["Transactions.TfsaContribution"]
    m516["Transactions.HoldcoRepurchase"]
    m517["Transactions.Crystallization"]
    m518["Transactions.SaleThroughHoldco"]
    m519["Transactions.PostMortemPipeline"]
    m520["Transactions.EstateFreeze"]
    m521["Transactions.DonatingShares"]
    m522["Transactions.InvestmentIncomeIntegration"]
    m523["Transactions.EligibleDesignation"]
    m524["Transactions.CrystallizationMinimumTax"]
    m525["Transactions.DebtSwap"]
    m526["Transactions.AttendantCare"]
    m527["Transactions.PensionSplit"]
    m528["Transactions.SalaryOrDividend"]
    m529["Transactions.SupportArrears"]
    m530["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m531["Blueprints.SuperficialLoss"]
    m532["Blueprints.SpouseRepurchase"]
    m533["Blueprints.SiblingAndLateRepurchase"]
    m534["Blueprints.TfsaContribution"]
    m535["Blueprints.HoldcoRepurchase"]
    m536["Blueprints.Crystallization"]
    m537["Blueprints.SaleThroughHoldco"]
    m538["Blueprints.PostMortemPipeline"]
    m539["Blueprints.EstateFreeze"]
    m540["Blueprints.DonatingShares"]
    m541["Blueprints.InvestmentIncomeIntegration"]
    m542["Blueprints.EligibleDesignation"]
    m543["Blueprints.CrystallizationMinimumTax"]
    m544["Blueprints.DebtSwap"]
    m545["Blueprints.AttendantCare"]
    m546["Blueprints.PensionSplit"]
    m547["Blueprints.SalaryOrDividend"]
    m548["Blueprints.SupportArrears"]
    m549["Blueprints.SisterCompanyRepurchase"]
    m550["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m551["Graphs.All"]
  end
  subgraph Root["Root"]
    m552["Canteen"]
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
  m43 --> m508
  m44 --> m508
  m56 --> m508
  m106 --> m508
  m97 --> m508
  m107 --> m508
  m99 --> m508
  m59 --> m508
  m12 --> m509
  m10 --> m509
  m2 --> m509
  m23 --> m510
  m23 --> m511
  m37 --> m512
  m24 --> m513
  m511 --> m513
  m27 --> m513
  m28 --> m513
  m24 --> m514
  m28 --> m514
  m511 --> m514
  m36 --> m515
  m28 --> m515
  m36 --> m516
  m27 --> m516
  m29 --> m516
  m51 --> m517
  m52 --> m517
  m55 --> m517
  m27 --> m517
  m56 --> m518
  m59 --> m518
  m47 --> m519
  m51 --> m519
  m55 --> m519
  m60 --> m520
  m95 --> m520
  m100 --> m521
  m91 --> m522
  m97 --> m522
  m91 --> m523
  m99 --> m523
  m100 --> m524
  m100 --> m525
  m27 --> m525
  m100 --> m526
  m100 --> m527
  m100 --> m528
  m96 --> m528
  m100 --> m529
  m37 --> m530
  m29 --> m530
  m16 --> m531
  m511 --> m531
  m26 --> m531
  m27 --> m531
  m28 --> m531
  m31 --> m531
  m46 --> m531
  m47 --> m531
  m49 --> m531
  m53 --> m531
  m58 --> m531
  m60 --> m531
  m61 --> m531
  m62 --> m531
  m63 --> m531
  m64 --> m531
  m66 --> m531
  m67 --> m531
  m92 --> m531
  m93 --> m531
  m94 --> m531
  m95 --> m531
  m98 --> m531
  m100 --> m531
  m101 --> m531
  m102 --> m531
  m103 --> m531
  m104 --> m531
  m105 --> m531
  m108 --> m531
  m109 --> m531
  m110 --> m531
  m111 --> m531
  m112 --> m531
  m113 --> m531
  m114 --> m531
  m115 --> m531
  m118 --> m531
  m120 --> m531
  m121 --> m531
  m122 --> m531
  m123 --> m531
  m124 --> m531
  m125 --> m531
  m126 --> m531
  m127 --> m531
  m128 --> m531
  m129 --> m531
  m131 --> m531
  m132 --> m531
  m133 --> m531
  m134 --> m531
  m136 --> m531
  m139 --> m531
  m140 --> m531
  m141 --> m531
  m143 --> m531
  m144 --> m531
  m145 --> m531
  m146 --> m531
  m147 --> m531
  m148 --> m531
  m149 --> m531
  m150 --> m531
  m151 --> m531
  m152 --> m531
  m153 --> m531
  m154 --> m531
  m155 --> m531
  m156 --> m531
  m157 --> m531
  m158 --> m531
  m159 --> m531
  m160 --> m531
  m161 --> m531
  m162 --> m531
  m163 --> m531
  m164 --> m531
  m165 --> m531
  m166 --> m531
  m167 --> m531
  m168 --> m531
  m169 --> m531
  m171 --> m531
  m172 --> m531
  m173 --> m531
  m174 --> m531
  m175 --> m531
  m176 --> m531
  m178 --> m531
  m179 --> m531
  m180 --> m531
  m181 --> m531
  m182 --> m531
  m183 --> m531
  m184 --> m531
  m185 --> m531
  m186 --> m531
  m187 --> m531
  m188 --> m531
  m190 --> m531
  m191 --> m531
  m192 --> m531
  m193 --> m531
  m194 --> m531
  m195 --> m531
  m196 --> m531
  m197 --> m531
  m198 --> m531
  m200 --> m531
  m201 --> m531
  m202 --> m531
  m203 --> m531
  m204 --> m531
  m205 --> m531
  m207 --> m531
  m209 --> m531
  m212 --> m531
  m213 --> m531
  m214 --> m531
  m215 --> m531
  m216 --> m531
  m217 --> m531
  m218 --> m531
  m219 --> m531
  m220 --> m531
  m221 --> m531
  m222 --> m531
  m223 --> m531
  m224 --> m531
  m225 --> m531
  m226 --> m531
  m227 --> m531
  m228 --> m531
  m229 --> m531
  m230 --> m531
  m231 --> m531
  m233 --> m531
  m237 --> m531
  m238 --> m531
  m239 --> m531
  m240 --> m531
  m241 --> m531
  m242 --> m531
  m243 --> m531
  m244 --> m531
  m245 --> m531
  m246 --> m531
  m247 --> m531
  m248 --> m531
  m250 --> m531
  m251 --> m531
  m252 --> m531
  m253 --> m531
  m254 --> m531
  m255 --> m531
  m257 --> m531
  m258 --> m531
  m259 --> m531
  m260 --> m531
  m261 --> m531
  m262 --> m531
  m263 --> m531
  m264 --> m531
  m265 --> m531
  m266 --> m531
  m267 --> m531
  m268 --> m531
  m269 --> m531
  m270 --> m531
  m271 --> m531
  m272 --> m531
  m273 --> m531
  m274 --> m531
  m275 --> m531
  m276 --> m531
  m277 --> m531
  m278 --> m531
  m279 --> m531
  m280 --> m531
  m281 --> m531
  m283 --> m531
  m284 --> m531
  m285 --> m531
  m286 --> m531
  m287 --> m531
  m288 --> m531
  m289 --> m531
  m290 --> m531
  m291 --> m531
  m292 --> m531
  m293 --> m531
  m294 --> m531
  m295 --> m531
  m296 --> m531
  m297 --> m531
  m298 --> m531
  m299 --> m531
  m301 --> m531
  m302 --> m531
  m303 --> m531
  m304 --> m531
  m305 --> m531
  m306 --> m531
  m307 --> m531
  m308 --> m531
  m309 --> m531
  m310 --> m531
  m312 --> m531
  m313 --> m531
  m314 --> m531
  m315 --> m531
  m316 --> m531
  m317 --> m531
  m318 --> m531
  m319 --> m531
  m320 --> m531
  m321 --> m531
  m322 --> m531
  m323 --> m531
  m324 --> m531
  m325 --> m531
  m326 --> m531
  m327 --> m531
  m328 --> m531
  m329 --> m531
  m330 --> m531
  m331 --> m531
  m332 --> m531
  m333 --> m531
  m334 --> m531
  m335 --> m531
  m336 --> m531
  m337 --> m531
  m338 --> m531
  m339 --> m531
  m340 --> m531
  m341 --> m531
  m342 --> m531
  m343 --> m531
  m344 --> m531
  m345 --> m531
  m346 --> m531
  m347 --> m531
  m348 --> m531
  m349 --> m531
  m350 --> m531
  m351 --> m531
  m352 --> m531
  m353 --> m531
  m354 --> m531
  m355 --> m531
  m356 --> m531
  m357 --> m531
  m358 --> m531
  m359 --> m531
  m360 --> m531
  m361 --> m531
  m362 --> m531
  m363 --> m531
  m364 --> m531
  m365 --> m531
  m366 --> m531
  m367 --> m531
  m368 --> m531
  m369 --> m531
  m370 --> m531
  m371 --> m531
  m372 --> m531
  m373 --> m531
  m374 --> m531
  m375 --> m531
  m376 --> m531
  m377 --> m531
  m378 --> m531
  m379 --> m531
  m380 --> m531
  m381 --> m531
  m382 --> m531
  m383 --> m531
  m384 --> m531
  m385 --> m531
  m386 --> m531
  m387 --> m531
  m388 --> m531
  m389 --> m531
  m390 --> m531
  m391 --> m531
  m392 --> m531
  m393 --> m531
  m394 --> m531
  m395 --> m531
  m396 --> m531
  m397 --> m531
  m398 --> m531
  m400 --> m531
  m401 --> m531
  m402 --> m531
  m403 --> m531
  m404 --> m531
  m405 --> m531
  m406 --> m531
  m407 --> m531
  m408 --> m531
  m409 --> m531
  m410 --> m531
  m413 --> m531
  m414 --> m531
  m415 --> m531
  m416 --> m531
  m417 --> m531
  m418 --> m531
  m419 --> m531
  m420 --> m531
  m421 --> m531
  m422 --> m531
  m423 --> m531
  m424 --> m531
  m425 --> m531
  m426 --> m531
  m427 --> m531
  m428 --> m531
  m429 --> m531
  m430 --> m531
  m431 --> m531
  m432 --> m531
  m433 --> m531
  m434 --> m531
  m435 --> m531
  m436 --> m531
  m437 --> m531
  m438 --> m531
  m439 --> m531
  m440 --> m531
  m441 --> m531
  m442 --> m531
  m443 --> m531
  m444 --> m531
  m445 --> m531
  m446 --> m531
  m447 --> m531
  m448 --> m531
  m449 --> m531
  m450 --> m531
  m451 --> m531
  m452 --> m531
  m453 --> m531
  m454 --> m531
  m455 --> m531
  m456 --> m531
  m457 --> m531
  m458 --> m531
  m459 --> m531
  m460 --> m531
  m461 --> m531
  m462 --> m531
  m463 --> m531
  m464 --> m531
  m465 --> m531
  m466 --> m531
  m467 --> m531
  m468 --> m531
  m469 --> m531
  m470 --> m531
  m471 --> m531
  m472 --> m531
  m473 --> m531
  m474 --> m531
  m475 --> m531
  m476 --> m531
  m477 --> m531
  m478 --> m531
  m479 --> m531
  m480 --> m531
  m481 --> m531
  m482 --> m531
  m483 --> m531
  m484 --> m531
  m485 --> m531
  m486 --> m531
  m487 --> m531
  m488 --> m531
  m489 --> m531
  m490 --> m531
  m491 --> m531
  m492 --> m531
  m493 --> m531
  m494 --> m531
  m495 --> m531
  m496 --> m531
  m497 --> m531
  m498 --> m531
  m499 --> m531
  m500 --> m531
  m501 --> m531
  m502 --> m531
  m503 --> m531
  m504 --> m531
  m505 --> m531
  m506 --> m531
  m507 --> m531
  m137 --> m531
  m138 --> m531
  m508 --> m531
  m509 --> m531
  m512 --> m531
  m16 --> m532
  m513 --> m532
  m25 --> m532
  m510 --> m532
  m42 --> m532
  m16 --> m533
  m17 --> m533
  m514 --> m533
  m510 --> m533
  m16 --> m534
  m17 --> m534
  m515 --> m534
  m510 --> m534
  m16 --> m535
  m516 --> m535
  m510 --> m535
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
  m16 --> m548
  m529 --> m548
  m16 --> m549
  m530 --> m549
  m531 --> m550
  m532 --> m550
  m533 --> m550
  m534 --> m550
  m535 --> m550
  m549 --> m550
  m536 --> m550
  m537 --> m550
  m538 --> m550
  m539 --> m550
  m540 --> m550
  m541 --> m550
  m542 --> m550
  m543 --> m550
  m544 --> m550
  m545 --> m550
  m546 --> m550
  m547 --> m550
  m548 --> m550
  m22 --> m551
  m21 --> m551
  m510 --> m551
  m26 --> m551
  m513 --> m551
  m514 --> m551
  m515 --> m551
  m516 --> m551
  m31 --> m551
  m509 --> m551
  m46 --> m551
  m47 --> m551
  m49 --> m551
  m53 --> m551
  m61 --> m551
  m63 --> m551
  m98 --> m551
  m101 --> m551
  m102 --> m551
  m103 --> m551
  m104 --> m551
  m105 --> m551
  m108 --> m551
  m109 --> m551
  m110 --> m551
  m111 --> m551
  m112 --> m551
  m113 --> m551
  m114 --> m551
  m115 --> m551
  m118 --> m551
  m120 --> m551
  m121 --> m551
  m122 --> m551
  m123 --> m551
  m124 --> m551
  m125 --> m551
  m126 --> m551
  m127 --> m551
  m128 --> m551
  m129 --> m551
  m131 --> m551
  m132 --> m551
  m133 --> m551
  m134 --> m551
  m136 --> m551
  m137 --> m551
  m138 --> m551
  m139 --> m551
  m140 --> m551
  m141 --> m551
  m143 --> m551
  m144 --> m551
  m145 --> m551
  m146 --> m551
  m147 --> m551
  m148 --> m551
  m149 --> m551
  m150 --> m551
  m151 --> m551
  m152 --> m551
  m153 --> m551
  m154 --> m551
  m155 --> m551
  m156 --> m551
  m157 --> m551
  m158 --> m551
  m159 --> m551
  m160 --> m551
  m161 --> m551
  m162 --> m551
  m163 --> m551
  m164 --> m551
  m165 --> m551
  m166 --> m551
  m167 --> m551
  m168 --> m551
  m169 --> m551
  m171 --> m551
  m172 --> m551
  m173 --> m551
  m174 --> m551
  m175 --> m551
  m176 --> m551
  m178 --> m551
  m179 --> m551
  m180 --> m551
  m181 --> m551
  m182 --> m551
  m183 --> m551
  m184 --> m551
  m185 --> m551
  m186 --> m551
  m187 --> m551
  m188 --> m551
  m190 --> m551
  m191 --> m551
  m192 --> m551
  m193 --> m551
  m194 --> m551
  m195 --> m551
  m196 --> m551
  m197 --> m551
  m198 --> m551
  m200 --> m551
  m201 --> m551
  m202 --> m551
  m203 --> m551
  m204 --> m551
  m205 --> m551
  m207 --> m551
  m209 --> m551
  m212 --> m551
  m213 --> m551
  m214 --> m551
  m215 --> m551
  m216 --> m551
  m217 --> m551
  m218 --> m551
  m219 --> m551
  m220 --> m551
  m221 --> m551
  m222 --> m551
  m223 --> m551
  m224 --> m551
  m225 --> m551
  m226 --> m551
  m227 --> m551
  m228 --> m551
  m229 --> m551
  m230 --> m551
  m231 --> m551
  m233 --> m551
  m237 --> m551
  m238 --> m551
  m239 --> m551
  m240 --> m551
  m241 --> m551
  m242 --> m551
  m243 --> m551
  m244 --> m551
  m245 --> m551
  m246 --> m551
  m247 --> m551
  m248 --> m551
  m250 --> m551
  m251 --> m551
  m252 --> m551
  m253 --> m551
  m254 --> m551
  m255 --> m551
  m257 --> m551
  m258 --> m551
  m259 --> m551
  m260 --> m551
  m261 --> m551
  m262 --> m551
  m263 --> m551
  m264 --> m551
  m265 --> m551
  m266 --> m551
  m267 --> m551
  m268 --> m551
  m269 --> m551
  m270 --> m551
  m271 --> m551
  m272 --> m551
  m273 --> m551
  m274 --> m551
  m275 --> m551
  m276 --> m551
  m277 --> m551
  m278 --> m551
  m279 --> m551
  m280 --> m551
  m281 --> m551
  m283 --> m551
  m284 --> m551
  m285 --> m551
  m286 --> m551
  m287 --> m551
  m288 --> m551
  m289 --> m551
  m290 --> m551
  m291 --> m551
  m292 --> m551
  m293 --> m551
  m294 --> m551
  m295 --> m551
  m296 --> m551
  m297 --> m551
  m298 --> m551
  m299 --> m551
  m301 --> m551
  m302 --> m551
  m303 --> m551
  m304 --> m551
  m305 --> m551
  m306 --> m551
  m307 --> m551
  m308 --> m551
  m309 --> m551
  m310 --> m551
  m312 --> m551
  m313 --> m551
  m314 --> m551
  m315 --> m551
  m316 --> m551
  m317 --> m551
  m318 --> m551
  m319 --> m551
  m320 --> m551
  m321 --> m551
  m322 --> m551
  m323 --> m551
  m324 --> m551
  m325 --> m551
  m326 --> m551
  m327 --> m551
  m328 --> m551
  m329 --> m551
  m330 --> m551
  m331 --> m551
  m332 --> m551
  m333 --> m551
  m334 --> m551
  m335 --> m551
  m336 --> m551
  m337 --> m551
  m338 --> m551
  m339 --> m551
  m340 --> m551
  m341 --> m551
  m342 --> m551
  m343 --> m551
  m344 --> m551
  m345 --> m551
  m346 --> m551
  m347 --> m551
  m348 --> m551
  m349 --> m551
  m350 --> m551
  m351 --> m551
  m352 --> m551
  m353 --> m551
  m354 --> m551
  m355 --> m551
  m356 --> m551
  m357 --> m551
  m358 --> m551
  m359 --> m551
  m360 --> m551
  m361 --> m551
  m362 --> m551
  m363 --> m551
  m364 --> m551
  m365 --> m551
  m366 --> m551
  m367 --> m551
  m368 --> m551
  m369 --> m551
  m370 --> m551
  m371 --> m551
  m372 --> m551
  m373 --> m551
  m374 --> m551
  m375 --> m551
  m376 --> m551
  m377 --> m551
  m378 --> m551
  m379 --> m551
  m380 --> m551
  m381 --> m551
  m382 --> m551
  m383 --> m551
  m384 --> m551
  m385 --> m551
  m386 --> m551
  m387 --> m551
  m388 --> m551
  m389 --> m551
  m390 --> m551
  m391 --> m551
  m392 --> m551
  m393 --> m551
  m394 --> m551
  m395 --> m551
  m396 --> m551
  m397 --> m551
  m398 --> m551
  m400 --> m551
  m401 --> m551
  m402 --> m551
  m403 --> m551
  m404 --> m551
  m405 --> m551
  m406 --> m551
  m407 --> m551
  m408 --> m551
  m409 --> m551
  m410 --> m551
  m413 --> m551
  m414 --> m551
  m415 --> m551
  m416 --> m551
  m417 --> m551
  m418 --> m551
  m419 --> m551
  m420 --> m551
  m421 --> m551
  m422 --> m551
  m423 --> m551
  m424 --> m551
  m425 --> m551
  m426 --> m551
  m427 --> m551
  m428 --> m551
  m429 --> m551
  m430 --> m551
  m431 --> m551
  m432 --> m551
  m433 --> m551
  m434 --> m551
  m435 --> m551
  m436 --> m551
  m437 --> m551
  m438 --> m551
  m439 --> m551
  m440 --> m551
  m441 --> m551
  m442 --> m551
  m443 --> m551
  m444 --> m551
  m445 --> m551
  m446 --> m551
  m447 --> m551
  m448 --> m551
  m449 --> m551
  m450 --> m551
  m451 --> m551
  m452 --> m551
  m453 --> m551
  m454 --> m551
  m455 --> m551
  m456 --> m551
  m457 --> m551
  m458 --> m551
  m459 --> m551
  m460 --> m551
  m461 --> m551
  m462 --> m551
  m463 --> m551
  m464 --> m551
  m465 --> m551
  m466 --> m551
  m467 --> m551
  m468 --> m551
  m469 --> m551
  m470 --> m551
  m471 --> m551
  m472 --> m551
  m473 --> m551
  m474 --> m551
  m475 --> m551
  m476 --> m551
  m477 --> m551
  m478 --> m551
  m479 --> m551
  m480 --> m551
  m481 --> m551
  m482 --> m551
  m483 --> m551
  m484 --> m551
  m485 --> m551
  m486 --> m551
  m487 --> m551
  m488 --> m551
  m489 --> m551
  m490 --> m551
  m491 --> m551
  m492 --> m551
  m493 --> m551
  m494 --> m551
  m495 --> m551
  m496 --> m551
  m497 --> m551
  m498 --> m551
  m499 --> m551
  m500 --> m551
  m501 --> m551
  m502 --> m551
  m503 --> m551
  m504 --> m551
  m505 --> m551
  m506 --> m551
  m507 --> m551
  m508 --> m551
  m525 --> m551
  m66 --> m551
  m92 --> m551
  m93 --> m551
  m530 --> m551
  m517 --> m551
  m518 --> m551
  m520 --> m551
  m18 --> m552
  m20 --> m552
  m550 --> m552
  m551 --> m552
```
