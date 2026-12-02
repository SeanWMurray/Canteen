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
    m221["ITA.S3.CorporateYear"]
    m222["ITA.S50.BadDebtPersonalUse"]
    m223["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m224["Lemmas.SuperficialLoss"]
    m225["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m226["Transactions.SpouseRepurchase"]
    m227["Transactions.SiblingAndLateRepurchase"]
    m228["Transactions.TfsaContribution"]
    m229["Transactions.HoldcoRepurchase"]
    m230["Transactions.Crystallization"]
    m231["Transactions.SaleThroughHoldco"]
    m232["Transactions.PostMortemPipeline"]
    m233["Transactions.EstateFreeze"]
    m234["Transactions.DonatingShares"]
    m235["Transactions.InvestmentIncomeIntegration"]
    m236["Transactions.EligibleDesignation"]
    m237["Transactions.CrystallizationMinimumTax"]
    m238["Transactions.DebtSwap"]
    m239["Transactions.AttendantCare"]
    m240["Transactions.PensionSplit"]
    m241["Transactions.SalaryOrDividend"]
    m242["Transactions.SupportArrears"]
    m243["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m244["Blueprints.SuperficialLoss"]
    m245["Blueprints.SpouseRepurchase"]
    m246["Blueprints.SiblingAndLateRepurchase"]
    m247["Blueprints.TfsaContribution"]
    m248["Blueprints.HoldcoRepurchase"]
    m249["Blueprints.Crystallization"]
    m250["Blueprints.SaleThroughHoldco"]
    m251["Blueprints.PostMortemPipeline"]
    m252["Blueprints.EstateFreeze"]
    m253["Blueprints.DonatingShares"]
    m254["Blueprints.InvestmentIncomeIntegration"]
    m255["Blueprints.EligibleDesignation"]
    m256["Blueprints.CrystallizationMinimumTax"]
    m257["Blueprints.DebtSwap"]
    m258["Blueprints.AttendantCare"]
    m259["Blueprints.PensionSplit"]
    m260["Blueprints.SalaryOrDividend"]
    m261["Blueprints.SupportArrears"]
    m262["Blueprints.SisterCompanyRepurchase"]
    m263["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m264["Graphs.All"]
  end
  subgraph Root["Root"]
    m265["Canteen"]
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
  m43 --> m221
  m44 --> m221
  m56 --> m221
  m106 --> m221
  m97 --> m221
  m107 --> m221
  m99 --> m221
  m59 --> m221
  m12 --> m222
  m10 --> m222
  m2 --> m222
  m23 --> m223
  m23 --> m224
  m37 --> m225
  m24 --> m226
  m224 --> m226
  m27 --> m226
  m28 --> m226
  m24 --> m227
  m28 --> m227
  m224 --> m227
  m36 --> m228
  m28 --> m228
  m36 --> m229
  m27 --> m229
  m29 --> m229
  m51 --> m230
  m52 --> m230
  m55 --> m230
  m27 --> m230
  m56 --> m231
  m59 --> m231
  m47 --> m232
  m51 --> m232
  m55 --> m232
  m60 --> m233
  m95 --> m233
  m100 --> m234
  m91 --> m235
  m97 --> m235
  m91 --> m236
  m99 --> m236
  m100 --> m237
  m100 --> m238
  m27 --> m238
  m100 --> m239
  m100 --> m240
  m100 --> m241
  m96 --> m241
  m100 --> m242
  m37 --> m243
  m29 --> m243
  m16 --> m244
  m224 --> m244
  m26 --> m244
  m27 --> m244
  m28 --> m244
  m31 --> m244
  m46 --> m244
  m47 --> m244
  m49 --> m244
  m53 --> m244
  m58 --> m244
  m60 --> m244
  m61 --> m244
  m62 --> m244
  m63 --> m244
  m64 --> m244
  m66 --> m244
  m67 --> m244
  m92 --> m244
  m93 --> m244
  m94 --> m244
  m95 --> m244
  m98 --> m244
  m100 --> m244
  m101 --> m244
  m102 --> m244
  m103 --> m244
  m104 --> m244
  m105 --> m244
  m108 --> m244
  m109 --> m244
  m110 --> m244
  m111 --> m244
  m112 --> m244
  m113 --> m244
  m114 --> m244
  m115 --> m244
  m116 --> m244
  m117 --> m244
  m118 --> m244
  m120 --> m244
  m121 --> m244
  m122 --> m244
  m123 --> m244
  m124 --> m244
  m125 --> m244
  m126 --> m244
  m127 --> m244
  m128 --> m244
  m129 --> m244
  m130 --> m244
  m131 --> m244
  m132 --> m244
  m133 --> m244
  m134 --> m244
  m135 --> m244
  m136 --> m244
  m139 --> m244
  m140 --> m244
  m141 --> m244
  m142 --> m244
  m143 --> m244
  m144 --> m244
  m145 --> m244
  m146 --> m244
  m147 --> m244
  m148 --> m244
  m149 --> m244
  m150 --> m244
  m151 --> m244
  m152 --> m244
  m153 --> m244
  m154 --> m244
  m155 --> m244
  m156 --> m244
  m157 --> m244
  m158 --> m244
  m159 --> m244
  m160 --> m244
  m161 --> m244
  m162 --> m244
  m163 --> m244
  m164 --> m244
  m165 --> m244
  m166 --> m244
  m167 --> m244
  m168 --> m244
  m169 --> m244
  m171 --> m244
  m172 --> m244
  m173 --> m244
  m174 --> m244
  m175 --> m244
  m176 --> m244
  m178 --> m244
  m179 --> m244
  m180 --> m244
  m181 --> m244
  m182 --> m244
  m183 --> m244
  m184 --> m244
  m185 --> m244
  m186 --> m244
  m187 --> m244
  m188 --> m244
  m189 --> m244
  m190 --> m244
  m191 --> m244
  m192 --> m244
  m193 --> m244
  m194 --> m244
  m195 --> m244
  m196 --> m244
  m197 --> m244
  m198 --> m244
  m199 --> m244
  m200 --> m244
  m201 --> m244
  m202 --> m244
  m203 --> m244
  m204 --> m244
  m205 --> m244
  m207 --> m244
  m208 --> m244
  m209 --> m244
  m211 --> m244
  m212 --> m244
  m213 --> m244
  m214 --> m244
  m215 --> m244
  m216 --> m244
  m217 --> m244
  m218 --> m244
  m219 --> m244
  m220 --> m244
  m137 --> m244
  m138 --> m244
  m221 --> m244
  m222 --> m244
  m225 --> m244
  m16 --> m245
  m226 --> m245
  m25 --> m245
  m223 --> m245
  m42 --> m245
  m16 --> m246
  m17 --> m246
  m227 --> m246
  m223 --> m246
  m16 --> m247
  m17 --> m247
  m228 --> m247
  m223 --> m247
  m16 --> m248
  m229 --> m248
  m223 --> m248
  m16 --> m249
  m230 --> m249
  m16 --> m250
  m231 --> m250
  m16 --> m251
  m232 --> m251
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
  m244 --> m263
  m245 --> m263
  m246 --> m263
  m247 --> m263
  m248 --> m263
  m262 --> m263
  m249 --> m263
  m250 --> m263
  m251 --> m263
  m252 --> m263
  m253 --> m263
  m254 --> m263
  m255 --> m263
  m256 --> m263
  m257 --> m263
  m258 --> m263
  m259 --> m263
  m260 --> m263
  m261 --> m263
  m22 --> m264
  m21 --> m264
  m223 --> m264
  m26 --> m264
  m226 --> m264
  m227 --> m264
  m228 --> m264
  m229 --> m264
  m31 --> m264
  m222 --> m264
  m46 --> m264
  m47 --> m264
  m49 --> m264
  m53 --> m264
  m61 --> m264
  m63 --> m264
  m98 --> m264
  m101 --> m264
  m102 --> m264
  m103 --> m264
  m104 --> m264
  m105 --> m264
  m108 --> m264
  m109 --> m264
  m110 --> m264
  m111 --> m264
  m112 --> m264
  m113 --> m264
  m114 --> m264
  m115 --> m264
  m116 --> m264
  m117 --> m264
  m118 --> m264
  m120 --> m264
  m121 --> m264
  m122 --> m264
  m123 --> m264
  m124 --> m264
  m125 --> m264
  m126 --> m264
  m127 --> m264
  m128 --> m264
  m129 --> m264
  m130 --> m264
  m131 --> m264
  m132 --> m264
  m133 --> m264
  m134 --> m264
  m135 --> m264
  m136 --> m264
  m137 --> m264
  m138 --> m264
  m139 --> m264
  m140 --> m264
  m141 --> m264
  m142 --> m264
  m143 --> m264
  m144 --> m264
  m145 --> m264
  m146 --> m264
  m147 --> m264
  m148 --> m264
  m149 --> m264
  m150 --> m264
  m151 --> m264
  m152 --> m264
  m153 --> m264
  m154 --> m264
  m155 --> m264
  m156 --> m264
  m157 --> m264
  m158 --> m264
  m159 --> m264
  m160 --> m264
  m161 --> m264
  m162 --> m264
  m163 --> m264
  m164 --> m264
  m165 --> m264
  m166 --> m264
  m167 --> m264
  m168 --> m264
  m169 --> m264
  m171 --> m264
  m172 --> m264
  m173 --> m264
  m174 --> m264
  m175 --> m264
  m176 --> m264
  m178 --> m264
  m179 --> m264
  m180 --> m264
  m181 --> m264
  m182 --> m264
  m183 --> m264
  m184 --> m264
  m185 --> m264
  m186 --> m264
  m187 --> m264
  m188 --> m264
  m189 --> m264
  m190 --> m264
  m191 --> m264
  m192 --> m264
  m193 --> m264
  m194 --> m264
  m195 --> m264
  m196 --> m264
  m197 --> m264
  m198 --> m264
  m199 --> m264
  m200 --> m264
  m201 --> m264
  m202 --> m264
  m203 --> m264
  m204 --> m264
  m205 --> m264
  m207 --> m264
  m208 --> m264
  m209 --> m264
  m211 --> m264
  m212 --> m264
  m213 --> m264
  m214 --> m264
  m215 --> m264
  m216 --> m264
  m217 --> m264
  m218 --> m264
  m219 --> m264
  m220 --> m264
  m221 --> m264
  m238 --> m264
  m66 --> m264
  m92 --> m264
  m93 --> m264
  m243 --> m264
  m230 --> m264
  m231 --> m264
  m233 --> m264
  m18 --> m265
  m20 --> m265
  m263 --> m265
  m264 --> m265
```
