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
    m253["ITA.S3.CorporateYear"]
    m254["ITA.S50.BadDebtPersonalUse"]
    m255["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m256["Lemmas.SuperficialLoss"]
    m257["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m258["Transactions.SpouseRepurchase"]
    m259["Transactions.SiblingAndLateRepurchase"]
    m260["Transactions.TfsaContribution"]
    m261["Transactions.HoldcoRepurchase"]
    m262["Transactions.Crystallization"]
    m263["Transactions.SaleThroughHoldco"]
    m264["Transactions.PostMortemPipeline"]
    m265["Transactions.EstateFreeze"]
    m266["Transactions.DonatingShares"]
    m267["Transactions.InvestmentIncomeIntegration"]
    m268["Transactions.EligibleDesignation"]
    m269["Transactions.CrystallizationMinimumTax"]
    m270["Transactions.DebtSwap"]
    m271["Transactions.AttendantCare"]
    m272["Transactions.PensionSplit"]
    m273["Transactions.SalaryOrDividend"]
    m274["Transactions.SupportArrears"]
    m275["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m276["Blueprints.SuperficialLoss"]
    m277["Blueprints.SpouseRepurchase"]
    m278["Blueprints.SiblingAndLateRepurchase"]
    m279["Blueprints.TfsaContribution"]
    m280["Blueprints.HoldcoRepurchase"]
    m281["Blueprints.Crystallization"]
    m282["Blueprints.SaleThroughHoldco"]
    m283["Blueprints.PostMortemPipeline"]
    m284["Blueprints.EstateFreeze"]
    m285["Blueprints.DonatingShares"]
    m286["Blueprints.InvestmentIncomeIntegration"]
    m287["Blueprints.EligibleDesignation"]
    m288["Blueprints.CrystallizationMinimumTax"]
    m289["Blueprints.DebtSwap"]
    m290["Blueprints.AttendantCare"]
    m291["Blueprints.PensionSplit"]
    m292["Blueprints.SalaryOrDividend"]
    m293["Blueprints.SupportArrears"]
    m294["Blueprints.SisterCompanyRepurchase"]
    m295["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m296["Graphs.All"]
  end
  subgraph Root["Root"]
    m297["Canteen"]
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
  m43 --> m253
  m44 --> m253
  m56 --> m253
  m106 --> m253
  m97 --> m253
  m107 --> m253
  m99 --> m253
  m59 --> m253
  m12 --> m254
  m10 --> m254
  m2 --> m254
  m23 --> m255
  m23 --> m256
  m37 --> m257
  m24 --> m258
  m256 --> m258
  m27 --> m258
  m28 --> m258
  m24 --> m259
  m28 --> m259
  m256 --> m259
  m36 --> m260
  m28 --> m260
  m36 --> m261
  m27 --> m261
  m29 --> m261
  m51 --> m262
  m52 --> m262
  m55 --> m262
  m27 --> m262
  m56 --> m263
  m59 --> m263
  m47 --> m264
  m51 --> m264
  m55 --> m264
  m60 --> m265
  m95 --> m265
  m100 --> m266
  m91 --> m267
  m97 --> m267
  m91 --> m268
  m99 --> m268
  m100 --> m269
  m100 --> m270
  m27 --> m270
  m100 --> m271
  m100 --> m272
  m100 --> m273
  m96 --> m273
  m100 --> m274
  m37 --> m275
  m29 --> m275
  m16 --> m276
  m256 --> m276
  m26 --> m276
  m27 --> m276
  m28 --> m276
  m31 --> m276
  m46 --> m276
  m47 --> m276
  m49 --> m276
  m53 --> m276
  m58 --> m276
  m60 --> m276
  m61 --> m276
  m62 --> m276
  m63 --> m276
  m64 --> m276
  m66 --> m276
  m67 --> m276
  m92 --> m276
  m93 --> m276
  m94 --> m276
  m95 --> m276
  m98 --> m276
  m100 --> m276
  m101 --> m276
  m102 --> m276
  m103 --> m276
  m104 --> m276
  m105 --> m276
  m108 --> m276
  m109 --> m276
  m110 --> m276
  m111 --> m276
  m112 --> m276
  m113 --> m276
  m114 --> m276
  m115 --> m276
  m116 --> m276
  m117 --> m276
  m118 --> m276
  m120 --> m276
  m121 --> m276
  m122 --> m276
  m123 --> m276
  m124 --> m276
  m125 --> m276
  m126 --> m276
  m127 --> m276
  m128 --> m276
  m129 --> m276
  m130 --> m276
  m131 --> m276
  m132 --> m276
  m133 --> m276
  m134 --> m276
  m135 --> m276
  m136 --> m276
  m139 --> m276
  m140 --> m276
  m141 --> m276
  m142 --> m276
  m143 --> m276
  m144 --> m276
  m145 --> m276
  m146 --> m276
  m147 --> m276
  m148 --> m276
  m149 --> m276
  m150 --> m276
  m151 --> m276
  m152 --> m276
  m153 --> m276
  m154 --> m276
  m155 --> m276
  m156 --> m276
  m157 --> m276
  m158 --> m276
  m159 --> m276
  m160 --> m276
  m161 --> m276
  m162 --> m276
  m163 --> m276
  m164 --> m276
  m165 --> m276
  m166 --> m276
  m167 --> m276
  m168 --> m276
  m169 --> m276
  m171 --> m276
  m172 --> m276
  m173 --> m276
  m174 --> m276
  m175 --> m276
  m176 --> m276
  m178 --> m276
  m179 --> m276
  m180 --> m276
  m181 --> m276
  m182 --> m276
  m183 --> m276
  m184 --> m276
  m185 --> m276
  m186 --> m276
  m187 --> m276
  m188 --> m276
  m189 --> m276
  m190 --> m276
  m191 --> m276
  m192 --> m276
  m193 --> m276
  m194 --> m276
  m195 --> m276
  m196 --> m276
  m197 --> m276
  m198 --> m276
  m199 --> m276
  m200 --> m276
  m201 --> m276
  m202 --> m276
  m203 --> m276
  m204 --> m276
  m205 --> m276
  m207 --> m276
  m208 --> m276
  m209 --> m276
  m211 --> m276
  m212 --> m276
  m213 --> m276
  m214 --> m276
  m215 --> m276
  m216 --> m276
  m217 --> m276
  m218 --> m276
  m219 --> m276
  m220 --> m276
  m221 --> m276
  m222 --> m276
  m223 --> m276
  m224 --> m276
  m225 --> m276
  m226 --> m276
  m227 --> m276
  m228 --> m276
  m229 --> m276
  m230 --> m276
  m231 --> m276
  m232 --> m276
  m233 --> m276
  m234 --> m276
  m235 --> m276
  m236 --> m276
  m237 --> m276
  m238 --> m276
  m239 --> m276
  m240 --> m276
  m241 --> m276
  m242 --> m276
  m243 --> m276
  m244 --> m276
  m245 --> m276
  m246 --> m276
  m247 --> m276
  m248 --> m276
  m249 --> m276
  m250 --> m276
  m251 --> m276
  m252 --> m276
  m137 --> m276
  m138 --> m276
  m253 --> m276
  m254 --> m276
  m257 --> m276
  m16 --> m277
  m258 --> m277
  m25 --> m277
  m255 --> m277
  m42 --> m277
  m16 --> m278
  m17 --> m278
  m259 --> m278
  m255 --> m278
  m16 --> m279
  m17 --> m279
  m260 --> m279
  m255 --> m279
  m16 --> m280
  m261 --> m280
  m255 --> m280
  m16 --> m281
  m262 --> m281
  m16 --> m282
  m263 --> m282
  m16 --> m283
  m264 --> m283
  m16 --> m284
  m265 --> m284
  m16 --> m285
  m266 --> m285
  m16 --> m286
  m267 --> m286
  m16 --> m287
  m268 --> m287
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
  m276 --> m295
  m277 --> m295
  m278 --> m295
  m279 --> m295
  m280 --> m295
  m294 --> m295
  m281 --> m295
  m282 --> m295
  m283 --> m295
  m284 --> m295
  m285 --> m295
  m286 --> m295
  m287 --> m295
  m288 --> m295
  m289 --> m295
  m290 --> m295
  m291 --> m295
  m292 --> m295
  m293 --> m295
  m22 --> m296
  m21 --> m296
  m255 --> m296
  m26 --> m296
  m258 --> m296
  m259 --> m296
  m260 --> m296
  m261 --> m296
  m31 --> m296
  m254 --> m296
  m46 --> m296
  m47 --> m296
  m49 --> m296
  m53 --> m296
  m61 --> m296
  m63 --> m296
  m98 --> m296
  m101 --> m296
  m102 --> m296
  m103 --> m296
  m104 --> m296
  m105 --> m296
  m108 --> m296
  m109 --> m296
  m110 --> m296
  m111 --> m296
  m112 --> m296
  m113 --> m296
  m114 --> m296
  m115 --> m296
  m116 --> m296
  m117 --> m296
  m118 --> m296
  m120 --> m296
  m121 --> m296
  m122 --> m296
  m123 --> m296
  m124 --> m296
  m125 --> m296
  m126 --> m296
  m127 --> m296
  m128 --> m296
  m129 --> m296
  m130 --> m296
  m131 --> m296
  m132 --> m296
  m133 --> m296
  m134 --> m296
  m135 --> m296
  m136 --> m296
  m137 --> m296
  m138 --> m296
  m139 --> m296
  m140 --> m296
  m141 --> m296
  m142 --> m296
  m143 --> m296
  m144 --> m296
  m145 --> m296
  m146 --> m296
  m147 --> m296
  m148 --> m296
  m149 --> m296
  m150 --> m296
  m151 --> m296
  m152 --> m296
  m153 --> m296
  m154 --> m296
  m155 --> m296
  m156 --> m296
  m157 --> m296
  m158 --> m296
  m159 --> m296
  m160 --> m296
  m161 --> m296
  m162 --> m296
  m163 --> m296
  m164 --> m296
  m165 --> m296
  m166 --> m296
  m167 --> m296
  m168 --> m296
  m169 --> m296
  m171 --> m296
  m172 --> m296
  m173 --> m296
  m174 --> m296
  m175 --> m296
  m176 --> m296
  m178 --> m296
  m179 --> m296
  m180 --> m296
  m181 --> m296
  m182 --> m296
  m183 --> m296
  m184 --> m296
  m185 --> m296
  m186 --> m296
  m187 --> m296
  m188 --> m296
  m189 --> m296
  m190 --> m296
  m191 --> m296
  m192 --> m296
  m193 --> m296
  m194 --> m296
  m195 --> m296
  m196 --> m296
  m197 --> m296
  m198 --> m296
  m199 --> m296
  m200 --> m296
  m201 --> m296
  m202 --> m296
  m203 --> m296
  m204 --> m296
  m205 --> m296
  m207 --> m296
  m208 --> m296
  m209 --> m296
  m211 --> m296
  m212 --> m296
  m213 --> m296
  m214 --> m296
  m215 --> m296
  m216 --> m296
  m217 --> m296
  m218 --> m296
  m219 --> m296
  m220 --> m296
  m221 --> m296
  m222 --> m296
  m223 --> m296
  m224 --> m296
  m225 --> m296
  m226 --> m296
  m227 --> m296
  m228 --> m296
  m229 --> m296
  m230 --> m296
  m231 --> m296
  m232 --> m296
  m233 --> m296
  m234 --> m296
  m235 --> m296
  m236 --> m296
  m237 --> m296
  m238 --> m296
  m239 --> m296
  m240 --> m296
  m241 --> m296
  m242 --> m296
  m243 --> m296
  m244 --> m296
  m245 --> m296
  m246 --> m296
  m247 --> m296
  m248 --> m296
  m249 --> m296
  m250 --> m296
  m251 --> m296
  m252 --> m296
  m253 --> m296
  m270 --> m296
  m66 --> m296
  m92 --> m296
  m93 --> m296
  m275 --> m296
  m262 --> m296
  m263 --> m296
  m265 --> m296
  m18 --> m297
  m20 --> m297
  m295 --> m297
  m296 --> m297
```
