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
    m595["ITA.S3.CorporateYear"]
    m596["ITA.S50.BadDebtPersonalUse"]
    m597["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m598["Lemmas.SuperficialLoss"]
    m599["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m600["Transactions.SpouseRepurchase"]
    m601["Transactions.SiblingAndLateRepurchase"]
    m602["Transactions.TfsaContribution"]
    m603["Transactions.HoldcoRepurchase"]
    m604["Transactions.Crystallization"]
    m605["Transactions.SaleThroughHoldco"]
    m606["Transactions.PostMortemPipeline"]
    m607["Transactions.EstateFreeze"]
    m608["Transactions.FamilyTrustFreeze"]
    m609["Transactions.DonatingShares"]
    m610["Transactions.InvestmentIncomeIntegration"]
    m611["Transactions.EligibleDesignation"]
    m612["Transactions.CrystallizationMinimumTax"]
    m613["Transactions.DebtSwap"]
    m614["Transactions.AttendantCare"]
    m615["Transactions.PensionSplit"]
    m616["Transactions.SalaryOrDividend"]
    m617["Transactions.SupportArrears"]
    m618["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m619["Blueprints.SuperficialLoss"]
    m620["Blueprints.SpouseRepurchase"]
    m621["Blueprints.SiblingAndLateRepurchase"]
    m622["Blueprints.TfsaContribution"]
    m623["Blueprints.HoldcoRepurchase"]
    m624["Blueprints.Crystallization"]
    m625["Blueprints.SaleThroughHoldco"]
    m626["Blueprints.PostMortemPipeline"]
    m627["Blueprints.EstateFreeze"]
    m628["Blueprints.FamilyTrustFreeze"]
    m629["Blueprints.DonatingShares"]
    m630["Blueprints.InvestmentIncomeIntegration"]
    m631["Blueprints.EligibleDesignation"]
    m632["Blueprints.CrystallizationMinimumTax"]
    m633["Blueprints.DebtSwap"]
    m634["Blueprints.AttendantCare"]
    m635["Blueprints.PensionSplit"]
    m636["Blueprints.SalaryOrDividend"]
    m637["Blueprints.SupportArrears"]
    m638["Blueprints.SisterCompanyRepurchase"]
    m639["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m640["Graphs.All"]
  end
  subgraph Root["Root"]
    m641["Canteen"]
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
  m43 --> m595
  m44 --> m595
  m56 --> m595
  m106 --> m595
  m97 --> m595
  m107 --> m595
  m99 --> m595
  m59 --> m595
  m12 --> m596
  m10 --> m596
  m2 --> m596
  m23 --> m597
  m23 --> m598
  m37 --> m599
  m24 --> m600
  m598 --> m600
  m27 --> m600
  m28 --> m600
  m24 --> m601
  m28 --> m601
  m598 --> m601
  m36 --> m602
  m28 --> m602
  m36 --> m603
  m27 --> m603
  m29 --> m603
  m51 --> m604
  m52 --> m604
  m55 --> m604
  m27 --> m604
  m56 --> m605
  m59 --> m605
  m47 --> m606
  m51 --> m606
  m55 --> m606
  m60 --> m607
  m95 --> m607
  m60 --> m608
  m95 --> m608
  m122 --> m608
  m124 --> m608
  m125 --> m608
  m527 --> m608
  m100 --> m608
  m47 --> m608
  m100 --> m609
  m91 --> m610
  m97 --> m610
  m91 --> m611
  m99 --> m611
  m100 --> m612
  m100 --> m613
  m27 --> m613
  m100 --> m614
  m100 --> m615
  m100 --> m616
  m96 --> m616
  m100 --> m617
  m37 --> m618
  m29 --> m618
  m16 --> m619
  m598 --> m619
  m26 --> m619
  m27 --> m619
  m28 --> m619
  m31 --> m619
  m46 --> m619
  m47 --> m619
  m49 --> m619
  m53 --> m619
  m58 --> m619
  m60 --> m619
  m61 --> m619
  m62 --> m619
  m63 --> m619
  m64 --> m619
  m66 --> m619
  m67 --> m619
  m92 --> m619
  m93 --> m619
  m94 --> m619
  m95 --> m619
  m98 --> m619
  m100 --> m619
  m101 --> m619
  m102 --> m619
  m103 --> m619
  m104 --> m619
  m105 --> m619
  m108 --> m619
  m109 --> m619
  m110 --> m619
  m111 --> m619
  m112 --> m619
  m113 --> m619
  m114 --> m619
  m115 --> m619
  m118 --> m619
  m120 --> m619
  m121 --> m619
  m122 --> m619
  m123 --> m619
  m124 --> m619
  m125 --> m619
  m126 --> m619
  m127 --> m619
  m128 --> m619
  m131 --> m619
  m132 --> m619
  m133 --> m619
  m134 --> m619
  m136 --> m619
  m139 --> m619
  m140 --> m619
  m141 --> m619
  m143 --> m619
  m144 --> m619
  m145 --> m619
  m146 --> m619
  m147 --> m619
  m148 --> m619
  m149 --> m619
  m150 --> m619
  m151 --> m619
  m152 --> m619
  m153 --> m619
  m155 --> m619
  m156 --> m619
  m157 --> m619
  m158 --> m619
  m159 --> m619
  m162 --> m619
  m163 --> m619
  m164 --> m619
  m165 --> m619
  m166 --> m619
  m167 --> m619
  m168 --> m619
  m171 --> m619
  m172 --> m619
  m173 --> m619
  m174 --> m619
  m175 --> m619
  m176 --> m619
  m178 --> m619
  m179 --> m619
  m180 --> m619
  m182 --> m619
  m183 --> m619
  m184 --> m619
  m185 --> m619
  m186 --> m619
  m187 --> m619
  m188 --> m619
  m190 --> m619
  m192 --> m619
  m193 --> m619
  m194 --> m619
  m195 --> m619
  m196 --> m619
  m197 --> m619
  m198 --> m619
  m200 --> m619
  m203 --> m619
  m204 --> m619
  m205 --> m619
  m209 --> m619
  m212 --> m619
  m213 --> m619
  m214 --> m619
  m215 --> m619
  m216 --> m619
  m217 --> m619
  m218 --> m619
  m219 --> m619
  m220 --> m619
  m221 --> m619
  m222 --> m619
  m223 --> m619
  m224 --> m619
  m225 --> m619
  m226 --> m619
  m227 --> m619
  m228 --> m619
  m229 --> m619
  m230 --> m619
  m231 --> m619
  m233 --> m619
  m237 --> m619
  m238 --> m619
  m240 --> m619
  m241 --> m619
  m242 --> m619
  m243 --> m619
  m245 --> m619
  m246 --> m619
  m247 --> m619
  m248 --> m619
  m250 --> m619
  m251 --> m619
  m252 --> m619
  m253 --> m619
  m255 --> m619
  m257 --> m619
  m258 --> m619
  m260 --> m619
  m262 --> m619
  m263 --> m619
  m266 --> m619
  m267 --> m619
  m268 --> m619
  m269 --> m619
  m270 --> m619
  m271 --> m619
  m272 --> m619
  m273 --> m619
  m277 --> m619
  m278 --> m619
  m279 --> m619
  m280 --> m619
  m281 --> m619
  m283 --> m619
  m284 --> m619
  m285 --> m619
  m286 --> m619
  m287 --> m619
  m288 --> m619
  m289 --> m619
  m290 --> m619
  m291 --> m619
  m292 --> m619
  m293 --> m619
  m294 --> m619
  m295 --> m619
  m296 --> m619
  m297 --> m619
  m298 --> m619
  m299 --> m619
  m301 --> m619
  m302 --> m619
  m303 --> m619
  m304 --> m619
  m305 --> m619
  m306 --> m619
  m307 --> m619
  m308 --> m619
  m309 --> m619
  m310 --> m619
  m312 --> m619
  m313 --> m619
  m314 --> m619
  m316 --> m619
  m317 --> m619
  m318 --> m619
  m319 --> m619
  m320 --> m619
  m321 --> m619
  m322 --> m619
  m323 --> m619
  m324 --> m619
  m326 --> m619
  m327 --> m619
  m328 --> m619
  m329 --> m619
  m330 --> m619
  m331 --> m619
  m332 --> m619
  m333 --> m619
  m334 --> m619
  m335 --> m619
  m336 --> m619
  m337 --> m619
  m338 --> m619
  m340 --> m619
  m341 --> m619
  m342 --> m619
  m343 --> m619
  m344 --> m619
  m345 --> m619
  m346 --> m619
  m347 --> m619
  m348 --> m619
  m349 --> m619
  m350 --> m619
  m351 --> m619
  m352 --> m619
  m353 --> m619
  m354 --> m619
  m355 --> m619
  m356 --> m619
  m357 --> m619
  m358 --> m619
  m359 --> m619
  m360 --> m619
  m361 --> m619
  m362 --> m619
  m363 --> m619
  m365 --> m619
  m366 --> m619
  m367 --> m619
  m368 --> m619
  m369 --> m619
  m370 --> m619
  m371 --> m619
  m372 --> m619
  m374 --> m619
  m375 --> m619
  m376 --> m619
  m377 --> m619
  m378 --> m619
  m379 --> m619
  m380 --> m619
  m381 --> m619
  m382 --> m619
  m383 --> m619
  m384 --> m619
  m385 --> m619
  m386 --> m619
  m387 --> m619
  m388 --> m619
  m389 --> m619
  m390 --> m619
  m391 --> m619
  m392 --> m619
  m393 --> m619
  m394 --> m619
  m395 --> m619
  m396 --> m619
  m397 --> m619
  m398 --> m619
  m400 --> m619
  m401 --> m619
  m402 --> m619
  m403 --> m619
  m404 --> m619
  m405 --> m619
  m406 --> m619
  m407 --> m619
  m409 --> m619
  m410 --> m619
  m413 --> m619
  m414 --> m619
  m415 --> m619
  m416 --> m619
  m417 --> m619
  m418 --> m619
  m419 --> m619
  m420 --> m619
  m421 --> m619
  m422 --> m619
  m423 --> m619
  m424 --> m619
  m425 --> m619
  m426 --> m619
  m427 --> m619
  m428 --> m619
  m429 --> m619
  m430 --> m619
  m431 --> m619
  m432 --> m619
  m433 --> m619
  m434 --> m619
  m435 --> m619
  m436 --> m619
  m437 --> m619
  m438 --> m619
  m439 --> m619
  m440 --> m619
  m441 --> m619
  m442 --> m619
  m443 --> m619
  m444 --> m619
  m445 --> m619
  m446 --> m619
  m447 --> m619
  m448 --> m619
  m449 --> m619
  m450 --> m619
  m451 --> m619
  m452 --> m619
  m453 --> m619
  m454 --> m619
  m455 --> m619
  m456 --> m619
  m457 --> m619
  m459 --> m619
  m460 --> m619
  m461 --> m619
  m462 --> m619
  m465 --> m619
  m466 --> m619
  m467 --> m619
  m468 --> m619
  m469 --> m619
  m470 --> m619
  m471 --> m619
  m472 --> m619
  m473 --> m619
  m474 --> m619
  m475 --> m619
  m476 --> m619
  m477 --> m619
  m478 --> m619
  m479 --> m619
  m480 --> m619
  m481 --> m619
  m482 --> m619
  m483 --> m619
  m484 --> m619
  m485 --> m619
  m486 --> m619
  m487 --> m619
  m488 --> m619
  m489 --> m619
  m490 --> m619
  m491 --> m619
  m492 --> m619
  m493 --> m619
  m494 --> m619
  m495 --> m619
  m496 --> m619
  m497 --> m619
  m498 --> m619
  m499 --> m619
  m500 --> m619
  m501 --> m619
  m502 --> m619
  m503 --> m619
  m504 --> m619
  m505 --> m619
  m506 --> m619
  m507 --> m619
  m508 --> m619
  m510 --> m619
  m511 --> m619
  m512 --> m619
  m513 --> m619
  m514 --> m619
  m515 --> m619
  m517 --> m619
  m519 --> m619
  m520 --> m619
  m521 --> m619
  m522 --> m619
  m523 --> m619
  m524 --> m619
  m525 --> m619
  m528 --> m619
  m529 --> m619
  m530 --> m619
  m531 --> m619
  m532 --> m619
  m533 --> m619
  m534 --> m619
  m535 --> m619
  m536 --> m619
  m537 --> m619
  m538 --> m619
  m539 --> m619
  m540 --> m619
  m541 --> m619
  m542 --> m619
  m543 --> m619
  m544 --> m619
  m545 --> m619
  m546 --> m619
  m547 --> m619
  m548 --> m619
  m549 --> m619
  m550 --> m619
  m551 --> m619
  m552 --> m619
  m553 --> m619
  m554 --> m619
  m555 --> m619
  m556 --> m619
  m557 --> m619
  m558 --> m619
  m559 --> m619
  m560 --> m619
  m561 --> m619
  m562 --> m619
  m563 --> m619
  m564 --> m619
  m565 --> m619
  m566 --> m619
  m567 --> m619
  m568 --> m619
  m569 --> m619
  m570 --> m619
  m571 --> m619
  m572 --> m619
  m573 --> m619
  m574 --> m619
  m575 --> m619
  m527 --> m619
  m576 --> m619
  m577 --> m619
  m578 --> m619
  m579 --> m619
  m580 --> m619
  m581 --> m619
  m582 --> m619
  m583 --> m619
  m584 --> m619
  m585 --> m619
  m586 --> m619
  m587 --> m619
  m588 --> m619
  m589 --> m619
  m590 --> m619
  m591 --> m619
  m592 --> m619
  m593 --> m619
  m594 --> m619
  m137 --> m619
  m138 --> m619
  m595 --> m619
  m596 --> m619
  m599 --> m619
  m16 --> m620
  m600 --> m620
  m25 --> m620
  m597 --> m620
  m42 --> m620
  m16 --> m621
  m17 --> m621
  m601 --> m621
  m597 --> m621
  m16 --> m622
  m17 --> m622
  m602 --> m622
  m597 --> m622
  m16 --> m623
  m603 --> m623
  m597 --> m623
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
  m16 --> m634
  m614 --> m634
  m16 --> m635
  m615 --> m635
  m16 --> m636
  m616 --> m636
  m16 --> m637
  m617 --> m637
  m16 --> m638
  m618 --> m638
  m619 --> m639
  m620 --> m639
  m621 --> m639
  m622 --> m639
  m623 --> m639
  m638 --> m639
  m624 --> m639
  m625 --> m639
  m626 --> m639
  m627 --> m639
  m628 --> m639
  m629 --> m639
  m630 --> m639
  m631 --> m639
  m632 --> m639
  m633 --> m639
  m634 --> m639
  m635 --> m639
  m636 --> m639
  m637 --> m639
  m22 --> m640
  m21 --> m640
  m597 --> m640
  m26 --> m640
  m600 --> m640
  m601 --> m640
  m602 --> m640
  m603 --> m640
  m31 --> m640
  m596 --> m640
  m46 --> m640
  m49 --> m640
  m53 --> m640
  m61 --> m640
  m63 --> m640
  m98 --> m640
  m101 --> m640
  m102 --> m640
  m103 --> m640
  m104 --> m640
  m105 --> m640
  m108 --> m640
  m109 --> m640
  m110 --> m640
  m111 --> m640
  m112 --> m640
  m113 --> m640
  m114 --> m640
  m115 --> m640
  m118 --> m640
  m120 --> m640
  m121 --> m640
  m123 --> m640
  m126 --> m640
  m127 --> m640
  m128 --> m640
  m131 --> m640
  m132 --> m640
  m133 --> m640
  m134 --> m640
  m136 --> m640
  m137 --> m640
  m138 --> m640
  m139 --> m640
  m140 --> m640
  m141 --> m640
  m143 --> m640
  m144 --> m640
  m145 --> m640
  m146 --> m640
  m147 --> m640
  m148 --> m640
  m149 --> m640
  m150 --> m640
  m151 --> m640
  m152 --> m640
  m153 --> m640
  m155 --> m640
  m156 --> m640
  m157 --> m640
  m158 --> m640
  m159 --> m640
  m162 --> m640
  m163 --> m640
  m164 --> m640
  m165 --> m640
  m166 --> m640
  m167 --> m640
  m168 --> m640
  m171 --> m640
  m172 --> m640
  m173 --> m640
  m174 --> m640
  m175 --> m640
  m176 --> m640
  m178 --> m640
  m179 --> m640
  m180 --> m640
  m182 --> m640
  m183 --> m640
  m184 --> m640
  m185 --> m640
  m186 --> m640
  m187 --> m640
  m188 --> m640
  m190 --> m640
  m192 --> m640
  m193 --> m640
  m194 --> m640
  m195 --> m640
  m196 --> m640
  m197 --> m640
  m198 --> m640
  m200 --> m640
  m203 --> m640
  m204 --> m640
  m205 --> m640
  m209 --> m640
  m212 --> m640
  m213 --> m640
  m214 --> m640
  m215 --> m640
  m216 --> m640
  m217 --> m640
  m218 --> m640
  m219 --> m640
  m220 --> m640
  m221 --> m640
  m222 --> m640
  m223 --> m640
  m224 --> m640
  m225 --> m640
  m226 --> m640
  m227 --> m640
  m228 --> m640
  m229 --> m640
  m230 --> m640
  m231 --> m640
  m233 --> m640
  m237 --> m640
  m238 --> m640
  m240 --> m640
  m241 --> m640
  m242 --> m640
  m243 --> m640
  m245 --> m640
  m246 --> m640
  m247 --> m640
  m248 --> m640
  m250 --> m640
  m251 --> m640
  m252 --> m640
  m253 --> m640
  m255 --> m640
  m257 --> m640
  m258 --> m640
  m260 --> m640
  m262 --> m640
  m263 --> m640
  m266 --> m640
  m267 --> m640
  m268 --> m640
  m269 --> m640
  m270 --> m640
  m271 --> m640
  m272 --> m640
  m273 --> m640
  m277 --> m640
  m278 --> m640
  m279 --> m640
  m280 --> m640
  m281 --> m640
  m283 --> m640
  m284 --> m640
  m285 --> m640
  m286 --> m640
  m287 --> m640
  m288 --> m640
  m289 --> m640
  m290 --> m640
  m291 --> m640
  m292 --> m640
  m293 --> m640
  m294 --> m640
  m295 --> m640
  m296 --> m640
  m297 --> m640
  m298 --> m640
  m299 --> m640
  m301 --> m640
  m302 --> m640
  m303 --> m640
  m304 --> m640
  m305 --> m640
  m306 --> m640
  m307 --> m640
  m308 --> m640
  m309 --> m640
  m310 --> m640
  m312 --> m640
  m313 --> m640
  m314 --> m640
  m316 --> m640
  m317 --> m640
  m318 --> m640
  m319 --> m640
  m320 --> m640
  m321 --> m640
  m322 --> m640
  m323 --> m640
  m324 --> m640
  m326 --> m640
  m327 --> m640
  m328 --> m640
  m329 --> m640
  m330 --> m640
  m331 --> m640
  m332 --> m640
  m333 --> m640
  m334 --> m640
  m335 --> m640
  m336 --> m640
  m337 --> m640
  m338 --> m640
  m340 --> m640
  m341 --> m640
  m342 --> m640
  m343 --> m640
  m344 --> m640
  m345 --> m640
  m346 --> m640
  m347 --> m640
  m348 --> m640
  m349 --> m640
  m350 --> m640
  m351 --> m640
  m352 --> m640
  m353 --> m640
  m354 --> m640
  m355 --> m640
  m356 --> m640
  m357 --> m640
  m358 --> m640
  m359 --> m640
  m360 --> m640
  m361 --> m640
  m362 --> m640
  m363 --> m640
  m365 --> m640
  m366 --> m640
  m367 --> m640
  m368 --> m640
  m369 --> m640
  m370 --> m640
  m371 --> m640
  m372 --> m640
  m374 --> m640
  m375 --> m640
  m376 --> m640
  m377 --> m640
  m378 --> m640
  m379 --> m640
  m380 --> m640
  m381 --> m640
  m382 --> m640
  m383 --> m640
  m384 --> m640
  m385 --> m640
  m386 --> m640
  m387 --> m640
  m388 --> m640
  m389 --> m640
  m390 --> m640
  m391 --> m640
  m392 --> m640
  m393 --> m640
  m394 --> m640
  m395 --> m640
  m396 --> m640
  m397 --> m640
  m398 --> m640
  m400 --> m640
  m401 --> m640
  m402 --> m640
  m403 --> m640
  m404 --> m640
  m405 --> m640
  m406 --> m640
  m407 --> m640
  m409 --> m640
  m410 --> m640
  m413 --> m640
  m414 --> m640
  m415 --> m640
  m416 --> m640
  m417 --> m640
  m418 --> m640
  m419 --> m640
  m420 --> m640
  m421 --> m640
  m422 --> m640
  m423 --> m640
  m424 --> m640
  m425 --> m640
  m426 --> m640
  m427 --> m640
  m428 --> m640
  m429 --> m640
  m430 --> m640
  m431 --> m640
  m432 --> m640
  m433 --> m640
  m434 --> m640
  m435 --> m640
  m436 --> m640
  m437 --> m640
  m438 --> m640
  m439 --> m640
  m440 --> m640
  m441 --> m640
  m442 --> m640
  m443 --> m640
  m444 --> m640
  m445 --> m640
  m446 --> m640
  m447 --> m640
  m448 --> m640
  m449 --> m640
  m450 --> m640
  m451 --> m640
  m452 --> m640
  m453 --> m640
  m454 --> m640
  m455 --> m640
  m456 --> m640
  m457 --> m640
  m459 --> m640
  m460 --> m640
  m461 --> m640
  m462 --> m640
  m465 --> m640
  m466 --> m640
  m467 --> m640
  m468 --> m640
  m469 --> m640
  m470 --> m640
  m471 --> m640
  m472 --> m640
  m473 --> m640
  m474 --> m640
  m475 --> m640
  m476 --> m640
  m477 --> m640
  m478 --> m640
  m479 --> m640
  m480 --> m640
  m481 --> m640
  m482 --> m640
  m483 --> m640
  m484 --> m640
  m485 --> m640
  m486 --> m640
  m487 --> m640
  m488 --> m640
  m489 --> m640
  m490 --> m640
  m491 --> m640
  m492 --> m640
  m493 --> m640
  m494 --> m640
  m495 --> m640
  m496 --> m640
  m497 --> m640
  m498 --> m640
  m499 --> m640
  m500 --> m640
  m501 --> m640
  m502 --> m640
  m503 --> m640
  m504 --> m640
  m505 --> m640
  m506 --> m640
  m507 --> m640
  m508 --> m640
  m510 --> m640
  m511 --> m640
  m512 --> m640
  m513 --> m640
  m514 --> m640
  m515 --> m640
  m517 --> m640
  m519 --> m640
  m520 --> m640
  m521 --> m640
  m522 --> m640
  m523 --> m640
  m524 --> m640
  m525 --> m640
  m528 --> m640
  m529 --> m640
  m530 --> m640
  m531 --> m640
  m532 --> m640
  m533 --> m640
  m534 --> m640
  m535 --> m640
  m536 --> m640
  m537 --> m640
  m538 --> m640
  m539 --> m640
  m540 --> m640
  m541 --> m640
  m542 --> m640
  m543 --> m640
  m544 --> m640
  m545 --> m640
  m546 --> m640
  m547 --> m640
  m548 --> m640
  m549 --> m640
  m550 --> m640
  m551 --> m640
  m552 --> m640
  m553 --> m640
  m554 --> m640
  m555 --> m640
  m556 --> m640
  m557 --> m640
  m558 --> m640
  m559 --> m640
  m560 --> m640
  m561 --> m640
  m562 --> m640
  m563 --> m640
  m564 --> m640
  m565 --> m640
  m566 --> m640
  m567 --> m640
  m568 --> m640
  m569 --> m640
  m570 --> m640
  m571 --> m640
  m572 --> m640
  m573 --> m640
  m574 --> m640
  m575 --> m640
  m576 --> m640
  m577 --> m640
  m578 --> m640
  m579 --> m640
  m580 --> m640
  m581 --> m640
  m582 --> m640
  m583 --> m640
  m584 --> m640
  m585 --> m640
  m586 --> m640
  m587 --> m640
  m588 --> m640
  m589 --> m640
  m590 --> m640
  m591 --> m640
  m592 --> m640
  m593 --> m640
  m594 --> m640
  m595 --> m640
  m613 --> m640
  m66 --> m640
  m92 --> m640
  m93 --> m640
  m618 --> m640
  m604 --> m640
  m605 --> m640
  m607 --> m640
  m608 --> m640
  m18 --> m641
  m20 --> m641
  m639 --> m641
  m640 --> m641
```
