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
    m570["ITA.S3.CorporateYear"]
    m571["ITA.S50.BadDebtPersonalUse"]
    m572["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m573["Lemmas.SuperficialLoss"]
    m574["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m575["Transactions.SpouseRepurchase"]
    m576["Transactions.SiblingAndLateRepurchase"]
    m577["Transactions.TfsaContribution"]
    m578["Transactions.HoldcoRepurchase"]
    m579["Transactions.Crystallization"]
    m580["Transactions.SaleThroughHoldco"]
    m581["Transactions.PostMortemPipeline"]
    m582["Transactions.EstateFreeze"]
    m583["Transactions.FamilyTrustFreeze"]
    m584["Transactions.DonatingShares"]
    m585["Transactions.InvestmentIncomeIntegration"]
    m586["Transactions.EligibleDesignation"]
    m587["Transactions.CrystallizationMinimumTax"]
    m588["Transactions.DebtSwap"]
    m589["Transactions.AttendantCare"]
    m590["Transactions.PensionSplit"]
    m591["Transactions.SalaryOrDividend"]
    m592["Transactions.SupportArrears"]
    m593["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m594["Blueprints.SuperficialLoss"]
    m595["Blueprints.SpouseRepurchase"]
    m596["Blueprints.SiblingAndLateRepurchase"]
    m597["Blueprints.TfsaContribution"]
    m598["Blueprints.HoldcoRepurchase"]
    m599["Blueprints.Crystallization"]
    m600["Blueprints.SaleThroughHoldco"]
    m601["Blueprints.PostMortemPipeline"]
    m602["Blueprints.EstateFreeze"]
    m603["Blueprints.FamilyTrustFreeze"]
    m604["Blueprints.DonatingShares"]
    m605["Blueprints.InvestmentIncomeIntegration"]
    m606["Blueprints.EligibleDesignation"]
    m607["Blueprints.CrystallizationMinimumTax"]
    m608["Blueprints.DebtSwap"]
    m609["Blueprints.AttendantCare"]
    m610["Blueprints.PensionSplit"]
    m611["Blueprints.SalaryOrDividend"]
    m612["Blueprints.SupportArrears"]
    m613["Blueprints.SisterCompanyRepurchase"]
    m614["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m615["Graphs.All"]
  end
  subgraph Root["Root"]
    m616["Canteen"]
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
  m43 --> m570
  m44 --> m570
  m56 --> m570
  m106 --> m570
  m97 --> m570
  m107 --> m570
  m99 --> m570
  m59 --> m570
  m12 --> m571
  m10 --> m571
  m2 --> m571
  m23 --> m572
  m23 --> m573
  m37 --> m574
  m24 --> m575
  m573 --> m575
  m27 --> m575
  m28 --> m575
  m24 --> m576
  m28 --> m576
  m573 --> m576
  m36 --> m577
  m28 --> m577
  m36 --> m578
  m27 --> m578
  m29 --> m578
  m51 --> m579
  m52 --> m579
  m55 --> m579
  m27 --> m579
  m56 --> m580
  m59 --> m580
  m47 --> m581
  m51 --> m581
  m55 --> m581
  m60 --> m582
  m95 --> m582
  m60 --> m583
  m95 --> m583
  m122 --> m583
  m124 --> m583
  m125 --> m583
  m527 --> m583
  m100 --> m583
  m47 --> m583
  m100 --> m584
  m91 --> m585
  m97 --> m585
  m91 --> m586
  m99 --> m586
  m100 --> m587
  m100 --> m588
  m27 --> m588
  m100 --> m589
  m100 --> m590
  m100 --> m591
  m96 --> m591
  m100 --> m592
  m37 --> m593
  m29 --> m593
  m16 --> m594
  m573 --> m594
  m26 --> m594
  m27 --> m594
  m28 --> m594
  m31 --> m594
  m46 --> m594
  m47 --> m594
  m49 --> m594
  m53 --> m594
  m58 --> m594
  m60 --> m594
  m61 --> m594
  m62 --> m594
  m63 --> m594
  m64 --> m594
  m66 --> m594
  m67 --> m594
  m92 --> m594
  m93 --> m594
  m94 --> m594
  m95 --> m594
  m98 --> m594
  m100 --> m594
  m101 --> m594
  m102 --> m594
  m103 --> m594
  m104 --> m594
  m105 --> m594
  m108 --> m594
  m109 --> m594
  m110 --> m594
  m111 --> m594
  m112 --> m594
  m113 --> m594
  m114 --> m594
  m115 --> m594
  m118 --> m594
  m120 --> m594
  m121 --> m594
  m122 --> m594
  m123 --> m594
  m124 --> m594
  m125 --> m594
  m126 --> m594
  m127 --> m594
  m128 --> m594
  m131 --> m594
  m132 --> m594
  m133 --> m594
  m134 --> m594
  m136 --> m594
  m139 --> m594
  m140 --> m594
  m141 --> m594
  m143 --> m594
  m144 --> m594
  m145 --> m594
  m146 --> m594
  m147 --> m594
  m148 --> m594
  m149 --> m594
  m150 --> m594
  m151 --> m594
  m152 --> m594
  m153 --> m594
  m155 --> m594
  m156 --> m594
  m157 --> m594
  m158 --> m594
  m159 --> m594
  m160 --> m594
  m161 --> m594
  m162 --> m594
  m163 --> m594
  m164 --> m594
  m165 --> m594
  m166 --> m594
  m167 --> m594
  m168 --> m594
  m169 --> m594
  m171 --> m594
  m172 --> m594
  m173 --> m594
  m174 --> m594
  m175 --> m594
  m176 --> m594
  m178 --> m594
  m179 --> m594
  m180 --> m594
  m182 --> m594
  m183 --> m594
  m184 --> m594
  m185 --> m594
  m186 --> m594
  m187 --> m594
  m188 --> m594
  m190 --> m594
  m191 --> m594
  m192 --> m594
  m193 --> m594
  m194 --> m594
  m195 --> m594
  m196 --> m594
  m197 --> m594
  m198 --> m594
  m200 --> m594
  m203 --> m594
  m204 --> m594
  m205 --> m594
  m209 --> m594
  m212 --> m594
  m213 --> m594
  m214 --> m594
  m215 --> m594
  m216 --> m594
  m217 --> m594
  m218 --> m594
  m219 --> m594
  m220 --> m594
  m221 --> m594
  m222 --> m594
  m223 --> m594
  m224 --> m594
  m225 --> m594
  m226 --> m594
  m227 --> m594
  m228 --> m594
  m229 --> m594
  m230 --> m594
  m231 --> m594
  m233 --> m594
  m237 --> m594
  m238 --> m594
  m240 --> m594
  m241 --> m594
  m242 --> m594
  m243 --> m594
  m245 --> m594
  m246 --> m594
  m247 --> m594
  m248 --> m594
  m250 --> m594
  m251 --> m594
  m252 --> m594
  m253 --> m594
  m255 --> m594
  m257 --> m594
  m258 --> m594
  m260 --> m594
  m262 --> m594
  m263 --> m594
  m266 --> m594
  m267 --> m594
  m268 --> m594
  m269 --> m594
  m270 --> m594
  m271 --> m594
  m272 --> m594
  m273 --> m594
  m277 --> m594
  m278 --> m594
  m279 --> m594
  m280 --> m594
  m281 --> m594
  m283 --> m594
  m284 --> m594
  m285 --> m594
  m286 --> m594
  m287 --> m594
  m288 --> m594
  m289 --> m594
  m290 --> m594
  m291 --> m594
  m292 --> m594
  m293 --> m594
  m294 --> m594
  m295 --> m594
  m296 --> m594
  m297 --> m594
  m298 --> m594
  m299 --> m594
  m301 --> m594
  m302 --> m594
  m303 --> m594
  m304 --> m594
  m305 --> m594
  m306 --> m594
  m307 --> m594
  m308 --> m594
  m309 --> m594
  m310 --> m594
  m312 --> m594
  m313 --> m594
  m314 --> m594
  m316 --> m594
  m317 --> m594
  m318 --> m594
  m319 --> m594
  m320 --> m594
  m321 --> m594
  m322 --> m594
  m323 --> m594
  m324 --> m594
  m326 --> m594
  m327 --> m594
  m328 --> m594
  m329 --> m594
  m330 --> m594
  m331 --> m594
  m332 --> m594
  m333 --> m594
  m334 --> m594
  m335 --> m594
  m336 --> m594
  m337 --> m594
  m338 --> m594
  m340 --> m594
  m341 --> m594
  m342 --> m594
  m343 --> m594
  m344 --> m594
  m345 --> m594
  m346 --> m594
  m347 --> m594
  m348 --> m594
  m349 --> m594
  m350 --> m594
  m351 --> m594
  m352 --> m594
  m353 --> m594
  m354 --> m594
  m355 --> m594
  m356 --> m594
  m357 --> m594
  m358 --> m594
  m359 --> m594
  m360 --> m594
  m361 --> m594
  m362 --> m594
  m363 --> m594
  m364 --> m594
  m365 --> m594
  m366 --> m594
  m367 --> m594
  m368 --> m594
  m369 --> m594
  m370 --> m594
  m371 --> m594
  m372 --> m594
  m374 --> m594
  m375 --> m594
  m376 --> m594
  m377 --> m594
  m378 --> m594
  m379 --> m594
  m380 --> m594
  m381 --> m594
  m382 --> m594
  m383 --> m594
  m384 --> m594
  m385 --> m594
  m386 --> m594
  m387 --> m594
  m388 --> m594
  m389 --> m594
  m390 --> m594
  m391 --> m594
  m392 --> m594
  m393 --> m594
  m394 --> m594
  m395 --> m594
  m396 --> m594
  m397 --> m594
  m398 --> m594
  m400 --> m594
  m401 --> m594
  m402 --> m594
  m403 --> m594
  m404 --> m594
  m405 --> m594
  m406 --> m594
  m407 --> m594
  m409 --> m594
  m410 --> m594
  m413 --> m594
  m414 --> m594
  m415 --> m594
  m416 --> m594
  m417 --> m594
  m418 --> m594
  m419 --> m594
  m420 --> m594
  m421 --> m594
  m422 --> m594
  m423 --> m594
  m424 --> m594
  m425 --> m594
  m426 --> m594
  m427 --> m594
  m428 --> m594
  m429 --> m594
  m430 --> m594
  m431 --> m594
  m432 --> m594
  m433 --> m594
  m434 --> m594
  m435 --> m594
  m436 --> m594
  m437 --> m594
  m438 --> m594
  m439 --> m594
  m440 --> m594
  m441 --> m594
  m442 --> m594
  m443 --> m594
  m444 --> m594
  m445 --> m594
  m446 --> m594
  m447 --> m594
  m448 --> m594
  m449 --> m594
  m450 --> m594
  m451 --> m594
  m452 --> m594
  m453 --> m594
  m454 --> m594
  m455 --> m594
  m456 --> m594
  m457 --> m594
  m459 --> m594
  m460 --> m594
  m461 --> m594
  m462 --> m594
  m464 --> m594
  m465 --> m594
  m466 --> m594
  m467 --> m594
  m468 --> m594
  m469 --> m594
  m470 --> m594
  m471 --> m594
  m472 --> m594
  m473 --> m594
  m474 --> m594
  m475 --> m594
  m476 --> m594
  m477 --> m594
  m478 --> m594
  m479 --> m594
  m480 --> m594
  m481 --> m594
  m482 --> m594
  m483 --> m594
  m484 --> m594
  m485 --> m594
  m486 --> m594
  m487 --> m594
  m488 --> m594
  m489 --> m594
  m490 --> m594
  m491 --> m594
  m492 --> m594
  m493 --> m594
  m494 --> m594
  m495 --> m594
  m496 --> m594
  m497 --> m594
  m498 --> m594
  m499 --> m594
  m500 --> m594
  m501 --> m594
  m502 --> m594
  m503 --> m594
  m504 --> m594
  m505 --> m594
  m506 --> m594
  m507 --> m594
  m508 --> m594
  m509 --> m594
  m510 --> m594
  m511 --> m594
  m512 --> m594
  m513 --> m594
  m514 --> m594
  m515 --> m594
  m517 --> m594
  m519 --> m594
  m520 --> m594
  m521 --> m594
  m522 --> m594
  m523 --> m594
  m524 --> m594
  m525 --> m594
  m528 --> m594
  m529 --> m594
  m530 --> m594
  m531 --> m594
  m532 --> m594
  m533 --> m594
  m534 --> m594
  m535 --> m594
  m536 --> m594
  m537 --> m594
  m538 --> m594
  m539 --> m594
  m540 --> m594
  m541 --> m594
  m542 --> m594
  m543 --> m594
  m544 --> m594
  m545 --> m594
  m546 --> m594
  m547 --> m594
  m548 --> m594
  m549 --> m594
  m550 --> m594
  m551 --> m594
  m552 --> m594
  m553 --> m594
  m554 --> m594
  m555 --> m594
  m556 --> m594
  m557 --> m594
  m558 --> m594
  m559 --> m594
  m560 --> m594
  m561 --> m594
  m562 --> m594
  m563 --> m594
  m564 --> m594
  m565 --> m594
  m566 --> m594
  m567 --> m594
  m568 --> m594
  m569 --> m594
  m527 --> m594
  m137 --> m594
  m138 --> m594
  m570 --> m594
  m571 --> m594
  m574 --> m594
  m16 --> m595
  m575 --> m595
  m25 --> m595
  m572 --> m595
  m42 --> m595
  m16 --> m596
  m17 --> m596
  m576 --> m596
  m572 --> m596
  m16 --> m597
  m17 --> m597
  m577 --> m597
  m572 --> m597
  m16 --> m598
  m578 --> m598
  m572 --> m598
  m16 --> m599
  m579 --> m599
  m16 --> m600
  m580 --> m600
  m16 --> m601
  m581 --> m601
  m16 --> m602
  m582 --> m602
  m16 --> m603
  m583 --> m603
  m16 --> m604
  m584 --> m604
  m16 --> m605
  m585 --> m605
  m16 --> m606
  m586 --> m606
  m16 --> m607
  m587 --> m607
  m16 --> m608
  m588 --> m608
  m16 --> m609
  m589 --> m609
  m16 --> m610
  m590 --> m610
  m16 --> m611
  m591 --> m611
  m16 --> m612
  m592 --> m612
  m16 --> m613
  m593 --> m613
  m594 --> m614
  m595 --> m614
  m596 --> m614
  m597 --> m614
  m598 --> m614
  m613 --> m614
  m599 --> m614
  m600 --> m614
  m601 --> m614
  m602 --> m614
  m603 --> m614
  m604 --> m614
  m605 --> m614
  m606 --> m614
  m607 --> m614
  m608 --> m614
  m609 --> m614
  m610 --> m614
  m611 --> m614
  m612 --> m614
  m22 --> m615
  m21 --> m615
  m572 --> m615
  m26 --> m615
  m575 --> m615
  m576 --> m615
  m577 --> m615
  m578 --> m615
  m31 --> m615
  m571 --> m615
  m46 --> m615
  m49 --> m615
  m53 --> m615
  m61 --> m615
  m63 --> m615
  m98 --> m615
  m101 --> m615
  m102 --> m615
  m103 --> m615
  m104 --> m615
  m105 --> m615
  m108 --> m615
  m109 --> m615
  m110 --> m615
  m111 --> m615
  m112 --> m615
  m113 --> m615
  m114 --> m615
  m115 --> m615
  m118 --> m615
  m120 --> m615
  m121 --> m615
  m123 --> m615
  m126 --> m615
  m127 --> m615
  m128 --> m615
  m131 --> m615
  m132 --> m615
  m133 --> m615
  m134 --> m615
  m136 --> m615
  m137 --> m615
  m138 --> m615
  m139 --> m615
  m140 --> m615
  m141 --> m615
  m143 --> m615
  m144 --> m615
  m145 --> m615
  m146 --> m615
  m147 --> m615
  m148 --> m615
  m149 --> m615
  m150 --> m615
  m151 --> m615
  m152 --> m615
  m153 --> m615
  m155 --> m615
  m156 --> m615
  m157 --> m615
  m158 --> m615
  m159 --> m615
  m160 --> m615
  m161 --> m615
  m162 --> m615
  m163 --> m615
  m164 --> m615
  m165 --> m615
  m166 --> m615
  m167 --> m615
  m168 --> m615
  m169 --> m615
  m171 --> m615
  m172 --> m615
  m173 --> m615
  m174 --> m615
  m175 --> m615
  m176 --> m615
  m178 --> m615
  m179 --> m615
  m180 --> m615
  m182 --> m615
  m183 --> m615
  m184 --> m615
  m185 --> m615
  m186 --> m615
  m187 --> m615
  m188 --> m615
  m190 --> m615
  m191 --> m615
  m192 --> m615
  m193 --> m615
  m194 --> m615
  m195 --> m615
  m196 --> m615
  m197 --> m615
  m198 --> m615
  m200 --> m615
  m203 --> m615
  m204 --> m615
  m205 --> m615
  m209 --> m615
  m212 --> m615
  m213 --> m615
  m214 --> m615
  m215 --> m615
  m216 --> m615
  m217 --> m615
  m218 --> m615
  m219 --> m615
  m220 --> m615
  m221 --> m615
  m222 --> m615
  m223 --> m615
  m224 --> m615
  m225 --> m615
  m226 --> m615
  m227 --> m615
  m228 --> m615
  m229 --> m615
  m230 --> m615
  m231 --> m615
  m233 --> m615
  m237 --> m615
  m238 --> m615
  m240 --> m615
  m241 --> m615
  m242 --> m615
  m243 --> m615
  m245 --> m615
  m246 --> m615
  m247 --> m615
  m248 --> m615
  m250 --> m615
  m251 --> m615
  m252 --> m615
  m253 --> m615
  m255 --> m615
  m257 --> m615
  m258 --> m615
  m260 --> m615
  m262 --> m615
  m263 --> m615
  m266 --> m615
  m267 --> m615
  m268 --> m615
  m269 --> m615
  m270 --> m615
  m271 --> m615
  m272 --> m615
  m273 --> m615
  m277 --> m615
  m278 --> m615
  m279 --> m615
  m280 --> m615
  m281 --> m615
  m283 --> m615
  m284 --> m615
  m285 --> m615
  m286 --> m615
  m287 --> m615
  m288 --> m615
  m289 --> m615
  m290 --> m615
  m291 --> m615
  m292 --> m615
  m293 --> m615
  m294 --> m615
  m295 --> m615
  m296 --> m615
  m297 --> m615
  m298 --> m615
  m299 --> m615
  m301 --> m615
  m302 --> m615
  m303 --> m615
  m304 --> m615
  m305 --> m615
  m306 --> m615
  m307 --> m615
  m308 --> m615
  m309 --> m615
  m310 --> m615
  m312 --> m615
  m313 --> m615
  m314 --> m615
  m316 --> m615
  m317 --> m615
  m318 --> m615
  m319 --> m615
  m320 --> m615
  m321 --> m615
  m322 --> m615
  m323 --> m615
  m324 --> m615
  m326 --> m615
  m327 --> m615
  m328 --> m615
  m329 --> m615
  m330 --> m615
  m331 --> m615
  m332 --> m615
  m333 --> m615
  m334 --> m615
  m335 --> m615
  m336 --> m615
  m337 --> m615
  m338 --> m615
  m340 --> m615
  m341 --> m615
  m342 --> m615
  m343 --> m615
  m344 --> m615
  m345 --> m615
  m346 --> m615
  m347 --> m615
  m348 --> m615
  m349 --> m615
  m350 --> m615
  m351 --> m615
  m352 --> m615
  m353 --> m615
  m354 --> m615
  m355 --> m615
  m356 --> m615
  m357 --> m615
  m358 --> m615
  m359 --> m615
  m360 --> m615
  m361 --> m615
  m362 --> m615
  m363 --> m615
  m364 --> m615
  m365 --> m615
  m366 --> m615
  m367 --> m615
  m368 --> m615
  m369 --> m615
  m370 --> m615
  m371 --> m615
  m372 --> m615
  m374 --> m615
  m375 --> m615
  m376 --> m615
  m377 --> m615
  m378 --> m615
  m379 --> m615
  m380 --> m615
  m381 --> m615
  m382 --> m615
  m383 --> m615
  m384 --> m615
  m385 --> m615
  m386 --> m615
  m387 --> m615
  m388 --> m615
  m389 --> m615
  m390 --> m615
  m391 --> m615
  m392 --> m615
  m393 --> m615
  m394 --> m615
  m395 --> m615
  m396 --> m615
  m397 --> m615
  m398 --> m615
  m400 --> m615
  m401 --> m615
  m402 --> m615
  m403 --> m615
  m404 --> m615
  m405 --> m615
  m406 --> m615
  m407 --> m615
  m409 --> m615
  m410 --> m615
  m413 --> m615
  m414 --> m615
  m415 --> m615
  m416 --> m615
  m417 --> m615
  m418 --> m615
  m419 --> m615
  m420 --> m615
  m421 --> m615
  m422 --> m615
  m423 --> m615
  m424 --> m615
  m425 --> m615
  m426 --> m615
  m427 --> m615
  m428 --> m615
  m429 --> m615
  m430 --> m615
  m431 --> m615
  m432 --> m615
  m433 --> m615
  m434 --> m615
  m435 --> m615
  m436 --> m615
  m437 --> m615
  m438 --> m615
  m439 --> m615
  m440 --> m615
  m441 --> m615
  m442 --> m615
  m443 --> m615
  m444 --> m615
  m445 --> m615
  m446 --> m615
  m447 --> m615
  m448 --> m615
  m449 --> m615
  m450 --> m615
  m451 --> m615
  m452 --> m615
  m453 --> m615
  m454 --> m615
  m455 --> m615
  m456 --> m615
  m457 --> m615
  m459 --> m615
  m460 --> m615
  m461 --> m615
  m462 --> m615
  m464 --> m615
  m465 --> m615
  m466 --> m615
  m467 --> m615
  m468 --> m615
  m469 --> m615
  m470 --> m615
  m471 --> m615
  m472 --> m615
  m473 --> m615
  m474 --> m615
  m475 --> m615
  m476 --> m615
  m477 --> m615
  m478 --> m615
  m479 --> m615
  m480 --> m615
  m481 --> m615
  m482 --> m615
  m483 --> m615
  m484 --> m615
  m485 --> m615
  m486 --> m615
  m487 --> m615
  m488 --> m615
  m489 --> m615
  m490 --> m615
  m491 --> m615
  m492 --> m615
  m493 --> m615
  m494 --> m615
  m495 --> m615
  m496 --> m615
  m497 --> m615
  m498 --> m615
  m499 --> m615
  m500 --> m615
  m501 --> m615
  m502 --> m615
  m503 --> m615
  m504 --> m615
  m505 --> m615
  m506 --> m615
  m507 --> m615
  m508 --> m615
  m509 --> m615
  m510 --> m615
  m511 --> m615
  m512 --> m615
  m513 --> m615
  m514 --> m615
  m515 --> m615
  m517 --> m615
  m519 --> m615
  m520 --> m615
  m521 --> m615
  m522 --> m615
  m523 --> m615
  m524 --> m615
  m525 --> m615
  m528 --> m615
  m529 --> m615
  m530 --> m615
  m531 --> m615
  m532 --> m615
  m533 --> m615
  m534 --> m615
  m535 --> m615
  m536 --> m615
  m537 --> m615
  m538 --> m615
  m539 --> m615
  m540 --> m615
  m541 --> m615
  m542 --> m615
  m543 --> m615
  m544 --> m615
  m545 --> m615
  m546 --> m615
  m547 --> m615
  m548 --> m615
  m549 --> m615
  m550 --> m615
  m551 --> m615
  m552 --> m615
  m553 --> m615
  m554 --> m615
  m555 --> m615
  m556 --> m615
  m557 --> m615
  m558 --> m615
  m559 --> m615
  m560 --> m615
  m561 --> m615
  m562 --> m615
  m563 --> m615
  m564 --> m615
  m565 --> m615
  m566 --> m615
  m567 --> m615
  m568 --> m615
  m569 --> m615
  m570 --> m615
  m588 --> m615
  m66 --> m615
  m92 --> m615
  m93 --> m615
  m593 --> m615
  m579 --> m615
  m580 --> m615
  m582 --> m615
  m583 --> m615
  m18 --> m616
  m20 --> m616
  m614 --> m616
  m615 --> m616
```
