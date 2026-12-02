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
    m224["ITA.S3.CorporateYear"]
    m225["ITA.S50.BadDebtPersonalUse"]
    m226["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m227["Lemmas.SuperficialLoss"]
    m228["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m229["Transactions.SpouseRepurchase"]
    m230["Transactions.SiblingAndLateRepurchase"]
    m231["Transactions.TfsaContribution"]
    m232["Transactions.HoldcoRepurchase"]
    m233["Transactions.Crystallization"]
    m234["Transactions.SaleThroughHoldco"]
    m235["Transactions.PostMortemPipeline"]
    m236["Transactions.EstateFreeze"]
    m237["Transactions.DonatingShares"]
    m238["Transactions.InvestmentIncomeIntegration"]
    m239["Transactions.EligibleDesignation"]
    m240["Transactions.CrystallizationMinimumTax"]
    m241["Transactions.DebtSwap"]
    m242["Transactions.AttendantCare"]
    m243["Transactions.PensionSplit"]
    m244["Transactions.SalaryOrDividend"]
    m245["Transactions.SupportArrears"]
    m246["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m247["Blueprints.SuperficialLoss"]
    m248["Blueprints.SpouseRepurchase"]
    m249["Blueprints.SiblingAndLateRepurchase"]
    m250["Blueprints.TfsaContribution"]
    m251["Blueprints.HoldcoRepurchase"]
    m252["Blueprints.Crystallization"]
    m253["Blueprints.SaleThroughHoldco"]
    m254["Blueprints.PostMortemPipeline"]
    m255["Blueprints.EstateFreeze"]
    m256["Blueprints.DonatingShares"]
    m257["Blueprints.InvestmentIncomeIntegration"]
    m258["Blueprints.EligibleDesignation"]
    m259["Blueprints.CrystallizationMinimumTax"]
    m260["Blueprints.DebtSwap"]
    m261["Blueprints.AttendantCare"]
    m262["Blueprints.PensionSplit"]
    m263["Blueprints.SalaryOrDividend"]
    m264["Blueprints.SupportArrears"]
    m265["Blueprints.SisterCompanyRepurchase"]
    m266["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m267["Graphs.All"]
  end
  subgraph Root["Root"]
    m268["Canteen"]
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
  m43 --> m224
  m44 --> m224
  m56 --> m224
  m106 --> m224
  m97 --> m224
  m107 --> m224
  m99 --> m224
  m59 --> m224
  m12 --> m225
  m10 --> m225
  m2 --> m225
  m23 --> m226
  m23 --> m227
  m37 --> m228
  m24 --> m229
  m227 --> m229
  m27 --> m229
  m28 --> m229
  m24 --> m230
  m28 --> m230
  m227 --> m230
  m36 --> m231
  m28 --> m231
  m36 --> m232
  m27 --> m232
  m29 --> m232
  m51 --> m233
  m52 --> m233
  m55 --> m233
  m27 --> m233
  m56 --> m234
  m59 --> m234
  m47 --> m235
  m51 --> m235
  m55 --> m235
  m60 --> m236
  m95 --> m236
  m100 --> m237
  m91 --> m238
  m97 --> m238
  m91 --> m239
  m99 --> m239
  m100 --> m240
  m100 --> m241
  m27 --> m241
  m100 --> m242
  m100 --> m243
  m100 --> m244
  m96 --> m244
  m100 --> m245
  m37 --> m246
  m29 --> m246
  m16 --> m247
  m227 --> m247
  m26 --> m247
  m27 --> m247
  m28 --> m247
  m31 --> m247
  m46 --> m247
  m47 --> m247
  m49 --> m247
  m53 --> m247
  m58 --> m247
  m60 --> m247
  m61 --> m247
  m62 --> m247
  m63 --> m247
  m64 --> m247
  m66 --> m247
  m67 --> m247
  m92 --> m247
  m93 --> m247
  m94 --> m247
  m95 --> m247
  m98 --> m247
  m100 --> m247
  m101 --> m247
  m102 --> m247
  m103 --> m247
  m104 --> m247
  m105 --> m247
  m108 --> m247
  m109 --> m247
  m110 --> m247
  m111 --> m247
  m112 --> m247
  m113 --> m247
  m114 --> m247
  m115 --> m247
  m116 --> m247
  m117 --> m247
  m118 --> m247
  m120 --> m247
  m121 --> m247
  m122 --> m247
  m123 --> m247
  m124 --> m247
  m125 --> m247
  m126 --> m247
  m127 --> m247
  m128 --> m247
  m129 --> m247
  m130 --> m247
  m131 --> m247
  m132 --> m247
  m133 --> m247
  m134 --> m247
  m135 --> m247
  m136 --> m247
  m139 --> m247
  m140 --> m247
  m141 --> m247
  m142 --> m247
  m143 --> m247
  m144 --> m247
  m145 --> m247
  m146 --> m247
  m147 --> m247
  m148 --> m247
  m149 --> m247
  m150 --> m247
  m151 --> m247
  m152 --> m247
  m153 --> m247
  m154 --> m247
  m155 --> m247
  m156 --> m247
  m157 --> m247
  m158 --> m247
  m159 --> m247
  m160 --> m247
  m161 --> m247
  m162 --> m247
  m163 --> m247
  m164 --> m247
  m165 --> m247
  m166 --> m247
  m167 --> m247
  m168 --> m247
  m169 --> m247
  m171 --> m247
  m172 --> m247
  m173 --> m247
  m174 --> m247
  m175 --> m247
  m176 --> m247
  m178 --> m247
  m179 --> m247
  m180 --> m247
  m181 --> m247
  m182 --> m247
  m183 --> m247
  m184 --> m247
  m185 --> m247
  m186 --> m247
  m187 --> m247
  m188 --> m247
  m189 --> m247
  m190 --> m247
  m191 --> m247
  m192 --> m247
  m193 --> m247
  m194 --> m247
  m195 --> m247
  m196 --> m247
  m197 --> m247
  m198 --> m247
  m199 --> m247
  m200 --> m247
  m201 --> m247
  m202 --> m247
  m203 --> m247
  m204 --> m247
  m205 --> m247
  m207 --> m247
  m208 --> m247
  m209 --> m247
  m211 --> m247
  m212 --> m247
  m213 --> m247
  m214 --> m247
  m215 --> m247
  m216 --> m247
  m217 --> m247
  m218 --> m247
  m219 --> m247
  m220 --> m247
  m221 --> m247
  m222 --> m247
  m223 --> m247
  m137 --> m247
  m138 --> m247
  m224 --> m247
  m225 --> m247
  m228 --> m247
  m16 --> m248
  m229 --> m248
  m25 --> m248
  m226 --> m248
  m42 --> m248
  m16 --> m249
  m17 --> m249
  m230 --> m249
  m226 --> m249
  m16 --> m250
  m17 --> m250
  m231 --> m250
  m226 --> m250
  m16 --> m251
  m232 --> m251
  m226 --> m251
  m16 --> m252
  m233 --> m252
  m16 --> m253
  m234 --> m253
  m16 --> m254
  m235 --> m254
  m16 --> m255
  m236 --> m255
  m16 --> m256
  m237 --> m256
  m16 --> m257
  m238 --> m257
  m16 --> m258
  m239 --> m258
  m16 --> m259
  m240 --> m259
  m16 --> m260
  m241 --> m260
  m16 --> m261
  m242 --> m261
  m16 --> m262
  m243 --> m262
  m16 --> m263
  m244 --> m263
  m16 --> m264
  m245 --> m264
  m16 --> m265
  m246 --> m265
  m247 --> m266
  m248 --> m266
  m249 --> m266
  m250 --> m266
  m251 --> m266
  m265 --> m266
  m252 --> m266
  m253 --> m266
  m254 --> m266
  m255 --> m266
  m256 --> m266
  m257 --> m266
  m258 --> m266
  m259 --> m266
  m260 --> m266
  m261 --> m266
  m262 --> m266
  m263 --> m266
  m264 --> m266
  m22 --> m267
  m21 --> m267
  m226 --> m267
  m26 --> m267
  m229 --> m267
  m230 --> m267
  m231 --> m267
  m232 --> m267
  m31 --> m267
  m225 --> m267
  m46 --> m267
  m47 --> m267
  m49 --> m267
  m53 --> m267
  m61 --> m267
  m63 --> m267
  m98 --> m267
  m101 --> m267
  m102 --> m267
  m103 --> m267
  m104 --> m267
  m105 --> m267
  m108 --> m267
  m109 --> m267
  m110 --> m267
  m111 --> m267
  m112 --> m267
  m113 --> m267
  m114 --> m267
  m115 --> m267
  m116 --> m267
  m117 --> m267
  m118 --> m267
  m120 --> m267
  m121 --> m267
  m122 --> m267
  m123 --> m267
  m124 --> m267
  m125 --> m267
  m126 --> m267
  m127 --> m267
  m128 --> m267
  m129 --> m267
  m130 --> m267
  m131 --> m267
  m132 --> m267
  m133 --> m267
  m134 --> m267
  m135 --> m267
  m136 --> m267
  m137 --> m267
  m138 --> m267
  m139 --> m267
  m140 --> m267
  m141 --> m267
  m142 --> m267
  m143 --> m267
  m144 --> m267
  m145 --> m267
  m146 --> m267
  m147 --> m267
  m148 --> m267
  m149 --> m267
  m150 --> m267
  m151 --> m267
  m152 --> m267
  m153 --> m267
  m154 --> m267
  m155 --> m267
  m156 --> m267
  m157 --> m267
  m158 --> m267
  m159 --> m267
  m160 --> m267
  m161 --> m267
  m162 --> m267
  m163 --> m267
  m164 --> m267
  m165 --> m267
  m166 --> m267
  m167 --> m267
  m168 --> m267
  m169 --> m267
  m171 --> m267
  m172 --> m267
  m173 --> m267
  m174 --> m267
  m175 --> m267
  m176 --> m267
  m178 --> m267
  m179 --> m267
  m180 --> m267
  m181 --> m267
  m182 --> m267
  m183 --> m267
  m184 --> m267
  m185 --> m267
  m186 --> m267
  m187 --> m267
  m188 --> m267
  m189 --> m267
  m190 --> m267
  m191 --> m267
  m192 --> m267
  m193 --> m267
  m194 --> m267
  m195 --> m267
  m196 --> m267
  m197 --> m267
  m198 --> m267
  m199 --> m267
  m200 --> m267
  m201 --> m267
  m202 --> m267
  m203 --> m267
  m204 --> m267
  m205 --> m267
  m207 --> m267
  m208 --> m267
  m209 --> m267
  m211 --> m267
  m212 --> m267
  m213 --> m267
  m214 --> m267
  m215 --> m267
  m216 --> m267
  m217 --> m267
  m218 --> m267
  m219 --> m267
  m220 --> m267
  m221 --> m267
  m222 --> m267
  m223 --> m267
  m224 --> m267
  m241 --> m267
  m66 --> m267
  m92 --> m267
  m93 --> m267
  m246 --> m267
  m233 --> m267
  m234 --> m267
  m236 --> m267
  m18 --> m268
  m20 --> m268
  m266 --> m268
  m267 --> m268
```
