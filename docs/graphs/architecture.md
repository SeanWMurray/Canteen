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
    m494["ITA.S3.CorporateYear"]
    m495["ITA.S50.BadDebtPersonalUse"]
    m496["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m497["Lemmas.SuperficialLoss"]
    m498["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m499["Transactions.SpouseRepurchase"]
    m500["Transactions.SiblingAndLateRepurchase"]
    m501["Transactions.TfsaContribution"]
    m502["Transactions.HoldcoRepurchase"]
    m503["Transactions.Crystallization"]
    m504["Transactions.SaleThroughHoldco"]
    m505["Transactions.PostMortemPipeline"]
    m506["Transactions.EstateFreeze"]
    m507["Transactions.DonatingShares"]
    m508["Transactions.InvestmentIncomeIntegration"]
    m509["Transactions.EligibleDesignation"]
    m510["Transactions.CrystallizationMinimumTax"]
    m511["Transactions.DebtSwap"]
    m512["Transactions.AttendantCare"]
    m513["Transactions.PensionSplit"]
    m514["Transactions.SalaryOrDividend"]
    m515["Transactions.SupportArrears"]
    m516["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m517["Blueprints.SuperficialLoss"]
    m518["Blueprints.SpouseRepurchase"]
    m519["Blueprints.SiblingAndLateRepurchase"]
    m520["Blueprints.TfsaContribution"]
    m521["Blueprints.HoldcoRepurchase"]
    m522["Blueprints.Crystallization"]
    m523["Blueprints.SaleThroughHoldco"]
    m524["Blueprints.PostMortemPipeline"]
    m525["Blueprints.EstateFreeze"]
    m526["Blueprints.DonatingShares"]
    m527["Blueprints.InvestmentIncomeIntegration"]
    m528["Blueprints.EligibleDesignation"]
    m529["Blueprints.CrystallizationMinimumTax"]
    m530["Blueprints.DebtSwap"]
    m531["Blueprints.AttendantCare"]
    m532["Blueprints.PensionSplit"]
    m533["Blueprints.SalaryOrDividend"]
    m534["Blueprints.SupportArrears"]
    m535["Blueprints.SisterCompanyRepurchase"]
    m536["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m537["Graphs.All"]
  end
  subgraph Root["Root"]
    m538["Canteen"]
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
  m43 --> m494
  m44 --> m494
  m56 --> m494
  m106 --> m494
  m97 --> m494
  m107 --> m494
  m99 --> m494
  m59 --> m494
  m12 --> m495
  m10 --> m495
  m2 --> m495
  m23 --> m496
  m23 --> m497
  m37 --> m498
  m24 --> m499
  m497 --> m499
  m27 --> m499
  m28 --> m499
  m24 --> m500
  m28 --> m500
  m497 --> m500
  m36 --> m501
  m28 --> m501
  m36 --> m502
  m27 --> m502
  m29 --> m502
  m51 --> m503
  m52 --> m503
  m55 --> m503
  m27 --> m503
  m56 --> m504
  m59 --> m504
  m47 --> m505
  m51 --> m505
  m55 --> m505
  m60 --> m506
  m95 --> m506
  m100 --> m507
  m91 --> m508
  m97 --> m508
  m91 --> m509
  m99 --> m509
  m100 --> m510
  m100 --> m511
  m27 --> m511
  m100 --> m512
  m100 --> m513
  m100 --> m514
  m96 --> m514
  m100 --> m515
  m37 --> m516
  m29 --> m516
  m16 --> m517
  m497 --> m517
  m26 --> m517
  m27 --> m517
  m28 --> m517
  m31 --> m517
  m46 --> m517
  m47 --> m517
  m49 --> m517
  m53 --> m517
  m58 --> m517
  m60 --> m517
  m61 --> m517
  m62 --> m517
  m63 --> m517
  m64 --> m517
  m66 --> m517
  m67 --> m517
  m92 --> m517
  m93 --> m517
  m94 --> m517
  m95 --> m517
  m98 --> m517
  m100 --> m517
  m101 --> m517
  m102 --> m517
  m103 --> m517
  m104 --> m517
  m105 --> m517
  m108 --> m517
  m109 --> m517
  m110 --> m517
  m111 --> m517
  m112 --> m517
  m113 --> m517
  m114 --> m517
  m115 --> m517
  m116 --> m517
  m118 --> m517
  m120 --> m517
  m121 --> m517
  m122 --> m517
  m123 --> m517
  m124 --> m517
  m125 --> m517
  m126 --> m517
  m127 --> m517
  m128 --> m517
  m129 --> m517
  m130 --> m517
  m131 --> m517
  m132 --> m517
  m133 --> m517
  m134 --> m517
  m135 --> m517
  m136 --> m517
  m139 --> m517
  m140 --> m517
  m141 --> m517
  m143 --> m517
  m144 --> m517
  m145 --> m517
  m146 --> m517
  m147 --> m517
  m148 --> m517
  m149 --> m517
  m150 --> m517
  m151 --> m517
  m152 --> m517
  m153 --> m517
  m154 --> m517
  m155 --> m517
  m156 --> m517
  m157 --> m517
  m158 --> m517
  m159 --> m517
  m160 --> m517
  m161 --> m517
  m162 --> m517
  m163 --> m517
  m164 --> m517
  m165 --> m517
  m166 --> m517
  m167 --> m517
  m168 --> m517
  m169 --> m517
  m171 --> m517
  m172 --> m517
  m173 --> m517
  m174 --> m517
  m175 --> m517
  m176 --> m517
  m178 --> m517
  m179 --> m517
  m180 --> m517
  m181 --> m517
  m182 --> m517
  m183 --> m517
  m184 --> m517
  m185 --> m517
  m186 --> m517
  m187 --> m517
  m188 --> m517
  m190 --> m517
  m191 --> m517
  m192 --> m517
  m193 --> m517
  m194 --> m517
  m195 --> m517
  m196 --> m517
  m197 --> m517
  m198 --> m517
  m200 --> m517
  m201 --> m517
  m202 --> m517
  m203 --> m517
  m204 --> m517
  m205 --> m517
  m207 --> m517
  m209 --> m517
  m211 --> m517
  m212 --> m517
  m213 --> m517
  m214 --> m517
  m215 --> m517
  m216 --> m517
  m217 --> m517
  m218 --> m517
  m219 --> m517
  m220 --> m517
  m221 --> m517
  m222 --> m517
  m223 --> m517
  m224 --> m517
  m225 --> m517
  m226 --> m517
  m227 --> m517
  m228 --> m517
  m229 --> m517
  m230 --> m517
  m231 --> m517
  m233 --> m517
  m237 --> m517
  m238 --> m517
  m239 --> m517
  m240 --> m517
  m241 --> m517
  m242 --> m517
  m243 --> m517
  m244 --> m517
  m245 --> m517
  m246 --> m517
  m247 --> m517
  m248 --> m517
  m250 --> m517
  m251 --> m517
  m252 --> m517
  m253 --> m517
  m254 --> m517
  m255 --> m517
  m257 --> m517
  m258 --> m517
  m259 --> m517
  m260 --> m517
  m261 --> m517
  m262 --> m517
  m263 --> m517
  m264 --> m517
  m265 --> m517
  m266 --> m517
  m267 --> m517
  m268 --> m517
  m269 --> m517
  m270 --> m517
  m271 --> m517
  m272 --> m517
  m273 --> m517
  m274 --> m517
  m275 --> m517
  m276 --> m517
  m277 --> m517
  m278 --> m517
  m279 --> m517
  m280 --> m517
  m281 --> m517
  m283 --> m517
  m284 --> m517
  m285 --> m517
  m286 --> m517
  m287 --> m517
  m288 --> m517
  m289 --> m517
  m290 --> m517
  m291 --> m517
  m292 --> m517
  m293 --> m517
  m294 --> m517
  m295 --> m517
  m296 --> m517
  m297 --> m517
  m298 --> m517
  m299 --> m517
  m301 --> m517
  m302 --> m517
  m303 --> m517
  m304 --> m517
  m305 --> m517
  m306 --> m517
  m307 --> m517
  m308 --> m517
  m309 --> m517
  m310 --> m517
  m312 --> m517
  m313 --> m517
  m314 --> m517
  m315 --> m517
  m316 --> m517
  m317 --> m517
  m318 --> m517
  m319 --> m517
  m320 --> m517
  m321 --> m517
  m322 --> m517
  m323 --> m517
  m324 --> m517
  m325 --> m517
  m326 --> m517
  m327 --> m517
  m328 --> m517
  m329 --> m517
  m330 --> m517
  m331 --> m517
  m332 --> m517
  m333 --> m517
  m334 --> m517
  m335 --> m517
  m336 --> m517
  m337 --> m517
  m338 --> m517
  m339 --> m517
  m340 --> m517
  m341 --> m517
  m342 --> m517
  m343 --> m517
  m344 --> m517
  m345 --> m517
  m346 --> m517
  m347 --> m517
  m348 --> m517
  m349 --> m517
  m350 --> m517
  m351 --> m517
  m352 --> m517
  m353 --> m517
  m354 --> m517
  m355 --> m517
  m356 --> m517
  m357 --> m517
  m358 --> m517
  m359 --> m517
  m360 --> m517
  m361 --> m517
  m362 --> m517
  m363 --> m517
  m364 --> m517
  m365 --> m517
  m366 --> m517
  m367 --> m517
  m368 --> m517
  m369 --> m517
  m370 --> m517
  m371 --> m517
  m372 --> m517
  m373 --> m517
  m374 --> m517
  m375 --> m517
  m376 --> m517
  m377 --> m517
  m378 --> m517
  m379 --> m517
  m380 --> m517
  m381 --> m517
  m382 --> m517
  m383 --> m517
  m384 --> m517
  m385 --> m517
  m386 --> m517
  m387 --> m517
  m388 --> m517
  m389 --> m517
  m390 --> m517
  m391 --> m517
  m392 --> m517
  m393 --> m517
  m394 --> m517
  m395 --> m517
  m396 --> m517
  m397 --> m517
  m398 --> m517
  m400 --> m517
  m401 --> m517
  m402 --> m517
  m403 --> m517
  m404 --> m517
  m405 --> m517
  m406 --> m517
  m407 --> m517
  m408 --> m517
  m409 --> m517
  m410 --> m517
  m413 --> m517
  m414 --> m517
  m415 --> m517
  m416 --> m517
  m417 --> m517
  m418 --> m517
  m419 --> m517
  m420 --> m517
  m421 --> m517
  m422 --> m517
  m423 --> m517
  m424 --> m517
  m425 --> m517
  m426 --> m517
  m427 --> m517
  m428 --> m517
  m429 --> m517
  m430 --> m517
  m431 --> m517
  m432 --> m517
  m433 --> m517
  m434 --> m517
  m435 --> m517
  m436 --> m517
  m437 --> m517
  m438 --> m517
  m439 --> m517
  m440 --> m517
  m441 --> m517
  m442 --> m517
  m443 --> m517
  m444 --> m517
  m445 --> m517
  m446 --> m517
  m447 --> m517
  m448 --> m517
  m449 --> m517
  m450 --> m517
  m451 --> m517
  m452 --> m517
  m453 --> m517
  m454 --> m517
  m455 --> m517
  m456 --> m517
  m457 --> m517
  m458 --> m517
  m459 --> m517
  m460 --> m517
  m461 --> m517
  m462 --> m517
  m463 --> m517
  m464 --> m517
  m465 --> m517
  m466 --> m517
  m467 --> m517
  m468 --> m517
  m469 --> m517
  m470 --> m517
  m471 --> m517
  m472 --> m517
  m473 --> m517
  m474 --> m517
  m475 --> m517
  m476 --> m517
  m477 --> m517
  m478 --> m517
  m479 --> m517
  m480 --> m517
  m481 --> m517
  m482 --> m517
  m483 --> m517
  m484 --> m517
  m485 --> m517
  m486 --> m517
  m487 --> m517
  m488 --> m517
  m489 --> m517
  m490 --> m517
  m491 --> m517
  m492 --> m517
  m493 --> m517
  m137 --> m517
  m138 --> m517
  m494 --> m517
  m495 --> m517
  m498 --> m517
  m16 --> m518
  m499 --> m518
  m25 --> m518
  m496 --> m518
  m42 --> m518
  m16 --> m519
  m17 --> m519
  m500 --> m519
  m496 --> m519
  m16 --> m520
  m17 --> m520
  m501 --> m520
  m496 --> m520
  m16 --> m521
  m502 --> m521
  m496 --> m521
  m16 --> m522
  m503 --> m522
  m16 --> m523
  m504 --> m523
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
  m517 --> m536
  m518 --> m536
  m519 --> m536
  m520 --> m536
  m521 --> m536
  m535 --> m536
  m522 --> m536
  m523 --> m536
  m524 --> m536
  m525 --> m536
  m526 --> m536
  m527 --> m536
  m528 --> m536
  m529 --> m536
  m530 --> m536
  m531 --> m536
  m532 --> m536
  m533 --> m536
  m534 --> m536
  m22 --> m537
  m21 --> m537
  m496 --> m537
  m26 --> m537
  m499 --> m537
  m500 --> m537
  m501 --> m537
  m502 --> m537
  m31 --> m537
  m495 --> m537
  m46 --> m537
  m47 --> m537
  m49 --> m537
  m53 --> m537
  m61 --> m537
  m63 --> m537
  m98 --> m537
  m101 --> m537
  m102 --> m537
  m103 --> m537
  m104 --> m537
  m105 --> m537
  m108 --> m537
  m109 --> m537
  m110 --> m537
  m111 --> m537
  m112 --> m537
  m113 --> m537
  m114 --> m537
  m115 --> m537
  m116 --> m537
  m118 --> m537
  m120 --> m537
  m121 --> m537
  m122 --> m537
  m123 --> m537
  m124 --> m537
  m125 --> m537
  m126 --> m537
  m127 --> m537
  m128 --> m537
  m129 --> m537
  m130 --> m537
  m131 --> m537
  m132 --> m537
  m133 --> m537
  m134 --> m537
  m135 --> m537
  m136 --> m537
  m137 --> m537
  m138 --> m537
  m139 --> m537
  m140 --> m537
  m141 --> m537
  m143 --> m537
  m144 --> m537
  m145 --> m537
  m146 --> m537
  m147 --> m537
  m148 --> m537
  m149 --> m537
  m150 --> m537
  m151 --> m537
  m152 --> m537
  m153 --> m537
  m154 --> m537
  m155 --> m537
  m156 --> m537
  m157 --> m537
  m158 --> m537
  m159 --> m537
  m160 --> m537
  m161 --> m537
  m162 --> m537
  m163 --> m537
  m164 --> m537
  m165 --> m537
  m166 --> m537
  m167 --> m537
  m168 --> m537
  m169 --> m537
  m171 --> m537
  m172 --> m537
  m173 --> m537
  m174 --> m537
  m175 --> m537
  m176 --> m537
  m178 --> m537
  m179 --> m537
  m180 --> m537
  m181 --> m537
  m182 --> m537
  m183 --> m537
  m184 --> m537
  m185 --> m537
  m186 --> m537
  m187 --> m537
  m188 --> m537
  m190 --> m537
  m191 --> m537
  m192 --> m537
  m193 --> m537
  m194 --> m537
  m195 --> m537
  m196 --> m537
  m197 --> m537
  m198 --> m537
  m200 --> m537
  m201 --> m537
  m202 --> m537
  m203 --> m537
  m204 --> m537
  m205 --> m537
  m207 --> m537
  m209 --> m537
  m211 --> m537
  m212 --> m537
  m213 --> m537
  m214 --> m537
  m215 --> m537
  m216 --> m537
  m217 --> m537
  m218 --> m537
  m219 --> m537
  m220 --> m537
  m221 --> m537
  m222 --> m537
  m223 --> m537
  m224 --> m537
  m225 --> m537
  m226 --> m537
  m227 --> m537
  m228 --> m537
  m229 --> m537
  m230 --> m537
  m231 --> m537
  m233 --> m537
  m237 --> m537
  m238 --> m537
  m239 --> m537
  m240 --> m537
  m241 --> m537
  m242 --> m537
  m243 --> m537
  m244 --> m537
  m245 --> m537
  m246 --> m537
  m247 --> m537
  m248 --> m537
  m250 --> m537
  m251 --> m537
  m252 --> m537
  m253 --> m537
  m254 --> m537
  m255 --> m537
  m257 --> m537
  m258 --> m537
  m259 --> m537
  m260 --> m537
  m261 --> m537
  m262 --> m537
  m263 --> m537
  m264 --> m537
  m265 --> m537
  m266 --> m537
  m267 --> m537
  m268 --> m537
  m269 --> m537
  m270 --> m537
  m271 --> m537
  m272 --> m537
  m273 --> m537
  m274 --> m537
  m275 --> m537
  m276 --> m537
  m277 --> m537
  m278 --> m537
  m279 --> m537
  m280 --> m537
  m281 --> m537
  m283 --> m537
  m284 --> m537
  m285 --> m537
  m286 --> m537
  m287 --> m537
  m288 --> m537
  m289 --> m537
  m290 --> m537
  m291 --> m537
  m292 --> m537
  m293 --> m537
  m294 --> m537
  m295 --> m537
  m296 --> m537
  m297 --> m537
  m298 --> m537
  m299 --> m537
  m301 --> m537
  m302 --> m537
  m303 --> m537
  m304 --> m537
  m305 --> m537
  m306 --> m537
  m307 --> m537
  m308 --> m537
  m309 --> m537
  m310 --> m537
  m312 --> m537
  m313 --> m537
  m314 --> m537
  m315 --> m537
  m316 --> m537
  m317 --> m537
  m318 --> m537
  m319 --> m537
  m320 --> m537
  m321 --> m537
  m322 --> m537
  m323 --> m537
  m324 --> m537
  m325 --> m537
  m326 --> m537
  m327 --> m537
  m328 --> m537
  m329 --> m537
  m330 --> m537
  m331 --> m537
  m332 --> m537
  m333 --> m537
  m334 --> m537
  m335 --> m537
  m336 --> m537
  m337 --> m537
  m338 --> m537
  m339 --> m537
  m340 --> m537
  m341 --> m537
  m342 --> m537
  m343 --> m537
  m344 --> m537
  m345 --> m537
  m346 --> m537
  m347 --> m537
  m348 --> m537
  m349 --> m537
  m350 --> m537
  m351 --> m537
  m352 --> m537
  m353 --> m537
  m354 --> m537
  m355 --> m537
  m356 --> m537
  m357 --> m537
  m358 --> m537
  m359 --> m537
  m360 --> m537
  m361 --> m537
  m362 --> m537
  m363 --> m537
  m364 --> m537
  m365 --> m537
  m366 --> m537
  m367 --> m537
  m368 --> m537
  m369 --> m537
  m370 --> m537
  m371 --> m537
  m372 --> m537
  m373 --> m537
  m374 --> m537
  m375 --> m537
  m376 --> m537
  m377 --> m537
  m378 --> m537
  m379 --> m537
  m380 --> m537
  m381 --> m537
  m382 --> m537
  m383 --> m537
  m384 --> m537
  m385 --> m537
  m386 --> m537
  m387 --> m537
  m388 --> m537
  m389 --> m537
  m390 --> m537
  m391 --> m537
  m392 --> m537
  m393 --> m537
  m394 --> m537
  m395 --> m537
  m396 --> m537
  m397 --> m537
  m398 --> m537
  m400 --> m537
  m401 --> m537
  m402 --> m537
  m403 --> m537
  m404 --> m537
  m405 --> m537
  m406 --> m537
  m407 --> m537
  m408 --> m537
  m409 --> m537
  m410 --> m537
  m413 --> m537
  m414 --> m537
  m415 --> m537
  m416 --> m537
  m417 --> m537
  m418 --> m537
  m419 --> m537
  m420 --> m537
  m421 --> m537
  m422 --> m537
  m423 --> m537
  m424 --> m537
  m425 --> m537
  m426 --> m537
  m427 --> m537
  m428 --> m537
  m429 --> m537
  m430 --> m537
  m431 --> m537
  m432 --> m537
  m433 --> m537
  m434 --> m537
  m435 --> m537
  m436 --> m537
  m437 --> m537
  m438 --> m537
  m439 --> m537
  m440 --> m537
  m441 --> m537
  m442 --> m537
  m443 --> m537
  m444 --> m537
  m445 --> m537
  m446 --> m537
  m447 --> m537
  m448 --> m537
  m449 --> m537
  m450 --> m537
  m451 --> m537
  m452 --> m537
  m453 --> m537
  m454 --> m537
  m455 --> m537
  m456 --> m537
  m457 --> m537
  m458 --> m537
  m459 --> m537
  m460 --> m537
  m461 --> m537
  m462 --> m537
  m463 --> m537
  m464 --> m537
  m465 --> m537
  m466 --> m537
  m467 --> m537
  m468 --> m537
  m469 --> m537
  m470 --> m537
  m471 --> m537
  m472 --> m537
  m473 --> m537
  m474 --> m537
  m475 --> m537
  m476 --> m537
  m477 --> m537
  m478 --> m537
  m479 --> m537
  m480 --> m537
  m481 --> m537
  m482 --> m537
  m483 --> m537
  m484 --> m537
  m485 --> m537
  m486 --> m537
  m487 --> m537
  m488 --> m537
  m489 --> m537
  m490 --> m537
  m491 --> m537
  m492 --> m537
  m493 --> m537
  m494 --> m537
  m511 --> m537
  m66 --> m537
  m92 --> m537
  m93 --> m537
  m516 --> m537
  m503 --> m537
  m504 --> m537
  m506 --> m537
  m18 --> m538
  m20 --> m538
  m536 --> m538
  m537 --> m538
```
