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
    m286["ITA.S3.CorporateYear"]
    m287["ITA.S50.BadDebtPersonalUse"]
    m288["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m289["Lemmas.SuperficialLoss"]
    m290["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m291["Transactions.SpouseRepurchase"]
    m292["Transactions.SiblingAndLateRepurchase"]
    m293["Transactions.TfsaContribution"]
    m294["Transactions.HoldcoRepurchase"]
    m295["Transactions.Crystallization"]
    m296["Transactions.SaleThroughHoldco"]
    m297["Transactions.PostMortemPipeline"]
    m298["Transactions.EstateFreeze"]
    m299["Transactions.DonatingShares"]
    m300["Transactions.InvestmentIncomeIntegration"]
    m301["Transactions.EligibleDesignation"]
    m302["Transactions.CrystallizationMinimumTax"]
    m303["Transactions.DebtSwap"]
    m304["Transactions.AttendantCare"]
    m305["Transactions.PensionSplit"]
    m306["Transactions.SalaryOrDividend"]
    m307["Transactions.SupportArrears"]
    m308["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m309["Blueprints.SuperficialLoss"]
    m310["Blueprints.SpouseRepurchase"]
    m311["Blueprints.SiblingAndLateRepurchase"]
    m312["Blueprints.TfsaContribution"]
    m313["Blueprints.HoldcoRepurchase"]
    m314["Blueprints.Crystallization"]
    m315["Blueprints.SaleThroughHoldco"]
    m316["Blueprints.PostMortemPipeline"]
    m317["Blueprints.EstateFreeze"]
    m318["Blueprints.DonatingShares"]
    m319["Blueprints.InvestmentIncomeIntegration"]
    m320["Blueprints.EligibleDesignation"]
    m321["Blueprints.CrystallizationMinimumTax"]
    m322["Blueprints.DebtSwap"]
    m323["Blueprints.AttendantCare"]
    m324["Blueprints.PensionSplit"]
    m325["Blueprints.SalaryOrDividend"]
    m326["Blueprints.SupportArrears"]
    m327["Blueprints.SisterCompanyRepurchase"]
    m328["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m329["Graphs.All"]
  end
  subgraph Root["Root"]
    m330["Canteen"]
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
  m43 --> m286
  m44 --> m286
  m56 --> m286
  m106 --> m286
  m97 --> m286
  m107 --> m286
  m99 --> m286
  m59 --> m286
  m12 --> m287
  m10 --> m287
  m2 --> m287
  m23 --> m288
  m23 --> m289
  m37 --> m290
  m24 --> m291
  m289 --> m291
  m27 --> m291
  m28 --> m291
  m24 --> m292
  m28 --> m292
  m289 --> m292
  m36 --> m293
  m28 --> m293
  m36 --> m294
  m27 --> m294
  m29 --> m294
  m51 --> m295
  m52 --> m295
  m55 --> m295
  m27 --> m295
  m56 --> m296
  m59 --> m296
  m47 --> m297
  m51 --> m297
  m55 --> m297
  m60 --> m298
  m95 --> m298
  m100 --> m299
  m91 --> m300
  m97 --> m300
  m91 --> m301
  m99 --> m301
  m100 --> m302
  m100 --> m303
  m27 --> m303
  m100 --> m304
  m100 --> m305
  m100 --> m306
  m96 --> m306
  m100 --> m307
  m37 --> m308
  m29 --> m308
  m16 --> m309
  m289 --> m309
  m26 --> m309
  m27 --> m309
  m28 --> m309
  m31 --> m309
  m46 --> m309
  m47 --> m309
  m49 --> m309
  m53 --> m309
  m58 --> m309
  m60 --> m309
  m61 --> m309
  m62 --> m309
  m63 --> m309
  m64 --> m309
  m66 --> m309
  m67 --> m309
  m92 --> m309
  m93 --> m309
  m94 --> m309
  m95 --> m309
  m98 --> m309
  m100 --> m309
  m101 --> m309
  m102 --> m309
  m103 --> m309
  m104 --> m309
  m105 --> m309
  m108 --> m309
  m109 --> m309
  m110 --> m309
  m111 --> m309
  m112 --> m309
  m113 --> m309
  m114 --> m309
  m115 --> m309
  m116 --> m309
  m118 --> m309
  m120 --> m309
  m121 --> m309
  m122 --> m309
  m123 --> m309
  m124 --> m309
  m125 --> m309
  m126 --> m309
  m127 --> m309
  m128 --> m309
  m129 --> m309
  m130 --> m309
  m131 --> m309
  m132 --> m309
  m133 --> m309
  m134 --> m309
  m135 --> m309
  m136 --> m309
  m139 --> m309
  m140 --> m309
  m141 --> m309
  m142 --> m309
  m143 --> m309
  m144 --> m309
  m145 --> m309
  m146 --> m309
  m147 --> m309
  m148 --> m309
  m149 --> m309
  m150 --> m309
  m151 --> m309
  m152 --> m309
  m153 --> m309
  m154 --> m309
  m155 --> m309
  m156 --> m309
  m157 --> m309
  m158 --> m309
  m159 --> m309
  m160 --> m309
  m161 --> m309
  m162 --> m309
  m163 --> m309
  m164 --> m309
  m165 --> m309
  m166 --> m309
  m167 --> m309
  m168 --> m309
  m169 --> m309
  m171 --> m309
  m172 --> m309
  m173 --> m309
  m174 --> m309
  m175 --> m309
  m176 --> m309
  m178 --> m309
  m179 --> m309
  m180 --> m309
  m181 --> m309
  m182 --> m309
  m183 --> m309
  m184 --> m309
  m185 --> m309
  m186 --> m309
  m187 --> m309
  m188 --> m309
  m189 --> m309
  m190 --> m309
  m191 --> m309
  m192 --> m309
  m193 --> m309
  m194 --> m309
  m195 --> m309
  m196 --> m309
  m197 --> m309
  m198 --> m309
  m200 --> m309
  m201 --> m309
  m202 --> m309
  m203 --> m309
  m204 --> m309
  m205 --> m309
  m207 --> m309
  m208 --> m309
  m209 --> m309
  m211 --> m309
  m212 --> m309
  m213 --> m309
  m214 --> m309
  m215 --> m309
  m216 --> m309
  m217 --> m309
  m218 --> m309
  m219 --> m309
  m220 --> m309
  m221 --> m309
  m222 --> m309
  m223 --> m309
  m224 --> m309
  m225 --> m309
  m226 --> m309
  m227 --> m309
  m228 --> m309
  m229 --> m309
  m230 --> m309
  m231 --> m309
  m232 --> m309
  m233 --> m309
  m234 --> m309
  m235 --> m309
  m236 --> m309
  m237 --> m309
  m238 --> m309
  m239 --> m309
  m240 --> m309
  m241 --> m309
  m242 --> m309
  m243 --> m309
  m244 --> m309
  m245 --> m309
  m246 --> m309
  m247 --> m309
  m248 --> m309
  m249 --> m309
  m250 --> m309
  m251 --> m309
  m252 --> m309
  m253 --> m309
  m254 --> m309
  m255 --> m309
  m256 --> m309
  m257 --> m309
  m258 --> m309
  m259 --> m309
  m260 --> m309
  m261 --> m309
  m262 --> m309
  m263 --> m309
  m264 --> m309
  m265 --> m309
  m266 --> m309
  m267 --> m309
  m268 --> m309
  m269 --> m309
  m270 --> m309
  m271 --> m309
  m272 --> m309
  m273 --> m309
  m274 --> m309
  m275 --> m309
  m276 --> m309
  m277 --> m309
  m278 --> m309
  m279 --> m309
  m280 --> m309
  m281 --> m309
  m282 --> m309
  m283 --> m309
  m284 --> m309
  m285 --> m309
  m137 --> m309
  m138 --> m309
  m286 --> m309
  m287 --> m309
  m290 --> m309
  m16 --> m310
  m291 --> m310
  m25 --> m310
  m288 --> m310
  m42 --> m310
  m16 --> m311
  m17 --> m311
  m292 --> m311
  m288 --> m311
  m16 --> m312
  m17 --> m312
  m293 --> m312
  m288 --> m312
  m16 --> m313
  m294 --> m313
  m288 --> m313
  m16 --> m314
  m295 --> m314
  m16 --> m315
  m296 --> m315
  m16 --> m316
  m297 --> m316
  m16 --> m317
  m298 --> m317
  m16 --> m318
  m299 --> m318
  m16 --> m319
  m300 --> m319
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
  m309 --> m328
  m310 --> m328
  m311 --> m328
  m312 --> m328
  m313 --> m328
  m327 --> m328
  m314 --> m328
  m315 --> m328
  m316 --> m328
  m317 --> m328
  m318 --> m328
  m319 --> m328
  m320 --> m328
  m321 --> m328
  m322 --> m328
  m323 --> m328
  m324 --> m328
  m325 --> m328
  m326 --> m328
  m22 --> m329
  m21 --> m329
  m288 --> m329
  m26 --> m329
  m291 --> m329
  m292 --> m329
  m293 --> m329
  m294 --> m329
  m31 --> m329
  m287 --> m329
  m46 --> m329
  m47 --> m329
  m49 --> m329
  m53 --> m329
  m61 --> m329
  m63 --> m329
  m98 --> m329
  m101 --> m329
  m102 --> m329
  m103 --> m329
  m104 --> m329
  m105 --> m329
  m108 --> m329
  m109 --> m329
  m110 --> m329
  m111 --> m329
  m112 --> m329
  m113 --> m329
  m114 --> m329
  m115 --> m329
  m116 --> m329
  m118 --> m329
  m120 --> m329
  m121 --> m329
  m122 --> m329
  m123 --> m329
  m124 --> m329
  m125 --> m329
  m126 --> m329
  m127 --> m329
  m128 --> m329
  m129 --> m329
  m130 --> m329
  m131 --> m329
  m132 --> m329
  m133 --> m329
  m134 --> m329
  m135 --> m329
  m136 --> m329
  m137 --> m329
  m138 --> m329
  m139 --> m329
  m140 --> m329
  m141 --> m329
  m142 --> m329
  m143 --> m329
  m144 --> m329
  m145 --> m329
  m146 --> m329
  m147 --> m329
  m148 --> m329
  m149 --> m329
  m150 --> m329
  m151 --> m329
  m152 --> m329
  m153 --> m329
  m154 --> m329
  m155 --> m329
  m156 --> m329
  m157 --> m329
  m158 --> m329
  m159 --> m329
  m160 --> m329
  m161 --> m329
  m162 --> m329
  m163 --> m329
  m164 --> m329
  m165 --> m329
  m166 --> m329
  m167 --> m329
  m168 --> m329
  m169 --> m329
  m171 --> m329
  m172 --> m329
  m173 --> m329
  m174 --> m329
  m175 --> m329
  m176 --> m329
  m178 --> m329
  m179 --> m329
  m180 --> m329
  m181 --> m329
  m182 --> m329
  m183 --> m329
  m184 --> m329
  m185 --> m329
  m186 --> m329
  m187 --> m329
  m188 --> m329
  m189 --> m329
  m190 --> m329
  m191 --> m329
  m192 --> m329
  m193 --> m329
  m194 --> m329
  m195 --> m329
  m196 --> m329
  m197 --> m329
  m198 --> m329
  m200 --> m329
  m201 --> m329
  m202 --> m329
  m203 --> m329
  m204 --> m329
  m205 --> m329
  m207 --> m329
  m208 --> m329
  m209 --> m329
  m211 --> m329
  m212 --> m329
  m213 --> m329
  m214 --> m329
  m215 --> m329
  m216 --> m329
  m217 --> m329
  m218 --> m329
  m219 --> m329
  m220 --> m329
  m221 --> m329
  m222 --> m329
  m223 --> m329
  m224 --> m329
  m225 --> m329
  m226 --> m329
  m227 --> m329
  m228 --> m329
  m229 --> m329
  m230 --> m329
  m231 --> m329
  m232 --> m329
  m233 --> m329
  m234 --> m329
  m235 --> m329
  m236 --> m329
  m237 --> m329
  m238 --> m329
  m239 --> m329
  m240 --> m329
  m241 --> m329
  m242 --> m329
  m243 --> m329
  m244 --> m329
  m245 --> m329
  m246 --> m329
  m247 --> m329
  m248 --> m329
  m249 --> m329
  m250 --> m329
  m251 --> m329
  m252 --> m329
  m253 --> m329
  m254 --> m329
  m255 --> m329
  m256 --> m329
  m257 --> m329
  m258 --> m329
  m259 --> m329
  m260 --> m329
  m261 --> m329
  m262 --> m329
  m263 --> m329
  m264 --> m329
  m265 --> m329
  m266 --> m329
  m267 --> m329
  m268 --> m329
  m269 --> m329
  m270 --> m329
  m271 --> m329
  m272 --> m329
  m273 --> m329
  m274 --> m329
  m275 --> m329
  m276 --> m329
  m277 --> m329
  m278 --> m329
  m279 --> m329
  m280 --> m329
  m281 --> m329
  m282 --> m329
  m283 --> m329
  m284 --> m329
  m285 --> m329
  m286 --> m329
  m303 --> m329
  m66 --> m329
  m92 --> m329
  m93 --> m329
  m308 --> m329
  m295 --> m329
  m296 --> m329
  m298 --> m329
  m18 --> m330
  m20 --> m330
  m328 --> m330
  m329 --> m330
```
