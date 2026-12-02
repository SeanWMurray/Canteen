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
    m222["ITA.S3.CorporateYear"]
    m223["ITA.S50.BadDebtPersonalUse"]
    m224["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m225["Lemmas.SuperficialLoss"]
    m226["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m227["Transactions.SpouseRepurchase"]
    m228["Transactions.SiblingAndLateRepurchase"]
    m229["Transactions.TfsaContribution"]
    m230["Transactions.HoldcoRepurchase"]
    m231["Transactions.Crystallization"]
    m232["Transactions.SaleThroughHoldco"]
    m233["Transactions.PostMortemPipeline"]
    m234["Transactions.EstateFreeze"]
    m235["Transactions.DonatingShares"]
    m236["Transactions.InvestmentIncomeIntegration"]
    m237["Transactions.EligibleDesignation"]
    m238["Transactions.CrystallizationMinimumTax"]
    m239["Transactions.DebtSwap"]
    m240["Transactions.AttendantCare"]
    m241["Transactions.PensionSplit"]
    m242["Transactions.SalaryOrDividend"]
    m243["Transactions.SupportArrears"]
    m244["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m245["Blueprints.SuperficialLoss"]
    m246["Blueprints.SpouseRepurchase"]
    m247["Blueprints.SiblingAndLateRepurchase"]
    m248["Blueprints.TfsaContribution"]
    m249["Blueprints.HoldcoRepurchase"]
    m250["Blueprints.Crystallization"]
    m251["Blueprints.SaleThroughHoldco"]
    m252["Blueprints.PostMortemPipeline"]
    m253["Blueprints.EstateFreeze"]
    m254["Blueprints.DonatingShares"]
    m255["Blueprints.InvestmentIncomeIntegration"]
    m256["Blueprints.EligibleDesignation"]
    m257["Blueprints.CrystallizationMinimumTax"]
    m258["Blueprints.DebtSwap"]
    m259["Blueprints.AttendantCare"]
    m260["Blueprints.PensionSplit"]
    m261["Blueprints.SalaryOrDividend"]
    m262["Blueprints.SupportArrears"]
    m263["Blueprints.SisterCompanyRepurchase"]
    m264["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m265["Graphs.All"]
  end
  subgraph Root["Root"]
    m266["Canteen"]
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
  m43 --> m222
  m44 --> m222
  m56 --> m222
  m106 --> m222
  m97 --> m222
  m107 --> m222
  m99 --> m222
  m59 --> m222
  m12 --> m223
  m10 --> m223
  m2 --> m223
  m23 --> m224
  m23 --> m225
  m37 --> m226
  m24 --> m227
  m225 --> m227
  m27 --> m227
  m28 --> m227
  m24 --> m228
  m28 --> m228
  m225 --> m228
  m36 --> m229
  m28 --> m229
  m36 --> m230
  m27 --> m230
  m29 --> m230
  m51 --> m231
  m52 --> m231
  m55 --> m231
  m27 --> m231
  m56 --> m232
  m59 --> m232
  m47 --> m233
  m51 --> m233
  m55 --> m233
  m60 --> m234
  m95 --> m234
  m100 --> m235
  m91 --> m236
  m97 --> m236
  m91 --> m237
  m99 --> m237
  m100 --> m238
  m100 --> m239
  m27 --> m239
  m100 --> m240
  m100 --> m241
  m100 --> m242
  m96 --> m242
  m100 --> m243
  m37 --> m244
  m29 --> m244
  m16 --> m245
  m225 --> m245
  m26 --> m245
  m27 --> m245
  m28 --> m245
  m31 --> m245
  m46 --> m245
  m47 --> m245
  m49 --> m245
  m53 --> m245
  m58 --> m245
  m60 --> m245
  m61 --> m245
  m62 --> m245
  m63 --> m245
  m64 --> m245
  m66 --> m245
  m67 --> m245
  m92 --> m245
  m93 --> m245
  m94 --> m245
  m95 --> m245
  m98 --> m245
  m100 --> m245
  m101 --> m245
  m102 --> m245
  m103 --> m245
  m104 --> m245
  m105 --> m245
  m108 --> m245
  m109 --> m245
  m110 --> m245
  m111 --> m245
  m112 --> m245
  m113 --> m245
  m114 --> m245
  m115 --> m245
  m116 --> m245
  m117 --> m245
  m118 --> m245
  m120 --> m245
  m121 --> m245
  m122 --> m245
  m123 --> m245
  m124 --> m245
  m125 --> m245
  m126 --> m245
  m127 --> m245
  m128 --> m245
  m129 --> m245
  m130 --> m245
  m131 --> m245
  m132 --> m245
  m133 --> m245
  m134 --> m245
  m135 --> m245
  m136 --> m245
  m139 --> m245
  m140 --> m245
  m141 --> m245
  m142 --> m245
  m143 --> m245
  m144 --> m245
  m145 --> m245
  m146 --> m245
  m147 --> m245
  m148 --> m245
  m149 --> m245
  m150 --> m245
  m151 --> m245
  m152 --> m245
  m153 --> m245
  m154 --> m245
  m155 --> m245
  m156 --> m245
  m157 --> m245
  m158 --> m245
  m159 --> m245
  m160 --> m245
  m161 --> m245
  m162 --> m245
  m163 --> m245
  m164 --> m245
  m165 --> m245
  m166 --> m245
  m167 --> m245
  m168 --> m245
  m169 --> m245
  m171 --> m245
  m172 --> m245
  m173 --> m245
  m174 --> m245
  m175 --> m245
  m176 --> m245
  m178 --> m245
  m179 --> m245
  m180 --> m245
  m181 --> m245
  m182 --> m245
  m183 --> m245
  m184 --> m245
  m185 --> m245
  m186 --> m245
  m187 --> m245
  m188 --> m245
  m189 --> m245
  m190 --> m245
  m191 --> m245
  m192 --> m245
  m193 --> m245
  m194 --> m245
  m195 --> m245
  m196 --> m245
  m197 --> m245
  m198 --> m245
  m199 --> m245
  m200 --> m245
  m201 --> m245
  m202 --> m245
  m203 --> m245
  m204 --> m245
  m205 --> m245
  m207 --> m245
  m208 --> m245
  m209 --> m245
  m211 --> m245
  m212 --> m245
  m213 --> m245
  m214 --> m245
  m215 --> m245
  m216 --> m245
  m217 --> m245
  m218 --> m245
  m219 --> m245
  m220 --> m245
  m221 --> m245
  m137 --> m245
  m138 --> m245
  m222 --> m245
  m223 --> m245
  m226 --> m245
  m16 --> m246
  m227 --> m246
  m25 --> m246
  m224 --> m246
  m42 --> m246
  m16 --> m247
  m17 --> m247
  m228 --> m247
  m224 --> m247
  m16 --> m248
  m17 --> m248
  m229 --> m248
  m224 --> m248
  m16 --> m249
  m230 --> m249
  m224 --> m249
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
  m16 --> m263
  m244 --> m263
  m245 --> m264
  m246 --> m264
  m247 --> m264
  m248 --> m264
  m249 --> m264
  m263 --> m264
  m250 --> m264
  m251 --> m264
  m252 --> m264
  m253 --> m264
  m254 --> m264
  m255 --> m264
  m256 --> m264
  m257 --> m264
  m258 --> m264
  m259 --> m264
  m260 --> m264
  m261 --> m264
  m262 --> m264
  m22 --> m265
  m21 --> m265
  m224 --> m265
  m26 --> m265
  m227 --> m265
  m228 --> m265
  m229 --> m265
  m230 --> m265
  m31 --> m265
  m223 --> m265
  m46 --> m265
  m47 --> m265
  m49 --> m265
  m53 --> m265
  m61 --> m265
  m63 --> m265
  m98 --> m265
  m101 --> m265
  m102 --> m265
  m103 --> m265
  m104 --> m265
  m105 --> m265
  m108 --> m265
  m109 --> m265
  m110 --> m265
  m111 --> m265
  m112 --> m265
  m113 --> m265
  m114 --> m265
  m115 --> m265
  m116 --> m265
  m117 --> m265
  m118 --> m265
  m120 --> m265
  m121 --> m265
  m122 --> m265
  m123 --> m265
  m124 --> m265
  m125 --> m265
  m126 --> m265
  m127 --> m265
  m128 --> m265
  m129 --> m265
  m130 --> m265
  m131 --> m265
  m132 --> m265
  m133 --> m265
  m134 --> m265
  m135 --> m265
  m136 --> m265
  m137 --> m265
  m138 --> m265
  m139 --> m265
  m140 --> m265
  m141 --> m265
  m142 --> m265
  m143 --> m265
  m144 --> m265
  m145 --> m265
  m146 --> m265
  m147 --> m265
  m148 --> m265
  m149 --> m265
  m150 --> m265
  m151 --> m265
  m152 --> m265
  m153 --> m265
  m154 --> m265
  m155 --> m265
  m156 --> m265
  m157 --> m265
  m158 --> m265
  m159 --> m265
  m160 --> m265
  m161 --> m265
  m162 --> m265
  m163 --> m265
  m164 --> m265
  m165 --> m265
  m166 --> m265
  m167 --> m265
  m168 --> m265
  m169 --> m265
  m171 --> m265
  m172 --> m265
  m173 --> m265
  m174 --> m265
  m175 --> m265
  m176 --> m265
  m178 --> m265
  m179 --> m265
  m180 --> m265
  m181 --> m265
  m182 --> m265
  m183 --> m265
  m184 --> m265
  m185 --> m265
  m186 --> m265
  m187 --> m265
  m188 --> m265
  m189 --> m265
  m190 --> m265
  m191 --> m265
  m192 --> m265
  m193 --> m265
  m194 --> m265
  m195 --> m265
  m196 --> m265
  m197 --> m265
  m198 --> m265
  m199 --> m265
  m200 --> m265
  m201 --> m265
  m202 --> m265
  m203 --> m265
  m204 --> m265
  m205 --> m265
  m207 --> m265
  m208 --> m265
  m209 --> m265
  m211 --> m265
  m212 --> m265
  m213 --> m265
  m214 --> m265
  m215 --> m265
  m216 --> m265
  m217 --> m265
  m218 --> m265
  m219 --> m265
  m220 --> m265
  m221 --> m265
  m222 --> m265
  m239 --> m265
  m66 --> m265
  m92 --> m265
  m93 --> m265
  m244 --> m265
  m231 --> m265
  m232 --> m265
  m234 --> m265
  m18 --> m266
  m20 --> m266
  m264 --> m266
  m265 --> m266
```
