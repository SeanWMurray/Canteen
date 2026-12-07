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
    m453["ITA.S3.CorporateYear"]
    m454["ITA.S50.BadDebtPersonalUse"]
    m455["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m456["Lemmas.SuperficialLoss"]
    m457["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m458["Transactions.SpouseRepurchase"]
    m459["Transactions.SiblingAndLateRepurchase"]
    m460["Transactions.TfsaContribution"]
    m461["Transactions.HoldcoRepurchase"]
    m462["Transactions.Crystallization"]
    m463["Transactions.SaleThroughHoldco"]
    m464["Transactions.PostMortemPipeline"]
    m465["Transactions.EstateFreeze"]
    m466["Transactions.DonatingShares"]
    m467["Transactions.InvestmentIncomeIntegration"]
    m468["Transactions.EligibleDesignation"]
    m469["Transactions.CrystallizationMinimumTax"]
    m470["Transactions.DebtSwap"]
    m471["Transactions.AttendantCare"]
    m472["Transactions.PensionSplit"]
    m473["Transactions.SalaryOrDividend"]
    m474["Transactions.SupportArrears"]
    m475["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m476["Blueprints.SuperficialLoss"]
    m477["Blueprints.SpouseRepurchase"]
    m478["Blueprints.SiblingAndLateRepurchase"]
    m479["Blueprints.TfsaContribution"]
    m480["Blueprints.HoldcoRepurchase"]
    m481["Blueprints.Crystallization"]
    m482["Blueprints.SaleThroughHoldco"]
    m483["Blueprints.PostMortemPipeline"]
    m484["Blueprints.EstateFreeze"]
    m485["Blueprints.DonatingShares"]
    m486["Blueprints.InvestmentIncomeIntegration"]
    m487["Blueprints.EligibleDesignation"]
    m488["Blueprints.CrystallizationMinimumTax"]
    m489["Blueprints.DebtSwap"]
    m490["Blueprints.AttendantCare"]
    m491["Blueprints.PensionSplit"]
    m492["Blueprints.SalaryOrDividend"]
    m493["Blueprints.SupportArrears"]
    m494["Blueprints.SisterCompanyRepurchase"]
    m495["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m496["Graphs.All"]
  end
  subgraph Root["Root"]
    m497["Canteen"]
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
  m43 --> m453
  m44 --> m453
  m56 --> m453
  m106 --> m453
  m97 --> m453
  m107 --> m453
  m99 --> m453
  m59 --> m453
  m12 --> m454
  m10 --> m454
  m2 --> m454
  m23 --> m455
  m23 --> m456
  m37 --> m457
  m24 --> m458
  m456 --> m458
  m27 --> m458
  m28 --> m458
  m24 --> m459
  m28 --> m459
  m456 --> m459
  m36 --> m460
  m28 --> m460
  m36 --> m461
  m27 --> m461
  m29 --> m461
  m51 --> m462
  m52 --> m462
  m55 --> m462
  m27 --> m462
  m56 --> m463
  m59 --> m463
  m47 --> m464
  m51 --> m464
  m55 --> m464
  m60 --> m465
  m95 --> m465
  m100 --> m466
  m91 --> m467
  m97 --> m467
  m91 --> m468
  m99 --> m468
  m100 --> m469
  m100 --> m470
  m27 --> m470
  m100 --> m471
  m100 --> m472
  m100 --> m473
  m96 --> m473
  m100 --> m474
  m37 --> m475
  m29 --> m475
  m16 --> m476
  m456 --> m476
  m26 --> m476
  m27 --> m476
  m28 --> m476
  m31 --> m476
  m46 --> m476
  m47 --> m476
  m49 --> m476
  m53 --> m476
  m58 --> m476
  m60 --> m476
  m61 --> m476
  m62 --> m476
  m63 --> m476
  m64 --> m476
  m66 --> m476
  m67 --> m476
  m92 --> m476
  m93 --> m476
  m94 --> m476
  m95 --> m476
  m98 --> m476
  m100 --> m476
  m101 --> m476
  m102 --> m476
  m103 --> m476
  m104 --> m476
  m105 --> m476
  m108 --> m476
  m109 --> m476
  m110 --> m476
  m111 --> m476
  m112 --> m476
  m113 --> m476
  m114 --> m476
  m115 --> m476
  m116 --> m476
  m118 --> m476
  m120 --> m476
  m121 --> m476
  m122 --> m476
  m123 --> m476
  m124 --> m476
  m125 --> m476
  m126 --> m476
  m127 --> m476
  m128 --> m476
  m129 --> m476
  m130 --> m476
  m131 --> m476
  m132 --> m476
  m133 --> m476
  m134 --> m476
  m135 --> m476
  m136 --> m476
  m139 --> m476
  m140 --> m476
  m141 --> m476
  m143 --> m476
  m144 --> m476
  m145 --> m476
  m146 --> m476
  m147 --> m476
  m148 --> m476
  m149 --> m476
  m150 --> m476
  m151 --> m476
  m152 --> m476
  m153 --> m476
  m154 --> m476
  m155 --> m476
  m156 --> m476
  m157 --> m476
  m158 --> m476
  m159 --> m476
  m160 --> m476
  m161 --> m476
  m162 --> m476
  m163 --> m476
  m164 --> m476
  m165 --> m476
  m166 --> m476
  m167 --> m476
  m168 --> m476
  m169 --> m476
  m171 --> m476
  m172 --> m476
  m173 --> m476
  m174 --> m476
  m175 --> m476
  m176 --> m476
  m178 --> m476
  m179 --> m476
  m180 --> m476
  m181 --> m476
  m182 --> m476
  m183 --> m476
  m184 --> m476
  m185 --> m476
  m186 --> m476
  m187 --> m476
  m188 --> m476
  m190 --> m476
  m191 --> m476
  m192 --> m476
  m193 --> m476
  m194 --> m476
  m195 --> m476
  m196 --> m476
  m197 --> m476
  m198 --> m476
  m200 --> m476
  m201 --> m476
  m202 --> m476
  m203 --> m476
  m204 --> m476
  m205 --> m476
  m207 --> m476
  m209 --> m476
  m211 --> m476
  m212 --> m476
  m213 --> m476
  m214 --> m476
  m215 --> m476
  m216 --> m476
  m217 --> m476
  m218 --> m476
  m219 --> m476
  m220 --> m476
  m221 --> m476
  m222 --> m476
  m223 --> m476
  m224 --> m476
  m225 --> m476
  m226 --> m476
  m227 --> m476
  m228 --> m476
  m229 --> m476
  m230 --> m476
  m231 --> m476
  m233 --> m476
  m237 --> m476
  m238 --> m476
  m239 --> m476
  m240 --> m476
  m241 --> m476
  m242 --> m476
  m243 --> m476
  m244 --> m476
  m245 --> m476
  m246 --> m476
  m247 --> m476
  m248 --> m476
  m250 --> m476
  m251 --> m476
  m252 --> m476
  m253 --> m476
  m254 --> m476
  m255 --> m476
  m257 --> m476
  m258 --> m476
  m259 --> m476
  m260 --> m476
  m261 --> m476
  m262 --> m476
  m263 --> m476
  m264 --> m476
  m265 --> m476
  m266 --> m476
  m267 --> m476
  m268 --> m476
  m269 --> m476
  m270 --> m476
  m271 --> m476
  m272 --> m476
  m273 --> m476
  m274 --> m476
  m275 --> m476
  m276 --> m476
  m277 --> m476
  m278 --> m476
  m279 --> m476
  m280 --> m476
  m281 --> m476
  m283 --> m476
  m284 --> m476
  m285 --> m476
  m286 --> m476
  m287 --> m476
  m288 --> m476
  m289 --> m476
  m290 --> m476
  m291 --> m476
  m292 --> m476
  m293 --> m476
  m294 --> m476
  m295 --> m476
  m296 --> m476
  m297 --> m476
  m298 --> m476
  m299 --> m476
  m301 --> m476
  m302 --> m476
  m303 --> m476
  m304 --> m476
  m305 --> m476
  m306 --> m476
  m307 --> m476
  m308 --> m476
  m309 --> m476
  m310 --> m476
  m312 --> m476
  m313 --> m476
  m314 --> m476
  m315 --> m476
  m316 --> m476
  m317 --> m476
  m318 --> m476
  m319 --> m476
  m320 --> m476
  m321 --> m476
  m322 --> m476
  m323 --> m476
  m324 --> m476
  m325 --> m476
  m326 --> m476
  m327 --> m476
  m328 --> m476
  m329 --> m476
  m330 --> m476
  m331 --> m476
  m332 --> m476
  m333 --> m476
  m334 --> m476
  m335 --> m476
  m336 --> m476
  m337 --> m476
  m338 --> m476
  m339 --> m476
  m340 --> m476
  m341 --> m476
  m342 --> m476
  m343 --> m476
  m344 --> m476
  m345 --> m476
  m346 --> m476
  m347 --> m476
  m348 --> m476
  m349 --> m476
  m350 --> m476
  m351 --> m476
  m352 --> m476
  m353 --> m476
  m354 --> m476
  m355 --> m476
  m356 --> m476
  m357 --> m476
  m358 --> m476
  m359 --> m476
  m360 --> m476
  m361 --> m476
  m362 --> m476
  m363 --> m476
  m364 --> m476
  m365 --> m476
  m366 --> m476
  m367 --> m476
  m368 --> m476
  m369 --> m476
  m370 --> m476
  m371 --> m476
  m372 --> m476
  m373 --> m476
  m374 --> m476
  m375 --> m476
  m376 --> m476
  m377 --> m476
  m378 --> m476
  m379 --> m476
  m380 --> m476
  m381 --> m476
  m382 --> m476
  m383 --> m476
  m384 --> m476
  m385 --> m476
  m386 --> m476
  m387 --> m476
  m388 --> m476
  m389 --> m476
  m390 --> m476
  m391 --> m476
  m392 --> m476
  m393 --> m476
  m394 --> m476
  m395 --> m476
  m396 --> m476
  m397 --> m476
  m398 --> m476
  m400 --> m476
  m401 --> m476
  m402 --> m476
  m403 --> m476
  m404 --> m476
  m405 --> m476
  m406 --> m476
  m407 --> m476
  m408 --> m476
  m409 --> m476
  m410 --> m476
  m413 --> m476
  m414 --> m476
  m415 --> m476
  m416 --> m476
  m417 --> m476
  m418 --> m476
  m419 --> m476
  m420 --> m476
  m421 --> m476
  m422 --> m476
  m423 --> m476
  m424 --> m476
  m425 --> m476
  m426 --> m476
  m427 --> m476
  m428 --> m476
  m429 --> m476
  m430 --> m476
  m431 --> m476
  m432 --> m476
  m433 --> m476
  m434 --> m476
  m435 --> m476
  m436 --> m476
  m437 --> m476
  m438 --> m476
  m439 --> m476
  m440 --> m476
  m441 --> m476
  m442 --> m476
  m443 --> m476
  m444 --> m476
  m445 --> m476
  m446 --> m476
  m447 --> m476
  m448 --> m476
  m449 --> m476
  m450 --> m476
  m451 --> m476
  m452 --> m476
  m137 --> m476
  m138 --> m476
  m453 --> m476
  m454 --> m476
  m457 --> m476
  m16 --> m477
  m458 --> m477
  m25 --> m477
  m455 --> m477
  m42 --> m477
  m16 --> m478
  m17 --> m478
  m459 --> m478
  m455 --> m478
  m16 --> m479
  m17 --> m479
  m460 --> m479
  m455 --> m479
  m16 --> m480
  m461 --> m480
  m455 --> m480
  m16 --> m481
  m462 --> m481
  m16 --> m482
  m463 --> m482
  m16 --> m483
  m464 --> m483
  m16 --> m484
  m465 --> m484
  m16 --> m485
  m466 --> m485
  m16 --> m486
  m467 --> m486
  m16 --> m487
  m468 --> m487
  m16 --> m488
  m469 --> m488
  m16 --> m489
  m470 --> m489
  m16 --> m490
  m471 --> m490
  m16 --> m491
  m472 --> m491
  m16 --> m492
  m473 --> m492
  m16 --> m493
  m474 --> m493
  m16 --> m494
  m475 --> m494
  m476 --> m495
  m477 --> m495
  m478 --> m495
  m479 --> m495
  m480 --> m495
  m494 --> m495
  m481 --> m495
  m482 --> m495
  m483 --> m495
  m484 --> m495
  m485 --> m495
  m486 --> m495
  m487 --> m495
  m488 --> m495
  m489 --> m495
  m490 --> m495
  m491 --> m495
  m492 --> m495
  m493 --> m495
  m22 --> m496
  m21 --> m496
  m455 --> m496
  m26 --> m496
  m458 --> m496
  m459 --> m496
  m460 --> m496
  m461 --> m496
  m31 --> m496
  m454 --> m496
  m46 --> m496
  m47 --> m496
  m49 --> m496
  m53 --> m496
  m61 --> m496
  m63 --> m496
  m98 --> m496
  m101 --> m496
  m102 --> m496
  m103 --> m496
  m104 --> m496
  m105 --> m496
  m108 --> m496
  m109 --> m496
  m110 --> m496
  m111 --> m496
  m112 --> m496
  m113 --> m496
  m114 --> m496
  m115 --> m496
  m116 --> m496
  m118 --> m496
  m120 --> m496
  m121 --> m496
  m122 --> m496
  m123 --> m496
  m124 --> m496
  m125 --> m496
  m126 --> m496
  m127 --> m496
  m128 --> m496
  m129 --> m496
  m130 --> m496
  m131 --> m496
  m132 --> m496
  m133 --> m496
  m134 --> m496
  m135 --> m496
  m136 --> m496
  m137 --> m496
  m138 --> m496
  m139 --> m496
  m140 --> m496
  m141 --> m496
  m143 --> m496
  m144 --> m496
  m145 --> m496
  m146 --> m496
  m147 --> m496
  m148 --> m496
  m149 --> m496
  m150 --> m496
  m151 --> m496
  m152 --> m496
  m153 --> m496
  m154 --> m496
  m155 --> m496
  m156 --> m496
  m157 --> m496
  m158 --> m496
  m159 --> m496
  m160 --> m496
  m161 --> m496
  m162 --> m496
  m163 --> m496
  m164 --> m496
  m165 --> m496
  m166 --> m496
  m167 --> m496
  m168 --> m496
  m169 --> m496
  m171 --> m496
  m172 --> m496
  m173 --> m496
  m174 --> m496
  m175 --> m496
  m176 --> m496
  m178 --> m496
  m179 --> m496
  m180 --> m496
  m181 --> m496
  m182 --> m496
  m183 --> m496
  m184 --> m496
  m185 --> m496
  m186 --> m496
  m187 --> m496
  m188 --> m496
  m190 --> m496
  m191 --> m496
  m192 --> m496
  m193 --> m496
  m194 --> m496
  m195 --> m496
  m196 --> m496
  m197 --> m496
  m198 --> m496
  m200 --> m496
  m201 --> m496
  m202 --> m496
  m203 --> m496
  m204 --> m496
  m205 --> m496
  m207 --> m496
  m209 --> m496
  m211 --> m496
  m212 --> m496
  m213 --> m496
  m214 --> m496
  m215 --> m496
  m216 --> m496
  m217 --> m496
  m218 --> m496
  m219 --> m496
  m220 --> m496
  m221 --> m496
  m222 --> m496
  m223 --> m496
  m224 --> m496
  m225 --> m496
  m226 --> m496
  m227 --> m496
  m228 --> m496
  m229 --> m496
  m230 --> m496
  m231 --> m496
  m233 --> m496
  m237 --> m496
  m238 --> m496
  m239 --> m496
  m240 --> m496
  m241 --> m496
  m242 --> m496
  m243 --> m496
  m244 --> m496
  m245 --> m496
  m246 --> m496
  m247 --> m496
  m248 --> m496
  m250 --> m496
  m251 --> m496
  m252 --> m496
  m253 --> m496
  m254 --> m496
  m255 --> m496
  m257 --> m496
  m258 --> m496
  m259 --> m496
  m260 --> m496
  m261 --> m496
  m262 --> m496
  m263 --> m496
  m264 --> m496
  m265 --> m496
  m266 --> m496
  m267 --> m496
  m268 --> m496
  m269 --> m496
  m270 --> m496
  m271 --> m496
  m272 --> m496
  m273 --> m496
  m274 --> m496
  m275 --> m496
  m276 --> m496
  m277 --> m496
  m278 --> m496
  m279 --> m496
  m280 --> m496
  m281 --> m496
  m283 --> m496
  m284 --> m496
  m285 --> m496
  m286 --> m496
  m287 --> m496
  m288 --> m496
  m289 --> m496
  m290 --> m496
  m291 --> m496
  m292 --> m496
  m293 --> m496
  m294 --> m496
  m295 --> m496
  m296 --> m496
  m297 --> m496
  m298 --> m496
  m299 --> m496
  m301 --> m496
  m302 --> m496
  m303 --> m496
  m304 --> m496
  m305 --> m496
  m306 --> m496
  m307 --> m496
  m308 --> m496
  m309 --> m496
  m310 --> m496
  m312 --> m496
  m313 --> m496
  m314 --> m496
  m315 --> m496
  m316 --> m496
  m317 --> m496
  m318 --> m496
  m319 --> m496
  m320 --> m496
  m321 --> m496
  m322 --> m496
  m323 --> m496
  m324 --> m496
  m325 --> m496
  m326 --> m496
  m327 --> m496
  m328 --> m496
  m329 --> m496
  m330 --> m496
  m331 --> m496
  m332 --> m496
  m333 --> m496
  m334 --> m496
  m335 --> m496
  m336 --> m496
  m337 --> m496
  m338 --> m496
  m339 --> m496
  m340 --> m496
  m341 --> m496
  m342 --> m496
  m343 --> m496
  m344 --> m496
  m345 --> m496
  m346 --> m496
  m347 --> m496
  m348 --> m496
  m349 --> m496
  m350 --> m496
  m351 --> m496
  m352 --> m496
  m353 --> m496
  m354 --> m496
  m355 --> m496
  m356 --> m496
  m357 --> m496
  m358 --> m496
  m359 --> m496
  m360 --> m496
  m361 --> m496
  m362 --> m496
  m363 --> m496
  m364 --> m496
  m365 --> m496
  m366 --> m496
  m367 --> m496
  m368 --> m496
  m369 --> m496
  m370 --> m496
  m371 --> m496
  m372 --> m496
  m373 --> m496
  m374 --> m496
  m375 --> m496
  m376 --> m496
  m377 --> m496
  m378 --> m496
  m379 --> m496
  m380 --> m496
  m381 --> m496
  m382 --> m496
  m383 --> m496
  m384 --> m496
  m385 --> m496
  m386 --> m496
  m387 --> m496
  m388 --> m496
  m389 --> m496
  m390 --> m496
  m391 --> m496
  m392 --> m496
  m393 --> m496
  m394 --> m496
  m395 --> m496
  m396 --> m496
  m397 --> m496
  m398 --> m496
  m400 --> m496
  m401 --> m496
  m402 --> m496
  m403 --> m496
  m404 --> m496
  m405 --> m496
  m406 --> m496
  m407 --> m496
  m408 --> m496
  m409 --> m496
  m410 --> m496
  m413 --> m496
  m414 --> m496
  m415 --> m496
  m416 --> m496
  m417 --> m496
  m418 --> m496
  m419 --> m496
  m420 --> m496
  m421 --> m496
  m422 --> m496
  m423 --> m496
  m424 --> m496
  m425 --> m496
  m426 --> m496
  m427 --> m496
  m428 --> m496
  m429 --> m496
  m430 --> m496
  m431 --> m496
  m432 --> m496
  m433 --> m496
  m434 --> m496
  m435 --> m496
  m436 --> m496
  m437 --> m496
  m438 --> m496
  m439 --> m496
  m440 --> m496
  m441 --> m496
  m442 --> m496
  m443 --> m496
  m444 --> m496
  m445 --> m496
  m446 --> m496
  m447 --> m496
  m448 --> m496
  m449 --> m496
  m450 --> m496
  m451 --> m496
  m452 --> m496
  m453 --> m496
  m470 --> m496
  m66 --> m496
  m92 --> m496
  m93 --> m496
  m475 --> m496
  m462 --> m496
  m463 --> m496
  m465 --> m496
  m18 --> m497
  m20 --> m497
  m495 --> m497
  m496 --> m497
```
