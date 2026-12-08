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
    m496["ITA.S3.CorporateYear"]
    m497["ITA.S50.BadDebtPersonalUse"]
    m498["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m499["Lemmas.SuperficialLoss"]
    m500["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m501["Transactions.SpouseRepurchase"]
    m502["Transactions.SiblingAndLateRepurchase"]
    m503["Transactions.TfsaContribution"]
    m504["Transactions.HoldcoRepurchase"]
    m505["Transactions.Crystallization"]
    m506["Transactions.SaleThroughHoldco"]
    m507["Transactions.PostMortemPipeline"]
    m508["Transactions.EstateFreeze"]
    m509["Transactions.DonatingShares"]
    m510["Transactions.InvestmentIncomeIntegration"]
    m511["Transactions.EligibleDesignation"]
    m512["Transactions.CrystallizationMinimumTax"]
    m513["Transactions.DebtSwap"]
    m514["Transactions.AttendantCare"]
    m515["Transactions.PensionSplit"]
    m516["Transactions.SalaryOrDividend"]
    m517["Transactions.SupportArrears"]
    m518["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m519["Blueprints.SuperficialLoss"]
    m520["Blueprints.SpouseRepurchase"]
    m521["Blueprints.SiblingAndLateRepurchase"]
    m522["Blueprints.TfsaContribution"]
    m523["Blueprints.HoldcoRepurchase"]
    m524["Blueprints.Crystallization"]
    m525["Blueprints.SaleThroughHoldco"]
    m526["Blueprints.PostMortemPipeline"]
    m527["Blueprints.EstateFreeze"]
    m528["Blueprints.DonatingShares"]
    m529["Blueprints.InvestmentIncomeIntegration"]
    m530["Blueprints.EligibleDesignation"]
    m531["Blueprints.CrystallizationMinimumTax"]
    m532["Blueprints.DebtSwap"]
    m533["Blueprints.AttendantCare"]
    m534["Blueprints.PensionSplit"]
    m535["Blueprints.SalaryOrDividend"]
    m536["Blueprints.SupportArrears"]
    m537["Blueprints.SisterCompanyRepurchase"]
    m538["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m539["Graphs.All"]
  end
  subgraph Root["Root"]
    m540["Canteen"]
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
  m43 --> m496
  m44 --> m496
  m56 --> m496
  m106 --> m496
  m97 --> m496
  m107 --> m496
  m99 --> m496
  m59 --> m496
  m12 --> m497
  m10 --> m497
  m2 --> m497
  m23 --> m498
  m23 --> m499
  m37 --> m500
  m24 --> m501
  m499 --> m501
  m27 --> m501
  m28 --> m501
  m24 --> m502
  m28 --> m502
  m499 --> m502
  m36 --> m503
  m28 --> m503
  m36 --> m504
  m27 --> m504
  m29 --> m504
  m51 --> m505
  m52 --> m505
  m55 --> m505
  m27 --> m505
  m56 --> m506
  m59 --> m506
  m47 --> m507
  m51 --> m507
  m55 --> m507
  m60 --> m508
  m95 --> m508
  m100 --> m509
  m91 --> m510
  m97 --> m510
  m91 --> m511
  m99 --> m511
  m100 --> m512
  m100 --> m513
  m27 --> m513
  m100 --> m514
  m100 --> m515
  m100 --> m516
  m96 --> m516
  m100 --> m517
  m37 --> m518
  m29 --> m518
  m16 --> m519
  m499 --> m519
  m26 --> m519
  m27 --> m519
  m28 --> m519
  m31 --> m519
  m46 --> m519
  m47 --> m519
  m49 --> m519
  m53 --> m519
  m58 --> m519
  m60 --> m519
  m61 --> m519
  m62 --> m519
  m63 --> m519
  m64 --> m519
  m66 --> m519
  m67 --> m519
  m92 --> m519
  m93 --> m519
  m94 --> m519
  m95 --> m519
  m98 --> m519
  m100 --> m519
  m101 --> m519
  m102 --> m519
  m103 --> m519
  m104 --> m519
  m105 --> m519
  m108 --> m519
  m109 --> m519
  m110 --> m519
  m111 --> m519
  m112 --> m519
  m113 --> m519
  m114 --> m519
  m115 --> m519
  m116 --> m519
  m118 --> m519
  m120 --> m519
  m121 --> m519
  m122 --> m519
  m123 --> m519
  m124 --> m519
  m125 --> m519
  m126 --> m519
  m127 --> m519
  m128 --> m519
  m129 --> m519
  m130 --> m519
  m131 --> m519
  m132 --> m519
  m133 --> m519
  m134 --> m519
  m135 --> m519
  m136 --> m519
  m139 --> m519
  m140 --> m519
  m141 --> m519
  m143 --> m519
  m144 --> m519
  m145 --> m519
  m146 --> m519
  m147 --> m519
  m148 --> m519
  m149 --> m519
  m150 --> m519
  m151 --> m519
  m152 --> m519
  m153 --> m519
  m154 --> m519
  m155 --> m519
  m156 --> m519
  m157 --> m519
  m158 --> m519
  m159 --> m519
  m160 --> m519
  m161 --> m519
  m162 --> m519
  m163 --> m519
  m164 --> m519
  m165 --> m519
  m166 --> m519
  m167 --> m519
  m168 --> m519
  m169 --> m519
  m171 --> m519
  m172 --> m519
  m173 --> m519
  m174 --> m519
  m175 --> m519
  m176 --> m519
  m178 --> m519
  m179 --> m519
  m180 --> m519
  m181 --> m519
  m182 --> m519
  m183 --> m519
  m184 --> m519
  m185 --> m519
  m186 --> m519
  m187 --> m519
  m188 --> m519
  m190 --> m519
  m191 --> m519
  m192 --> m519
  m193 --> m519
  m194 --> m519
  m195 --> m519
  m196 --> m519
  m197 --> m519
  m198 --> m519
  m200 --> m519
  m201 --> m519
  m202 --> m519
  m203 --> m519
  m204 --> m519
  m205 --> m519
  m207 --> m519
  m209 --> m519
  m211 --> m519
  m212 --> m519
  m213 --> m519
  m214 --> m519
  m215 --> m519
  m216 --> m519
  m217 --> m519
  m218 --> m519
  m219 --> m519
  m220 --> m519
  m221 --> m519
  m222 --> m519
  m223 --> m519
  m224 --> m519
  m225 --> m519
  m226 --> m519
  m227 --> m519
  m228 --> m519
  m229 --> m519
  m230 --> m519
  m231 --> m519
  m233 --> m519
  m237 --> m519
  m238 --> m519
  m239 --> m519
  m240 --> m519
  m241 --> m519
  m242 --> m519
  m243 --> m519
  m244 --> m519
  m245 --> m519
  m246 --> m519
  m247 --> m519
  m248 --> m519
  m250 --> m519
  m251 --> m519
  m252 --> m519
  m253 --> m519
  m254 --> m519
  m255 --> m519
  m257 --> m519
  m258 --> m519
  m259 --> m519
  m260 --> m519
  m261 --> m519
  m262 --> m519
  m263 --> m519
  m264 --> m519
  m265 --> m519
  m266 --> m519
  m267 --> m519
  m268 --> m519
  m269 --> m519
  m270 --> m519
  m271 --> m519
  m272 --> m519
  m273 --> m519
  m274 --> m519
  m275 --> m519
  m276 --> m519
  m277 --> m519
  m278 --> m519
  m279 --> m519
  m280 --> m519
  m281 --> m519
  m283 --> m519
  m284 --> m519
  m285 --> m519
  m286 --> m519
  m287 --> m519
  m288 --> m519
  m289 --> m519
  m290 --> m519
  m291 --> m519
  m292 --> m519
  m293 --> m519
  m294 --> m519
  m295 --> m519
  m296 --> m519
  m297 --> m519
  m298 --> m519
  m299 --> m519
  m301 --> m519
  m302 --> m519
  m303 --> m519
  m304 --> m519
  m305 --> m519
  m306 --> m519
  m307 --> m519
  m308 --> m519
  m309 --> m519
  m310 --> m519
  m312 --> m519
  m313 --> m519
  m314 --> m519
  m315 --> m519
  m316 --> m519
  m317 --> m519
  m318 --> m519
  m319 --> m519
  m320 --> m519
  m321 --> m519
  m322 --> m519
  m323 --> m519
  m324 --> m519
  m325 --> m519
  m326 --> m519
  m327 --> m519
  m328 --> m519
  m329 --> m519
  m330 --> m519
  m331 --> m519
  m332 --> m519
  m333 --> m519
  m334 --> m519
  m335 --> m519
  m336 --> m519
  m337 --> m519
  m338 --> m519
  m339 --> m519
  m340 --> m519
  m341 --> m519
  m342 --> m519
  m343 --> m519
  m344 --> m519
  m345 --> m519
  m346 --> m519
  m347 --> m519
  m348 --> m519
  m349 --> m519
  m350 --> m519
  m351 --> m519
  m352 --> m519
  m353 --> m519
  m354 --> m519
  m355 --> m519
  m356 --> m519
  m357 --> m519
  m358 --> m519
  m359 --> m519
  m360 --> m519
  m361 --> m519
  m362 --> m519
  m363 --> m519
  m364 --> m519
  m365 --> m519
  m366 --> m519
  m367 --> m519
  m368 --> m519
  m369 --> m519
  m370 --> m519
  m371 --> m519
  m372 --> m519
  m373 --> m519
  m374 --> m519
  m375 --> m519
  m376 --> m519
  m377 --> m519
  m378 --> m519
  m379 --> m519
  m380 --> m519
  m381 --> m519
  m382 --> m519
  m383 --> m519
  m384 --> m519
  m385 --> m519
  m386 --> m519
  m387 --> m519
  m388 --> m519
  m389 --> m519
  m390 --> m519
  m391 --> m519
  m392 --> m519
  m393 --> m519
  m394 --> m519
  m395 --> m519
  m396 --> m519
  m397 --> m519
  m398 --> m519
  m400 --> m519
  m401 --> m519
  m402 --> m519
  m403 --> m519
  m404 --> m519
  m405 --> m519
  m406 --> m519
  m407 --> m519
  m408 --> m519
  m409 --> m519
  m410 --> m519
  m413 --> m519
  m414 --> m519
  m415 --> m519
  m416 --> m519
  m417 --> m519
  m418 --> m519
  m419 --> m519
  m420 --> m519
  m421 --> m519
  m422 --> m519
  m423 --> m519
  m424 --> m519
  m425 --> m519
  m426 --> m519
  m427 --> m519
  m428 --> m519
  m429 --> m519
  m430 --> m519
  m431 --> m519
  m432 --> m519
  m433 --> m519
  m434 --> m519
  m435 --> m519
  m436 --> m519
  m437 --> m519
  m438 --> m519
  m439 --> m519
  m440 --> m519
  m441 --> m519
  m442 --> m519
  m443 --> m519
  m444 --> m519
  m445 --> m519
  m446 --> m519
  m447 --> m519
  m448 --> m519
  m449 --> m519
  m450 --> m519
  m451 --> m519
  m452 --> m519
  m453 --> m519
  m454 --> m519
  m455 --> m519
  m456 --> m519
  m457 --> m519
  m458 --> m519
  m459 --> m519
  m460 --> m519
  m461 --> m519
  m462 --> m519
  m463 --> m519
  m464 --> m519
  m465 --> m519
  m466 --> m519
  m467 --> m519
  m468 --> m519
  m469 --> m519
  m470 --> m519
  m471 --> m519
  m472 --> m519
  m473 --> m519
  m474 --> m519
  m475 --> m519
  m476 --> m519
  m477 --> m519
  m478 --> m519
  m479 --> m519
  m480 --> m519
  m481 --> m519
  m482 --> m519
  m483 --> m519
  m484 --> m519
  m485 --> m519
  m486 --> m519
  m487 --> m519
  m488 --> m519
  m489 --> m519
  m490 --> m519
  m491 --> m519
  m492 --> m519
  m493 --> m519
  m494 --> m519
  m495 --> m519
  m137 --> m519
  m138 --> m519
  m496 --> m519
  m497 --> m519
  m500 --> m519
  m16 --> m520
  m501 --> m520
  m25 --> m520
  m498 --> m520
  m42 --> m520
  m16 --> m521
  m17 --> m521
  m502 --> m521
  m498 --> m521
  m16 --> m522
  m17 --> m522
  m503 --> m522
  m498 --> m522
  m16 --> m523
  m504 --> m523
  m498 --> m523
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
  m16 --> m537
  m518 --> m537
  m519 --> m538
  m520 --> m538
  m521 --> m538
  m522 --> m538
  m523 --> m538
  m537 --> m538
  m524 --> m538
  m525 --> m538
  m526 --> m538
  m527 --> m538
  m528 --> m538
  m529 --> m538
  m530 --> m538
  m531 --> m538
  m532 --> m538
  m533 --> m538
  m534 --> m538
  m535 --> m538
  m536 --> m538
  m22 --> m539
  m21 --> m539
  m498 --> m539
  m26 --> m539
  m501 --> m539
  m502 --> m539
  m503 --> m539
  m504 --> m539
  m31 --> m539
  m497 --> m539
  m46 --> m539
  m47 --> m539
  m49 --> m539
  m53 --> m539
  m61 --> m539
  m63 --> m539
  m98 --> m539
  m101 --> m539
  m102 --> m539
  m103 --> m539
  m104 --> m539
  m105 --> m539
  m108 --> m539
  m109 --> m539
  m110 --> m539
  m111 --> m539
  m112 --> m539
  m113 --> m539
  m114 --> m539
  m115 --> m539
  m116 --> m539
  m118 --> m539
  m120 --> m539
  m121 --> m539
  m122 --> m539
  m123 --> m539
  m124 --> m539
  m125 --> m539
  m126 --> m539
  m127 --> m539
  m128 --> m539
  m129 --> m539
  m130 --> m539
  m131 --> m539
  m132 --> m539
  m133 --> m539
  m134 --> m539
  m135 --> m539
  m136 --> m539
  m137 --> m539
  m138 --> m539
  m139 --> m539
  m140 --> m539
  m141 --> m539
  m143 --> m539
  m144 --> m539
  m145 --> m539
  m146 --> m539
  m147 --> m539
  m148 --> m539
  m149 --> m539
  m150 --> m539
  m151 --> m539
  m152 --> m539
  m153 --> m539
  m154 --> m539
  m155 --> m539
  m156 --> m539
  m157 --> m539
  m158 --> m539
  m159 --> m539
  m160 --> m539
  m161 --> m539
  m162 --> m539
  m163 --> m539
  m164 --> m539
  m165 --> m539
  m166 --> m539
  m167 --> m539
  m168 --> m539
  m169 --> m539
  m171 --> m539
  m172 --> m539
  m173 --> m539
  m174 --> m539
  m175 --> m539
  m176 --> m539
  m178 --> m539
  m179 --> m539
  m180 --> m539
  m181 --> m539
  m182 --> m539
  m183 --> m539
  m184 --> m539
  m185 --> m539
  m186 --> m539
  m187 --> m539
  m188 --> m539
  m190 --> m539
  m191 --> m539
  m192 --> m539
  m193 --> m539
  m194 --> m539
  m195 --> m539
  m196 --> m539
  m197 --> m539
  m198 --> m539
  m200 --> m539
  m201 --> m539
  m202 --> m539
  m203 --> m539
  m204 --> m539
  m205 --> m539
  m207 --> m539
  m209 --> m539
  m211 --> m539
  m212 --> m539
  m213 --> m539
  m214 --> m539
  m215 --> m539
  m216 --> m539
  m217 --> m539
  m218 --> m539
  m219 --> m539
  m220 --> m539
  m221 --> m539
  m222 --> m539
  m223 --> m539
  m224 --> m539
  m225 --> m539
  m226 --> m539
  m227 --> m539
  m228 --> m539
  m229 --> m539
  m230 --> m539
  m231 --> m539
  m233 --> m539
  m237 --> m539
  m238 --> m539
  m239 --> m539
  m240 --> m539
  m241 --> m539
  m242 --> m539
  m243 --> m539
  m244 --> m539
  m245 --> m539
  m246 --> m539
  m247 --> m539
  m248 --> m539
  m250 --> m539
  m251 --> m539
  m252 --> m539
  m253 --> m539
  m254 --> m539
  m255 --> m539
  m257 --> m539
  m258 --> m539
  m259 --> m539
  m260 --> m539
  m261 --> m539
  m262 --> m539
  m263 --> m539
  m264 --> m539
  m265 --> m539
  m266 --> m539
  m267 --> m539
  m268 --> m539
  m269 --> m539
  m270 --> m539
  m271 --> m539
  m272 --> m539
  m273 --> m539
  m274 --> m539
  m275 --> m539
  m276 --> m539
  m277 --> m539
  m278 --> m539
  m279 --> m539
  m280 --> m539
  m281 --> m539
  m283 --> m539
  m284 --> m539
  m285 --> m539
  m286 --> m539
  m287 --> m539
  m288 --> m539
  m289 --> m539
  m290 --> m539
  m291 --> m539
  m292 --> m539
  m293 --> m539
  m294 --> m539
  m295 --> m539
  m296 --> m539
  m297 --> m539
  m298 --> m539
  m299 --> m539
  m301 --> m539
  m302 --> m539
  m303 --> m539
  m304 --> m539
  m305 --> m539
  m306 --> m539
  m307 --> m539
  m308 --> m539
  m309 --> m539
  m310 --> m539
  m312 --> m539
  m313 --> m539
  m314 --> m539
  m315 --> m539
  m316 --> m539
  m317 --> m539
  m318 --> m539
  m319 --> m539
  m320 --> m539
  m321 --> m539
  m322 --> m539
  m323 --> m539
  m324 --> m539
  m325 --> m539
  m326 --> m539
  m327 --> m539
  m328 --> m539
  m329 --> m539
  m330 --> m539
  m331 --> m539
  m332 --> m539
  m333 --> m539
  m334 --> m539
  m335 --> m539
  m336 --> m539
  m337 --> m539
  m338 --> m539
  m339 --> m539
  m340 --> m539
  m341 --> m539
  m342 --> m539
  m343 --> m539
  m344 --> m539
  m345 --> m539
  m346 --> m539
  m347 --> m539
  m348 --> m539
  m349 --> m539
  m350 --> m539
  m351 --> m539
  m352 --> m539
  m353 --> m539
  m354 --> m539
  m355 --> m539
  m356 --> m539
  m357 --> m539
  m358 --> m539
  m359 --> m539
  m360 --> m539
  m361 --> m539
  m362 --> m539
  m363 --> m539
  m364 --> m539
  m365 --> m539
  m366 --> m539
  m367 --> m539
  m368 --> m539
  m369 --> m539
  m370 --> m539
  m371 --> m539
  m372 --> m539
  m373 --> m539
  m374 --> m539
  m375 --> m539
  m376 --> m539
  m377 --> m539
  m378 --> m539
  m379 --> m539
  m380 --> m539
  m381 --> m539
  m382 --> m539
  m383 --> m539
  m384 --> m539
  m385 --> m539
  m386 --> m539
  m387 --> m539
  m388 --> m539
  m389 --> m539
  m390 --> m539
  m391 --> m539
  m392 --> m539
  m393 --> m539
  m394 --> m539
  m395 --> m539
  m396 --> m539
  m397 --> m539
  m398 --> m539
  m400 --> m539
  m401 --> m539
  m402 --> m539
  m403 --> m539
  m404 --> m539
  m405 --> m539
  m406 --> m539
  m407 --> m539
  m408 --> m539
  m409 --> m539
  m410 --> m539
  m413 --> m539
  m414 --> m539
  m415 --> m539
  m416 --> m539
  m417 --> m539
  m418 --> m539
  m419 --> m539
  m420 --> m539
  m421 --> m539
  m422 --> m539
  m423 --> m539
  m424 --> m539
  m425 --> m539
  m426 --> m539
  m427 --> m539
  m428 --> m539
  m429 --> m539
  m430 --> m539
  m431 --> m539
  m432 --> m539
  m433 --> m539
  m434 --> m539
  m435 --> m539
  m436 --> m539
  m437 --> m539
  m438 --> m539
  m439 --> m539
  m440 --> m539
  m441 --> m539
  m442 --> m539
  m443 --> m539
  m444 --> m539
  m445 --> m539
  m446 --> m539
  m447 --> m539
  m448 --> m539
  m449 --> m539
  m450 --> m539
  m451 --> m539
  m452 --> m539
  m453 --> m539
  m454 --> m539
  m455 --> m539
  m456 --> m539
  m457 --> m539
  m458 --> m539
  m459 --> m539
  m460 --> m539
  m461 --> m539
  m462 --> m539
  m463 --> m539
  m464 --> m539
  m465 --> m539
  m466 --> m539
  m467 --> m539
  m468 --> m539
  m469 --> m539
  m470 --> m539
  m471 --> m539
  m472 --> m539
  m473 --> m539
  m474 --> m539
  m475 --> m539
  m476 --> m539
  m477 --> m539
  m478 --> m539
  m479 --> m539
  m480 --> m539
  m481 --> m539
  m482 --> m539
  m483 --> m539
  m484 --> m539
  m485 --> m539
  m486 --> m539
  m487 --> m539
  m488 --> m539
  m489 --> m539
  m490 --> m539
  m491 --> m539
  m492 --> m539
  m493 --> m539
  m494 --> m539
  m495 --> m539
  m496 --> m539
  m513 --> m539
  m66 --> m539
  m92 --> m539
  m93 --> m539
  m518 --> m539
  m505 --> m539
  m506 --> m539
  m508 --> m539
  m18 --> m540
  m20 --> m540
  m538 --> m540
  m539 --> m540
```
