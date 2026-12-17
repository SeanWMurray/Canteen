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
    m610["ITA.S3.CorporateYear"]
    m611["ITA.S50.BadDebtPersonalUse"]
    m612["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m613["Lemmas.SuperficialLoss"]
    m614["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m615["Transactions.SpouseRepurchase"]
    m616["Transactions.SiblingAndLateRepurchase"]
    m617["Transactions.TfsaContribution"]
    m618["Transactions.HoldcoRepurchase"]
    m619["Transactions.Crystallization"]
    m620["Transactions.SaleThroughHoldco"]
    m621["Transactions.PostMortemPipeline"]
    m622["Transactions.EstateFreeze"]
    m623["Transactions.FamilyTrustFreeze"]
    m624["Transactions.DonatingShares"]
    m625["Transactions.InvestmentIncomeIntegration"]
    m626["Transactions.EligibleDesignation"]
    m627["Transactions.CrystallizationMinimumTax"]
    m628["Transactions.DebtSwap"]
    m629["Transactions.AttendantCare"]
    m630["Transactions.PensionSplit"]
    m631["Transactions.SalaryOrDividend"]
    m632["Transactions.SupportArrears"]
    m633["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m634["Blueprints.SuperficialLoss"]
    m635["Blueprints.SpouseRepurchase"]
    m636["Blueprints.SiblingAndLateRepurchase"]
    m637["Blueprints.TfsaContribution"]
    m638["Blueprints.HoldcoRepurchase"]
    m639["Blueprints.Crystallization"]
    m640["Blueprints.SaleThroughHoldco"]
    m641["Blueprints.PostMortemPipeline"]
    m642["Blueprints.EstateFreeze"]
    m643["Blueprints.FamilyTrustFreeze"]
    m644["Blueprints.DonatingShares"]
    m645["Blueprints.InvestmentIncomeIntegration"]
    m646["Blueprints.EligibleDesignation"]
    m647["Blueprints.CrystallizationMinimumTax"]
    m648["Blueprints.DebtSwap"]
    m649["Blueprints.AttendantCare"]
    m650["Blueprints.PensionSplit"]
    m651["Blueprints.SalaryOrDividend"]
    m652["Blueprints.SupportArrears"]
    m653["Blueprints.SisterCompanyRepurchase"]
    m654["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m655["Graphs.All"]
  end
  subgraph Root["Root"]
    m656["Canteen"]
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
  m43 --> m610
  m44 --> m610
  m56 --> m610
  m106 --> m610
  m97 --> m610
  m107 --> m610
  m99 --> m610
  m59 --> m610
  m12 --> m611
  m10 --> m611
  m2 --> m611
  m23 --> m612
  m23 --> m613
  m37 --> m614
  m24 --> m615
  m613 --> m615
  m27 --> m615
  m28 --> m615
  m24 --> m616
  m28 --> m616
  m613 --> m616
  m36 --> m617
  m28 --> m617
  m36 --> m618
  m27 --> m618
  m29 --> m618
  m51 --> m619
  m52 --> m619
  m55 --> m619
  m27 --> m619
  m56 --> m620
  m59 --> m620
  m47 --> m621
  m51 --> m621
  m55 --> m621
  m60 --> m622
  m95 --> m622
  m60 --> m623
  m95 --> m623
  m122 --> m623
  m124 --> m623
  m125 --> m623
  m527 --> m623
  m100 --> m623
  m47 --> m623
  m100 --> m624
  m91 --> m625
  m97 --> m625
  m91 --> m626
  m99 --> m626
  m100 --> m627
  m100 --> m628
  m27 --> m628
  m100 --> m629
  m100 --> m630
  m100 --> m631
  m96 --> m631
  m100 --> m632
  m37 --> m633
  m29 --> m633
  m16 --> m634
  m613 --> m634
  m26 --> m634
  m27 --> m634
  m28 --> m634
  m31 --> m634
  m46 --> m634
  m47 --> m634
  m49 --> m634
  m53 --> m634
  m58 --> m634
  m60 --> m634
  m61 --> m634
  m62 --> m634
  m63 --> m634
  m64 --> m634
  m66 --> m634
  m67 --> m634
  m92 --> m634
  m93 --> m634
  m94 --> m634
  m95 --> m634
  m98 --> m634
  m100 --> m634
  m101 --> m634
  m102 --> m634
  m103 --> m634
  m104 --> m634
  m105 --> m634
  m108 --> m634
  m109 --> m634
  m110 --> m634
  m111 --> m634
  m112 --> m634
  m113 --> m634
  m114 --> m634
  m115 --> m634
  m118 --> m634
  m120 --> m634
  m121 --> m634
  m122 --> m634
  m123 --> m634
  m124 --> m634
  m125 --> m634
  m126 --> m634
  m127 --> m634
  m128 --> m634
  m131 --> m634
  m132 --> m634
  m133 --> m634
  m134 --> m634
  m136 --> m634
  m139 --> m634
  m140 --> m634
  m141 --> m634
  m143 --> m634
  m144 --> m634
  m145 --> m634
  m146 --> m634
  m147 --> m634
  m148 --> m634
  m149 --> m634
  m150 --> m634
  m151 --> m634
  m152 --> m634
  m153 --> m634
  m155 --> m634
  m156 --> m634
  m157 --> m634
  m158 --> m634
  m159 --> m634
  m162 --> m634
  m163 --> m634
  m164 --> m634
  m165 --> m634
  m166 --> m634
  m167 --> m634
  m168 --> m634
  m171 --> m634
  m172 --> m634
  m173 --> m634
  m174 --> m634
  m175 --> m634
  m176 --> m634
  m178 --> m634
  m179 --> m634
  m180 --> m634
  m182 --> m634
  m183 --> m634
  m184 --> m634
  m185 --> m634
  m186 --> m634
  m187 --> m634
  m188 --> m634
  m190 --> m634
  m192 --> m634
  m193 --> m634
  m194 --> m634
  m195 --> m634
  m196 --> m634
  m197 --> m634
  m198 --> m634
  m200 --> m634
  m203 --> m634
  m204 --> m634
  m205 --> m634
  m209 --> m634
  m212 --> m634
  m213 --> m634
  m214 --> m634
  m215 --> m634
  m216 --> m634
  m217 --> m634
  m218 --> m634
  m219 --> m634
  m220 --> m634
  m221 --> m634
  m222 --> m634
  m223 --> m634
  m224 --> m634
  m225 --> m634
  m226 --> m634
  m227 --> m634
  m228 --> m634
  m229 --> m634
  m230 --> m634
  m231 --> m634
  m233 --> m634
  m237 --> m634
  m238 --> m634
  m240 --> m634
  m241 --> m634
  m242 --> m634
  m243 --> m634
  m245 --> m634
  m246 --> m634
  m247 --> m634
  m248 --> m634
  m250 --> m634
  m251 --> m634
  m252 --> m634
  m253 --> m634
  m255 --> m634
  m257 --> m634
  m258 --> m634
  m260 --> m634
  m262 --> m634
  m263 --> m634
  m266 --> m634
  m267 --> m634
  m268 --> m634
  m269 --> m634
  m270 --> m634
  m271 --> m634
  m272 --> m634
  m273 --> m634
  m277 --> m634
  m278 --> m634
  m279 --> m634
  m280 --> m634
  m281 --> m634
  m283 --> m634
  m284 --> m634
  m285 --> m634
  m286 --> m634
  m287 --> m634
  m288 --> m634
  m289 --> m634
  m290 --> m634
  m291 --> m634
  m292 --> m634
  m293 --> m634
  m294 --> m634
  m295 --> m634
  m296 --> m634
  m297 --> m634
  m298 --> m634
  m299 --> m634
  m301 --> m634
  m302 --> m634
  m303 --> m634
  m304 --> m634
  m305 --> m634
  m306 --> m634
  m307 --> m634
  m308 --> m634
  m309 --> m634
  m310 --> m634
  m312 --> m634
  m313 --> m634
  m314 --> m634
  m316 --> m634
  m317 --> m634
  m318 --> m634
  m319 --> m634
  m320 --> m634
  m321 --> m634
  m322 --> m634
  m323 --> m634
  m324 --> m634
  m326 --> m634
  m327 --> m634
  m328 --> m634
  m329 --> m634
  m330 --> m634
  m331 --> m634
  m332 --> m634
  m333 --> m634
  m334 --> m634
  m335 --> m634
  m336 --> m634
  m337 --> m634
  m338 --> m634
  m340 --> m634
  m341 --> m634
  m342 --> m634
  m343 --> m634
  m344 --> m634
  m345 --> m634
  m346 --> m634
  m347 --> m634
  m348 --> m634
  m349 --> m634
  m350 --> m634
  m351 --> m634
  m352 --> m634
  m353 --> m634
  m354 --> m634
  m355 --> m634
  m356 --> m634
  m357 --> m634
  m358 --> m634
  m359 --> m634
  m360 --> m634
  m361 --> m634
  m362 --> m634
  m363 --> m634
  m365 --> m634
  m366 --> m634
  m367 --> m634
  m368 --> m634
  m369 --> m634
  m370 --> m634
  m371 --> m634
  m372 --> m634
  m374 --> m634
  m375 --> m634
  m376 --> m634
  m377 --> m634
  m378 --> m634
  m379 --> m634
  m380 --> m634
  m381 --> m634
  m382 --> m634
  m383 --> m634
  m384 --> m634
  m385 --> m634
  m386 --> m634
  m387 --> m634
  m388 --> m634
  m389 --> m634
  m390 --> m634
  m391 --> m634
  m392 --> m634
  m393 --> m634
  m394 --> m634
  m395 --> m634
  m397 --> m634
  m398 --> m634
  m400 --> m634
  m401 --> m634
  m402 --> m634
  m403 --> m634
  m404 --> m634
  m405 --> m634
  m406 --> m634
  m407 --> m634
  m409 --> m634
  m410 --> m634
  m413 --> m634
  m414 --> m634
  m415 --> m634
  m416 --> m634
  m417 --> m634
  m418 --> m634
  m419 --> m634
  m420 --> m634
  m421 --> m634
  m422 --> m634
  m423 --> m634
  m424 --> m634
  m425 --> m634
  m426 --> m634
  m427 --> m634
  m428 --> m634
  m429 --> m634
  m430 --> m634
  m431 --> m634
  m432 --> m634
  m433 --> m634
  m434 --> m634
  m435 --> m634
  m436 --> m634
  m437 --> m634
  m438 --> m634
  m439 --> m634
  m440 --> m634
  m441 --> m634
  m442 --> m634
  m443 --> m634
  m444 --> m634
  m445 --> m634
  m446 --> m634
  m447 --> m634
  m448 --> m634
  m449 --> m634
  m450 --> m634
  m451 --> m634
  m452 --> m634
  m453 --> m634
  m454 --> m634
  m455 --> m634
  m456 --> m634
  m457 --> m634
  m459 --> m634
  m460 --> m634
  m461 --> m634
  m462 --> m634
  m465 --> m634
  m466 --> m634
  m467 --> m634
  m468 --> m634
  m469 --> m634
  m470 --> m634
  m471 --> m634
  m472 --> m634
  m473 --> m634
  m474 --> m634
  m475 --> m634
  m476 --> m634
  m477 --> m634
  m478 --> m634
  m479 --> m634
  m480 --> m634
  m481 --> m634
  m482 --> m634
  m483 --> m634
  m484 --> m634
  m485 --> m634
  m486 --> m634
  m487 --> m634
  m488 --> m634
  m489 --> m634
  m490 --> m634
  m491 --> m634
  m492 --> m634
  m493 --> m634
  m494 --> m634
  m495 --> m634
  m496 --> m634
  m497 --> m634
  m498 --> m634
  m499 --> m634
  m500 --> m634
  m501 --> m634
  m502 --> m634
  m503 --> m634
  m504 --> m634
  m505 --> m634
  m506 --> m634
  m507 --> m634
  m508 --> m634
  m510 --> m634
  m511 --> m634
  m512 --> m634
  m513 --> m634
  m514 --> m634
  m515 --> m634
  m517 --> m634
  m519 --> m634
  m520 --> m634
  m521 --> m634
  m522 --> m634
  m523 --> m634
  m524 --> m634
  m525 --> m634
  m528 --> m634
  m529 --> m634
  m530 --> m634
  m531 --> m634
  m532 --> m634
  m533 --> m634
  m534 --> m634
  m535 --> m634
  m536 --> m634
  m537 --> m634
  m538 --> m634
  m539 --> m634
  m540 --> m634
  m541 --> m634
  m542 --> m634
  m543 --> m634
  m544 --> m634
  m545 --> m634
  m546 --> m634
  m547 --> m634
  m548 --> m634
  m549 --> m634
  m550 --> m634
  m551 --> m634
  m552 --> m634
  m553 --> m634
  m554 --> m634
  m555 --> m634
  m556 --> m634
  m557 --> m634
  m558 --> m634
  m559 --> m634
  m560 --> m634
  m561 --> m634
  m562 --> m634
  m563 --> m634
  m564 --> m634
  m565 --> m634
  m566 --> m634
  m567 --> m634
  m568 --> m634
  m569 --> m634
  m570 --> m634
  m571 --> m634
  m572 --> m634
  m573 --> m634
  m574 --> m634
  m575 --> m634
  m527 --> m634
  m576 --> m634
  m577 --> m634
  m578 --> m634
  m579 --> m634
  m580 --> m634
  m581 --> m634
  m582 --> m634
  m583 --> m634
  m584 --> m634
  m585 --> m634
  m586 --> m634
  m587 --> m634
  m588 --> m634
  m589 --> m634
  m590 --> m634
  m591 --> m634
  m592 --> m634
  m593 --> m634
  m594 --> m634
  m595 --> m634
  m596 --> m634
  m597 --> m634
  m598 --> m634
  m599 --> m634
  m600 --> m634
  m601 --> m634
  m602 --> m634
  m603 --> m634
  m604 --> m634
  m605 --> m634
  m606 --> m634
  m607 --> m634
  m608 --> m634
  m609 --> m634
  m137 --> m634
  m138 --> m634
  m610 --> m634
  m611 --> m634
  m614 --> m634
  m16 --> m635
  m615 --> m635
  m25 --> m635
  m612 --> m635
  m42 --> m635
  m16 --> m636
  m17 --> m636
  m616 --> m636
  m612 --> m636
  m16 --> m637
  m17 --> m637
  m617 --> m637
  m612 --> m637
  m16 --> m638
  m618 --> m638
  m612 --> m638
  m16 --> m639
  m619 --> m639
  m16 --> m640
  m620 --> m640
  m16 --> m641
  m621 --> m641
  m16 --> m642
  m622 --> m642
  m16 --> m643
  m623 --> m643
  m16 --> m644
  m624 --> m644
  m16 --> m645
  m625 --> m645
  m16 --> m646
  m626 --> m646
  m16 --> m647
  m627 --> m647
  m16 --> m648
  m628 --> m648
  m16 --> m649
  m629 --> m649
  m16 --> m650
  m630 --> m650
  m16 --> m651
  m631 --> m651
  m16 --> m652
  m632 --> m652
  m16 --> m653
  m633 --> m653
  m634 --> m654
  m635 --> m654
  m636 --> m654
  m637 --> m654
  m638 --> m654
  m653 --> m654
  m639 --> m654
  m640 --> m654
  m641 --> m654
  m642 --> m654
  m643 --> m654
  m644 --> m654
  m645 --> m654
  m646 --> m654
  m647 --> m654
  m648 --> m654
  m649 --> m654
  m650 --> m654
  m651 --> m654
  m652 --> m654
  m22 --> m655
  m21 --> m655
  m612 --> m655
  m26 --> m655
  m615 --> m655
  m616 --> m655
  m617 --> m655
  m618 --> m655
  m31 --> m655
  m611 --> m655
  m46 --> m655
  m49 --> m655
  m53 --> m655
  m61 --> m655
  m63 --> m655
  m98 --> m655
  m101 --> m655
  m102 --> m655
  m103 --> m655
  m104 --> m655
  m105 --> m655
  m108 --> m655
  m109 --> m655
  m110 --> m655
  m111 --> m655
  m112 --> m655
  m113 --> m655
  m114 --> m655
  m115 --> m655
  m118 --> m655
  m120 --> m655
  m121 --> m655
  m123 --> m655
  m126 --> m655
  m127 --> m655
  m128 --> m655
  m131 --> m655
  m132 --> m655
  m133 --> m655
  m134 --> m655
  m136 --> m655
  m137 --> m655
  m138 --> m655
  m139 --> m655
  m140 --> m655
  m141 --> m655
  m143 --> m655
  m144 --> m655
  m145 --> m655
  m146 --> m655
  m147 --> m655
  m148 --> m655
  m149 --> m655
  m150 --> m655
  m151 --> m655
  m152 --> m655
  m153 --> m655
  m155 --> m655
  m156 --> m655
  m157 --> m655
  m158 --> m655
  m159 --> m655
  m162 --> m655
  m163 --> m655
  m164 --> m655
  m165 --> m655
  m166 --> m655
  m167 --> m655
  m168 --> m655
  m171 --> m655
  m172 --> m655
  m173 --> m655
  m174 --> m655
  m175 --> m655
  m176 --> m655
  m178 --> m655
  m179 --> m655
  m180 --> m655
  m182 --> m655
  m183 --> m655
  m184 --> m655
  m185 --> m655
  m186 --> m655
  m187 --> m655
  m188 --> m655
  m190 --> m655
  m192 --> m655
  m193 --> m655
  m194 --> m655
  m195 --> m655
  m196 --> m655
  m197 --> m655
  m198 --> m655
  m200 --> m655
  m203 --> m655
  m204 --> m655
  m205 --> m655
  m209 --> m655
  m212 --> m655
  m213 --> m655
  m214 --> m655
  m215 --> m655
  m216 --> m655
  m217 --> m655
  m218 --> m655
  m219 --> m655
  m220 --> m655
  m221 --> m655
  m222 --> m655
  m223 --> m655
  m224 --> m655
  m225 --> m655
  m226 --> m655
  m227 --> m655
  m228 --> m655
  m229 --> m655
  m230 --> m655
  m231 --> m655
  m233 --> m655
  m237 --> m655
  m238 --> m655
  m240 --> m655
  m241 --> m655
  m242 --> m655
  m243 --> m655
  m245 --> m655
  m246 --> m655
  m247 --> m655
  m248 --> m655
  m250 --> m655
  m251 --> m655
  m252 --> m655
  m253 --> m655
  m255 --> m655
  m257 --> m655
  m258 --> m655
  m260 --> m655
  m262 --> m655
  m263 --> m655
  m266 --> m655
  m267 --> m655
  m268 --> m655
  m269 --> m655
  m270 --> m655
  m271 --> m655
  m272 --> m655
  m273 --> m655
  m277 --> m655
  m278 --> m655
  m279 --> m655
  m280 --> m655
  m281 --> m655
  m283 --> m655
  m284 --> m655
  m285 --> m655
  m286 --> m655
  m287 --> m655
  m288 --> m655
  m289 --> m655
  m290 --> m655
  m291 --> m655
  m292 --> m655
  m293 --> m655
  m294 --> m655
  m295 --> m655
  m296 --> m655
  m297 --> m655
  m298 --> m655
  m299 --> m655
  m301 --> m655
  m302 --> m655
  m303 --> m655
  m304 --> m655
  m305 --> m655
  m306 --> m655
  m307 --> m655
  m308 --> m655
  m309 --> m655
  m310 --> m655
  m312 --> m655
  m313 --> m655
  m314 --> m655
  m316 --> m655
  m317 --> m655
  m318 --> m655
  m319 --> m655
  m320 --> m655
  m321 --> m655
  m322 --> m655
  m323 --> m655
  m324 --> m655
  m326 --> m655
  m327 --> m655
  m328 --> m655
  m329 --> m655
  m330 --> m655
  m331 --> m655
  m332 --> m655
  m333 --> m655
  m334 --> m655
  m335 --> m655
  m336 --> m655
  m337 --> m655
  m338 --> m655
  m340 --> m655
  m341 --> m655
  m342 --> m655
  m343 --> m655
  m344 --> m655
  m345 --> m655
  m346 --> m655
  m347 --> m655
  m348 --> m655
  m349 --> m655
  m350 --> m655
  m351 --> m655
  m352 --> m655
  m353 --> m655
  m354 --> m655
  m355 --> m655
  m356 --> m655
  m357 --> m655
  m358 --> m655
  m359 --> m655
  m360 --> m655
  m361 --> m655
  m362 --> m655
  m363 --> m655
  m365 --> m655
  m366 --> m655
  m367 --> m655
  m368 --> m655
  m369 --> m655
  m370 --> m655
  m371 --> m655
  m372 --> m655
  m374 --> m655
  m375 --> m655
  m376 --> m655
  m377 --> m655
  m378 --> m655
  m379 --> m655
  m380 --> m655
  m381 --> m655
  m382 --> m655
  m383 --> m655
  m384 --> m655
  m385 --> m655
  m386 --> m655
  m387 --> m655
  m388 --> m655
  m389 --> m655
  m390 --> m655
  m391 --> m655
  m392 --> m655
  m393 --> m655
  m394 --> m655
  m395 --> m655
  m397 --> m655
  m398 --> m655
  m400 --> m655
  m401 --> m655
  m402 --> m655
  m403 --> m655
  m404 --> m655
  m405 --> m655
  m406 --> m655
  m407 --> m655
  m409 --> m655
  m410 --> m655
  m413 --> m655
  m414 --> m655
  m415 --> m655
  m416 --> m655
  m417 --> m655
  m418 --> m655
  m419 --> m655
  m420 --> m655
  m421 --> m655
  m422 --> m655
  m423 --> m655
  m424 --> m655
  m425 --> m655
  m426 --> m655
  m427 --> m655
  m428 --> m655
  m429 --> m655
  m430 --> m655
  m431 --> m655
  m432 --> m655
  m433 --> m655
  m434 --> m655
  m435 --> m655
  m436 --> m655
  m437 --> m655
  m438 --> m655
  m439 --> m655
  m440 --> m655
  m441 --> m655
  m442 --> m655
  m443 --> m655
  m444 --> m655
  m445 --> m655
  m446 --> m655
  m447 --> m655
  m448 --> m655
  m449 --> m655
  m450 --> m655
  m451 --> m655
  m452 --> m655
  m453 --> m655
  m454 --> m655
  m455 --> m655
  m456 --> m655
  m457 --> m655
  m459 --> m655
  m460 --> m655
  m461 --> m655
  m462 --> m655
  m465 --> m655
  m466 --> m655
  m467 --> m655
  m468 --> m655
  m469 --> m655
  m470 --> m655
  m471 --> m655
  m472 --> m655
  m473 --> m655
  m474 --> m655
  m475 --> m655
  m476 --> m655
  m477 --> m655
  m478 --> m655
  m479 --> m655
  m480 --> m655
  m481 --> m655
  m482 --> m655
  m483 --> m655
  m484 --> m655
  m485 --> m655
  m486 --> m655
  m487 --> m655
  m488 --> m655
  m489 --> m655
  m490 --> m655
  m491 --> m655
  m492 --> m655
  m493 --> m655
  m494 --> m655
  m495 --> m655
  m496 --> m655
  m497 --> m655
  m498 --> m655
  m499 --> m655
  m500 --> m655
  m501 --> m655
  m502 --> m655
  m503 --> m655
  m504 --> m655
  m505 --> m655
  m506 --> m655
  m507 --> m655
  m508 --> m655
  m510 --> m655
  m511 --> m655
  m512 --> m655
  m513 --> m655
  m514 --> m655
  m515 --> m655
  m517 --> m655
  m519 --> m655
  m520 --> m655
  m521 --> m655
  m522 --> m655
  m523 --> m655
  m524 --> m655
  m525 --> m655
  m528 --> m655
  m529 --> m655
  m530 --> m655
  m531 --> m655
  m532 --> m655
  m533 --> m655
  m534 --> m655
  m535 --> m655
  m536 --> m655
  m537 --> m655
  m538 --> m655
  m539 --> m655
  m540 --> m655
  m541 --> m655
  m542 --> m655
  m543 --> m655
  m544 --> m655
  m545 --> m655
  m546 --> m655
  m547 --> m655
  m548 --> m655
  m549 --> m655
  m550 --> m655
  m551 --> m655
  m552 --> m655
  m553 --> m655
  m554 --> m655
  m555 --> m655
  m556 --> m655
  m557 --> m655
  m558 --> m655
  m559 --> m655
  m560 --> m655
  m561 --> m655
  m562 --> m655
  m563 --> m655
  m564 --> m655
  m565 --> m655
  m566 --> m655
  m567 --> m655
  m568 --> m655
  m569 --> m655
  m570 --> m655
  m571 --> m655
  m572 --> m655
  m573 --> m655
  m574 --> m655
  m575 --> m655
  m576 --> m655
  m577 --> m655
  m578 --> m655
  m579 --> m655
  m580 --> m655
  m581 --> m655
  m582 --> m655
  m583 --> m655
  m584 --> m655
  m585 --> m655
  m586 --> m655
  m587 --> m655
  m588 --> m655
  m589 --> m655
  m590 --> m655
  m591 --> m655
  m592 --> m655
  m593 --> m655
  m594 --> m655
  m595 --> m655
  m596 --> m655
  m597 --> m655
  m598 --> m655
  m599 --> m655
  m600 --> m655
  m601 --> m655
  m602 --> m655
  m603 --> m655
  m604 --> m655
  m605 --> m655
  m606 --> m655
  m607 --> m655
  m608 --> m655
  m609 --> m655
  m610 --> m655
  m628 --> m655
  m66 --> m655
  m92 --> m655
  m93 --> m655
  m633 --> m655
  m619 --> m655
  m620 --> m655
  m622 --> m655
  m623 --> m655
  m18 --> m656
  m20 --> m656
  m654 --> m656
  m655 --> m656
```
