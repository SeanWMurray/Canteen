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
    m223["ITA.S3.CorporateYear"]
    m224["ITA.S50.BadDebtPersonalUse"]
    m225["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m226["Lemmas.SuperficialLoss"]
    m227["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m228["Transactions.SpouseRepurchase"]
    m229["Transactions.SiblingAndLateRepurchase"]
    m230["Transactions.TfsaContribution"]
    m231["Transactions.HoldcoRepurchase"]
    m232["Transactions.Crystallization"]
    m233["Transactions.SaleThroughHoldco"]
    m234["Transactions.PostMortemPipeline"]
    m235["Transactions.EstateFreeze"]
    m236["Transactions.DonatingShares"]
    m237["Transactions.InvestmentIncomeIntegration"]
    m238["Transactions.EligibleDesignation"]
    m239["Transactions.CrystallizationMinimumTax"]
    m240["Transactions.DebtSwap"]
    m241["Transactions.AttendantCare"]
    m242["Transactions.PensionSplit"]
    m243["Transactions.SalaryOrDividend"]
    m244["Transactions.SupportArrears"]
    m245["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m246["Blueprints.SuperficialLoss"]
    m247["Blueprints.SpouseRepurchase"]
    m248["Blueprints.SiblingAndLateRepurchase"]
    m249["Blueprints.TfsaContribution"]
    m250["Blueprints.HoldcoRepurchase"]
    m251["Blueprints.Crystallization"]
    m252["Blueprints.SaleThroughHoldco"]
    m253["Blueprints.PostMortemPipeline"]
    m254["Blueprints.EstateFreeze"]
    m255["Blueprints.DonatingShares"]
    m256["Blueprints.InvestmentIncomeIntegration"]
    m257["Blueprints.EligibleDesignation"]
    m258["Blueprints.CrystallizationMinimumTax"]
    m259["Blueprints.DebtSwap"]
    m260["Blueprints.AttendantCare"]
    m261["Blueprints.PensionSplit"]
    m262["Blueprints.SalaryOrDividend"]
    m263["Blueprints.SupportArrears"]
    m264["Blueprints.SisterCompanyRepurchase"]
    m265["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m266["Graphs.All"]
  end
  subgraph Root["Root"]
    m267["Canteen"]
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
  m43 --> m223
  m44 --> m223
  m56 --> m223
  m106 --> m223
  m97 --> m223
  m107 --> m223
  m99 --> m223
  m59 --> m223
  m12 --> m224
  m10 --> m224
  m2 --> m224
  m23 --> m225
  m23 --> m226
  m37 --> m227
  m24 --> m228
  m226 --> m228
  m27 --> m228
  m28 --> m228
  m24 --> m229
  m28 --> m229
  m226 --> m229
  m36 --> m230
  m28 --> m230
  m36 --> m231
  m27 --> m231
  m29 --> m231
  m51 --> m232
  m52 --> m232
  m55 --> m232
  m27 --> m232
  m56 --> m233
  m59 --> m233
  m47 --> m234
  m51 --> m234
  m55 --> m234
  m60 --> m235
  m95 --> m235
  m100 --> m236
  m91 --> m237
  m97 --> m237
  m91 --> m238
  m99 --> m238
  m100 --> m239
  m100 --> m240
  m27 --> m240
  m100 --> m241
  m100 --> m242
  m100 --> m243
  m96 --> m243
  m100 --> m244
  m37 --> m245
  m29 --> m245
  m16 --> m246
  m226 --> m246
  m26 --> m246
  m27 --> m246
  m28 --> m246
  m31 --> m246
  m46 --> m246
  m47 --> m246
  m49 --> m246
  m53 --> m246
  m58 --> m246
  m60 --> m246
  m61 --> m246
  m62 --> m246
  m63 --> m246
  m64 --> m246
  m66 --> m246
  m67 --> m246
  m92 --> m246
  m93 --> m246
  m94 --> m246
  m95 --> m246
  m98 --> m246
  m100 --> m246
  m101 --> m246
  m102 --> m246
  m103 --> m246
  m104 --> m246
  m105 --> m246
  m108 --> m246
  m109 --> m246
  m110 --> m246
  m111 --> m246
  m112 --> m246
  m113 --> m246
  m114 --> m246
  m115 --> m246
  m116 --> m246
  m117 --> m246
  m118 --> m246
  m120 --> m246
  m121 --> m246
  m122 --> m246
  m123 --> m246
  m124 --> m246
  m125 --> m246
  m126 --> m246
  m127 --> m246
  m128 --> m246
  m129 --> m246
  m130 --> m246
  m131 --> m246
  m132 --> m246
  m133 --> m246
  m134 --> m246
  m135 --> m246
  m136 --> m246
  m139 --> m246
  m140 --> m246
  m141 --> m246
  m142 --> m246
  m143 --> m246
  m144 --> m246
  m145 --> m246
  m146 --> m246
  m147 --> m246
  m148 --> m246
  m149 --> m246
  m150 --> m246
  m151 --> m246
  m152 --> m246
  m153 --> m246
  m154 --> m246
  m155 --> m246
  m156 --> m246
  m157 --> m246
  m158 --> m246
  m159 --> m246
  m160 --> m246
  m161 --> m246
  m162 --> m246
  m163 --> m246
  m164 --> m246
  m165 --> m246
  m166 --> m246
  m167 --> m246
  m168 --> m246
  m169 --> m246
  m171 --> m246
  m172 --> m246
  m173 --> m246
  m174 --> m246
  m175 --> m246
  m176 --> m246
  m178 --> m246
  m179 --> m246
  m180 --> m246
  m181 --> m246
  m182 --> m246
  m183 --> m246
  m184 --> m246
  m185 --> m246
  m186 --> m246
  m187 --> m246
  m188 --> m246
  m189 --> m246
  m190 --> m246
  m191 --> m246
  m192 --> m246
  m193 --> m246
  m194 --> m246
  m195 --> m246
  m196 --> m246
  m197 --> m246
  m198 --> m246
  m199 --> m246
  m200 --> m246
  m201 --> m246
  m202 --> m246
  m203 --> m246
  m204 --> m246
  m205 --> m246
  m207 --> m246
  m208 --> m246
  m209 --> m246
  m211 --> m246
  m212 --> m246
  m213 --> m246
  m214 --> m246
  m215 --> m246
  m216 --> m246
  m217 --> m246
  m218 --> m246
  m219 --> m246
  m220 --> m246
  m221 --> m246
  m222 --> m246
  m137 --> m246
  m138 --> m246
  m223 --> m246
  m224 --> m246
  m227 --> m246
  m16 --> m247
  m228 --> m247
  m25 --> m247
  m225 --> m247
  m42 --> m247
  m16 --> m248
  m17 --> m248
  m229 --> m248
  m225 --> m248
  m16 --> m249
  m17 --> m249
  m230 --> m249
  m225 --> m249
  m16 --> m250
  m231 --> m250
  m225 --> m250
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
  m16 --> m264
  m245 --> m264
  m246 --> m265
  m247 --> m265
  m248 --> m265
  m249 --> m265
  m250 --> m265
  m264 --> m265
  m251 --> m265
  m252 --> m265
  m253 --> m265
  m254 --> m265
  m255 --> m265
  m256 --> m265
  m257 --> m265
  m258 --> m265
  m259 --> m265
  m260 --> m265
  m261 --> m265
  m262 --> m265
  m263 --> m265
  m22 --> m266
  m21 --> m266
  m225 --> m266
  m26 --> m266
  m228 --> m266
  m229 --> m266
  m230 --> m266
  m231 --> m266
  m31 --> m266
  m224 --> m266
  m46 --> m266
  m47 --> m266
  m49 --> m266
  m53 --> m266
  m61 --> m266
  m63 --> m266
  m98 --> m266
  m101 --> m266
  m102 --> m266
  m103 --> m266
  m104 --> m266
  m105 --> m266
  m108 --> m266
  m109 --> m266
  m110 --> m266
  m111 --> m266
  m112 --> m266
  m113 --> m266
  m114 --> m266
  m115 --> m266
  m116 --> m266
  m117 --> m266
  m118 --> m266
  m120 --> m266
  m121 --> m266
  m122 --> m266
  m123 --> m266
  m124 --> m266
  m125 --> m266
  m126 --> m266
  m127 --> m266
  m128 --> m266
  m129 --> m266
  m130 --> m266
  m131 --> m266
  m132 --> m266
  m133 --> m266
  m134 --> m266
  m135 --> m266
  m136 --> m266
  m137 --> m266
  m138 --> m266
  m139 --> m266
  m140 --> m266
  m141 --> m266
  m142 --> m266
  m143 --> m266
  m144 --> m266
  m145 --> m266
  m146 --> m266
  m147 --> m266
  m148 --> m266
  m149 --> m266
  m150 --> m266
  m151 --> m266
  m152 --> m266
  m153 --> m266
  m154 --> m266
  m155 --> m266
  m156 --> m266
  m157 --> m266
  m158 --> m266
  m159 --> m266
  m160 --> m266
  m161 --> m266
  m162 --> m266
  m163 --> m266
  m164 --> m266
  m165 --> m266
  m166 --> m266
  m167 --> m266
  m168 --> m266
  m169 --> m266
  m171 --> m266
  m172 --> m266
  m173 --> m266
  m174 --> m266
  m175 --> m266
  m176 --> m266
  m178 --> m266
  m179 --> m266
  m180 --> m266
  m181 --> m266
  m182 --> m266
  m183 --> m266
  m184 --> m266
  m185 --> m266
  m186 --> m266
  m187 --> m266
  m188 --> m266
  m189 --> m266
  m190 --> m266
  m191 --> m266
  m192 --> m266
  m193 --> m266
  m194 --> m266
  m195 --> m266
  m196 --> m266
  m197 --> m266
  m198 --> m266
  m199 --> m266
  m200 --> m266
  m201 --> m266
  m202 --> m266
  m203 --> m266
  m204 --> m266
  m205 --> m266
  m207 --> m266
  m208 --> m266
  m209 --> m266
  m211 --> m266
  m212 --> m266
  m213 --> m266
  m214 --> m266
  m215 --> m266
  m216 --> m266
  m217 --> m266
  m218 --> m266
  m219 --> m266
  m220 --> m266
  m221 --> m266
  m222 --> m266
  m223 --> m266
  m240 --> m266
  m66 --> m266
  m92 --> m266
  m93 --> m266
  m245 --> m266
  m232 --> m266
  m233 --> m266
  m235 --> m266
  m18 --> m267
  m20 --> m267
  m265 --> m267
  m266 --> m267
```
