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
    m590["ITA.S52.StockDividendCost"]
    m591["ITA.S87.ContinuationPurposes"]
    m592["ITA.S18.EmployerArrangements"]
    m593["ITA.S40.ObligationExchange"]
    m594["ITA.Reg5900.AccrualLossCarryover"]
    m595["ITA.S13.CommonClasses"]
    m596["ITA.S13.AdditionalAllowances"]
    m597["ITA.S127.ResearchExclusions"]
    m598["ITA.S13.CleanEnergyClasses"]
    m599["ITA.S13.InfrastructureClasses"]
    m600["ITA.ITAR26.ValuationDay"]
    m601["ITA.ITCIA.TreatyInterpretation"]
    m602["ITA.S125_5.AccreditedProduction"]
    m603["ITA.S227.PrescribedSecurityInterest"]
    m604["ITA.S142.ConvertibleObligations"]
    m605["ITA.S7.PrescribedEmployeeShare"]
    m606["ITA.Reg400.ServiceSalaries"]
    m607["ITA.Reg5900.AffiliateEarnings"]
    m608["ITA.S13.ReacceleratedStraddle"]
    m609["ITA.S88.AffiliateElectionDeadlines"]
    m610["ITA.S13.CleanEnergyCompliance"]
    m611["ITA.Reg5900.LiquidationSurplus"]
    m612["ITA.Reg5900.GroupTaxation"]
    m613["ITA.Reg5900.AffiliateEarningsRules"]
    m614["ITA.Reg5900.TaxableDesignation"]
    m615["ITA.S248.SalaryDeferral"]
    m616["ITA.S253.DeemedBusiness"]
    m617["ITA.S67.ReasonableOutlays"]
    m618["ITA.S236.CorporateReturns"]
    m619["ITA.S139.Mutualization"]
    m620["ITA.Reg5900.ConsolidatedFat"]
    m621["ITA.Reg5900.RecharacterizedPayments"]
    m622["ITA.Reg5900.BookDepreciation"]
    m623["ITA.Reg5900.SurplusStubPeriods"]
    m624["ITA.Reg5900.SurplusGenerators"]
    m625["ITA.Reg5900.TransparentAffiliates"]
    m626["ITA.Reg5900.ImmigratingAffiliate"]
    m627["ITA.Reg5900.GroupTransparency"]
    m628["ITA.Reg5900.SurplusGeneralRules"]
    m629["ITA.Reg5900.DesignatedPersonExceptions"]
    m630["ITA.Reg5900.FreshStartEarnings"]
    m631["ITA.S149.PensionCorporations"]
    m632["ITA.S127.LoggingIncome"]
    m633["ITA.S181.PrescribedProportion"]
    m634["ITA.S27.CrownCorporations"]
    m635["ITA.S20.AccessibilityOutlays"]
    m636["ITA.S12.PrescribedInducements"]
    m637["ITA.S13.ExpensingGroups"]
    m638["ITA.S146_2.TaxFreeSavings"]
    m639["ITA.S146_1.EducationSavings"]
    m640["ITA.S146_4.DisabilitySavings"]
    m641["ITA.S146_3.RRIFPayments"]
    m642["ITA.S204_1.RRSPExcess"]
    m643["ITA.S122_61.ChildBenefit"]
    m644["ITA.S104.TrustDesignations"]
    m645["ITA.S146.RRSPDeath"]
    m646["ITA.S146_02.LifelongLearning"]
    m647["ITA.S105.TrustBenefits"]
    m648["ITA.S110_7.NorthernResidents"]
    m649["ITA.S122_91.TrainingCredit"]
    m650["ITA.S74.AttributionLimits"]
    m651["ITA.S118_02.DigitalNews"]
    m652["ITA.S122_9.SchoolSupplies"]
    m653["ITA.S122_92.Multigenerational"]
    m654["ITA.S118_041.HomeAccessibility"]
    m655["ITA.S122_5.GstSpecial"]
    m656["ITA.S207_04.PlanInvestments"]
    m657["ITA.S70.DeathIncome"]
    m658["ITA.S127_54.SpecialForeignCredit"]
    m659["ITA.S104.TrustForeignIncome"]
    m660["ITA.S60_02.RDSPRollover"]
    m661["ITA.S147_3.PensionTransfers"]
    m662["ITA.S147.DeferredProfitSharing"]
    m663["ITA.S147_5.PooledPension"]
    m664["ITA.S122_3.OverseasEmployment"]
    m665["ITA.S110_2.LumpSumAveraging"]
    m666["ITA.S118.CreditEligibility"]
    m667["ITA.S104.EstateBenefits"]
    m668["ITA.S107.TrustInterests"]
    m669["ITA.S108.UnitTrust"]
    m670["ITA.S118.TopUpCredit"]
    m671["ITA.S56.Scholarships"]
    m672["ITA.S6.HousingLoss"]
    m673["ITA.S6.WageLoss"]
    m674["ITA.S6.BenefitsInKind"]
    m675["ITA.S8.EmploymentExpenses"]
    m676["ITA.S8.CommissionExpenses"]
    m677["ITA.S8.Tradespeople"]
    m678["ITA.S8.SpecialDeductions"]
    m679["ITA.S6.WorkSiteBenefits"]
    m680["ITA.S5.EmploymentIncome"]
    m681["ITA.S147_2.EmployeePensionContributions"]
    m682["ITA.S114.PartYearResidents"]
    m683["ITA.S56.PensionIncome"]
    m684["ITA.S110.SocialAssistance"]
    m685["ITA.S81.VolunteerAndTravel"]
    m686["ITA.S118_8.SpousalTransfer"]
    m687["ITA.S118_95.CreditOrder"]
    m688["ITA.S104.DeemedResidentTrusts"]
    m689["ITA.S108.TestamentaryTrust"]
    m690["ITA.S3.CorporateYear"]
    m691["ITA.S50.BadDebtPersonalUse"]
    m692["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m693["Lemmas.SuperficialLoss"]
    m694["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m695["Transactions.SpouseRepurchase"]
    m696["Transactions.SiblingAndLateRepurchase"]
    m697["Transactions.TfsaContribution"]
    m698["Transactions.HoldcoRepurchase"]
    m699["Transactions.Crystallization"]
    m700["Transactions.SaleThroughHoldco"]
    m701["Transactions.PostMortemPipeline"]
    m702["Transactions.EstateFreeze"]
    m703["Transactions.FamilyTrustFreeze"]
    m704["Transactions.DonatingShares"]
    m705["Transactions.InvestmentIncomeIntegration"]
    m706["Transactions.EligibleDesignation"]
    m707["Transactions.CrystallizationMinimumTax"]
    m708["Transactions.DebtSwap"]
    m709["Transactions.AttendantCare"]
    m710["Transactions.PensionSplit"]
    m711["Transactions.SalaryOrDividend"]
    m712["Transactions.SupportArrears"]
    m713["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m714["Blueprints.SuperficialLoss"]
    m715["Blueprints.SpouseRepurchase"]
    m716["Blueprints.SiblingAndLateRepurchase"]
    m717["Blueprints.TfsaContribution"]
    m718["Blueprints.HoldcoRepurchase"]
    m719["Blueprints.Crystallization"]
    m720["Blueprints.SaleThroughHoldco"]
    m721["Blueprints.PostMortemPipeline"]
    m722["Blueprints.EstateFreeze"]
    m723["Blueprints.FamilyTrustFreeze"]
    m724["Blueprints.DonatingShares"]
    m725["Blueprints.InvestmentIncomeIntegration"]
    m726["Blueprints.EligibleDesignation"]
    m727["Blueprints.CrystallizationMinimumTax"]
    m728["Blueprints.DebtSwap"]
    m729["Blueprints.AttendantCare"]
    m730["Blueprints.PensionSplit"]
    m731["Blueprints.SalaryOrDividend"]
    m732["Blueprints.SupportArrears"]
    m733["Blueprints.SisterCompanyRepurchase"]
    m734["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m735["Graphs.All"]
  end
  subgraph Root["Root"]
    m736["Canteen"]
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
  m2 --> m590
  m4 --> m590
  m2 --> m591
  m4 --> m591
  m2 --> m592
  m4 --> m592
  m2 --> m593
  m4 --> m593
  m206 --> m594
  m130 --> m595
  m129 --> m595
  m2 --> m596
  m4 --> m596
  m2 --> m597
  m4 --> m597
  m2 --> m598
  m4 --> m598
  m129 --> m599
  m2 --> m600
  m4 --> m600
  m2 --> m601
  m4 --> m601
  m411 --> m602
  m232 --> m602
  m1 --> m603
  m396 --> m603
  m275 --> m604
  m88 --> m605
  m311 --> m606
  m265 --> m607
  m509 --> m608
  m411 --> m609
  m598 --> m610
  m2 --> m611
  m4 --> m611
  m2 --> m612
  m4 --> m612
  m2 --> m613
  m1 --> m613
  m4 --> m613
  m254 --> m614
  m247 --> m615
  m443 --> m616
  m109 --> m617
  m443 --> m618
  m58 --> m619
  m206 --> m620
  m216 --> m621
  m1 --> m622
  m607 --> m622
  m361 --> m623
  m361 --> m624
  m612 --> m625
  m206 --> m626
  m612 --> m627
  m517 --> m628
  m607 --> m629
  m613 --> m629
  m521 --> m630
  m607 --> m630
  m440 --> m631
  m344 --> m632
  m311 --> m633
  m230 --> m633
  m557 --> m634
  m440 --> m634
  m311 --> m634
  m529 --> m635
  m184 --> m636
  m242 --> m637
  m2 --> m638
  m4 --> m638
  m2 --> m639
  m4 --> m639
  m2 --> m640
  m4 --> m640
  m2 --> m641
  m4 --> m641
  m90 --> m642
  m2 --> m643
  m4 --> m643
  m2 --> m644
  m4 --> m644
  m641 --> m645
  m2 --> m646
  m4 --> m646
  m2 --> m647
  m4 --> m647
  m2 --> m648
  m4 --> m648
  m2 --> m649
  m4 --> m649
  m2 --> m650
  m4 --> m650
  m2 --> m651
  m4 --> m651
  m2 --> m652
  m4 --> m652
  m2 --> m653
  m4 --> m653
  m2 --> m654
  m4 --> m654
  m133 --> m655
  m2 --> m656
  m4 --> m656
  m2 --> m657
  m4 --> m657
  m2 --> m658
  m4 --> m658
  m2 --> m659
  m4 --> m659
  m2 --> m660
  m4 --> m660
  m2 --> m661
  m4 --> m661
  m2 --> m662
  m4 --> m662
  m2 --> m663
  m4 --> m663
  m2 --> m664
  m4 --> m664
  m2 --> m665
  m4 --> m665
  m2 --> m666
  m4 --> m666
  m2 --> m667
  m4 --> m667
  m2 --> m668
  m4 --> m668
  m2 --> m669
  m4 --> m669
  m2 --> m670
  m4 --> m670
  m2 --> m671
  m4 --> m671
  m2 --> m672
  m4 --> m672
  m2 --> m673
  m4 --> m673
  m2 --> m674
  m4 --> m674
  m2 --> m675
  m4 --> m675
  m2 --> m676
  m4 --> m676
  m2 --> m677
  m4 --> m677
  m2 --> m678
  m4 --> m678
  m2 --> m679
  m4 --> m679
  m2 --> m680
  m4 --> m680
  m2 --> m681
  m4 --> m681
  m2 --> m682
  m4 --> m682
  m2 --> m683
  m4 --> m683
  m2 --> m684
  m4 --> m684
  m2 --> m685
  m4 --> m685
  m2 --> m686
  m4 --> m686
  m2 --> m687
  m4 --> m687
  m2 --> m688
  m4 --> m688
  m2 --> m689
  m4 --> m689
  m43 --> m690
  m44 --> m690
  m56 --> m690
  m106 --> m690
  m97 --> m690
  m107 --> m690
  m99 --> m690
  m59 --> m690
  m12 --> m691
  m10 --> m691
  m2 --> m691
  m23 --> m692
  m23 --> m693
  m37 --> m694
  m24 --> m695
  m693 --> m695
  m27 --> m695
  m28 --> m695
  m24 --> m696
  m28 --> m696
  m693 --> m696
  m36 --> m697
  m28 --> m697
  m36 --> m698
  m27 --> m698
  m29 --> m698
  m51 --> m699
  m52 --> m699
  m55 --> m699
  m27 --> m699
  m56 --> m700
  m59 --> m700
  m47 --> m701
  m51 --> m701
  m55 --> m701
  m60 --> m702
  m95 --> m702
  m60 --> m703
  m95 --> m703
  m122 --> m703
  m124 --> m703
  m125 --> m703
  m527 --> m703
  m100 --> m703
  m47 --> m703
  m100 --> m704
  m91 --> m705
  m97 --> m705
  m91 --> m706
  m99 --> m706
  m100 --> m707
  m100 --> m708
  m27 --> m708
  m100 --> m709
  m100 --> m710
  m100 --> m711
  m96 --> m711
  m100 --> m712
  m37 --> m713
  m29 --> m713
  m16 --> m714
  m693 --> m714
  m26 --> m714
  m27 --> m714
  m28 --> m714
  m31 --> m714
  m46 --> m714
  m47 --> m714
  m49 --> m714
  m53 --> m714
  m60 --> m714
  m61 --> m714
  m62 --> m714
  m63 --> m714
  m64 --> m714
  m66 --> m714
  m67 --> m714
  m92 --> m714
  m93 --> m714
  m94 --> m714
  m95 --> m714
  m98 --> m714
  m100 --> m714
  m101 --> m714
  m102 --> m714
  m103 --> m714
  m104 --> m714
  m105 --> m714
  m108 --> m714
  m110 --> m714
  m111 --> m714
  m112 --> m714
  m113 --> m714
  m114 --> m714
  m115 --> m714
  m118 --> m714
  m120 --> m714
  m121 --> m714
  m122 --> m714
  m123 --> m714
  m124 --> m714
  m125 --> m714
  m126 --> m714
  m127 --> m714
  m128 --> m714
  m131 --> m714
  m132 --> m714
  m134 --> m714
  m136 --> m714
  m139 --> m714
  m140 --> m714
  m141 --> m714
  m143 --> m714
  m144 --> m714
  m145 --> m714
  m146 --> m714
  m147 --> m714
  m148 --> m714
  m149 --> m714
  m150 --> m714
  m151 --> m714
  m152 --> m714
  m153 --> m714
  m155 --> m714
  m156 --> m714
  m157 --> m714
  m158 --> m714
  m159 --> m714
  m162 --> m714
  m163 --> m714
  m164 --> m714
  m165 --> m714
  m166 --> m714
  m167 --> m714
  m168 --> m714
  m171 --> m714
  m172 --> m714
  m173 --> m714
  m174 --> m714
  m175 --> m714
  m176 --> m714
  m178 --> m714
  m179 --> m714
  m180 --> m714
  m182 --> m714
  m183 --> m714
  m185 --> m714
  m186 --> m714
  m187 --> m714
  m188 --> m714
  m190 --> m714
  m192 --> m714
  m193 --> m714
  m194 --> m714
  m195 --> m714
  m196 --> m714
  m197 --> m714
  m198 --> m714
  m200 --> m714
  m203 --> m714
  m204 --> m714
  m205 --> m714
  m209 --> m714
  m212 --> m714
  m213 --> m714
  m214 --> m714
  m215 --> m714
  m217 --> m714
  m218 --> m714
  m219 --> m714
  m220 --> m714
  m221 --> m714
  m222 --> m714
  m223 --> m714
  m224 --> m714
  m225 --> m714
  m226 --> m714
  m227 --> m714
  m228 --> m714
  m229 --> m714
  m231 --> m714
  m233 --> m714
  m237 --> m714
  m238 --> m714
  m240 --> m714
  m241 --> m714
  m243 --> m714
  m245 --> m714
  m246 --> m714
  m248 --> m714
  m250 --> m714
  m251 --> m714
  m252 --> m714
  m253 --> m714
  m255 --> m714
  m257 --> m714
  m258 --> m714
  m260 --> m714
  m262 --> m714
  m263 --> m714
  m266 --> m714
  m267 --> m714
  m268 --> m714
  m269 --> m714
  m270 --> m714
  m271 --> m714
  m272 --> m714
  m273 --> m714
  m277 --> m714
  m278 --> m714
  m279 --> m714
  m280 --> m714
  m281 --> m714
  m283 --> m714
  m284 --> m714
  m285 --> m714
  m286 --> m714
  m287 --> m714
  m288 --> m714
  m289 --> m714
  m290 --> m714
  m291 --> m714
  m292 --> m714
  m293 --> m714
  m294 --> m714
  m295 --> m714
  m296 --> m714
  m297 --> m714
  m298 --> m714
  m299 --> m714
  m301 --> m714
  m302 --> m714
  m303 --> m714
  m304 --> m714
  m305 --> m714
  m306 --> m714
  m307 --> m714
  m308 --> m714
  m309 --> m714
  m310 --> m714
  m312 --> m714
  m313 --> m714
  m314 --> m714
  m316 --> m714
  m317 --> m714
  m318 --> m714
  m319 --> m714
  m320 --> m714
  m321 --> m714
  m322 --> m714
  m323 --> m714
  m324 --> m714
  m326 --> m714
  m327 --> m714
  m328 --> m714
  m329 --> m714
  m330 --> m714
  m331 --> m714
  m332 --> m714
  m333 --> m714
  m334 --> m714
  m335 --> m714
  m336 --> m714
  m337 --> m714
  m338 --> m714
  m340 --> m714
  m341 --> m714
  m342 --> m714
  m343 --> m714
  m345 --> m714
  m346 --> m714
  m347 --> m714
  m348 --> m714
  m349 --> m714
  m350 --> m714
  m351 --> m714
  m352 --> m714
  m353 --> m714
  m354 --> m714
  m355 --> m714
  m356 --> m714
  m357 --> m714
  m358 --> m714
  m359 --> m714
  m360 --> m714
  m362 --> m714
  m363 --> m714
  m365 --> m714
  m366 --> m714
  m367 --> m714
  m368 --> m714
  m369 --> m714
  m370 --> m714
  m371 --> m714
  m372 --> m714
  m374 --> m714
  m375 --> m714
  m376 --> m714
  m377 --> m714
  m378 --> m714
  m379 --> m714
  m380 --> m714
  m381 --> m714
  m382 --> m714
  m383 --> m714
  m384 --> m714
  m385 --> m714
  m386 --> m714
  m387 --> m714
  m388 --> m714
  m389 --> m714
  m390 --> m714
  m391 --> m714
  m392 --> m714
  m393 --> m714
  m394 --> m714
  m395 --> m714
  m397 --> m714
  m398 --> m714
  m400 --> m714
  m401 --> m714
  m402 --> m714
  m403 --> m714
  m404 --> m714
  m405 --> m714
  m406 --> m714
  m407 --> m714
  m409 --> m714
  m410 --> m714
  m413 --> m714
  m414 --> m714
  m415 --> m714
  m416 --> m714
  m417 --> m714
  m418 --> m714
  m419 --> m714
  m420 --> m714
  m421 --> m714
  m422 --> m714
  m423 --> m714
  m424 --> m714
  m425 --> m714
  m426 --> m714
  m427 --> m714
  m428 --> m714
  m429 --> m714
  m430 --> m714
  m431 --> m714
  m432 --> m714
  m433 --> m714
  m434 --> m714
  m435 --> m714
  m436 --> m714
  m437 --> m714
  m438 --> m714
  m439 --> m714
  m441 --> m714
  m442 --> m714
  m444 --> m714
  m445 --> m714
  m446 --> m714
  m447 --> m714
  m448 --> m714
  m449 --> m714
  m450 --> m714
  m451 --> m714
  m452 --> m714
  m453 --> m714
  m454 --> m714
  m455 --> m714
  m456 --> m714
  m457 --> m714
  m459 --> m714
  m460 --> m714
  m461 --> m714
  m462 --> m714
  m465 --> m714
  m466 --> m714
  m467 --> m714
  m468 --> m714
  m469 --> m714
  m470 --> m714
  m471 --> m714
  m472 --> m714
  m473 --> m714
  m474 --> m714
  m475 --> m714
  m476 --> m714
  m477 --> m714
  m478 --> m714
  m479 --> m714
  m480 --> m714
  m481 --> m714
  m482 --> m714
  m483 --> m714
  m484 --> m714
  m485 --> m714
  m486 --> m714
  m487 --> m714
  m488 --> m714
  m489 --> m714
  m490 --> m714
  m491 --> m714
  m492 --> m714
  m493 --> m714
  m494 --> m714
  m495 --> m714
  m496 --> m714
  m497 --> m714
  m498 --> m714
  m499 --> m714
  m500 --> m714
  m501 --> m714
  m502 --> m714
  m503 --> m714
  m504 --> m714
  m505 --> m714
  m506 --> m714
  m507 --> m714
  m508 --> m714
  m510 --> m714
  m511 --> m714
  m512 --> m714
  m513 --> m714
  m514 --> m714
  m515 --> m714
  m519 --> m714
  m520 --> m714
  m522 --> m714
  m523 --> m714
  m524 --> m714
  m525 --> m714
  m528 --> m714
  m530 --> m714
  m531 --> m714
  m532 --> m714
  m533 --> m714
  m534 --> m714
  m535 --> m714
  m536 --> m714
  m537 --> m714
  m538 --> m714
  m539 --> m714
  m540 --> m714
  m541 --> m714
  m542 --> m714
  m543 --> m714
  m544 --> m714
  m545 --> m714
  m546 --> m714
  m547 --> m714
  m548 --> m714
  m549 --> m714
  m550 --> m714
  m551 --> m714
  m552 --> m714
  m553 --> m714
  m554 --> m714
  m555 --> m714
  m556 --> m714
  m558 --> m714
  m559 --> m714
  m560 --> m714
  m561 --> m714
  m562 --> m714
  m563 --> m714
  m564 --> m714
  m565 --> m714
  m566 --> m714
  m567 --> m714
  m568 --> m714
  m569 --> m714
  m570 --> m714
  m571 --> m714
  m572 --> m714
  m573 --> m714
  m574 --> m714
  m575 --> m714
  m527 --> m714
  m576 --> m714
  m577 --> m714
  m578 --> m714
  m579 --> m714
  m580 --> m714
  m581 --> m714
  m582 --> m714
  m583 --> m714
  m584 --> m714
  m585 --> m714
  m586 --> m714
  m587 --> m714
  m588 --> m714
  m589 --> m714
  m590 --> m714
  m591 --> m714
  m592 --> m714
  m593 --> m714
  m594 --> m714
  m595 --> m714
  m596 --> m714
  m597 --> m714
  m599 --> m714
  m600 --> m714
  m601 --> m714
  m602 --> m714
  m603 --> m714
  m604 --> m714
  m605 --> m714
  m606 --> m714
  m608 --> m714
  m609 --> m714
  m610 --> m714
  m611 --> m714
  m614 --> m714
  m615 --> m714
  m616 --> m714
  m617 --> m714
  m618 --> m714
  m619 --> m714
  m620 --> m714
  m621 --> m714
  m622 --> m714
  m623 --> m714
  m624 --> m714
  m625 --> m714
  m626 --> m714
  m627 --> m714
  m628 --> m714
  m629 --> m714
  m630 --> m714
  m631 --> m714
  m632 --> m714
  m633 --> m714
  m634 --> m714
  m635 --> m714
  m636 --> m714
  m637 --> m714
  m638 --> m714
  m639 --> m714
  m640 --> m714
  m642 --> m714
  m643 --> m714
  m644 --> m714
  m645 --> m714
  m646 --> m714
  m647 --> m714
  m648 --> m714
  m649 --> m714
  m650 --> m714
  m651 --> m714
  m652 --> m714
  m653 --> m714
  m654 --> m714
  m655 --> m714
  m656 --> m714
  m657 --> m714
  m658 --> m714
  m659 --> m714
  m660 --> m714
  m661 --> m714
  m662 --> m714
  m663 --> m714
  m664 --> m714
  m665 --> m714
  m666 --> m714
  m667 --> m714
  m668 --> m714
  m669 --> m714
  m670 --> m714
  m671 --> m714
  m672 --> m714
  m673 --> m714
  m674 --> m714
  m675 --> m714
  m676 --> m714
  m677 --> m714
  m678 --> m714
  m679 --> m714
  m680 --> m714
  m681 --> m714
  m682 --> m714
  m683 --> m714
  m684 --> m714
  m685 --> m714
  m686 --> m714
  m687 --> m714
  m688 --> m714
  m689 --> m714
  m137 --> m714
  m138 --> m714
  m690 --> m714
  m691 --> m714
  m694 --> m714
  m16 --> m715
  m695 --> m715
  m25 --> m715
  m692 --> m715
  m42 --> m715
  m16 --> m716
  m17 --> m716
  m696 --> m716
  m692 --> m716
  m16 --> m717
  m17 --> m717
  m697 --> m717
  m692 --> m717
  m16 --> m718
  m698 --> m718
  m692 --> m718
  m16 --> m719
  m699 --> m719
  m16 --> m720
  m700 --> m720
  m16 --> m721
  m701 --> m721
  m16 --> m722
  m702 --> m722
  m16 --> m723
  m703 --> m723
  m16 --> m724
  m704 --> m724
  m16 --> m725
  m705 --> m725
  m16 --> m726
  m706 --> m726
  m16 --> m727
  m707 --> m727
  m16 --> m728
  m708 --> m728
  m16 --> m729
  m709 --> m729
  m16 --> m730
  m710 --> m730
  m16 --> m731
  m711 --> m731
  m16 --> m732
  m712 --> m732
  m16 --> m733
  m713 --> m733
  m714 --> m734
  m715 --> m734
  m716 --> m734
  m717 --> m734
  m718 --> m734
  m733 --> m734
  m719 --> m734
  m720 --> m734
  m721 --> m734
  m722 --> m734
  m723 --> m734
  m724 --> m734
  m725 --> m734
  m726 --> m734
  m727 --> m734
  m728 --> m734
  m729 --> m734
  m730 --> m734
  m731 --> m734
  m732 --> m734
  m22 --> m735
  m21 --> m735
  m692 --> m735
  m26 --> m735
  m695 --> m735
  m696 --> m735
  m697 --> m735
  m698 --> m735
  m31 --> m735
  m691 --> m735
  m46 --> m735
  m49 --> m735
  m53 --> m735
  m61 --> m735
  m63 --> m735
  m98 --> m735
  m101 --> m735
  m102 --> m735
  m103 --> m735
  m104 --> m735
  m105 --> m735
  m108 --> m735
  m110 --> m735
  m111 --> m735
  m112 --> m735
  m113 --> m735
  m114 --> m735
  m115 --> m735
  m118 --> m735
  m120 --> m735
  m121 --> m735
  m123 --> m735
  m126 --> m735
  m127 --> m735
  m128 --> m735
  m131 --> m735
  m132 --> m735
  m134 --> m735
  m136 --> m735
  m137 --> m735
  m138 --> m735
  m139 --> m735
  m140 --> m735
  m141 --> m735
  m143 --> m735
  m144 --> m735
  m145 --> m735
  m146 --> m735
  m147 --> m735
  m148 --> m735
  m149 --> m735
  m150 --> m735
  m151 --> m735
  m152 --> m735
  m153 --> m735
  m155 --> m735
  m156 --> m735
  m157 --> m735
  m158 --> m735
  m159 --> m735
  m162 --> m735
  m163 --> m735
  m164 --> m735
  m165 --> m735
  m166 --> m735
  m167 --> m735
  m168 --> m735
  m171 --> m735
  m172 --> m735
  m173 --> m735
  m174 --> m735
  m175 --> m735
  m176 --> m735
  m178 --> m735
  m179 --> m735
  m180 --> m735
  m182 --> m735
  m183 --> m735
  m185 --> m735
  m186 --> m735
  m187 --> m735
  m188 --> m735
  m190 --> m735
  m192 --> m735
  m193 --> m735
  m194 --> m735
  m195 --> m735
  m196 --> m735
  m197 --> m735
  m198 --> m735
  m200 --> m735
  m203 --> m735
  m204 --> m735
  m205 --> m735
  m209 --> m735
  m212 --> m735
  m213 --> m735
  m214 --> m735
  m215 --> m735
  m217 --> m735
  m218 --> m735
  m219 --> m735
  m220 --> m735
  m221 --> m735
  m222 --> m735
  m223 --> m735
  m224 --> m735
  m225 --> m735
  m226 --> m735
  m227 --> m735
  m228 --> m735
  m229 --> m735
  m231 --> m735
  m233 --> m735
  m237 --> m735
  m238 --> m735
  m240 --> m735
  m241 --> m735
  m243 --> m735
  m245 --> m735
  m246 --> m735
  m248 --> m735
  m250 --> m735
  m251 --> m735
  m252 --> m735
  m253 --> m735
  m255 --> m735
  m257 --> m735
  m258 --> m735
  m260 --> m735
  m262 --> m735
  m263 --> m735
  m266 --> m735
  m267 --> m735
  m268 --> m735
  m269 --> m735
  m270 --> m735
  m271 --> m735
  m272 --> m735
  m273 --> m735
  m277 --> m735
  m278 --> m735
  m279 --> m735
  m280 --> m735
  m281 --> m735
  m283 --> m735
  m284 --> m735
  m285 --> m735
  m286 --> m735
  m287 --> m735
  m288 --> m735
  m289 --> m735
  m290 --> m735
  m291 --> m735
  m292 --> m735
  m293 --> m735
  m294 --> m735
  m295 --> m735
  m296 --> m735
  m297 --> m735
  m298 --> m735
  m299 --> m735
  m301 --> m735
  m302 --> m735
  m303 --> m735
  m304 --> m735
  m305 --> m735
  m306 --> m735
  m307 --> m735
  m308 --> m735
  m309 --> m735
  m310 --> m735
  m312 --> m735
  m313 --> m735
  m314 --> m735
  m316 --> m735
  m317 --> m735
  m318 --> m735
  m319 --> m735
  m320 --> m735
  m321 --> m735
  m322 --> m735
  m323 --> m735
  m324 --> m735
  m326 --> m735
  m327 --> m735
  m328 --> m735
  m329 --> m735
  m330 --> m735
  m331 --> m735
  m332 --> m735
  m333 --> m735
  m334 --> m735
  m335 --> m735
  m336 --> m735
  m337 --> m735
  m338 --> m735
  m340 --> m735
  m341 --> m735
  m342 --> m735
  m343 --> m735
  m345 --> m735
  m346 --> m735
  m347 --> m735
  m348 --> m735
  m349 --> m735
  m350 --> m735
  m351 --> m735
  m352 --> m735
  m353 --> m735
  m354 --> m735
  m355 --> m735
  m356 --> m735
  m357 --> m735
  m358 --> m735
  m359 --> m735
  m360 --> m735
  m362 --> m735
  m363 --> m735
  m365 --> m735
  m366 --> m735
  m367 --> m735
  m368 --> m735
  m369 --> m735
  m370 --> m735
  m371 --> m735
  m372 --> m735
  m374 --> m735
  m375 --> m735
  m376 --> m735
  m377 --> m735
  m378 --> m735
  m379 --> m735
  m380 --> m735
  m381 --> m735
  m382 --> m735
  m383 --> m735
  m384 --> m735
  m385 --> m735
  m386 --> m735
  m387 --> m735
  m388 --> m735
  m389 --> m735
  m390 --> m735
  m391 --> m735
  m392 --> m735
  m393 --> m735
  m394 --> m735
  m395 --> m735
  m397 --> m735
  m398 --> m735
  m400 --> m735
  m401 --> m735
  m402 --> m735
  m403 --> m735
  m404 --> m735
  m405 --> m735
  m406 --> m735
  m407 --> m735
  m409 --> m735
  m410 --> m735
  m413 --> m735
  m414 --> m735
  m415 --> m735
  m416 --> m735
  m417 --> m735
  m418 --> m735
  m419 --> m735
  m420 --> m735
  m421 --> m735
  m422 --> m735
  m423 --> m735
  m424 --> m735
  m425 --> m735
  m426 --> m735
  m427 --> m735
  m428 --> m735
  m429 --> m735
  m430 --> m735
  m431 --> m735
  m432 --> m735
  m433 --> m735
  m434 --> m735
  m435 --> m735
  m436 --> m735
  m437 --> m735
  m438 --> m735
  m439 --> m735
  m441 --> m735
  m442 --> m735
  m444 --> m735
  m445 --> m735
  m446 --> m735
  m447 --> m735
  m448 --> m735
  m449 --> m735
  m450 --> m735
  m451 --> m735
  m452 --> m735
  m453 --> m735
  m454 --> m735
  m455 --> m735
  m456 --> m735
  m457 --> m735
  m459 --> m735
  m460 --> m735
  m461 --> m735
  m462 --> m735
  m465 --> m735
  m466 --> m735
  m467 --> m735
  m468 --> m735
  m469 --> m735
  m470 --> m735
  m471 --> m735
  m472 --> m735
  m473 --> m735
  m474 --> m735
  m475 --> m735
  m476 --> m735
  m477 --> m735
  m478 --> m735
  m479 --> m735
  m480 --> m735
  m481 --> m735
  m482 --> m735
  m483 --> m735
  m484 --> m735
  m485 --> m735
  m486 --> m735
  m487 --> m735
  m488 --> m735
  m489 --> m735
  m490 --> m735
  m491 --> m735
  m492 --> m735
  m493 --> m735
  m494 --> m735
  m495 --> m735
  m496 --> m735
  m497 --> m735
  m498 --> m735
  m499 --> m735
  m500 --> m735
  m501 --> m735
  m502 --> m735
  m503 --> m735
  m504 --> m735
  m505 --> m735
  m506 --> m735
  m507 --> m735
  m508 --> m735
  m510 --> m735
  m511 --> m735
  m512 --> m735
  m513 --> m735
  m514 --> m735
  m515 --> m735
  m519 --> m735
  m520 --> m735
  m522 --> m735
  m523 --> m735
  m524 --> m735
  m525 --> m735
  m528 --> m735
  m530 --> m735
  m531 --> m735
  m532 --> m735
  m533 --> m735
  m534 --> m735
  m535 --> m735
  m536 --> m735
  m537 --> m735
  m538 --> m735
  m539 --> m735
  m540 --> m735
  m541 --> m735
  m542 --> m735
  m543 --> m735
  m544 --> m735
  m545 --> m735
  m546 --> m735
  m547 --> m735
  m548 --> m735
  m549 --> m735
  m550 --> m735
  m551 --> m735
  m552 --> m735
  m553 --> m735
  m554 --> m735
  m555 --> m735
  m556 --> m735
  m558 --> m735
  m559 --> m735
  m560 --> m735
  m561 --> m735
  m562 --> m735
  m563 --> m735
  m564 --> m735
  m565 --> m735
  m566 --> m735
  m567 --> m735
  m568 --> m735
  m569 --> m735
  m570 --> m735
  m571 --> m735
  m572 --> m735
  m573 --> m735
  m574 --> m735
  m575 --> m735
  m576 --> m735
  m577 --> m735
  m578 --> m735
  m579 --> m735
  m580 --> m735
  m581 --> m735
  m582 --> m735
  m583 --> m735
  m584 --> m735
  m585 --> m735
  m586 --> m735
  m587 --> m735
  m588 --> m735
  m589 --> m735
  m590 --> m735
  m591 --> m735
  m592 --> m735
  m593 --> m735
  m594 --> m735
  m595 --> m735
  m596 --> m735
  m597 --> m735
  m599 --> m735
  m600 --> m735
  m601 --> m735
  m602 --> m735
  m603 --> m735
  m604 --> m735
  m605 --> m735
  m606 --> m735
  m608 --> m735
  m609 --> m735
  m610 --> m735
  m611 --> m735
  m614 --> m735
  m615 --> m735
  m616 --> m735
  m617 --> m735
  m618 --> m735
  m619 --> m735
  m620 --> m735
  m621 --> m735
  m622 --> m735
  m623 --> m735
  m624 --> m735
  m625 --> m735
  m626 --> m735
  m627 --> m735
  m628 --> m735
  m629 --> m735
  m630 --> m735
  m631 --> m735
  m632 --> m735
  m633 --> m735
  m634 --> m735
  m635 --> m735
  m636 --> m735
  m637 --> m735
  m638 --> m735
  m639 --> m735
  m640 --> m735
  m642 --> m735
  m643 --> m735
  m644 --> m735
  m645 --> m735
  m646 --> m735
  m647 --> m735
  m648 --> m735
  m649 --> m735
  m650 --> m735
  m651 --> m735
  m652 --> m735
  m653 --> m735
  m654 --> m735
  m655 --> m735
  m656 --> m735
  m657 --> m735
  m658 --> m735
  m659 --> m735
  m660 --> m735
  m661 --> m735
  m662 --> m735
  m663 --> m735
  m664 --> m735
  m665 --> m735
  m666 --> m735
  m667 --> m735
  m668 --> m735
  m669 --> m735
  m670 --> m735
  m671 --> m735
  m672 --> m735
  m673 --> m735
  m674 --> m735
  m675 --> m735
  m676 --> m735
  m677 --> m735
  m678 --> m735
  m679 --> m735
  m680 --> m735
  m681 --> m735
  m682 --> m735
  m683 --> m735
  m684 --> m735
  m685 --> m735
  m686 --> m735
  m687 --> m735
  m688 --> m735
  m689 --> m735
  m690 --> m735
  m708 --> m735
  m66 --> m735
  m92 --> m735
  m93 --> m735
  m713 --> m735
  m699 --> m735
  m700 --> m735
  m702 --> m735
  m703 --> m735
  m18 --> m736
  m20 --> m736
  m734 --> m736
  m735 --> m736
```
