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
    m292["ITA.S3.CorporateYear"]
    m293["ITA.S50.BadDebtPersonalUse"]
    m294["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m295["Lemmas.SuperficialLoss"]
    m296["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m297["Transactions.SpouseRepurchase"]
    m298["Transactions.SiblingAndLateRepurchase"]
    m299["Transactions.TfsaContribution"]
    m300["Transactions.HoldcoRepurchase"]
    m301["Transactions.Crystallization"]
    m302["Transactions.SaleThroughHoldco"]
    m303["Transactions.PostMortemPipeline"]
    m304["Transactions.EstateFreeze"]
    m305["Transactions.DonatingShares"]
    m306["Transactions.InvestmentIncomeIntegration"]
    m307["Transactions.EligibleDesignation"]
    m308["Transactions.CrystallizationMinimumTax"]
    m309["Transactions.DebtSwap"]
    m310["Transactions.AttendantCare"]
    m311["Transactions.PensionSplit"]
    m312["Transactions.SalaryOrDividend"]
    m313["Transactions.SupportArrears"]
    m314["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m315["Blueprints.SuperficialLoss"]
    m316["Blueprints.SpouseRepurchase"]
    m317["Blueprints.SiblingAndLateRepurchase"]
    m318["Blueprints.TfsaContribution"]
    m319["Blueprints.HoldcoRepurchase"]
    m320["Blueprints.Crystallization"]
    m321["Blueprints.SaleThroughHoldco"]
    m322["Blueprints.PostMortemPipeline"]
    m323["Blueprints.EstateFreeze"]
    m324["Blueprints.DonatingShares"]
    m325["Blueprints.InvestmentIncomeIntegration"]
    m326["Blueprints.EligibleDesignation"]
    m327["Blueprints.CrystallizationMinimumTax"]
    m328["Blueprints.DebtSwap"]
    m329["Blueprints.AttendantCare"]
    m330["Blueprints.PensionSplit"]
    m331["Blueprints.SalaryOrDividend"]
    m332["Blueprints.SupportArrears"]
    m333["Blueprints.SisterCompanyRepurchase"]
    m334["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m335["Graphs.All"]
  end
  subgraph Root["Root"]
    m336["Canteen"]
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
  m43 --> m292
  m44 --> m292
  m56 --> m292
  m106 --> m292
  m97 --> m292
  m107 --> m292
  m99 --> m292
  m59 --> m292
  m12 --> m293
  m10 --> m293
  m2 --> m293
  m23 --> m294
  m23 --> m295
  m37 --> m296
  m24 --> m297
  m295 --> m297
  m27 --> m297
  m28 --> m297
  m24 --> m298
  m28 --> m298
  m295 --> m298
  m36 --> m299
  m28 --> m299
  m36 --> m300
  m27 --> m300
  m29 --> m300
  m51 --> m301
  m52 --> m301
  m55 --> m301
  m27 --> m301
  m56 --> m302
  m59 --> m302
  m47 --> m303
  m51 --> m303
  m55 --> m303
  m60 --> m304
  m95 --> m304
  m100 --> m305
  m91 --> m306
  m97 --> m306
  m91 --> m307
  m99 --> m307
  m100 --> m308
  m100 --> m309
  m27 --> m309
  m100 --> m310
  m100 --> m311
  m100 --> m312
  m96 --> m312
  m100 --> m313
  m37 --> m314
  m29 --> m314
  m16 --> m315
  m295 --> m315
  m26 --> m315
  m27 --> m315
  m28 --> m315
  m31 --> m315
  m46 --> m315
  m47 --> m315
  m49 --> m315
  m53 --> m315
  m58 --> m315
  m60 --> m315
  m61 --> m315
  m62 --> m315
  m63 --> m315
  m64 --> m315
  m66 --> m315
  m67 --> m315
  m92 --> m315
  m93 --> m315
  m94 --> m315
  m95 --> m315
  m98 --> m315
  m100 --> m315
  m101 --> m315
  m102 --> m315
  m103 --> m315
  m104 --> m315
  m105 --> m315
  m108 --> m315
  m109 --> m315
  m110 --> m315
  m111 --> m315
  m112 --> m315
  m113 --> m315
  m114 --> m315
  m115 --> m315
  m116 --> m315
  m118 --> m315
  m120 --> m315
  m121 --> m315
  m122 --> m315
  m123 --> m315
  m124 --> m315
  m125 --> m315
  m126 --> m315
  m127 --> m315
  m128 --> m315
  m129 --> m315
  m130 --> m315
  m131 --> m315
  m132 --> m315
  m133 --> m315
  m134 --> m315
  m135 --> m315
  m136 --> m315
  m139 --> m315
  m140 --> m315
  m141 --> m315
  m142 --> m315
  m143 --> m315
  m144 --> m315
  m145 --> m315
  m146 --> m315
  m147 --> m315
  m148 --> m315
  m149 --> m315
  m150 --> m315
  m151 --> m315
  m152 --> m315
  m153 --> m315
  m154 --> m315
  m155 --> m315
  m156 --> m315
  m157 --> m315
  m158 --> m315
  m159 --> m315
  m160 --> m315
  m161 --> m315
  m162 --> m315
  m163 --> m315
  m164 --> m315
  m165 --> m315
  m166 --> m315
  m167 --> m315
  m168 --> m315
  m169 --> m315
  m171 --> m315
  m172 --> m315
  m173 --> m315
  m174 --> m315
  m175 --> m315
  m176 --> m315
  m178 --> m315
  m179 --> m315
  m180 --> m315
  m181 --> m315
  m182 --> m315
  m183 --> m315
  m184 --> m315
  m185 --> m315
  m186 --> m315
  m187 --> m315
  m188 --> m315
  m189 --> m315
  m190 --> m315
  m191 --> m315
  m192 --> m315
  m193 --> m315
  m194 --> m315
  m195 --> m315
  m196 --> m315
  m197 --> m315
  m198 --> m315
  m200 --> m315
  m201 --> m315
  m202 --> m315
  m203 --> m315
  m204 --> m315
  m205 --> m315
  m207 --> m315
  m208 --> m315
  m209 --> m315
  m211 --> m315
  m212 --> m315
  m213 --> m315
  m214 --> m315
  m215 --> m315
  m216 --> m315
  m217 --> m315
  m218 --> m315
  m219 --> m315
  m220 --> m315
  m221 --> m315
  m222 --> m315
  m223 --> m315
  m224 --> m315
  m225 --> m315
  m226 --> m315
  m227 --> m315
  m228 --> m315
  m229 --> m315
  m230 --> m315
  m231 --> m315
  m232 --> m315
  m233 --> m315
  m234 --> m315
  m235 --> m315
  m236 --> m315
  m237 --> m315
  m238 --> m315
  m239 --> m315
  m240 --> m315
  m241 --> m315
  m242 --> m315
  m243 --> m315
  m244 --> m315
  m245 --> m315
  m246 --> m315
  m247 --> m315
  m248 --> m315
  m249 --> m315
  m250 --> m315
  m251 --> m315
  m252 --> m315
  m253 --> m315
  m254 --> m315
  m255 --> m315
  m256 --> m315
  m257 --> m315
  m258 --> m315
  m259 --> m315
  m260 --> m315
  m261 --> m315
  m262 --> m315
  m263 --> m315
  m264 --> m315
  m265 --> m315
  m266 --> m315
  m267 --> m315
  m268 --> m315
  m269 --> m315
  m270 --> m315
  m271 --> m315
  m272 --> m315
  m273 --> m315
  m274 --> m315
  m275 --> m315
  m276 --> m315
  m277 --> m315
  m278 --> m315
  m279 --> m315
  m280 --> m315
  m281 --> m315
  m282 --> m315
  m283 --> m315
  m284 --> m315
  m285 --> m315
  m286 --> m315
  m287 --> m315
  m288 --> m315
  m289 --> m315
  m290 --> m315
  m291 --> m315
  m137 --> m315
  m138 --> m315
  m292 --> m315
  m293 --> m315
  m296 --> m315
  m16 --> m316
  m297 --> m316
  m25 --> m316
  m294 --> m316
  m42 --> m316
  m16 --> m317
  m17 --> m317
  m298 --> m317
  m294 --> m317
  m16 --> m318
  m17 --> m318
  m299 --> m318
  m294 --> m318
  m16 --> m319
  m300 --> m319
  m294 --> m319
  m16 --> m320
  m301 --> m320
  m16 --> m321
  m302 --> m321
  m16 --> m322
  m303 --> m322
  m16 --> m323
  m304 --> m323
  m16 --> m324
  m305 --> m324
  m16 --> m325
  m306 --> m325
  m16 --> m326
  m307 --> m326
  m16 --> m327
  m308 --> m327
  m16 --> m328
  m309 --> m328
  m16 --> m329
  m310 --> m329
  m16 --> m330
  m311 --> m330
  m16 --> m331
  m312 --> m331
  m16 --> m332
  m313 --> m332
  m16 --> m333
  m314 --> m333
  m315 --> m334
  m316 --> m334
  m317 --> m334
  m318 --> m334
  m319 --> m334
  m333 --> m334
  m320 --> m334
  m321 --> m334
  m322 --> m334
  m323 --> m334
  m324 --> m334
  m325 --> m334
  m326 --> m334
  m327 --> m334
  m328 --> m334
  m329 --> m334
  m330 --> m334
  m331 --> m334
  m332 --> m334
  m22 --> m335
  m21 --> m335
  m294 --> m335
  m26 --> m335
  m297 --> m335
  m298 --> m335
  m299 --> m335
  m300 --> m335
  m31 --> m335
  m293 --> m335
  m46 --> m335
  m47 --> m335
  m49 --> m335
  m53 --> m335
  m61 --> m335
  m63 --> m335
  m98 --> m335
  m101 --> m335
  m102 --> m335
  m103 --> m335
  m104 --> m335
  m105 --> m335
  m108 --> m335
  m109 --> m335
  m110 --> m335
  m111 --> m335
  m112 --> m335
  m113 --> m335
  m114 --> m335
  m115 --> m335
  m116 --> m335
  m118 --> m335
  m120 --> m335
  m121 --> m335
  m122 --> m335
  m123 --> m335
  m124 --> m335
  m125 --> m335
  m126 --> m335
  m127 --> m335
  m128 --> m335
  m129 --> m335
  m130 --> m335
  m131 --> m335
  m132 --> m335
  m133 --> m335
  m134 --> m335
  m135 --> m335
  m136 --> m335
  m137 --> m335
  m138 --> m335
  m139 --> m335
  m140 --> m335
  m141 --> m335
  m142 --> m335
  m143 --> m335
  m144 --> m335
  m145 --> m335
  m146 --> m335
  m147 --> m335
  m148 --> m335
  m149 --> m335
  m150 --> m335
  m151 --> m335
  m152 --> m335
  m153 --> m335
  m154 --> m335
  m155 --> m335
  m156 --> m335
  m157 --> m335
  m158 --> m335
  m159 --> m335
  m160 --> m335
  m161 --> m335
  m162 --> m335
  m163 --> m335
  m164 --> m335
  m165 --> m335
  m166 --> m335
  m167 --> m335
  m168 --> m335
  m169 --> m335
  m171 --> m335
  m172 --> m335
  m173 --> m335
  m174 --> m335
  m175 --> m335
  m176 --> m335
  m178 --> m335
  m179 --> m335
  m180 --> m335
  m181 --> m335
  m182 --> m335
  m183 --> m335
  m184 --> m335
  m185 --> m335
  m186 --> m335
  m187 --> m335
  m188 --> m335
  m189 --> m335
  m190 --> m335
  m191 --> m335
  m192 --> m335
  m193 --> m335
  m194 --> m335
  m195 --> m335
  m196 --> m335
  m197 --> m335
  m198 --> m335
  m200 --> m335
  m201 --> m335
  m202 --> m335
  m203 --> m335
  m204 --> m335
  m205 --> m335
  m207 --> m335
  m208 --> m335
  m209 --> m335
  m211 --> m335
  m212 --> m335
  m213 --> m335
  m214 --> m335
  m215 --> m335
  m216 --> m335
  m217 --> m335
  m218 --> m335
  m219 --> m335
  m220 --> m335
  m221 --> m335
  m222 --> m335
  m223 --> m335
  m224 --> m335
  m225 --> m335
  m226 --> m335
  m227 --> m335
  m228 --> m335
  m229 --> m335
  m230 --> m335
  m231 --> m335
  m232 --> m335
  m233 --> m335
  m234 --> m335
  m235 --> m335
  m236 --> m335
  m237 --> m335
  m238 --> m335
  m239 --> m335
  m240 --> m335
  m241 --> m335
  m242 --> m335
  m243 --> m335
  m244 --> m335
  m245 --> m335
  m246 --> m335
  m247 --> m335
  m248 --> m335
  m249 --> m335
  m250 --> m335
  m251 --> m335
  m252 --> m335
  m253 --> m335
  m254 --> m335
  m255 --> m335
  m256 --> m335
  m257 --> m335
  m258 --> m335
  m259 --> m335
  m260 --> m335
  m261 --> m335
  m262 --> m335
  m263 --> m335
  m264 --> m335
  m265 --> m335
  m266 --> m335
  m267 --> m335
  m268 --> m335
  m269 --> m335
  m270 --> m335
  m271 --> m335
  m272 --> m335
  m273 --> m335
  m274 --> m335
  m275 --> m335
  m276 --> m335
  m277 --> m335
  m278 --> m335
  m279 --> m335
  m280 --> m335
  m281 --> m335
  m282 --> m335
  m283 --> m335
  m284 --> m335
  m285 --> m335
  m286 --> m335
  m287 --> m335
  m288 --> m335
  m289 --> m335
  m290 --> m335
  m291 --> m335
  m292 --> m335
  m309 --> m335
  m66 --> m335
  m92 --> m335
  m93 --> m335
  m314 --> m335
  m301 --> m335
  m302 --> m335
  m304 --> m335
  m18 --> m336
  m20 --> m336
  m334 --> m336
  m335 --> m336
```
