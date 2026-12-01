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
    m188["ITA.S3.CorporateYear"]
    m189["ITA.S50.BadDebtPersonalUse"]
    m190["ITA.S54.Timeline"]
  end
  subgraph Lemmas["Layer 2: reusable lemmas"]
    m191["Lemmas.SuperficialLoss"]
    m192["Lemmas.SuspendedLoss"]
  end
  subgraph Transactions["Layer 3: transactions"]
    m193["Transactions.SpouseRepurchase"]
    m194["Transactions.SiblingAndLateRepurchase"]
    m195["Transactions.TfsaContribution"]
    m196["Transactions.HoldcoRepurchase"]
    m197["Transactions.Crystallization"]
    m198["Transactions.SaleThroughHoldco"]
    m199["Transactions.PostMortemPipeline"]
    m200["Transactions.EstateFreeze"]
    m201["Transactions.DonatingShares"]
    m202["Transactions.InvestmentIncomeIntegration"]
    m203["Transactions.EligibleDesignation"]
    m204["Transactions.CrystallizationMinimumTax"]
    m205["Transactions.DebtSwap"]
    m206["Transactions.AttendantCare"]
    m207["Transactions.PensionSplit"]
    m208["Transactions.SalaryOrDividend"]
    m209["Transactions.SupportArrears"]
    m210["Transactions.SisterCompanyRepurchase"]
  end
  subgraph Blueprints["Blueprints"]
    m211["Blueprints.SuperficialLoss"]
    m212["Blueprints.SpouseRepurchase"]
    m213["Blueprints.SiblingAndLateRepurchase"]
    m214["Blueprints.TfsaContribution"]
    m215["Blueprints.HoldcoRepurchase"]
    m216["Blueprints.Crystallization"]
    m217["Blueprints.SaleThroughHoldco"]
    m218["Blueprints.PostMortemPipeline"]
    m219["Blueprints.EstateFreeze"]
    m220["Blueprints.DonatingShares"]
    m221["Blueprints.InvestmentIncomeIntegration"]
    m222["Blueprints.EligibleDesignation"]
    m223["Blueprints.CrystallizationMinimumTax"]
    m224["Blueprints.DebtSwap"]
    m225["Blueprints.AttendantCare"]
    m226["Blueprints.PensionSplit"]
    m227["Blueprints.SalaryOrDividend"]
    m228["Blueprints.SupportArrears"]
    m229["Blueprints.SisterCompanyRepurchase"]
    m230["Blueprints.All"]
  end
  subgraph Examples["Examples"]
    m19["Examples.RuleX"]
    m20["Examples.RuleZ"]
    m21["Examples.ToySeries"]
    m22["Examples.RuleXStatute"]
  end
  subgraph Graphs["Graphs"]
    m231["Graphs.All"]
  end
  subgraph Root["Root"]
    m232["Canteen"]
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
  m43 --> m188
  m44 --> m188
  m56 --> m188
  m106 --> m188
  m97 --> m188
  m107 --> m188
  m99 --> m188
  m59 --> m188
  m12 --> m189
  m10 --> m189
  m2 --> m189
  m23 --> m190
  m23 --> m191
  m37 --> m192
  m24 --> m193
  m191 --> m193
  m27 --> m193
  m28 --> m193
  m24 --> m194
  m28 --> m194
  m191 --> m194
  m36 --> m195
  m28 --> m195
  m36 --> m196
  m27 --> m196
  m29 --> m196
  m51 --> m197
  m52 --> m197
  m55 --> m197
  m27 --> m197
  m56 --> m198
  m59 --> m198
  m47 --> m199
  m51 --> m199
  m55 --> m199
  m60 --> m200
  m95 --> m200
  m100 --> m201
  m91 --> m202
  m97 --> m202
  m91 --> m203
  m99 --> m203
  m100 --> m204
  m100 --> m205
  m27 --> m205
  m100 --> m206
  m100 --> m207
  m100 --> m208
  m96 --> m208
  m100 --> m209
  m37 --> m210
  m29 --> m210
  m16 --> m211
  m191 --> m211
  m26 --> m211
  m27 --> m211
  m28 --> m211
  m31 --> m211
  m46 --> m211
  m47 --> m211
  m49 --> m211
  m51 --> m211
  m53 --> m211
  m58 --> m211
  m60 --> m211
  m61 --> m211
  m62 --> m211
  m63 --> m211
  m64 --> m211
  m66 --> m211
  m67 --> m211
  m92 --> m211
  m93 --> m211
  m94 --> m211
  m95 --> m211
  m98 --> m211
  m100 --> m211
  m101 --> m211
  m102 --> m211
  m103 --> m211
  m104 --> m211
  m105 --> m211
  m108 --> m211
  m109 --> m211
  m110 --> m211
  m111 --> m211
  m112 --> m211
  m113 --> m211
  m114 --> m211
  m115 --> m211
  m116 --> m211
  m117 --> m211
  m118 --> m211
  m120 --> m211
  m121 --> m211
  m122 --> m211
  m123 --> m211
  m124 --> m211
  m125 --> m211
  m126 --> m211
  m127 --> m211
  m128 --> m211
  m129 --> m211
  m130 --> m211
  m131 --> m211
  m132 --> m211
  m133 --> m211
  m134 --> m211
  m135 --> m211
  m136 --> m211
  m139 --> m211
  m140 --> m211
  m141 --> m211
  m142 --> m211
  m143 --> m211
  m144 --> m211
  m145 --> m211
  m146 --> m211
  m147 --> m211
  m148 --> m211
  m149 --> m211
  m150 --> m211
  m151 --> m211
  m152 --> m211
  m153 --> m211
  m154 --> m211
  m155 --> m211
  m156 --> m211
  m157 --> m211
  m158 --> m211
  m159 --> m211
  m160 --> m211
  m161 --> m211
  m162 --> m211
  m163 --> m211
  m164 --> m211
  m165 --> m211
  m166 --> m211
  m167 --> m211
  m168 --> m211
  m169 --> m211
  m171 --> m211
  m172 --> m211
  m173 --> m211
  m174 --> m211
  m175 --> m211
  m176 --> m211
  m177 --> m211
  m178 --> m211
  m179 --> m211
  m180 --> m211
  m181 --> m211
  m182 --> m211
  m183 --> m211
  m184 --> m211
  m185 --> m211
  m186 --> m211
  m187 --> m211
  m137 --> m211
  m138 --> m211
  m188 --> m211
  m189 --> m211
  m192 --> m211
  m16 --> m212
  m193 --> m212
  m25 --> m212
  m190 --> m212
  m42 --> m212
  m16 --> m213
  m17 --> m213
  m194 --> m213
  m190 --> m213
  m16 --> m214
  m17 --> m214
  m195 --> m214
  m190 --> m214
  m16 --> m215
  m196 --> m215
  m190 --> m215
  m16 --> m216
  m197 --> m216
  m16 --> m217
  m198 --> m217
  m16 --> m218
  m199 --> m218
  m16 --> m219
  m200 --> m219
  m16 --> m220
  m201 --> m220
  m16 --> m221
  m202 --> m221
  m16 --> m222
  m203 --> m222
  m16 --> m223
  m204 --> m223
  m16 --> m224
  m205 --> m224
  m16 --> m225
  m206 --> m225
  m16 --> m226
  m207 --> m226
  m16 --> m227
  m208 --> m227
  m16 --> m228
  m209 --> m228
  m16 --> m229
  m210 --> m229
  m211 --> m230
  m212 --> m230
  m213 --> m230
  m214 --> m230
  m215 --> m230
  m229 --> m230
  m216 --> m230
  m217 --> m230
  m218 --> m230
  m219 --> m230
  m220 --> m230
  m221 --> m230
  m222 --> m230
  m223 --> m230
  m224 --> m230
  m225 --> m230
  m226 --> m230
  m227 --> m230
  m228 --> m230
  m22 --> m231
  m21 --> m231
  m190 --> m231
  m26 --> m231
  m193 --> m231
  m194 --> m231
  m195 --> m231
  m196 --> m231
  m31 --> m231
  m189 --> m231
  m46 --> m231
  m47 --> m231
  m49 --> m231
  m53 --> m231
  m61 --> m231
  m63 --> m231
  m98 --> m231
  m101 --> m231
  m102 --> m231
  m103 --> m231
  m104 --> m231
  m105 --> m231
  m108 --> m231
  m109 --> m231
  m110 --> m231
  m111 --> m231
  m112 --> m231
  m113 --> m231
  m114 --> m231
  m115 --> m231
  m116 --> m231
  m117 --> m231
  m118 --> m231
  m120 --> m231
  m121 --> m231
  m122 --> m231
  m123 --> m231
  m124 --> m231
  m125 --> m231
  m126 --> m231
  m127 --> m231
  m128 --> m231
  m129 --> m231
  m130 --> m231
  m131 --> m231
  m132 --> m231
  m133 --> m231
  m134 --> m231
  m135 --> m231
  m136 --> m231
  m137 --> m231
  m138 --> m231
  m139 --> m231
  m140 --> m231
  m141 --> m231
  m142 --> m231
  m143 --> m231
  m144 --> m231
  m145 --> m231
  m146 --> m231
  m147 --> m231
  m148 --> m231
  m149 --> m231
  m150 --> m231
  m151 --> m231
  m152 --> m231
  m153 --> m231
  m154 --> m231
  m155 --> m231
  m156 --> m231
  m157 --> m231
  m158 --> m231
  m159 --> m231
  m160 --> m231
  m161 --> m231
  m162 --> m231
  m163 --> m231
  m164 --> m231
  m165 --> m231
  m166 --> m231
  m167 --> m231
  m168 --> m231
  m169 --> m231
  m171 --> m231
  m172 --> m231
  m173 --> m231
  m174 --> m231
  m175 --> m231
  m176 --> m231
  m177 --> m231
  m178 --> m231
  m179 --> m231
  m180 --> m231
  m181 --> m231
  m182 --> m231
  m183 --> m231
  m184 --> m231
  m185 --> m231
  m186 --> m231
  m187 --> m231
  m188 --> m231
  m205 --> m231
  m66 --> m231
  m92 --> m231
  m93 --> m231
  m210 --> m231
  m197 --> m231
  m198 --> m231
  m200 --> m231
  m18 --> m232
  m20 --> m232
  m230 --> m232
  m231 --> m232
```
