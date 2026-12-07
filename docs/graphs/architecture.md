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
    m467["ITA.S3.CorporateYear"]
    m468["ITA.S50.BadDebtPersonalUse"]
    m469["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m470["Lemmas.SuperficialLoss"]
    m471["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m472["Transactions.SpouseRepurchase"]
    m473["Transactions.SiblingAndLateRepurchase"]
    m474["Transactions.TfsaContribution"]
    m475["Transactions.HoldcoRepurchase"]
    m476["Transactions.Crystallization"]
    m477["Transactions.SaleThroughHoldco"]
    m478["Transactions.PostMortemPipeline"]
    m479["Transactions.EstateFreeze"]
    m480["Transactions.DonatingShares"]
    m481["Transactions.InvestmentIncomeIntegration"]
    m482["Transactions.EligibleDesignation"]
    m483["Transactions.CrystallizationMinimumTax"]
    m484["Transactions.DebtSwap"]
    m485["Transactions.AttendantCare"]
    m486["Transactions.PensionSplit"]
    m487["Transactions.SalaryOrDividend"]
    m488["Transactions.SupportArrears"]
    m489["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m490["Blueprints.SuperficialLoss"]
    m491["Blueprints.SpouseRepurchase"]
    m492["Blueprints.SiblingAndLateRepurchase"]
    m493["Blueprints.TfsaContribution"]
    m494["Blueprints.HoldcoRepurchase"]
    m495["Blueprints.Crystallization"]
    m496["Blueprints.SaleThroughHoldco"]
    m497["Blueprints.PostMortemPipeline"]
    m498["Blueprints.EstateFreeze"]
    m499["Blueprints.DonatingShares"]
    m500["Blueprints.InvestmentIncomeIntegration"]
    m501["Blueprints.EligibleDesignation"]
    m502["Blueprints.CrystallizationMinimumTax"]
    m503["Blueprints.DebtSwap"]
    m504["Blueprints.AttendantCare"]
    m505["Blueprints.PensionSplit"]
    m506["Blueprints.SalaryOrDividend"]
    m507["Blueprints.SupportArrears"]
    m508["Blueprints.SisterCompanyRepurchase"]
    m509["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m510["Graphs.All"]
  end
  subgraph Root["Root"]
    m511["Canteen"]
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
  m43 --> m467
  m44 --> m467
  m56 --> m467
  m106 --> m467
  m97 --> m467
  m107 --> m467
  m99 --> m467
  m59 --> m467
  m12 --> m468
  m10 --> m468
  m2 --> m468
  m23 --> m469
  m23 --> m470
  m37 --> m471
  m24 --> m472
  m470 --> m472
  m27 --> m472
  m28 --> m472
  m24 --> m473
  m28 --> m473
  m470 --> m473
  m36 --> m474
  m28 --> m474
  m36 --> m475
  m27 --> m475
  m29 --> m475
  m51 --> m476
  m52 --> m476
  m55 --> m476
  m27 --> m476
  m56 --> m477
  m59 --> m477
  m47 --> m478
  m51 --> m478
  m55 --> m478
  m60 --> m479
  m95 --> m479
  m100 --> m480
  m91 --> m481
  m97 --> m481
  m91 --> m482
  m99 --> m482
  m100 --> m483
  m100 --> m484
  m27 --> m484
  m100 --> m485
  m100 --> m486
  m100 --> m487
  m96 --> m487
  m100 --> m488
  m37 --> m489
  m29 --> m489
  m16 --> m490
  m470 --> m490
  m26 --> m490
  m27 --> m490
  m28 --> m490
  m31 --> m490
  m46 --> m490
  m47 --> m490
  m49 --> m490
  m53 --> m490
  m58 --> m490
  m60 --> m490
  m61 --> m490
  m62 --> m490
  m63 --> m490
  m64 --> m490
  m66 --> m490
  m67 --> m490
  m92 --> m490
  m93 --> m490
  m94 --> m490
  m95 --> m490
  m98 --> m490
  m100 --> m490
  m101 --> m490
  m102 --> m490
  m103 --> m490
  m104 --> m490
  m105 --> m490
  m108 --> m490
  m109 --> m490
  m110 --> m490
  m111 --> m490
  m112 --> m490
  m113 --> m490
  m114 --> m490
  m115 --> m490
  m116 --> m490
  m118 --> m490
  m120 --> m490
  m121 --> m490
  m122 --> m490
  m123 --> m490
  m124 --> m490
  m125 --> m490
  m126 --> m490
  m127 --> m490
  m128 --> m490
  m129 --> m490
  m130 --> m490
  m131 --> m490
  m132 --> m490
  m133 --> m490
  m134 --> m490
  m135 --> m490
  m136 --> m490
  m139 --> m490
  m140 --> m490
  m141 --> m490
  m143 --> m490
  m144 --> m490
  m145 --> m490
  m146 --> m490
  m147 --> m490
  m148 --> m490
  m149 --> m490
  m150 --> m490
  m151 --> m490
  m152 --> m490
  m153 --> m490
  m154 --> m490
  m155 --> m490
  m156 --> m490
  m157 --> m490
  m158 --> m490
  m159 --> m490
  m160 --> m490
  m161 --> m490
  m162 --> m490
  m163 --> m490
  m164 --> m490
  m165 --> m490
  m166 --> m490
  m167 --> m490
  m168 --> m490
  m169 --> m490
  m171 --> m490
  m172 --> m490
  m173 --> m490
  m174 --> m490
  m175 --> m490
  m176 --> m490
  m178 --> m490
  m179 --> m490
  m180 --> m490
  m181 --> m490
  m182 --> m490
  m183 --> m490
  m184 --> m490
  m185 --> m490
  m186 --> m490
  m187 --> m490
  m188 --> m490
  m190 --> m490
  m191 --> m490
  m192 --> m490
  m193 --> m490
  m194 --> m490
  m195 --> m490
  m196 --> m490
  m197 --> m490
  m198 --> m490
  m200 --> m490
  m201 --> m490
  m202 --> m490
  m203 --> m490
  m204 --> m490
  m205 --> m490
  m207 --> m490
  m209 --> m490
  m211 --> m490
  m212 --> m490
  m213 --> m490
  m214 --> m490
  m215 --> m490
  m216 --> m490
  m217 --> m490
  m218 --> m490
  m219 --> m490
  m220 --> m490
  m221 --> m490
  m222 --> m490
  m223 --> m490
  m224 --> m490
  m225 --> m490
  m226 --> m490
  m227 --> m490
  m228 --> m490
  m229 --> m490
  m230 --> m490
  m231 --> m490
  m233 --> m490
  m237 --> m490
  m238 --> m490
  m239 --> m490
  m240 --> m490
  m241 --> m490
  m242 --> m490
  m243 --> m490
  m244 --> m490
  m245 --> m490
  m246 --> m490
  m247 --> m490
  m248 --> m490
  m250 --> m490
  m251 --> m490
  m252 --> m490
  m253 --> m490
  m254 --> m490
  m255 --> m490
  m257 --> m490
  m258 --> m490
  m259 --> m490
  m260 --> m490
  m261 --> m490
  m262 --> m490
  m263 --> m490
  m264 --> m490
  m265 --> m490
  m266 --> m490
  m267 --> m490
  m268 --> m490
  m269 --> m490
  m270 --> m490
  m271 --> m490
  m272 --> m490
  m273 --> m490
  m274 --> m490
  m275 --> m490
  m276 --> m490
  m277 --> m490
  m278 --> m490
  m279 --> m490
  m280 --> m490
  m281 --> m490
  m283 --> m490
  m284 --> m490
  m285 --> m490
  m286 --> m490
  m287 --> m490
  m288 --> m490
  m289 --> m490
  m290 --> m490
  m291 --> m490
  m292 --> m490
  m293 --> m490
  m294 --> m490
  m295 --> m490
  m296 --> m490
  m297 --> m490
  m298 --> m490
  m299 --> m490
  m301 --> m490
  m302 --> m490
  m303 --> m490
  m304 --> m490
  m305 --> m490
  m306 --> m490
  m307 --> m490
  m308 --> m490
  m309 --> m490
  m310 --> m490
  m312 --> m490
  m313 --> m490
  m314 --> m490
  m315 --> m490
  m316 --> m490
  m317 --> m490
  m318 --> m490
  m319 --> m490
  m320 --> m490
  m321 --> m490
  m322 --> m490
  m323 --> m490
  m324 --> m490
  m325 --> m490
  m326 --> m490
  m327 --> m490
  m328 --> m490
  m329 --> m490
  m330 --> m490
  m331 --> m490
  m332 --> m490
  m333 --> m490
  m334 --> m490
  m335 --> m490
  m336 --> m490
  m337 --> m490
  m338 --> m490
  m339 --> m490
  m340 --> m490
  m341 --> m490
  m342 --> m490
  m343 --> m490
  m344 --> m490
  m345 --> m490
  m346 --> m490
  m347 --> m490
  m348 --> m490
  m349 --> m490
  m350 --> m490
  m351 --> m490
  m352 --> m490
  m353 --> m490
  m354 --> m490
  m355 --> m490
  m356 --> m490
  m357 --> m490
  m358 --> m490
  m359 --> m490
  m360 --> m490
  m361 --> m490
  m362 --> m490
  m363 --> m490
  m364 --> m490
  m365 --> m490
  m366 --> m490
  m367 --> m490
  m368 --> m490
  m369 --> m490
  m370 --> m490
  m371 --> m490
  m372 --> m490
  m373 --> m490
  m374 --> m490
  m375 --> m490
  m376 --> m490
  m377 --> m490
  m378 --> m490
  m379 --> m490
  m380 --> m490
  m381 --> m490
  m382 --> m490
  m383 --> m490
  m384 --> m490
  m385 --> m490
  m386 --> m490
  m387 --> m490
  m388 --> m490
  m389 --> m490
  m390 --> m490
  m391 --> m490
  m392 --> m490
  m393 --> m490
  m394 --> m490
  m395 --> m490
  m396 --> m490
  m397 --> m490
  m398 --> m490
  m400 --> m490
  m401 --> m490
  m402 --> m490
  m403 --> m490
  m404 --> m490
  m405 --> m490
  m406 --> m490
  m407 --> m490
  m408 --> m490
  m409 --> m490
  m410 --> m490
  m413 --> m490
  m414 --> m490
  m415 --> m490
  m416 --> m490
  m417 --> m490
  m418 --> m490
  m419 --> m490
  m420 --> m490
  m421 --> m490
  m422 --> m490
  m423 --> m490
  m424 --> m490
  m425 --> m490
  m426 --> m490
  m427 --> m490
  m428 --> m490
  m429 --> m490
  m430 --> m490
  m431 --> m490
  m432 --> m490
  m433 --> m490
  m434 --> m490
  m435 --> m490
  m436 --> m490
  m437 --> m490
  m438 --> m490
  m439 --> m490
  m440 --> m490
  m441 --> m490
  m442 --> m490
  m443 --> m490
  m444 --> m490
  m445 --> m490
  m446 --> m490
  m447 --> m490
  m448 --> m490
  m449 --> m490
  m450 --> m490
  m451 --> m490
  m452 --> m490
  m453 --> m490
  m454 --> m490
  m455 --> m490
  m456 --> m490
  m457 --> m490
  m458 --> m490
  m459 --> m490
  m460 --> m490
  m461 --> m490
  m462 --> m490
  m463 --> m490
  m464 --> m490
  m465 --> m490
  m466 --> m490
  m137 --> m490
  m138 --> m490
  m467 --> m490
  m468 --> m490
  m471 --> m490
  m16 --> m491
  m472 --> m491
  m25 --> m491
  m469 --> m491
  m42 --> m491
  m16 --> m492
  m17 --> m492
  m473 --> m492
  m469 --> m492
  m16 --> m493
  m17 --> m493
  m474 --> m493
  m469 --> m493
  m16 --> m494
  m475 --> m494
  m469 --> m494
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
  m16 --> m506
  m487 --> m506
  m16 --> m507
  m488 --> m507
  m16 --> m508
  m489 --> m508
  m490 --> m509
  m491 --> m509
  m492 --> m509
  m493 --> m509
  m494 --> m509
  m508 --> m509
  m495 --> m509
  m496 --> m509
  m497 --> m509
  m498 --> m509
  m499 --> m509
  m500 --> m509
  m501 --> m509
  m502 --> m509
  m503 --> m509
  m504 --> m509
  m505 --> m509
  m506 --> m509
  m507 --> m509
  m22 --> m510
  m21 --> m510
  m469 --> m510
  m26 --> m510
  m472 --> m510
  m473 --> m510
  m474 --> m510
  m475 --> m510
  m31 --> m510
  m468 --> m510
  m46 --> m510
  m47 --> m510
  m49 --> m510
  m53 --> m510
  m61 --> m510
  m63 --> m510
  m98 --> m510
  m101 --> m510
  m102 --> m510
  m103 --> m510
  m104 --> m510
  m105 --> m510
  m108 --> m510
  m109 --> m510
  m110 --> m510
  m111 --> m510
  m112 --> m510
  m113 --> m510
  m114 --> m510
  m115 --> m510
  m116 --> m510
  m118 --> m510
  m120 --> m510
  m121 --> m510
  m122 --> m510
  m123 --> m510
  m124 --> m510
  m125 --> m510
  m126 --> m510
  m127 --> m510
  m128 --> m510
  m129 --> m510
  m130 --> m510
  m131 --> m510
  m132 --> m510
  m133 --> m510
  m134 --> m510
  m135 --> m510
  m136 --> m510
  m137 --> m510
  m138 --> m510
  m139 --> m510
  m140 --> m510
  m141 --> m510
  m143 --> m510
  m144 --> m510
  m145 --> m510
  m146 --> m510
  m147 --> m510
  m148 --> m510
  m149 --> m510
  m150 --> m510
  m151 --> m510
  m152 --> m510
  m153 --> m510
  m154 --> m510
  m155 --> m510
  m156 --> m510
  m157 --> m510
  m158 --> m510
  m159 --> m510
  m160 --> m510
  m161 --> m510
  m162 --> m510
  m163 --> m510
  m164 --> m510
  m165 --> m510
  m166 --> m510
  m167 --> m510
  m168 --> m510
  m169 --> m510
  m171 --> m510
  m172 --> m510
  m173 --> m510
  m174 --> m510
  m175 --> m510
  m176 --> m510
  m178 --> m510
  m179 --> m510
  m180 --> m510
  m181 --> m510
  m182 --> m510
  m183 --> m510
  m184 --> m510
  m185 --> m510
  m186 --> m510
  m187 --> m510
  m188 --> m510
  m190 --> m510
  m191 --> m510
  m192 --> m510
  m193 --> m510
  m194 --> m510
  m195 --> m510
  m196 --> m510
  m197 --> m510
  m198 --> m510
  m200 --> m510
  m201 --> m510
  m202 --> m510
  m203 --> m510
  m204 --> m510
  m205 --> m510
  m207 --> m510
  m209 --> m510
  m211 --> m510
  m212 --> m510
  m213 --> m510
  m214 --> m510
  m215 --> m510
  m216 --> m510
  m217 --> m510
  m218 --> m510
  m219 --> m510
  m220 --> m510
  m221 --> m510
  m222 --> m510
  m223 --> m510
  m224 --> m510
  m225 --> m510
  m226 --> m510
  m227 --> m510
  m228 --> m510
  m229 --> m510
  m230 --> m510
  m231 --> m510
  m233 --> m510
  m237 --> m510
  m238 --> m510
  m239 --> m510
  m240 --> m510
  m241 --> m510
  m242 --> m510
  m243 --> m510
  m244 --> m510
  m245 --> m510
  m246 --> m510
  m247 --> m510
  m248 --> m510
  m250 --> m510
  m251 --> m510
  m252 --> m510
  m253 --> m510
  m254 --> m510
  m255 --> m510
  m257 --> m510
  m258 --> m510
  m259 --> m510
  m260 --> m510
  m261 --> m510
  m262 --> m510
  m263 --> m510
  m264 --> m510
  m265 --> m510
  m266 --> m510
  m267 --> m510
  m268 --> m510
  m269 --> m510
  m270 --> m510
  m271 --> m510
  m272 --> m510
  m273 --> m510
  m274 --> m510
  m275 --> m510
  m276 --> m510
  m277 --> m510
  m278 --> m510
  m279 --> m510
  m280 --> m510
  m281 --> m510
  m283 --> m510
  m284 --> m510
  m285 --> m510
  m286 --> m510
  m287 --> m510
  m288 --> m510
  m289 --> m510
  m290 --> m510
  m291 --> m510
  m292 --> m510
  m293 --> m510
  m294 --> m510
  m295 --> m510
  m296 --> m510
  m297 --> m510
  m298 --> m510
  m299 --> m510
  m301 --> m510
  m302 --> m510
  m303 --> m510
  m304 --> m510
  m305 --> m510
  m306 --> m510
  m307 --> m510
  m308 --> m510
  m309 --> m510
  m310 --> m510
  m312 --> m510
  m313 --> m510
  m314 --> m510
  m315 --> m510
  m316 --> m510
  m317 --> m510
  m318 --> m510
  m319 --> m510
  m320 --> m510
  m321 --> m510
  m322 --> m510
  m323 --> m510
  m324 --> m510
  m325 --> m510
  m326 --> m510
  m327 --> m510
  m328 --> m510
  m329 --> m510
  m330 --> m510
  m331 --> m510
  m332 --> m510
  m333 --> m510
  m334 --> m510
  m335 --> m510
  m336 --> m510
  m337 --> m510
  m338 --> m510
  m339 --> m510
  m340 --> m510
  m341 --> m510
  m342 --> m510
  m343 --> m510
  m344 --> m510
  m345 --> m510
  m346 --> m510
  m347 --> m510
  m348 --> m510
  m349 --> m510
  m350 --> m510
  m351 --> m510
  m352 --> m510
  m353 --> m510
  m354 --> m510
  m355 --> m510
  m356 --> m510
  m357 --> m510
  m358 --> m510
  m359 --> m510
  m360 --> m510
  m361 --> m510
  m362 --> m510
  m363 --> m510
  m364 --> m510
  m365 --> m510
  m366 --> m510
  m367 --> m510
  m368 --> m510
  m369 --> m510
  m370 --> m510
  m371 --> m510
  m372 --> m510
  m373 --> m510
  m374 --> m510
  m375 --> m510
  m376 --> m510
  m377 --> m510
  m378 --> m510
  m379 --> m510
  m380 --> m510
  m381 --> m510
  m382 --> m510
  m383 --> m510
  m384 --> m510
  m385 --> m510
  m386 --> m510
  m387 --> m510
  m388 --> m510
  m389 --> m510
  m390 --> m510
  m391 --> m510
  m392 --> m510
  m393 --> m510
  m394 --> m510
  m395 --> m510
  m396 --> m510
  m397 --> m510
  m398 --> m510
  m400 --> m510
  m401 --> m510
  m402 --> m510
  m403 --> m510
  m404 --> m510
  m405 --> m510
  m406 --> m510
  m407 --> m510
  m408 --> m510
  m409 --> m510
  m410 --> m510
  m413 --> m510
  m414 --> m510
  m415 --> m510
  m416 --> m510
  m417 --> m510
  m418 --> m510
  m419 --> m510
  m420 --> m510
  m421 --> m510
  m422 --> m510
  m423 --> m510
  m424 --> m510
  m425 --> m510
  m426 --> m510
  m427 --> m510
  m428 --> m510
  m429 --> m510
  m430 --> m510
  m431 --> m510
  m432 --> m510
  m433 --> m510
  m434 --> m510
  m435 --> m510
  m436 --> m510
  m437 --> m510
  m438 --> m510
  m439 --> m510
  m440 --> m510
  m441 --> m510
  m442 --> m510
  m443 --> m510
  m444 --> m510
  m445 --> m510
  m446 --> m510
  m447 --> m510
  m448 --> m510
  m449 --> m510
  m450 --> m510
  m451 --> m510
  m452 --> m510
  m453 --> m510
  m454 --> m510
  m455 --> m510
  m456 --> m510
  m457 --> m510
  m458 --> m510
  m459 --> m510
  m460 --> m510
  m461 --> m510
  m462 --> m510
  m463 --> m510
  m464 --> m510
  m465 --> m510
  m466 --> m510
  m467 --> m510
  m484 --> m510
  m66 --> m510
  m92 --> m510
  m93 --> m510
  m489 --> m510
  m476 --> m510
  m477 --> m510
  m479 --> m510
  m18 --> m511
  m20 --> m511
  m509 --> m511
  m510 --> m511
```
