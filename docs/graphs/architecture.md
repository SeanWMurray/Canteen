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
    m199["ITA.S3.CorporateYear"]
    m200["ITA.S50.BadDebtPersonalUse"]
    m201["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m202["Lemmas.SuperficialLoss"]
    m203["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m204["Transactions.SpouseRepurchase"]
    m205["Transactions.SiblingAndLateRepurchase"]
    m206["Transactions.TfsaContribution"]
    m207["Transactions.HoldcoRepurchase"]
    m208["Transactions.Crystallization"]
    m209["Transactions.SaleThroughHoldco"]
    m210["Transactions.PostMortemPipeline"]
    m211["Transactions.EstateFreeze"]
    m212["Transactions.DonatingShares"]
    m213["Transactions.InvestmentIncomeIntegration"]
    m214["Transactions.EligibleDesignation"]
    m215["Transactions.CrystallizationMinimumTax"]
    m216["Transactions.DebtSwap"]
    m217["Transactions.AttendantCare"]
    m218["Transactions.PensionSplit"]
    m219["Transactions.SalaryOrDividend"]
    m220["Transactions.SupportArrears"]
    m221["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m222["Blueprints.SuperficialLoss"]
    m223["Blueprints.SpouseRepurchase"]
    m224["Blueprints.SiblingAndLateRepurchase"]
    m225["Blueprints.TfsaContribution"]
    m226["Blueprints.HoldcoRepurchase"]
    m227["Blueprints.Crystallization"]
    m228["Blueprints.SaleThroughHoldco"]
    m229["Blueprints.PostMortemPipeline"]
    m230["Blueprints.EstateFreeze"]
    m231["Blueprints.DonatingShares"]
    m232["Blueprints.InvestmentIncomeIntegration"]
    m233["Blueprints.EligibleDesignation"]
    m234["Blueprints.CrystallizationMinimumTax"]
    m235["Blueprints.DebtSwap"]
    m236["Blueprints.AttendantCare"]
    m237["Blueprints.PensionSplit"]
    m238["Blueprints.SalaryOrDividend"]
    m239["Blueprints.SupportArrears"]
    m240["Blueprints.SisterCompanyRepurchase"]
    m241["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m242["Graphs.All"]
  end
  subgraph Root["Root"]
    m243["Canteen"]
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
  m43 --> m199
  m44 --> m199
  m56 --> m199
  m106 --> m199
  m97 --> m199
  m107 --> m199
  m99 --> m199
  m59 --> m199
  m12 --> m200
  m10 --> m200
  m2 --> m200
  m23 --> m201
  m23 --> m202
  m37 --> m203
  m24 --> m204
  m202 --> m204
  m27 --> m204
  m28 --> m204
  m24 --> m205
  m28 --> m205
  m202 --> m205
  m36 --> m206
  m28 --> m206
  m36 --> m207
  m27 --> m207
  m29 --> m207
  m51 --> m208
  m52 --> m208
  m55 --> m208
  m27 --> m208
  m56 --> m209
  m59 --> m209
  m47 --> m210
  m51 --> m210
  m55 --> m210
  m60 --> m211
  m95 --> m211
  m100 --> m212
  m91 --> m213
  m97 --> m213
  m91 --> m214
  m99 --> m214
  m100 --> m215
  m100 --> m216
  m27 --> m216
  m100 --> m217
  m100 --> m218
  m100 --> m219
  m96 --> m219
  m100 --> m220
  m37 --> m221
  m29 --> m221
  m16 --> m222
  m202 --> m222
  m26 --> m222
  m27 --> m222
  m28 --> m222
  m31 --> m222
  m46 --> m222
  m47 --> m222
  m49 --> m222
  m53 --> m222
  m58 --> m222
  m60 --> m222
  m61 --> m222
  m62 --> m222
  m63 --> m222
  m64 --> m222
  m66 --> m222
  m67 --> m222
  m92 --> m222
  m93 --> m222
  m94 --> m222
  m95 --> m222
  m98 --> m222
  m100 --> m222
  m101 --> m222
  m102 --> m222
  m103 --> m222
  m104 --> m222
  m105 --> m222
  m108 --> m222
  m109 --> m222
  m110 --> m222
  m111 --> m222
  m112 --> m222
  m113 --> m222
  m114 --> m222
  m115 --> m222
  m116 --> m222
  m117 --> m222
  m118 --> m222
  m120 --> m222
  m121 --> m222
  m122 --> m222
  m123 --> m222
  m124 --> m222
  m125 --> m222
  m126 --> m222
  m127 --> m222
  m128 --> m222
  m129 --> m222
  m130 --> m222
  m131 --> m222
  m132 --> m222
  m133 --> m222
  m134 --> m222
  m135 --> m222
  m136 --> m222
  m139 --> m222
  m140 --> m222
  m141 --> m222
  m142 --> m222
  m143 --> m222
  m144 --> m222
  m145 --> m222
  m146 --> m222
  m147 --> m222
  m148 --> m222
  m149 --> m222
  m150 --> m222
  m151 --> m222
  m152 --> m222
  m153 --> m222
  m154 --> m222
  m155 --> m222
  m156 --> m222
  m157 --> m222
  m158 --> m222
  m159 --> m222
  m160 --> m222
  m161 --> m222
  m162 --> m222
  m163 --> m222
  m164 --> m222
  m165 --> m222
  m166 --> m222
  m167 --> m222
  m168 --> m222
  m169 --> m222
  m171 --> m222
  m172 --> m222
  m173 --> m222
  m174 --> m222
  m175 --> m222
  m176 --> m222
  m178 --> m222
  m179 --> m222
  m180 --> m222
  m181 --> m222
  m182 --> m222
  m183 --> m222
  m184 --> m222
  m185 --> m222
  m186 --> m222
  m187 --> m222
  m188 --> m222
  m189 --> m222
  m190 --> m222
  m191 --> m222
  m192 --> m222
  m193 --> m222
  m194 --> m222
  m195 --> m222
  m196 --> m222
  m197 --> m222
  m198 --> m222
  m137 --> m222
  m138 --> m222
  m199 --> m222
  m200 --> m222
  m203 --> m222
  m16 --> m223
  m204 --> m223
  m25 --> m223
  m201 --> m223
  m42 --> m223
  m16 --> m224
  m17 --> m224
  m205 --> m224
  m201 --> m224
  m16 --> m225
  m17 --> m225
  m206 --> m225
  m201 --> m225
  m16 --> m226
  m207 --> m226
  m201 --> m226
  m16 --> m227
  m208 --> m227
  m16 --> m228
  m209 --> m228
  m16 --> m229
  m210 --> m229
  m16 --> m230
  m211 --> m230
  m16 --> m231
  m212 --> m231
  m16 --> m232
  m213 --> m232
  m16 --> m233
  m214 --> m233
  m16 --> m234
  m215 --> m234
  m16 --> m235
  m216 --> m235
  m16 --> m236
  m217 --> m236
  m16 --> m237
  m218 --> m237
  m16 --> m238
  m219 --> m238
  m16 --> m239
  m220 --> m239
  m16 --> m240
  m221 --> m240
  m222 --> m241
  m223 --> m241
  m224 --> m241
  m225 --> m241
  m226 --> m241
  m240 --> m241
  m227 --> m241
  m228 --> m241
  m229 --> m241
  m230 --> m241
  m231 --> m241
  m232 --> m241
  m233 --> m241
  m234 --> m241
  m235 --> m241
  m236 --> m241
  m237 --> m241
  m238 --> m241
  m239 --> m241
  m22 --> m242
  m21 --> m242
  m201 --> m242
  m26 --> m242
  m204 --> m242
  m205 --> m242
  m206 --> m242
  m207 --> m242
  m31 --> m242
  m200 --> m242
  m46 --> m242
  m47 --> m242
  m49 --> m242
  m53 --> m242
  m61 --> m242
  m63 --> m242
  m98 --> m242
  m101 --> m242
  m102 --> m242
  m103 --> m242
  m104 --> m242
  m105 --> m242
  m108 --> m242
  m109 --> m242
  m110 --> m242
  m111 --> m242
  m112 --> m242
  m113 --> m242
  m114 --> m242
  m115 --> m242
  m116 --> m242
  m117 --> m242
  m118 --> m242
  m120 --> m242
  m121 --> m242
  m122 --> m242
  m123 --> m242
  m124 --> m242
  m125 --> m242
  m126 --> m242
  m127 --> m242
  m128 --> m242
  m129 --> m242
  m130 --> m242
  m131 --> m242
  m132 --> m242
  m133 --> m242
  m134 --> m242
  m135 --> m242
  m136 --> m242
  m137 --> m242
  m138 --> m242
  m139 --> m242
  m140 --> m242
  m141 --> m242
  m142 --> m242
  m143 --> m242
  m144 --> m242
  m145 --> m242
  m146 --> m242
  m147 --> m242
  m148 --> m242
  m149 --> m242
  m150 --> m242
  m151 --> m242
  m152 --> m242
  m153 --> m242
  m154 --> m242
  m155 --> m242
  m156 --> m242
  m157 --> m242
  m158 --> m242
  m159 --> m242
  m160 --> m242
  m161 --> m242
  m162 --> m242
  m163 --> m242
  m164 --> m242
  m165 --> m242
  m166 --> m242
  m167 --> m242
  m168 --> m242
  m169 --> m242
  m171 --> m242
  m172 --> m242
  m173 --> m242
  m174 --> m242
  m175 --> m242
  m176 --> m242
  m178 --> m242
  m179 --> m242
  m180 --> m242
  m181 --> m242
  m182 --> m242
  m183 --> m242
  m184 --> m242
  m185 --> m242
  m186 --> m242
  m187 --> m242
  m188 --> m242
  m189 --> m242
  m190 --> m242
  m191 --> m242
  m192 --> m242
  m193 --> m242
  m194 --> m242
  m195 --> m242
  m196 --> m242
  m197 --> m242
  m198 --> m242
  m199 --> m242
  m216 --> m242
  m66 --> m242
  m92 --> m242
  m93 --> m242
  m221 --> m242
  m208 --> m242
  m209 --> m242
  m211 --> m242
  m18 --> m243
  m20 --> m243
  m241 --> m243
  m242 --> m243
```
