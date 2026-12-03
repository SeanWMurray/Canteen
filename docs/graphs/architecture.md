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
    m289["ITA.S3.CorporateYear"]
    m290["ITA.S50.BadDebtPersonalUse"]
    m291["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m292["Lemmas.SuperficialLoss"]
    m293["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m294["Transactions.SpouseRepurchase"]
    m295["Transactions.SiblingAndLateRepurchase"]
    m296["Transactions.TfsaContribution"]
    m297["Transactions.HoldcoRepurchase"]
    m298["Transactions.Crystallization"]
    m299["Transactions.SaleThroughHoldco"]
    m300["Transactions.PostMortemPipeline"]
    m301["Transactions.EstateFreeze"]
    m302["Transactions.DonatingShares"]
    m303["Transactions.InvestmentIncomeIntegration"]
    m304["Transactions.EligibleDesignation"]
    m305["Transactions.CrystallizationMinimumTax"]
    m306["Transactions.DebtSwap"]
    m307["Transactions.AttendantCare"]
    m308["Transactions.PensionSplit"]
    m309["Transactions.SalaryOrDividend"]
    m310["Transactions.SupportArrears"]
    m311["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m312["Blueprints.SuperficialLoss"]
    m313["Blueprints.SpouseRepurchase"]
    m314["Blueprints.SiblingAndLateRepurchase"]
    m315["Blueprints.TfsaContribution"]
    m316["Blueprints.HoldcoRepurchase"]
    m317["Blueprints.Crystallization"]
    m318["Blueprints.SaleThroughHoldco"]
    m319["Blueprints.PostMortemPipeline"]
    m320["Blueprints.EstateFreeze"]
    m321["Blueprints.DonatingShares"]
    m322["Blueprints.InvestmentIncomeIntegration"]
    m323["Blueprints.EligibleDesignation"]
    m324["Blueprints.CrystallizationMinimumTax"]
    m325["Blueprints.DebtSwap"]
    m326["Blueprints.AttendantCare"]
    m327["Blueprints.PensionSplit"]
    m328["Blueprints.SalaryOrDividend"]
    m329["Blueprints.SupportArrears"]
    m330["Blueprints.SisterCompanyRepurchase"]
    m331["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m332["Graphs.All"]
  end
  subgraph Root["Root"]
    m333["Canteen"]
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
  m43 --> m289
  m44 --> m289
  m56 --> m289
  m106 --> m289
  m97 --> m289
  m107 --> m289
  m99 --> m289
  m59 --> m289
  m12 --> m290
  m10 --> m290
  m2 --> m290
  m23 --> m291
  m23 --> m292
  m37 --> m293
  m24 --> m294
  m292 --> m294
  m27 --> m294
  m28 --> m294
  m24 --> m295
  m28 --> m295
  m292 --> m295
  m36 --> m296
  m28 --> m296
  m36 --> m297
  m27 --> m297
  m29 --> m297
  m51 --> m298
  m52 --> m298
  m55 --> m298
  m27 --> m298
  m56 --> m299
  m59 --> m299
  m47 --> m300
  m51 --> m300
  m55 --> m300
  m60 --> m301
  m95 --> m301
  m100 --> m302
  m91 --> m303
  m97 --> m303
  m91 --> m304
  m99 --> m304
  m100 --> m305
  m100 --> m306
  m27 --> m306
  m100 --> m307
  m100 --> m308
  m100 --> m309
  m96 --> m309
  m100 --> m310
  m37 --> m311
  m29 --> m311
  m16 --> m312
  m292 --> m312
  m26 --> m312
  m27 --> m312
  m28 --> m312
  m31 --> m312
  m46 --> m312
  m47 --> m312
  m49 --> m312
  m53 --> m312
  m58 --> m312
  m60 --> m312
  m61 --> m312
  m62 --> m312
  m63 --> m312
  m64 --> m312
  m66 --> m312
  m67 --> m312
  m92 --> m312
  m93 --> m312
  m94 --> m312
  m95 --> m312
  m98 --> m312
  m100 --> m312
  m101 --> m312
  m102 --> m312
  m103 --> m312
  m104 --> m312
  m105 --> m312
  m108 --> m312
  m109 --> m312
  m110 --> m312
  m111 --> m312
  m112 --> m312
  m113 --> m312
  m114 --> m312
  m115 --> m312
  m116 --> m312
  m118 --> m312
  m120 --> m312
  m121 --> m312
  m122 --> m312
  m123 --> m312
  m124 --> m312
  m125 --> m312
  m126 --> m312
  m127 --> m312
  m128 --> m312
  m129 --> m312
  m130 --> m312
  m131 --> m312
  m132 --> m312
  m133 --> m312
  m134 --> m312
  m135 --> m312
  m136 --> m312
  m139 --> m312
  m140 --> m312
  m141 --> m312
  m142 --> m312
  m143 --> m312
  m144 --> m312
  m145 --> m312
  m146 --> m312
  m147 --> m312
  m148 --> m312
  m149 --> m312
  m150 --> m312
  m151 --> m312
  m152 --> m312
  m153 --> m312
  m154 --> m312
  m155 --> m312
  m156 --> m312
  m157 --> m312
  m158 --> m312
  m159 --> m312
  m160 --> m312
  m161 --> m312
  m162 --> m312
  m163 --> m312
  m164 --> m312
  m165 --> m312
  m166 --> m312
  m167 --> m312
  m168 --> m312
  m169 --> m312
  m171 --> m312
  m172 --> m312
  m173 --> m312
  m174 --> m312
  m175 --> m312
  m176 --> m312
  m178 --> m312
  m179 --> m312
  m180 --> m312
  m181 --> m312
  m182 --> m312
  m183 --> m312
  m184 --> m312
  m185 --> m312
  m186 --> m312
  m187 --> m312
  m188 --> m312
  m189 --> m312
  m190 --> m312
  m191 --> m312
  m192 --> m312
  m193 --> m312
  m194 --> m312
  m195 --> m312
  m196 --> m312
  m197 --> m312
  m198 --> m312
  m200 --> m312
  m201 --> m312
  m202 --> m312
  m203 --> m312
  m204 --> m312
  m205 --> m312
  m207 --> m312
  m208 --> m312
  m209 --> m312
  m211 --> m312
  m212 --> m312
  m213 --> m312
  m214 --> m312
  m215 --> m312
  m216 --> m312
  m217 --> m312
  m218 --> m312
  m219 --> m312
  m220 --> m312
  m221 --> m312
  m222 --> m312
  m223 --> m312
  m224 --> m312
  m225 --> m312
  m226 --> m312
  m227 --> m312
  m228 --> m312
  m229 --> m312
  m230 --> m312
  m231 --> m312
  m232 --> m312
  m233 --> m312
  m234 --> m312
  m235 --> m312
  m236 --> m312
  m237 --> m312
  m238 --> m312
  m239 --> m312
  m240 --> m312
  m241 --> m312
  m242 --> m312
  m243 --> m312
  m244 --> m312
  m245 --> m312
  m246 --> m312
  m247 --> m312
  m248 --> m312
  m249 --> m312
  m250 --> m312
  m251 --> m312
  m252 --> m312
  m253 --> m312
  m254 --> m312
  m255 --> m312
  m256 --> m312
  m257 --> m312
  m258 --> m312
  m259 --> m312
  m260 --> m312
  m261 --> m312
  m262 --> m312
  m263 --> m312
  m264 --> m312
  m265 --> m312
  m266 --> m312
  m267 --> m312
  m268 --> m312
  m269 --> m312
  m270 --> m312
  m271 --> m312
  m272 --> m312
  m273 --> m312
  m274 --> m312
  m275 --> m312
  m276 --> m312
  m277 --> m312
  m278 --> m312
  m279 --> m312
  m280 --> m312
  m281 --> m312
  m282 --> m312
  m283 --> m312
  m284 --> m312
  m285 --> m312
  m286 --> m312
  m287 --> m312
  m288 --> m312
  m137 --> m312
  m138 --> m312
  m289 --> m312
  m290 --> m312
  m293 --> m312
  m16 --> m313
  m294 --> m313
  m25 --> m313
  m291 --> m313
  m42 --> m313
  m16 --> m314
  m17 --> m314
  m295 --> m314
  m291 --> m314
  m16 --> m315
  m17 --> m315
  m296 --> m315
  m291 --> m315
  m16 --> m316
  m297 --> m316
  m291 --> m316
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
  m16 --> m328
  m309 --> m328
  m16 --> m329
  m310 --> m329
  m16 --> m330
  m311 --> m330
  m312 --> m331
  m313 --> m331
  m314 --> m331
  m315 --> m331
  m316 --> m331
  m330 --> m331
  m317 --> m331
  m318 --> m331
  m319 --> m331
  m320 --> m331
  m321 --> m331
  m322 --> m331
  m323 --> m331
  m324 --> m331
  m325 --> m331
  m326 --> m331
  m327 --> m331
  m328 --> m331
  m329 --> m331
  m22 --> m332
  m21 --> m332
  m291 --> m332
  m26 --> m332
  m294 --> m332
  m295 --> m332
  m296 --> m332
  m297 --> m332
  m31 --> m332
  m290 --> m332
  m46 --> m332
  m47 --> m332
  m49 --> m332
  m53 --> m332
  m61 --> m332
  m63 --> m332
  m98 --> m332
  m101 --> m332
  m102 --> m332
  m103 --> m332
  m104 --> m332
  m105 --> m332
  m108 --> m332
  m109 --> m332
  m110 --> m332
  m111 --> m332
  m112 --> m332
  m113 --> m332
  m114 --> m332
  m115 --> m332
  m116 --> m332
  m118 --> m332
  m120 --> m332
  m121 --> m332
  m122 --> m332
  m123 --> m332
  m124 --> m332
  m125 --> m332
  m126 --> m332
  m127 --> m332
  m128 --> m332
  m129 --> m332
  m130 --> m332
  m131 --> m332
  m132 --> m332
  m133 --> m332
  m134 --> m332
  m135 --> m332
  m136 --> m332
  m137 --> m332
  m138 --> m332
  m139 --> m332
  m140 --> m332
  m141 --> m332
  m142 --> m332
  m143 --> m332
  m144 --> m332
  m145 --> m332
  m146 --> m332
  m147 --> m332
  m148 --> m332
  m149 --> m332
  m150 --> m332
  m151 --> m332
  m152 --> m332
  m153 --> m332
  m154 --> m332
  m155 --> m332
  m156 --> m332
  m157 --> m332
  m158 --> m332
  m159 --> m332
  m160 --> m332
  m161 --> m332
  m162 --> m332
  m163 --> m332
  m164 --> m332
  m165 --> m332
  m166 --> m332
  m167 --> m332
  m168 --> m332
  m169 --> m332
  m171 --> m332
  m172 --> m332
  m173 --> m332
  m174 --> m332
  m175 --> m332
  m176 --> m332
  m178 --> m332
  m179 --> m332
  m180 --> m332
  m181 --> m332
  m182 --> m332
  m183 --> m332
  m184 --> m332
  m185 --> m332
  m186 --> m332
  m187 --> m332
  m188 --> m332
  m189 --> m332
  m190 --> m332
  m191 --> m332
  m192 --> m332
  m193 --> m332
  m194 --> m332
  m195 --> m332
  m196 --> m332
  m197 --> m332
  m198 --> m332
  m200 --> m332
  m201 --> m332
  m202 --> m332
  m203 --> m332
  m204 --> m332
  m205 --> m332
  m207 --> m332
  m208 --> m332
  m209 --> m332
  m211 --> m332
  m212 --> m332
  m213 --> m332
  m214 --> m332
  m215 --> m332
  m216 --> m332
  m217 --> m332
  m218 --> m332
  m219 --> m332
  m220 --> m332
  m221 --> m332
  m222 --> m332
  m223 --> m332
  m224 --> m332
  m225 --> m332
  m226 --> m332
  m227 --> m332
  m228 --> m332
  m229 --> m332
  m230 --> m332
  m231 --> m332
  m232 --> m332
  m233 --> m332
  m234 --> m332
  m235 --> m332
  m236 --> m332
  m237 --> m332
  m238 --> m332
  m239 --> m332
  m240 --> m332
  m241 --> m332
  m242 --> m332
  m243 --> m332
  m244 --> m332
  m245 --> m332
  m246 --> m332
  m247 --> m332
  m248 --> m332
  m249 --> m332
  m250 --> m332
  m251 --> m332
  m252 --> m332
  m253 --> m332
  m254 --> m332
  m255 --> m332
  m256 --> m332
  m257 --> m332
  m258 --> m332
  m259 --> m332
  m260 --> m332
  m261 --> m332
  m262 --> m332
  m263 --> m332
  m264 --> m332
  m265 --> m332
  m266 --> m332
  m267 --> m332
  m268 --> m332
  m269 --> m332
  m270 --> m332
  m271 --> m332
  m272 --> m332
  m273 --> m332
  m274 --> m332
  m275 --> m332
  m276 --> m332
  m277 --> m332
  m278 --> m332
  m279 --> m332
  m280 --> m332
  m281 --> m332
  m282 --> m332
  m283 --> m332
  m284 --> m332
  m285 --> m332
  m286 --> m332
  m287 --> m332
  m288 --> m332
  m289 --> m332
  m306 --> m332
  m66 --> m332
  m92 --> m332
  m93 --> m332
  m311 --> m332
  m298 --> m332
  m299 --> m332
  m301 --> m332
  m18 --> m333
  m20 --> m333
  m331 --> m333
  m332 --> m333
```
