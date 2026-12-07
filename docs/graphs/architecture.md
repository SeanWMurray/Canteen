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
    m464["ITA.S3.CorporateYear"]
    m465["ITA.S50.BadDebtPersonalUse"]
    m466["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m467["Lemmas.SuperficialLoss"]
    m468["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m469["Transactions.SpouseRepurchase"]
    m470["Transactions.SiblingAndLateRepurchase"]
    m471["Transactions.TfsaContribution"]
    m472["Transactions.HoldcoRepurchase"]
    m473["Transactions.Crystallization"]
    m474["Transactions.SaleThroughHoldco"]
    m475["Transactions.PostMortemPipeline"]
    m476["Transactions.EstateFreeze"]
    m477["Transactions.DonatingShares"]
    m478["Transactions.InvestmentIncomeIntegration"]
    m479["Transactions.EligibleDesignation"]
    m480["Transactions.CrystallizationMinimumTax"]
    m481["Transactions.DebtSwap"]
    m482["Transactions.AttendantCare"]
    m483["Transactions.PensionSplit"]
    m484["Transactions.SalaryOrDividend"]
    m485["Transactions.SupportArrears"]
    m486["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m487["Blueprints.SuperficialLoss"]
    m488["Blueprints.SpouseRepurchase"]
    m489["Blueprints.SiblingAndLateRepurchase"]
    m490["Blueprints.TfsaContribution"]
    m491["Blueprints.HoldcoRepurchase"]
    m492["Blueprints.Crystallization"]
    m493["Blueprints.SaleThroughHoldco"]
    m494["Blueprints.PostMortemPipeline"]
    m495["Blueprints.EstateFreeze"]
    m496["Blueprints.DonatingShares"]
    m497["Blueprints.InvestmentIncomeIntegration"]
    m498["Blueprints.EligibleDesignation"]
    m499["Blueprints.CrystallizationMinimumTax"]
    m500["Blueprints.DebtSwap"]
    m501["Blueprints.AttendantCare"]
    m502["Blueprints.PensionSplit"]
    m503["Blueprints.SalaryOrDividend"]
    m504["Blueprints.SupportArrears"]
    m505["Blueprints.SisterCompanyRepurchase"]
    m506["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m507["Graphs.All"]
  end
  subgraph Root["Root"]
    m508["Canteen"]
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
  m43 --> m464
  m44 --> m464
  m56 --> m464
  m106 --> m464
  m97 --> m464
  m107 --> m464
  m99 --> m464
  m59 --> m464
  m12 --> m465
  m10 --> m465
  m2 --> m465
  m23 --> m466
  m23 --> m467
  m37 --> m468
  m24 --> m469
  m467 --> m469
  m27 --> m469
  m28 --> m469
  m24 --> m470
  m28 --> m470
  m467 --> m470
  m36 --> m471
  m28 --> m471
  m36 --> m472
  m27 --> m472
  m29 --> m472
  m51 --> m473
  m52 --> m473
  m55 --> m473
  m27 --> m473
  m56 --> m474
  m59 --> m474
  m47 --> m475
  m51 --> m475
  m55 --> m475
  m60 --> m476
  m95 --> m476
  m100 --> m477
  m91 --> m478
  m97 --> m478
  m91 --> m479
  m99 --> m479
  m100 --> m480
  m100 --> m481
  m27 --> m481
  m100 --> m482
  m100 --> m483
  m100 --> m484
  m96 --> m484
  m100 --> m485
  m37 --> m486
  m29 --> m486
  m16 --> m487
  m467 --> m487
  m26 --> m487
  m27 --> m487
  m28 --> m487
  m31 --> m487
  m46 --> m487
  m47 --> m487
  m49 --> m487
  m53 --> m487
  m58 --> m487
  m60 --> m487
  m61 --> m487
  m62 --> m487
  m63 --> m487
  m64 --> m487
  m66 --> m487
  m67 --> m487
  m92 --> m487
  m93 --> m487
  m94 --> m487
  m95 --> m487
  m98 --> m487
  m100 --> m487
  m101 --> m487
  m102 --> m487
  m103 --> m487
  m104 --> m487
  m105 --> m487
  m108 --> m487
  m109 --> m487
  m110 --> m487
  m111 --> m487
  m112 --> m487
  m113 --> m487
  m114 --> m487
  m115 --> m487
  m116 --> m487
  m118 --> m487
  m120 --> m487
  m121 --> m487
  m122 --> m487
  m123 --> m487
  m124 --> m487
  m125 --> m487
  m126 --> m487
  m127 --> m487
  m128 --> m487
  m129 --> m487
  m130 --> m487
  m131 --> m487
  m132 --> m487
  m133 --> m487
  m134 --> m487
  m135 --> m487
  m136 --> m487
  m139 --> m487
  m140 --> m487
  m141 --> m487
  m143 --> m487
  m144 --> m487
  m145 --> m487
  m146 --> m487
  m147 --> m487
  m148 --> m487
  m149 --> m487
  m150 --> m487
  m151 --> m487
  m152 --> m487
  m153 --> m487
  m154 --> m487
  m155 --> m487
  m156 --> m487
  m157 --> m487
  m158 --> m487
  m159 --> m487
  m160 --> m487
  m161 --> m487
  m162 --> m487
  m163 --> m487
  m164 --> m487
  m165 --> m487
  m166 --> m487
  m167 --> m487
  m168 --> m487
  m169 --> m487
  m171 --> m487
  m172 --> m487
  m173 --> m487
  m174 --> m487
  m175 --> m487
  m176 --> m487
  m178 --> m487
  m179 --> m487
  m180 --> m487
  m181 --> m487
  m182 --> m487
  m183 --> m487
  m184 --> m487
  m185 --> m487
  m186 --> m487
  m187 --> m487
  m188 --> m487
  m190 --> m487
  m191 --> m487
  m192 --> m487
  m193 --> m487
  m194 --> m487
  m195 --> m487
  m196 --> m487
  m197 --> m487
  m198 --> m487
  m200 --> m487
  m201 --> m487
  m202 --> m487
  m203 --> m487
  m204 --> m487
  m205 --> m487
  m207 --> m487
  m209 --> m487
  m211 --> m487
  m212 --> m487
  m213 --> m487
  m214 --> m487
  m215 --> m487
  m216 --> m487
  m217 --> m487
  m218 --> m487
  m219 --> m487
  m220 --> m487
  m221 --> m487
  m222 --> m487
  m223 --> m487
  m224 --> m487
  m225 --> m487
  m226 --> m487
  m227 --> m487
  m228 --> m487
  m229 --> m487
  m230 --> m487
  m231 --> m487
  m233 --> m487
  m237 --> m487
  m238 --> m487
  m239 --> m487
  m240 --> m487
  m241 --> m487
  m242 --> m487
  m243 --> m487
  m244 --> m487
  m245 --> m487
  m246 --> m487
  m247 --> m487
  m248 --> m487
  m250 --> m487
  m251 --> m487
  m252 --> m487
  m253 --> m487
  m254 --> m487
  m255 --> m487
  m257 --> m487
  m258 --> m487
  m259 --> m487
  m260 --> m487
  m261 --> m487
  m262 --> m487
  m263 --> m487
  m264 --> m487
  m265 --> m487
  m266 --> m487
  m267 --> m487
  m268 --> m487
  m269 --> m487
  m270 --> m487
  m271 --> m487
  m272 --> m487
  m273 --> m487
  m274 --> m487
  m275 --> m487
  m276 --> m487
  m277 --> m487
  m278 --> m487
  m279 --> m487
  m280 --> m487
  m281 --> m487
  m283 --> m487
  m284 --> m487
  m285 --> m487
  m286 --> m487
  m287 --> m487
  m288 --> m487
  m289 --> m487
  m290 --> m487
  m291 --> m487
  m292 --> m487
  m293 --> m487
  m294 --> m487
  m295 --> m487
  m296 --> m487
  m297 --> m487
  m298 --> m487
  m299 --> m487
  m301 --> m487
  m302 --> m487
  m303 --> m487
  m304 --> m487
  m305 --> m487
  m306 --> m487
  m307 --> m487
  m308 --> m487
  m309 --> m487
  m310 --> m487
  m312 --> m487
  m313 --> m487
  m314 --> m487
  m315 --> m487
  m316 --> m487
  m317 --> m487
  m318 --> m487
  m319 --> m487
  m320 --> m487
  m321 --> m487
  m322 --> m487
  m323 --> m487
  m324 --> m487
  m325 --> m487
  m326 --> m487
  m327 --> m487
  m328 --> m487
  m329 --> m487
  m330 --> m487
  m331 --> m487
  m332 --> m487
  m333 --> m487
  m334 --> m487
  m335 --> m487
  m336 --> m487
  m337 --> m487
  m338 --> m487
  m339 --> m487
  m340 --> m487
  m341 --> m487
  m342 --> m487
  m343 --> m487
  m344 --> m487
  m345 --> m487
  m346 --> m487
  m347 --> m487
  m348 --> m487
  m349 --> m487
  m350 --> m487
  m351 --> m487
  m352 --> m487
  m353 --> m487
  m354 --> m487
  m355 --> m487
  m356 --> m487
  m357 --> m487
  m358 --> m487
  m359 --> m487
  m360 --> m487
  m361 --> m487
  m362 --> m487
  m363 --> m487
  m364 --> m487
  m365 --> m487
  m366 --> m487
  m367 --> m487
  m368 --> m487
  m369 --> m487
  m370 --> m487
  m371 --> m487
  m372 --> m487
  m373 --> m487
  m374 --> m487
  m375 --> m487
  m376 --> m487
  m377 --> m487
  m378 --> m487
  m379 --> m487
  m380 --> m487
  m381 --> m487
  m382 --> m487
  m383 --> m487
  m384 --> m487
  m385 --> m487
  m386 --> m487
  m387 --> m487
  m388 --> m487
  m389 --> m487
  m390 --> m487
  m391 --> m487
  m392 --> m487
  m393 --> m487
  m394 --> m487
  m395 --> m487
  m396 --> m487
  m397 --> m487
  m398 --> m487
  m400 --> m487
  m401 --> m487
  m402 --> m487
  m403 --> m487
  m404 --> m487
  m405 --> m487
  m406 --> m487
  m407 --> m487
  m408 --> m487
  m409 --> m487
  m410 --> m487
  m413 --> m487
  m414 --> m487
  m415 --> m487
  m416 --> m487
  m417 --> m487
  m418 --> m487
  m419 --> m487
  m420 --> m487
  m421 --> m487
  m422 --> m487
  m423 --> m487
  m424 --> m487
  m425 --> m487
  m426 --> m487
  m427 --> m487
  m428 --> m487
  m429 --> m487
  m430 --> m487
  m431 --> m487
  m432 --> m487
  m433 --> m487
  m434 --> m487
  m435 --> m487
  m436 --> m487
  m437 --> m487
  m438 --> m487
  m439 --> m487
  m440 --> m487
  m441 --> m487
  m442 --> m487
  m443 --> m487
  m444 --> m487
  m445 --> m487
  m446 --> m487
  m447 --> m487
  m448 --> m487
  m449 --> m487
  m450 --> m487
  m451 --> m487
  m452 --> m487
  m453 --> m487
  m454 --> m487
  m455 --> m487
  m456 --> m487
  m457 --> m487
  m458 --> m487
  m459 --> m487
  m460 --> m487
  m461 --> m487
  m462 --> m487
  m463 --> m487
  m137 --> m487
  m138 --> m487
  m464 --> m487
  m465 --> m487
  m468 --> m487
  m16 --> m488
  m469 --> m488
  m25 --> m488
  m466 --> m488
  m42 --> m488
  m16 --> m489
  m17 --> m489
  m470 --> m489
  m466 --> m489
  m16 --> m490
  m17 --> m490
  m471 --> m490
  m466 --> m490
  m16 --> m491
  m472 --> m491
  m466 --> m491
  m16 --> m492
  m473 --> m492
  m16 --> m493
  m474 --> m493
  m16 --> m494
  m475 --> m494
  m16 --> m495
  m476 --> m495
  m16 --> m496
  m477 --> m496
  m16 --> m497
  m478 --> m497
  m16 --> m498
  m479 --> m498
  m16 --> m499
  m480 --> m499
  m16 --> m500
  m481 --> m500
  m16 --> m501
  m482 --> m501
  m16 --> m502
  m483 --> m502
  m16 --> m503
  m484 --> m503
  m16 --> m504
  m485 --> m504
  m16 --> m505
  m486 --> m505
  m487 --> m506
  m488 --> m506
  m489 --> m506
  m490 --> m506
  m491 --> m506
  m505 --> m506
  m492 --> m506
  m493 --> m506
  m494 --> m506
  m495 --> m506
  m496 --> m506
  m497 --> m506
  m498 --> m506
  m499 --> m506
  m500 --> m506
  m501 --> m506
  m502 --> m506
  m503 --> m506
  m504 --> m506
  m22 --> m507
  m21 --> m507
  m466 --> m507
  m26 --> m507
  m469 --> m507
  m470 --> m507
  m471 --> m507
  m472 --> m507
  m31 --> m507
  m465 --> m507
  m46 --> m507
  m47 --> m507
  m49 --> m507
  m53 --> m507
  m61 --> m507
  m63 --> m507
  m98 --> m507
  m101 --> m507
  m102 --> m507
  m103 --> m507
  m104 --> m507
  m105 --> m507
  m108 --> m507
  m109 --> m507
  m110 --> m507
  m111 --> m507
  m112 --> m507
  m113 --> m507
  m114 --> m507
  m115 --> m507
  m116 --> m507
  m118 --> m507
  m120 --> m507
  m121 --> m507
  m122 --> m507
  m123 --> m507
  m124 --> m507
  m125 --> m507
  m126 --> m507
  m127 --> m507
  m128 --> m507
  m129 --> m507
  m130 --> m507
  m131 --> m507
  m132 --> m507
  m133 --> m507
  m134 --> m507
  m135 --> m507
  m136 --> m507
  m137 --> m507
  m138 --> m507
  m139 --> m507
  m140 --> m507
  m141 --> m507
  m143 --> m507
  m144 --> m507
  m145 --> m507
  m146 --> m507
  m147 --> m507
  m148 --> m507
  m149 --> m507
  m150 --> m507
  m151 --> m507
  m152 --> m507
  m153 --> m507
  m154 --> m507
  m155 --> m507
  m156 --> m507
  m157 --> m507
  m158 --> m507
  m159 --> m507
  m160 --> m507
  m161 --> m507
  m162 --> m507
  m163 --> m507
  m164 --> m507
  m165 --> m507
  m166 --> m507
  m167 --> m507
  m168 --> m507
  m169 --> m507
  m171 --> m507
  m172 --> m507
  m173 --> m507
  m174 --> m507
  m175 --> m507
  m176 --> m507
  m178 --> m507
  m179 --> m507
  m180 --> m507
  m181 --> m507
  m182 --> m507
  m183 --> m507
  m184 --> m507
  m185 --> m507
  m186 --> m507
  m187 --> m507
  m188 --> m507
  m190 --> m507
  m191 --> m507
  m192 --> m507
  m193 --> m507
  m194 --> m507
  m195 --> m507
  m196 --> m507
  m197 --> m507
  m198 --> m507
  m200 --> m507
  m201 --> m507
  m202 --> m507
  m203 --> m507
  m204 --> m507
  m205 --> m507
  m207 --> m507
  m209 --> m507
  m211 --> m507
  m212 --> m507
  m213 --> m507
  m214 --> m507
  m215 --> m507
  m216 --> m507
  m217 --> m507
  m218 --> m507
  m219 --> m507
  m220 --> m507
  m221 --> m507
  m222 --> m507
  m223 --> m507
  m224 --> m507
  m225 --> m507
  m226 --> m507
  m227 --> m507
  m228 --> m507
  m229 --> m507
  m230 --> m507
  m231 --> m507
  m233 --> m507
  m237 --> m507
  m238 --> m507
  m239 --> m507
  m240 --> m507
  m241 --> m507
  m242 --> m507
  m243 --> m507
  m244 --> m507
  m245 --> m507
  m246 --> m507
  m247 --> m507
  m248 --> m507
  m250 --> m507
  m251 --> m507
  m252 --> m507
  m253 --> m507
  m254 --> m507
  m255 --> m507
  m257 --> m507
  m258 --> m507
  m259 --> m507
  m260 --> m507
  m261 --> m507
  m262 --> m507
  m263 --> m507
  m264 --> m507
  m265 --> m507
  m266 --> m507
  m267 --> m507
  m268 --> m507
  m269 --> m507
  m270 --> m507
  m271 --> m507
  m272 --> m507
  m273 --> m507
  m274 --> m507
  m275 --> m507
  m276 --> m507
  m277 --> m507
  m278 --> m507
  m279 --> m507
  m280 --> m507
  m281 --> m507
  m283 --> m507
  m284 --> m507
  m285 --> m507
  m286 --> m507
  m287 --> m507
  m288 --> m507
  m289 --> m507
  m290 --> m507
  m291 --> m507
  m292 --> m507
  m293 --> m507
  m294 --> m507
  m295 --> m507
  m296 --> m507
  m297 --> m507
  m298 --> m507
  m299 --> m507
  m301 --> m507
  m302 --> m507
  m303 --> m507
  m304 --> m507
  m305 --> m507
  m306 --> m507
  m307 --> m507
  m308 --> m507
  m309 --> m507
  m310 --> m507
  m312 --> m507
  m313 --> m507
  m314 --> m507
  m315 --> m507
  m316 --> m507
  m317 --> m507
  m318 --> m507
  m319 --> m507
  m320 --> m507
  m321 --> m507
  m322 --> m507
  m323 --> m507
  m324 --> m507
  m325 --> m507
  m326 --> m507
  m327 --> m507
  m328 --> m507
  m329 --> m507
  m330 --> m507
  m331 --> m507
  m332 --> m507
  m333 --> m507
  m334 --> m507
  m335 --> m507
  m336 --> m507
  m337 --> m507
  m338 --> m507
  m339 --> m507
  m340 --> m507
  m341 --> m507
  m342 --> m507
  m343 --> m507
  m344 --> m507
  m345 --> m507
  m346 --> m507
  m347 --> m507
  m348 --> m507
  m349 --> m507
  m350 --> m507
  m351 --> m507
  m352 --> m507
  m353 --> m507
  m354 --> m507
  m355 --> m507
  m356 --> m507
  m357 --> m507
  m358 --> m507
  m359 --> m507
  m360 --> m507
  m361 --> m507
  m362 --> m507
  m363 --> m507
  m364 --> m507
  m365 --> m507
  m366 --> m507
  m367 --> m507
  m368 --> m507
  m369 --> m507
  m370 --> m507
  m371 --> m507
  m372 --> m507
  m373 --> m507
  m374 --> m507
  m375 --> m507
  m376 --> m507
  m377 --> m507
  m378 --> m507
  m379 --> m507
  m380 --> m507
  m381 --> m507
  m382 --> m507
  m383 --> m507
  m384 --> m507
  m385 --> m507
  m386 --> m507
  m387 --> m507
  m388 --> m507
  m389 --> m507
  m390 --> m507
  m391 --> m507
  m392 --> m507
  m393 --> m507
  m394 --> m507
  m395 --> m507
  m396 --> m507
  m397 --> m507
  m398 --> m507
  m400 --> m507
  m401 --> m507
  m402 --> m507
  m403 --> m507
  m404 --> m507
  m405 --> m507
  m406 --> m507
  m407 --> m507
  m408 --> m507
  m409 --> m507
  m410 --> m507
  m413 --> m507
  m414 --> m507
  m415 --> m507
  m416 --> m507
  m417 --> m507
  m418 --> m507
  m419 --> m507
  m420 --> m507
  m421 --> m507
  m422 --> m507
  m423 --> m507
  m424 --> m507
  m425 --> m507
  m426 --> m507
  m427 --> m507
  m428 --> m507
  m429 --> m507
  m430 --> m507
  m431 --> m507
  m432 --> m507
  m433 --> m507
  m434 --> m507
  m435 --> m507
  m436 --> m507
  m437 --> m507
  m438 --> m507
  m439 --> m507
  m440 --> m507
  m441 --> m507
  m442 --> m507
  m443 --> m507
  m444 --> m507
  m445 --> m507
  m446 --> m507
  m447 --> m507
  m448 --> m507
  m449 --> m507
  m450 --> m507
  m451 --> m507
  m452 --> m507
  m453 --> m507
  m454 --> m507
  m455 --> m507
  m456 --> m507
  m457 --> m507
  m458 --> m507
  m459 --> m507
  m460 --> m507
  m461 --> m507
  m462 --> m507
  m463 --> m507
  m464 --> m507
  m481 --> m507
  m66 --> m507
  m92 --> m507
  m93 --> m507
  m486 --> m507
  m473 --> m507
  m474 --> m507
  m476 --> m507
  m18 --> m508
  m20 --> m508
  m506 --> m508
  m507 --> m508
```
