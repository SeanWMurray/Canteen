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
    m260["ITA.S3.CorporateYear"]
    m261["ITA.S50.BadDebtPersonalUse"]
    m262["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m263["Lemmas.SuperficialLoss"]
    m264["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m265["Transactions.SpouseRepurchase"]
    m266["Transactions.SiblingAndLateRepurchase"]
    m267["Transactions.TfsaContribution"]
    m268["Transactions.HoldcoRepurchase"]
    m269["Transactions.Crystallization"]
    m270["Transactions.SaleThroughHoldco"]
    m271["Transactions.PostMortemPipeline"]
    m272["Transactions.EstateFreeze"]
    m273["Transactions.DonatingShares"]
    m274["Transactions.InvestmentIncomeIntegration"]
    m275["Transactions.EligibleDesignation"]
    m276["Transactions.CrystallizationMinimumTax"]
    m277["Transactions.DebtSwap"]
    m278["Transactions.AttendantCare"]
    m279["Transactions.PensionSplit"]
    m280["Transactions.SalaryOrDividend"]
    m281["Transactions.SupportArrears"]
    m282["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m283["Blueprints.SuperficialLoss"]
    m284["Blueprints.SpouseRepurchase"]
    m285["Blueprints.SiblingAndLateRepurchase"]
    m286["Blueprints.TfsaContribution"]
    m287["Blueprints.HoldcoRepurchase"]
    m288["Blueprints.Crystallization"]
    m289["Blueprints.SaleThroughHoldco"]
    m290["Blueprints.PostMortemPipeline"]
    m291["Blueprints.EstateFreeze"]
    m292["Blueprints.DonatingShares"]
    m293["Blueprints.InvestmentIncomeIntegration"]
    m294["Blueprints.EligibleDesignation"]
    m295["Blueprints.CrystallizationMinimumTax"]
    m296["Blueprints.DebtSwap"]
    m297["Blueprints.AttendantCare"]
    m298["Blueprints.PensionSplit"]
    m299["Blueprints.SalaryOrDividend"]
    m300["Blueprints.SupportArrears"]
    m301["Blueprints.SisterCompanyRepurchase"]
    m302["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m303["Graphs.All"]
  end
  subgraph Root["Root"]
    m304["Canteen"]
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
  m43 --> m260
  m44 --> m260
  m56 --> m260
  m106 --> m260
  m97 --> m260
  m107 --> m260
  m99 --> m260
  m59 --> m260
  m12 --> m261
  m10 --> m261
  m2 --> m261
  m23 --> m262
  m23 --> m263
  m37 --> m264
  m24 --> m265
  m263 --> m265
  m27 --> m265
  m28 --> m265
  m24 --> m266
  m28 --> m266
  m263 --> m266
  m36 --> m267
  m28 --> m267
  m36 --> m268
  m27 --> m268
  m29 --> m268
  m51 --> m269
  m52 --> m269
  m55 --> m269
  m27 --> m269
  m56 --> m270
  m59 --> m270
  m47 --> m271
  m51 --> m271
  m55 --> m271
  m60 --> m272
  m95 --> m272
  m100 --> m273
  m91 --> m274
  m97 --> m274
  m91 --> m275
  m99 --> m275
  m100 --> m276
  m100 --> m277
  m27 --> m277
  m100 --> m278
  m100 --> m279
  m100 --> m280
  m96 --> m280
  m100 --> m281
  m37 --> m282
  m29 --> m282
  m16 --> m283
  m263 --> m283
  m26 --> m283
  m27 --> m283
  m28 --> m283
  m31 --> m283
  m46 --> m283
  m47 --> m283
  m49 --> m283
  m53 --> m283
  m58 --> m283
  m60 --> m283
  m61 --> m283
  m62 --> m283
  m63 --> m283
  m64 --> m283
  m66 --> m283
  m67 --> m283
  m92 --> m283
  m93 --> m283
  m94 --> m283
  m95 --> m283
  m98 --> m283
  m100 --> m283
  m101 --> m283
  m102 --> m283
  m103 --> m283
  m104 --> m283
  m105 --> m283
  m108 --> m283
  m109 --> m283
  m110 --> m283
  m111 --> m283
  m112 --> m283
  m113 --> m283
  m114 --> m283
  m115 --> m283
  m116 --> m283
  m117 --> m283
  m118 --> m283
  m120 --> m283
  m121 --> m283
  m122 --> m283
  m123 --> m283
  m124 --> m283
  m125 --> m283
  m126 --> m283
  m127 --> m283
  m128 --> m283
  m129 --> m283
  m130 --> m283
  m131 --> m283
  m132 --> m283
  m133 --> m283
  m134 --> m283
  m135 --> m283
  m136 --> m283
  m139 --> m283
  m140 --> m283
  m141 --> m283
  m142 --> m283
  m143 --> m283
  m144 --> m283
  m145 --> m283
  m146 --> m283
  m147 --> m283
  m148 --> m283
  m149 --> m283
  m150 --> m283
  m151 --> m283
  m152 --> m283
  m153 --> m283
  m154 --> m283
  m155 --> m283
  m156 --> m283
  m157 --> m283
  m158 --> m283
  m159 --> m283
  m160 --> m283
  m161 --> m283
  m162 --> m283
  m163 --> m283
  m164 --> m283
  m165 --> m283
  m166 --> m283
  m167 --> m283
  m168 --> m283
  m169 --> m283
  m171 --> m283
  m172 --> m283
  m173 --> m283
  m174 --> m283
  m175 --> m283
  m176 --> m283
  m178 --> m283
  m179 --> m283
  m180 --> m283
  m181 --> m283
  m182 --> m283
  m183 --> m283
  m184 --> m283
  m185 --> m283
  m186 --> m283
  m187 --> m283
  m188 --> m283
  m189 --> m283
  m190 --> m283
  m191 --> m283
  m192 --> m283
  m193 --> m283
  m194 --> m283
  m195 --> m283
  m196 --> m283
  m197 --> m283
  m198 --> m283
  m199 --> m283
  m200 --> m283
  m201 --> m283
  m202 --> m283
  m203 --> m283
  m204 --> m283
  m205 --> m283
  m207 --> m283
  m208 --> m283
  m209 --> m283
  m211 --> m283
  m212 --> m283
  m213 --> m283
  m214 --> m283
  m215 --> m283
  m216 --> m283
  m217 --> m283
  m218 --> m283
  m219 --> m283
  m220 --> m283
  m221 --> m283
  m222 --> m283
  m223 --> m283
  m224 --> m283
  m225 --> m283
  m226 --> m283
  m227 --> m283
  m228 --> m283
  m229 --> m283
  m230 --> m283
  m231 --> m283
  m232 --> m283
  m233 --> m283
  m234 --> m283
  m235 --> m283
  m236 --> m283
  m237 --> m283
  m238 --> m283
  m239 --> m283
  m240 --> m283
  m241 --> m283
  m242 --> m283
  m243 --> m283
  m244 --> m283
  m245 --> m283
  m246 --> m283
  m247 --> m283
  m248 --> m283
  m249 --> m283
  m250 --> m283
  m251 --> m283
  m252 --> m283
  m253 --> m283
  m254 --> m283
  m255 --> m283
  m256 --> m283
  m257 --> m283
  m258 --> m283
  m259 --> m283
  m137 --> m283
  m138 --> m283
  m260 --> m283
  m261 --> m283
  m264 --> m283
  m16 --> m284
  m265 --> m284
  m25 --> m284
  m262 --> m284
  m42 --> m284
  m16 --> m285
  m17 --> m285
  m266 --> m285
  m262 --> m285
  m16 --> m286
  m17 --> m286
  m267 --> m286
  m262 --> m286
  m16 --> m287
  m268 --> m287
  m262 --> m287
  m16 --> m288
  m269 --> m288
  m16 --> m289
  m270 --> m289
  m16 --> m290
  m271 --> m290
  m16 --> m291
  m272 --> m291
  m16 --> m292
  m273 --> m292
  m16 --> m293
  m274 --> m293
  m16 --> m294
  m275 --> m294
  m16 --> m295
  m276 --> m295
  m16 --> m296
  m277 --> m296
  m16 --> m297
  m278 --> m297
  m16 --> m298
  m279 --> m298
  m16 --> m299
  m280 --> m299
  m16 --> m300
  m281 --> m300
  m16 --> m301
  m282 --> m301
  m283 --> m302
  m284 --> m302
  m285 --> m302
  m286 --> m302
  m287 --> m302
  m301 --> m302
  m288 --> m302
  m289 --> m302
  m290 --> m302
  m291 --> m302
  m292 --> m302
  m293 --> m302
  m294 --> m302
  m295 --> m302
  m296 --> m302
  m297 --> m302
  m298 --> m302
  m299 --> m302
  m300 --> m302
  m22 --> m303
  m21 --> m303
  m262 --> m303
  m26 --> m303
  m265 --> m303
  m266 --> m303
  m267 --> m303
  m268 --> m303
  m31 --> m303
  m261 --> m303
  m46 --> m303
  m47 --> m303
  m49 --> m303
  m53 --> m303
  m61 --> m303
  m63 --> m303
  m98 --> m303
  m101 --> m303
  m102 --> m303
  m103 --> m303
  m104 --> m303
  m105 --> m303
  m108 --> m303
  m109 --> m303
  m110 --> m303
  m111 --> m303
  m112 --> m303
  m113 --> m303
  m114 --> m303
  m115 --> m303
  m116 --> m303
  m117 --> m303
  m118 --> m303
  m120 --> m303
  m121 --> m303
  m122 --> m303
  m123 --> m303
  m124 --> m303
  m125 --> m303
  m126 --> m303
  m127 --> m303
  m128 --> m303
  m129 --> m303
  m130 --> m303
  m131 --> m303
  m132 --> m303
  m133 --> m303
  m134 --> m303
  m135 --> m303
  m136 --> m303
  m137 --> m303
  m138 --> m303
  m139 --> m303
  m140 --> m303
  m141 --> m303
  m142 --> m303
  m143 --> m303
  m144 --> m303
  m145 --> m303
  m146 --> m303
  m147 --> m303
  m148 --> m303
  m149 --> m303
  m150 --> m303
  m151 --> m303
  m152 --> m303
  m153 --> m303
  m154 --> m303
  m155 --> m303
  m156 --> m303
  m157 --> m303
  m158 --> m303
  m159 --> m303
  m160 --> m303
  m161 --> m303
  m162 --> m303
  m163 --> m303
  m164 --> m303
  m165 --> m303
  m166 --> m303
  m167 --> m303
  m168 --> m303
  m169 --> m303
  m171 --> m303
  m172 --> m303
  m173 --> m303
  m174 --> m303
  m175 --> m303
  m176 --> m303
  m178 --> m303
  m179 --> m303
  m180 --> m303
  m181 --> m303
  m182 --> m303
  m183 --> m303
  m184 --> m303
  m185 --> m303
  m186 --> m303
  m187 --> m303
  m188 --> m303
  m189 --> m303
  m190 --> m303
  m191 --> m303
  m192 --> m303
  m193 --> m303
  m194 --> m303
  m195 --> m303
  m196 --> m303
  m197 --> m303
  m198 --> m303
  m199 --> m303
  m200 --> m303
  m201 --> m303
  m202 --> m303
  m203 --> m303
  m204 --> m303
  m205 --> m303
  m207 --> m303
  m208 --> m303
  m209 --> m303
  m211 --> m303
  m212 --> m303
  m213 --> m303
  m214 --> m303
  m215 --> m303
  m216 --> m303
  m217 --> m303
  m218 --> m303
  m219 --> m303
  m220 --> m303
  m221 --> m303
  m222 --> m303
  m223 --> m303
  m224 --> m303
  m225 --> m303
  m226 --> m303
  m227 --> m303
  m228 --> m303
  m229 --> m303
  m230 --> m303
  m231 --> m303
  m232 --> m303
  m233 --> m303
  m234 --> m303
  m235 --> m303
  m236 --> m303
  m237 --> m303
  m238 --> m303
  m239 --> m303
  m240 --> m303
  m241 --> m303
  m242 --> m303
  m243 --> m303
  m244 --> m303
  m245 --> m303
  m246 --> m303
  m247 --> m303
  m248 --> m303
  m249 --> m303
  m250 --> m303
  m251 --> m303
  m252 --> m303
  m253 --> m303
  m254 --> m303
  m255 --> m303
  m256 --> m303
  m257 --> m303
  m258 --> m303
  m259 --> m303
  m260 --> m303
  m277 --> m303
  m66 --> m303
  m92 --> m303
  m93 --> m303
  m282 --> m303
  m269 --> m303
  m270 --> m303
  m272 --> m303
  m18 --> m304
  m20 --> m304
  m302 --> m304
  m303 --> m304
```
