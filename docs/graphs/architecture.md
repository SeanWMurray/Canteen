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
    m415["ITA.S3.CorporateYear"]
    m416["ITA.S50.BadDebtPersonalUse"]
    m417["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m418["Lemmas.SuperficialLoss"]
    m419["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m420["Transactions.SpouseRepurchase"]
    m421["Transactions.SiblingAndLateRepurchase"]
    m422["Transactions.TfsaContribution"]
    m423["Transactions.HoldcoRepurchase"]
    m424["Transactions.Crystallization"]
    m425["Transactions.SaleThroughHoldco"]
    m426["Transactions.PostMortemPipeline"]
    m427["Transactions.EstateFreeze"]
    m428["Transactions.DonatingShares"]
    m429["Transactions.InvestmentIncomeIntegration"]
    m430["Transactions.EligibleDesignation"]
    m431["Transactions.CrystallizationMinimumTax"]
    m432["Transactions.DebtSwap"]
    m433["Transactions.AttendantCare"]
    m434["Transactions.PensionSplit"]
    m435["Transactions.SalaryOrDividend"]
    m436["Transactions.SupportArrears"]
    m437["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m438["Blueprints.SuperficialLoss"]
    m439["Blueprints.SpouseRepurchase"]
    m440["Blueprints.SiblingAndLateRepurchase"]
    m441["Blueprints.TfsaContribution"]
    m442["Blueprints.HoldcoRepurchase"]
    m443["Blueprints.Crystallization"]
    m444["Blueprints.SaleThroughHoldco"]
    m445["Blueprints.PostMortemPipeline"]
    m446["Blueprints.EstateFreeze"]
    m447["Blueprints.DonatingShares"]
    m448["Blueprints.InvestmentIncomeIntegration"]
    m449["Blueprints.EligibleDesignation"]
    m450["Blueprints.CrystallizationMinimumTax"]
    m451["Blueprints.DebtSwap"]
    m452["Blueprints.AttendantCare"]
    m453["Blueprints.PensionSplit"]
    m454["Blueprints.SalaryOrDividend"]
    m455["Blueprints.SupportArrears"]
    m456["Blueprints.SisterCompanyRepurchase"]
    m457["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m458["Graphs.All"]
  end
  subgraph Root["Root"]
    m459["Canteen"]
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
  m43 --> m415
  m44 --> m415
  m56 --> m415
  m106 --> m415
  m97 --> m415
  m107 --> m415
  m99 --> m415
  m59 --> m415
  m12 --> m416
  m10 --> m416
  m2 --> m416
  m23 --> m417
  m23 --> m418
  m37 --> m419
  m24 --> m420
  m418 --> m420
  m27 --> m420
  m28 --> m420
  m24 --> m421
  m28 --> m421
  m418 --> m421
  m36 --> m422
  m28 --> m422
  m36 --> m423
  m27 --> m423
  m29 --> m423
  m51 --> m424
  m52 --> m424
  m55 --> m424
  m27 --> m424
  m56 --> m425
  m59 --> m425
  m47 --> m426
  m51 --> m426
  m55 --> m426
  m60 --> m427
  m95 --> m427
  m100 --> m428
  m91 --> m429
  m97 --> m429
  m91 --> m430
  m99 --> m430
  m100 --> m431
  m100 --> m432
  m27 --> m432
  m100 --> m433
  m100 --> m434
  m100 --> m435
  m96 --> m435
  m100 --> m436
  m37 --> m437
  m29 --> m437
  m16 --> m438
  m418 --> m438
  m26 --> m438
  m27 --> m438
  m28 --> m438
  m31 --> m438
  m46 --> m438
  m47 --> m438
  m49 --> m438
  m53 --> m438
  m58 --> m438
  m60 --> m438
  m61 --> m438
  m62 --> m438
  m63 --> m438
  m64 --> m438
  m66 --> m438
  m67 --> m438
  m92 --> m438
  m93 --> m438
  m94 --> m438
  m95 --> m438
  m98 --> m438
  m100 --> m438
  m101 --> m438
  m102 --> m438
  m103 --> m438
  m104 --> m438
  m105 --> m438
  m108 --> m438
  m109 --> m438
  m110 --> m438
  m111 --> m438
  m112 --> m438
  m113 --> m438
  m114 --> m438
  m115 --> m438
  m116 --> m438
  m118 --> m438
  m120 --> m438
  m121 --> m438
  m122 --> m438
  m123 --> m438
  m124 --> m438
  m125 --> m438
  m126 --> m438
  m127 --> m438
  m128 --> m438
  m129 --> m438
  m130 --> m438
  m131 --> m438
  m132 --> m438
  m133 --> m438
  m134 --> m438
  m135 --> m438
  m136 --> m438
  m139 --> m438
  m140 --> m438
  m141 --> m438
  m143 --> m438
  m144 --> m438
  m145 --> m438
  m146 --> m438
  m147 --> m438
  m148 --> m438
  m149 --> m438
  m150 --> m438
  m151 --> m438
  m152 --> m438
  m153 --> m438
  m154 --> m438
  m155 --> m438
  m156 --> m438
  m157 --> m438
  m158 --> m438
  m159 --> m438
  m160 --> m438
  m161 --> m438
  m162 --> m438
  m163 --> m438
  m164 --> m438
  m165 --> m438
  m166 --> m438
  m167 --> m438
  m168 --> m438
  m169 --> m438
  m171 --> m438
  m172 --> m438
  m173 --> m438
  m174 --> m438
  m175 --> m438
  m176 --> m438
  m178 --> m438
  m179 --> m438
  m180 --> m438
  m181 --> m438
  m182 --> m438
  m183 --> m438
  m184 --> m438
  m185 --> m438
  m186 --> m438
  m187 --> m438
  m188 --> m438
  m190 --> m438
  m191 --> m438
  m192 --> m438
  m193 --> m438
  m194 --> m438
  m195 --> m438
  m196 --> m438
  m197 --> m438
  m198 --> m438
  m200 --> m438
  m201 --> m438
  m202 --> m438
  m203 --> m438
  m204 --> m438
  m205 --> m438
  m207 --> m438
  m209 --> m438
  m211 --> m438
  m212 --> m438
  m213 --> m438
  m214 --> m438
  m215 --> m438
  m216 --> m438
  m217 --> m438
  m218 --> m438
  m219 --> m438
  m220 --> m438
  m221 --> m438
  m222 --> m438
  m223 --> m438
  m224 --> m438
  m225 --> m438
  m226 --> m438
  m227 --> m438
  m228 --> m438
  m229 --> m438
  m230 --> m438
  m231 --> m438
  m232 --> m438
  m233 --> m438
  m237 --> m438
  m238 --> m438
  m239 --> m438
  m240 --> m438
  m241 --> m438
  m242 --> m438
  m243 --> m438
  m244 --> m438
  m245 --> m438
  m246 --> m438
  m247 --> m438
  m248 --> m438
  m249 --> m438
  m250 --> m438
  m251 --> m438
  m252 --> m438
  m253 --> m438
  m254 --> m438
  m255 --> m438
  m257 --> m438
  m258 --> m438
  m259 --> m438
  m260 --> m438
  m261 --> m438
  m262 --> m438
  m263 --> m438
  m264 --> m438
  m265 --> m438
  m266 --> m438
  m267 --> m438
  m268 --> m438
  m269 --> m438
  m270 --> m438
  m271 --> m438
  m272 --> m438
  m273 --> m438
  m274 --> m438
  m275 --> m438
  m276 --> m438
  m277 --> m438
  m278 --> m438
  m279 --> m438
  m280 --> m438
  m281 --> m438
  m283 --> m438
  m284 --> m438
  m285 --> m438
  m286 --> m438
  m287 --> m438
  m288 --> m438
  m289 --> m438
  m290 --> m438
  m291 --> m438
  m292 --> m438
  m293 --> m438
  m294 --> m438
  m295 --> m438
  m296 --> m438
  m297 --> m438
  m298 --> m438
  m299 --> m438
  m301 --> m438
  m302 --> m438
  m303 --> m438
  m304 --> m438
  m305 --> m438
  m306 --> m438
  m307 --> m438
  m308 --> m438
  m309 --> m438
  m310 --> m438
  m312 --> m438
  m313 --> m438
  m314 --> m438
  m315 --> m438
  m316 --> m438
  m317 --> m438
  m318 --> m438
  m319 --> m438
  m320 --> m438
  m321 --> m438
  m322 --> m438
  m323 --> m438
  m324 --> m438
  m325 --> m438
  m326 --> m438
  m327 --> m438
  m328 --> m438
  m329 --> m438
  m330 --> m438
  m331 --> m438
  m332 --> m438
  m333 --> m438
  m334 --> m438
  m335 --> m438
  m336 --> m438
  m337 --> m438
  m338 --> m438
  m339 --> m438
  m340 --> m438
  m341 --> m438
  m342 --> m438
  m343 --> m438
  m344 --> m438
  m345 --> m438
  m346 --> m438
  m347 --> m438
  m348 --> m438
  m349 --> m438
  m350 --> m438
  m351 --> m438
  m352 --> m438
  m353 --> m438
  m354 --> m438
  m355 --> m438
  m356 --> m438
  m357 --> m438
  m358 --> m438
  m359 --> m438
  m360 --> m438
  m361 --> m438
  m362 --> m438
  m363 --> m438
  m364 --> m438
  m365 --> m438
  m366 --> m438
  m367 --> m438
  m368 --> m438
  m369 --> m438
  m370 --> m438
  m371 --> m438
  m372 --> m438
  m373 --> m438
  m374 --> m438
  m375 --> m438
  m376 --> m438
  m377 --> m438
  m378 --> m438
  m379 --> m438
  m380 --> m438
  m381 --> m438
  m382 --> m438
  m383 --> m438
  m384 --> m438
  m385 --> m438
  m386 --> m438
  m387 --> m438
  m388 --> m438
  m389 --> m438
  m390 --> m438
  m391 --> m438
  m392 --> m438
  m393 --> m438
  m394 --> m438
  m395 --> m438
  m396 --> m438
  m397 --> m438
  m398 --> m438
  m399 --> m438
  m400 --> m438
  m401 --> m438
  m402 --> m438
  m403 --> m438
  m404 --> m438
  m405 --> m438
  m406 --> m438
  m407 --> m438
  m408 --> m438
  m409 --> m438
  m410 --> m438
  m412 --> m438
  m413 --> m438
  m414 --> m438
  m137 --> m438
  m138 --> m438
  m415 --> m438
  m416 --> m438
  m419 --> m438
  m16 --> m439
  m420 --> m439
  m25 --> m439
  m417 --> m439
  m42 --> m439
  m16 --> m440
  m17 --> m440
  m421 --> m440
  m417 --> m440
  m16 --> m441
  m17 --> m441
  m422 --> m441
  m417 --> m441
  m16 --> m442
  m423 --> m442
  m417 --> m442
  m16 --> m443
  m424 --> m443
  m16 --> m444
  m425 --> m444
  m16 --> m445
  m426 --> m445
  m16 --> m446
  m427 --> m446
  m16 --> m447
  m428 --> m447
  m16 --> m448
  m429 --> m448
  m16 --> m449
  m430 --> m449
  m16 --> m450
  m431 --> m450
  m16 --> m451
  m432 --> m451
  m16 --> m452
  m433 --> m452
  m16 --> m453
  m434 --> m453
  m16 --> m454
  m435 --> m454
  m16 --> m455
  m436 --> m455
  m16 --> m456
  m437 --> m456
  m438 --> m457
  m439 --> m457
  m440 --> m457
  m441 --> m457
  m442 --> m457
  m456 --> m457
  m443 --> m457
  m444 --> m457
  m445 --> m457
  m446 --> m457
  m447 --> m457
  m448 --> m457
  m449 --> m457
  m450 --> m457
  m451 --> m457
  m452 --> m457
  m453 --> m457
  m454 --> m457
  m455 --> m457
  m22 --> m458
  m21 --> m458
  m417 --> m458
  m26 --> m458
  m420 --> m458
  m421 --> m458
  m422 --> m458
  m423 --> m458
  m31 --> m458
  m416 --> m458
  m46 --> m458
  m47 --> m458
  m49 --> m458
  m53 --> m458
  m61 --> m458
  m63 --> m458
  m98 --> m458
  m101 --> m458
  m102 --> m458
  m103 --> m458
  m104 --> m458
  m105 --> m458
  m108 --> m458
  m109 --> m458
  m110 --> m458
  m111 --> m458
  m112 --> m458
  m113 --> m458
  m114 --> m458
  m115 --> m458
  m116 --> m458
  m118 --> m458
  m120 --> m458
  m121 --> m458
  m122 --> m458
  m123 --> m458
  m124 --> m458
  m125 --> m458
  m126 --> m458
  m127 --> m458
  m128 --> m458
  m129 --> m458
  m130 --> m458
  m131 --> m458
  m132 --> m458
  m133 --> m458
  m134 --> m458
  m135 --> m458
  m136 --> m458
  m137 --> m458
  m138 --> m458
  m139 --> m458
  m140 --> m458
  m141 --> m458
  m143 --> m458
  m144 --> m458
  m145 --> m458
  m146 --> m458
  m147 --> m458
  m148 --> m458
  m149 --> m458
  m150 --> m458
  m151 --> m458
  m152 --> m458
  m153 --> m458
  m154 --> m458
  m155 --> m458
  m156 --> m458
  m157 --> m458
  m158 --> m458
  m159 --> m458
  m160 --> m458
  m161 --> m458
  m162 --> m458
  m163 --> m458
  m164 --> m458
  m165 --> m458
  m166 --> m458
  m167 --> m458
  m168 --> m458
  m169 --> m458
  m171 --> m458
  m172 --> m458
  m173 --> m458
  m174 --> m458
  m175 --> m458
  m176 --> m458
  m178 --> m458
  m179 --> m458
  m180 --> m458
  m181 --> m458
  m182 --> m458
  m183 --> m458
  m184 --> m458
  m185 --> m458
  m186 --> m458
  m187 --> m458
  m188 --> m458
  m190 --> m458
  m191 --> m458
  m192 --> m458
  m193 --> m458
  m194 --> m458
  m195 --> m458
  m196 --> m458
  m197 --> m458
  m198 --> m458
  m200 --> m458
  m201 --> m458
  m202 --> m458
  m203 --> m458
  m204 --> m458
  m205 --> m458
  m207 --> m458
  m209 --> m458
  m211 --> m458
  m212 --> m458
  m213 --> m458
  m214 --> m458
  m215 --> m458
  m216 --> m458
  m217 --> m458
  m218 --> m458
  m219 --> m458
  m220 --> m458
  m221 --> m458
  m222 --> m458
  m223 --> m458
  m224 --> m458
  m225 --> m458
  m226 --> m458
  m227 --> m458
  m228 --> m458
  m229 --> m458
  m230 --> m458
  m231 --> m458
  m232 --> m458
  m233 --> m458
  m237 --> m458
  m238 --> m458
  m239 --> m458
  m240 --> m458
  m241 --> m458
  m242 --> m458
  m243 --> m458
  m244 --> m458
  m245 --> m458
  m246 --> m458
  m247 --> m458
  m248 --> m458
  m249 --> m458
  m250 --> m458
  m251 --> m458
  m252 --> m458
  m253 --> m458
  m254 --> m458
  m255 --> m458
  m257 --> m458
  m258 --> m458
  m259 --> m458
  m260 --> m458
  m261 --> m458
  m262 --> m458
  m263 --> m458
  m264 --> m458
  m265 --> m458
  m266 --> m458
  m267 --> m458
  m268 --> m458
  m269 --> m458
  m270 --> m458
  m271 --> m458
  m272 --> m458
  m273 --> m458
  m274 --> m458
  m275 --> m458
  m276 --> m458
  m277 --> m458
  m278 --> m458
  m279 --> m458
  m280 --> m458
  m281 --> m458
  m283 --> m458
  m284 --> m458
  m285 --> m458
  m286 --> m458
  m287 --> m458
  m288 --> m458
  m289 --> m458
  m290 --> m458
  m291 --> m458
  m292 --> m458
  m293 --> m458
  m294 --> m458
  m295 --> m458
  m296 --> m458
  m297 --> m458
  m298 --> m458
  m299 --> m458
  m301 --> m458
  m302 --> m458
  m303 --> m458
  m304 --> m458
  m305 --> m458
  m306 --> m458
  m307 --> m458
  m308 --> m458
  m309 --> m458
  m310 --> m458
  m312 --> m458
  m313 --> m458
  m314 --> m458
  m315 --> m458
  m316 --> m458
  m317 --> m458
  m318 --> m458
  m319 --> m458
  m320 --> m458
  m321 --> m458
  m322 --> m458
  m323 --> m458
  m324 --> m458
  m325 --> m458
  m326 --> m458
  m327 --> m458
  m328 --> m458
  m329 --> m458
  m330 --> m458
  m331 --> m458
  m332 --> m458
  m333 --> m458
  m334 --> m458
  m335 --> m458
  m336 --> m458
  m337 --> m458
  m338 --> m458
  m339 --> m458
  m340 --> m458
  m341 --> m458
  m342 --> m458
  m343 --> m458
  m344 --> m458
  m345 --> m458
  m346 --> m458
  m347 --> m458
  m348 --> m458
  m349 --> m458
  m350 --> m458
  m351 --> m458
  m352 --> m458
  m353 --> m458
  m354 --> m458
  m355 --> m458
  m356 --> m458
  m357 --> m458
  m358 --> m458
  m359 --> m458
  m360 --> m458
  m361 --> m458
  m362 --> m458
  m363 --> m458
  m364 --> m458
  m365 --> m458
  m366 --> m458
  m367 --> m458
  m368 --> m458
  m369 --> m458
  m370 --> m458
  m371 --> m458
  m372 --> m458
  m373 --> m458
  m374 --> m458
  m375 --> m458
  m376 --> m458
  m377 --> m458
  m378 --> m458
  m379 --> m458
  m380 --> m458
  m381 --> m458
  m382 --> m458
  m383 --> m458
  m384 --> m458
  m385 --> m458
  m386 --> m458
  m387 --> m458
  m388 --> m458
  m389 --> m458
  m390 --> m458
  m391 --> m458
  m392 --> m458
  m393 --> m458
  m394 --> m458
  m395 --> m458
  m396 --> m458
  m397 --> m458
  m398 --> m458
  m399 --> m458
  m400 --> m458
  m401 --> m458
  m402 --> m458
  m403 --> m458
  m404 --> m458
  m405 --> m458
  m406 --> m458
  m407 --> m458
  m408 --> m458
  m409 --> m458
  m410 --> m458
  m412 --> m458
  m413 --> m458
  m414 --> m458
  m415 --> m458
  m432 --> m458
  m66 --> m458
  m92 --> m458
  m93 --> m458
  m437 --> m458
  m424 --> m458
  m425 --> m458
  m427 --> m458
  m18 --> m459
  m20 --> m459
  m457 --> m459
  m458 --> m459
```
