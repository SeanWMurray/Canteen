# Canteen

A verified reasoning language for tax analysis, built on the [Lean 4](https://lean-lang.org) proof assistant.
Statutory rules are encoded as precise definitions. Judgment calls are named, risk-rated switches.
Every conclusion is proven mechanically and comes with a numbered, cited English argument that Lean proves agrees with the logic.

The full design is in [`docs/design.md`](docs/design.md).

## Status

| Phase | | |
|---|---|---|
| 0. Setup | Done | Lean 4.36.0 pinned in `lean-toolchain`; `lake build` succeeds |
| 1. Core language | Done | `Risk`, `Judgment`, `Step`, `Finding`, `Rule`, rendering, series, and the Rule X example with its soundness and branch lemmas |
| 2. Validation harness | Done | Tests, non-vacuity, read-back, axiom audit, CI, and broken rules caught automatically |
| 3. Chaining and series | Done | Chained arguments, rule combinators, branches over judgment calls with risk, series reports; a toy series renders a full English argument |
| 4. First real provision | Encoded; awaiting review | Section 54 "superficial loss" with all its exceptions, and subparagraph 40(2)(g)(i); see [`docs/review/superficial-loss.md`](docs/review/superficial-loss.md) |
| 5. Blueprint | Done | Memos whose statements link to Lean, with dependency graphs coloured by proven/unproven status; see [`docs/blueprint/`](docs/blueprint/README.md) |
| 6. Ergonomics | Done | The `statute` command: rules written in the statute's own shape, sound with nothing to prove |
| Beyond the roadmap | Done | Sections 3, 38 to 41 and 111, recapture and terminal losses (13(1), (21), 20(16)) (the capital gains computation, net capital losses and taxable income), 45(1) to (4), 69(1), 70(5) and (6), 73(1), 74.1, 74.2, 74.4(2), 82(1) and 121, tax on split income (120.4), the federal rates (117(2)) and personal amounts (118(1)), the donation credit (118.1), corporate rates (123 to 125) and refundable taxes (123.3, 129, 186), shareholder loans (15(2), 80.4), 112(1) and 55(2), 83(2) and 89(1) (capital dividends), 84(3), (4) and (4.1), 40(3), 84.1, 85(1) and (2.1), 51, 86, 87(1), (2)(e) and (4), 88(1), the capital gains deduction (110.6(2), (2.1)), the principal residence exemption, replacement property (44(1)), part dispositions (43(1)), identical properties (47(1)), the Canadian securities election (39(4)), all of paragraph 40(2)(g), 40(2)(e.1), 40(3.3) to (3.6), 50(1) and (2), 53(1)(f), sections 251 and 251.1 (with the amalgamation rules), loss restriction events (251.2(2)(a), 256(7)(a)), connected corporations (186(4)) encoded; eleven transactions; diagrams drawn from the Lean; memos checked against what their proofs use |

## Building

Install [elan](https://github.com/leanprover/elan) (the Lean version manager), then from the repository root:

```bash
lake build --wfail            # build everything, run all tests and the axiom audit
scripts/check-imports.sh      # every module is imported, so built and audited
scripts/check-should-fail.sh  # broken rules and hidden gaps are rejected
scripts/blueprint.sh --check  # the blueprint and graph documents match the Lean sources
```

CI (`.github/workflows/build.yml`) runs all four on every push and pull request.
After changing a blueprint, a diagram, or anything they show, run `scripts/blueprint.sh` and commit `docs/blueprint/` and `docs/graphs/`.

## Layout

```
Canteen.lean               root: imports every module
Audit.lean                 runs the axiom/sorry audit on every build
Canteen/
  Core/                    Layer 0: the generic language
    Risk.lean                low < medium < high, and Risk.max
    Date.lean                calendar dates, day arithmetic, "within 30 days" periods
    Money.lean               amounts in cents, formatted as $1,234.56
    Judgment.lean            named, risk-rated true/false switches
    Finding.lean             Step, Finding, findingRisk
    Rule.lean                Rule (with its soundness proof), NonVacuous, IndependentOf
    Render.lean              numbered, cited English for a single finding
    Argument.lean            chained arguments with judgment calls and overall risk
    Combine.lean             Rule.comap, Rule.and, Rule.or, Rule.not (sound by construction)
    Answer.lean              an answer that is either a fact or a judgment call
    Statute.lean             Rule.statute: "applies where …, except where …" (sound once, for all)
    StatuteSyntax.lean       the `statute` command
    Branch.lean              every branch of the judgment calls; SameOnEveryBranch
    Series.lean              TxStep, runSeries, traceSeries, invariant lemmas
    SeriesReport.lean        rules applied after every step; the series as one argument
    Audit.lean               the #audit_axioms command
    Blueprint.lean           memos linked to Lean: status, dependency graphs, hidden-dependency check
    Graphs.lean              flowcharts, decision trees and series diagrams, drawn from the Lean
    LeanGraph.lean           the architecture diagram, from the compiled modules
  Examples/                placeholders, not real provisions
    RuleX.lean               Rule X from design §4.4, with its lemmas
    RuleZ.lean               Rule Z = Rule X and Rule Y, built with Rule.and
    ToySeries.lean           a three-step plan checked against Rule X on each branch
  ITA/                     Layer 1: the Income Tax Act, one file per provision
    S54/SuperficialLoss.lean   section 54, "superficial loss", paragraph by paragraph
    S54/SuperficialLossStatute.lean   the same, in statute form (proven equal)
    S40/LossDenial.lean        subparagraph 40(2)(g)(i)
    S40/LossDenialStatute.lean        the same, in statute form (proven equal)
    S40/DebtLoss.lean          subparagraph 40(2)(g)(ii): debts
    S40/PersonalUseLoss.lean   subparagraph 40(2)(g)(iii), with "personal-use property" and "listed personal property"
    S40/PlanTransferLoss.lean  subparagraph 40(2)(g)(iv): transfers to TFSAs, RRSPs and other plans
    S40/Paragraph40_2_g.lean   paragraph 40(2)(g) as a whole
    S53/CostAddition.lean      paragraph 53(1)(f): the loss is added to the substituted property's cost
    S251_1/Affiliation.lean    paragraph 251.1(1)(a): spouses are affiliated (two persons, statute form)
    S251_1/AffiliatedPersons.lean   section 251.1(1)(a) to (h) for a whole world of persons, with diagrams
    S251/RelatedPersons.lean   section 251: related persons, blood relationship, and arm's length
    S251/Amalgamation.lean     251.1(2), 251(3.1), (3.2): amalgamations, through a hypothetical world
    S38/CapitalGains.lean      40(1), 39(1), 38, 41: gains, losses, inclusion rates, listed personal property
    S3/Income.lean             section 3: income for the year, with a step-by-step report
    S111/NetCapitalLoss.lean   111(8), (1)(b), (1.1): net capital losses, and taxable income
    S69/NonArmsLength.lean     69(1): transfers not at arm's length, and gifts
    S73/SpousalRollover.lean   73(1)-(1.02): the spousal rollover, displacing 69(1)
    S70/Death.lean             70(5), (6), (6.2): deemed disposition on death, the spousal rollover, depreciable property
    S74/Attribution.lean       74.2(1), 74.5(1), (3): capital gains attributed back to the transferor
    S74/IncomeAttribution.lean   74.1(1) to (3), 74.5(2), (3)(a): income attributed back to the transferor or lender
    S74/CorporateAttribution.lean   74.4: corporate attribution, at the prescribed rate
    S120_4/SplitIncome.lean    120.4: tax on split income, by age, at the highest rate
    S117_1/Indexation.lean     117.1: indexing the dollar amounts, from Statistics Canada's CPI
    S117_1/YearAmounts.lean    every indexed amount for each taxation year, proven equal to the computation
    S117/Rates.lean            117(2): the federal rates for individuals
    S118/PersonalCredits.lean   118(1), (1.1): the basic personal, spouse, eligible dependant and caregiver amounts
    S118_1/Donations.lean      118.1: the charitable donation credit
    S123/CorporateRates.lean   123 to 125: corporate rates and the small business deduction
    S129/RefundableTax.lean    123.3, 129, 186(1): refundable taxes and the dividend refund
    S15/ShareholderBenefit.lean   15(1): benefits conferred on a shareholder
    S15/ShareholderLoans.lean  15(2), (2.6), 80.4, 20(1)(j): shareholder loans
    S89/GeneralRateIncomePool.lean   89(1), 185.1: the general rate income pool, excessive eligible dividends, the election
    S127_5/MinimumTax.lean     127.5 to 127.531, 120.2: the minimum tax, and recovering it
    S20/InterestDeductibility.lean   20(1)(c), (d), 20(2) to (2.2), (3): interest on borrowed money
    S118_2/MedicalExpenses.lean   118.2(1): the medical expense credit
    S118_3/Disability.lean     118.3(1) to (3): the disability tax credit, and its transfer
    S56/Support.lean           56(1)(b), 56.1(4), 60(b): support payments, child support first
    S112/StopLoss.lean         112(3) to (4.22), (5.5), (5.6), (6.1): the stop-loss on shares
    S7/StockOptions.lean       7(1)(a), 7(1.1), 110(1)(d), (d.1): employee stock options
    S6/StandbyCharge.lean      6(1)(e), (k), 6(2), (2.1): the automobile standby charge and operating benefit
    S62/MovingExpenses.lean    62(1)-(3), 248(1): moving expenses for an eligible relocation
    S63/ChildCare.lean         63: child care expenses
    S60_03/PensionSplitting.lean   118(2), (3), 60.03: the age and pension credits, and pension splitting
    S118_01/SmallCredits.lean   118.01 to 118.07: adoption, home accessibility, home buyers', volunteer credits
    S118_5/Tuition.lean        118.5, 118.61, 118.81, 118.9: the tuition credit, carryforward and transfer
    S118_7/EmploymentCredits.lean   118(10), 118.7, 60(e.1): the employment, CPP and EI credits
    S180_2/OasRecovery.lean    180.2, 60(w): the Old Age Security recovery tax
    S82/Dividends.lean         82(1), 121: taxable dividends, the gross-up, and the dividend tax credit
    S55/IntercorporateDividends.lean   112(1), 55(2): intercorporate dividends, and when they are capital gains
    S13/Depreciable.lean       13(1), (21), 20(16): undepreciated capital cost, recapture, terminal loss
    S84/Redemption.lean        84(3), (5) to (9): redemptions, the deemed dividend, and the proceeds
    S84/PaidUpCapitalIncrease.lean   84(1), 53(1)(b): an increase in paid-up capital, the deemed dividend
    S84/WindingUpDividend.lean   84(2), (5), (6)(a): a distribution on winding-up, discontinuance or reorganization
    S84/ReturnOfCapital.lean   84(4), (4.1), 53(2)(a)(ii), 40(3): returns of capital, negative cost
    S89/CapitalDividendAccount.lean   83(2), 89(1): the capital dividend account, and capital dividends
    S83/CapitalDividendRules.lean   83(2.1) to (4): capital dividends on shares bought for them, and late elections
    S184/ExcessiveElection.lean   184(2) to (5): Part III tax on an excessive capital dividend election
    S86/ShareExchange.lean     86: share exchanges in a reorganization, estate freezes
    S88/WindingUp.lean         88(1): winding up a subsidiary into its parent, and the bump
    S87/Amalgamation.lean      87(1), (2)(e), (4): amalgamations, and the shareholder rollover
    S87/AmalgamationContinuity.lean   87(2), (2.1), (2.11), (11): what an amalgamated corporation inherits
    S51/ConvertibleProperty.lean   51: converting shares or debt into shares
    S3/IndividualYear.lean     2(2), 3: an individual's year, from every encoded source to taxable income and federal tax
    S39/CanadianSecurities.lean   39(4) to (6): the election that settles capital account for Canadian securities
    S43/PartialDisposition.lean   43(1): disposing of part of a property
    S44/ReplacementProperty.lean   44(1), (1.1), (7): replacement property, deferring a gain, and the reserve
    S47/IdenticalProperties.lean   47: identical properties, and the average cost
    S186/Connected.lean        186(2), (4): connected corporations
    S44_1/SmallBusinessRollover.lean   44.1: the small business investment rollover
    S46/PersonalUse.lean       46: personal-use property, the $1,000 rule
    S45/ChangeInUse.lean       45(1) to (4): change in use, and the 45(2) and (3) elections
    S85/TransferToCorporation.lean   85(1), (2.1): the section 85 rollover, and paid-up capital
    S85/PartnershipToCorporation.lean   85(2), (3): a partnership's property to a corporation, and the wind-up
    S84_1/SurplusStripping.lean   84.1: shares sold to a non-arm's length corporation; the deemed dividend
    S110_1/CorporateDonations.lean   110.1(1)(a), (c), (d): a corporation's charitable, cultural and ecological gifts
    S111/NonCapitalLoss.lean   111(1)(a), (3), (8): non-capital losses, and their deduction oldest first
    S111/LossRestriction.lean   111(4) to (5.5): losses after a loss restriction event
    S125/BusinessLimit.lean    125(2), (3), (5)(b), (5.1): the business limit, shared, prorated and ground
    S256/Associated.lean       256(1), (2): associated corporations, directly and through a third
    S67_1/MealsEntertainment.lean   67.1: meals and entertainment, the 50% limit and its exceptions
    S20/FinancingExpenses.lean   20(1)(e), (e.1), (f): financing expenses over five years, and discounts
    S18/WorkSpace.lean         18(12), 8(13): work space in the home, and its carryforward
    S20/DoubtfulDebts.lean     20(1)(l), (p), 12(1)(d), (i): doubtful debt reserves, bad debts, recoveries
    S20/AdvancePayments.lean   12(1)(a), (e), 20(1)(m): amounts received in advance, and the reserve
    S20/InstalmentSales.lean   20(1)(n), 20(8): the reserve for unpaid amounts on property sold
    S18/PrepaidExpenses.lean   18(9): prepaid expenses, deducted in the years they relate to
    S18/ThinCapitalization.lean   18(4), (5): thin capitalization, the 1.5 to 1 debt-to-equity ratio
    S212/Withholding.lean      212(1)(a), (b), (2): Part XIII tax on management fees, interest and dividends to non-residents
    S216/RentalElection.lean   212(1)(d), 216(1), 120(1), 118.94: a non-resident's rent, Part XIII or the 216 election
    S116/Purchaser.lean        116(5), (5.01), (5.3): the purchaser's liability on buying from a non-resident
    S248/TaxableCanadianProperty.lean   248(1) "taxable Canadian property", with the 60-month look-back
    S128_1/Emigration.lean     128.1(1), (4): the step-up on arrival, and departure tax
    S118_62/StudentLoanInterest.lean   118.62: the student loan interest credit
    S75/ReversionaryTrust.lean   75(2), (3): reversionary trusts, attribution to the contributor
    S107/TrustDistribution.lean   107(2), (2.1), (4.1): distributions of trust property, and the 75(2) exception
    S104/TwentyOneYear.lean    104(4): the 21-year deemed disposition of a trust's property
    S104/TrustIncome.lean      104(6)(b), (13), (19), (21), (24), 122(1): a trust's income paid to beneficiaries, and the trust's tax
    S146_01/HomeBuyersPlan.lean   146.01: the Home Buyers' Plan, its limit and its 15-year repayments
    S146_6/FirstHomeSavings.lean   146.6(1), (5): the First Home Savings Account limit and deduction
    S146/RRSP.lean             146(1), (5), (5.1): the RRSP deduction limit and the deduction
    S146_3/RRIFMinimum.lean    146.3(1), Reg. 7308: the RRIF minimum amount
    S13/CapitalCostAllowance.lean   Reg. 1100(1)(a), (2): capital cost allowance rates, the half-year rule, AIIP
    S13/PassengerVehicles.lean   13(7)(g), (i), 67.2, 67.3, Reg. 7307: passenger vehicle cost, interest and lease limits
    Reg4301/PrescribedRate.lean   Reg. 4301: the prescribed rate of interest, from the T-bill auctions
    S122_7/WorkersBenefit.lean   122.7(2), (3): the Canada workers benefit, indexed
    S122_5/GstCredit.lean      122.5(3), (4): the GST/HST credit, indexed
    S96/Partnership.lean       96(1), (2.1), (2.2), 53(1)(e), 53(2)(c), 40(3.1), 98(1): partnerships, the at-risk rules, negative ACB
    S96/TransferToPartnership.lean   97(2): the rollover of property to a Canadian partnership
    S100/PartnershipInterestSale.lean   100(1), (1.1): a partnership interest sold to an exempt or non-resident person
    S55/SafeIncome.lean   55(5)(a) to (e): safe income, and who is related for section 55
    S55/Butterfly.lean   55(1), (3)(b), (3.02), (3.1) to (3.5), (6): butterfly reorganizations
    S98/PartnershipWindUp.lean   98(2) to (7): a partnership that ceases to exist
    S98/ResidualInterest.lean   98.1: a residual interest in a partnership
    S100/InterestDisposition.lean   100(2) to (5): disposing of a partnership interest
    S88/WindingUpCanadian.lean   88(2): winding up a Canadian corporation
    S212/NonResidentSurplusStripping.lean   212.1: shares sold by a non-resident to a non-arm's length Canadian corporation
    S20/LostSource.lean        20.1: borrowed money after the source of income is lost
    S15/BenefitRules.lean      15(1.1) to (1.4), (7), (9): stock dividends, forgiven debts, sales tax, relatives of shareholders
    S56/IndirectBenefits.lean   56(2), 246: indirect payments and conferred benefits
    S56/ThirdPartySupport.lean   56.1(1) to (3), 60.1(1) to (3): support paid to others, and before the order
    S13/BuildingAndLand.lean   13(21.1): a building sold with its land
    S13/ChangeOfUse.lean       13(7)(a) to (e): change of use, mixed use, non-arm's length transfers
    S13/ReplacementDepreciable.lean   13(4), 44(2), (4) to (6): replacing depreciable property, and when an involuntary disposition happens
    S248/EligibleAmount.lean   248(30) to (33): the eligible amount of a gift, and split receipting
    S118_1/GiftDesignation.lean   118.1(5.4) to (7.1): designated proceeds of gifts of capital property, and gifts of art
    S118_1/GiftsOnDeath.lean   118.1(4.1) to (5.2): gifts on death, and when a gift can be claimed
    S118_1/NonQualifyingSecurities.lean   118.1(13) to (16): gifts of non-qualifying securities, and loanbacks
    S118_1/OptionsToDonees.lean   118.1(19), (21) to (24): excepted gifts, and options granted to a qualified donee
    S118_1/ReturnedProperty.lean   118.1(25) to (27): property returned to a donor
    S118_1/GiftRules.lean      118.1(8) to (12), (17): partnership gifts, commuters, certified values, ecological servitudes
    S118_2/MedicalExpenseRules.lean   118.2(2)(b.1), (g), (h), (3), (4): attendant care, medical travel, reimbursements
    S122_51/MedicalSupplement.lean   122.51: the refundable medical expense supplement
    S64/DisabilitySupports.lean   64: the disability supports deduction
    S118_2/MedicalExpenseList.lean   118.2(2)(a) to (v): the list of medical expenses
    S74/TrustAttribution.lean   74.3: property lent or transferred to a trust
    S56/LoanAttribution.lean   56(4.1)-(4.3): interest-free and low-interest loans
    S125/SmallBusinessDeduction.lean   125(1), (7): the small business deduction with partnerships and specified corporate income
    S80/DebtForgiveness.lean   80: debt forgiveness
    S61/DebtForgivenessRelief.lean   61.2-61.4: relief from the debt forgiveness inclusion
    S80/ForgivenAmountTransfers.lean   80.03, 80.04: surrender gains and transferred forgiven amounts
    S80/DeemedSettlements.lean   80.01: deemed settlements
    S88/BumpDenial.lean   88(1)(c), (c.2)-(c.9): the bump denial
    S112/DividendDeductionDenial.lean   112(2)-(2.9): the dividend deduction from non-residents, and its denials
    S34_1/OffCalendarFiscalPeriod.lean   34.1, 249.1: a proprietor's off-calendar fiscal period
    S18/InterestLimitation.lean   18.2: the excessive interest and financing expenses limitation
    S31/RestrictedFarmLoss.lean   31: restricted farm losses
    S34_2/StubPeriodAccrual.lean   34.2: a corporation's stub period accrual
    S87/AmalgamationShares.lean   87(3), (5)-(7), (9): amalgamations: paid-up capital, options, obligations, triangular mergers
    S10/Inventory.lean   10: valuing inventory
    S89/LowRateIncomePool.lean   89(1), (8): the low rate income pool
    S56/RestrictiveCovenants.lean   56.4: restrictive covenants
    S12/Inducements.lean   12(1)(x): inducements and assistance, and the elections to reduce cost
    S13/DepreciableLossTransfer.lean   13(21.2): terminal losses on transfers to affiliates
    S18/PersonalServicesExpenses.lean   18(1)(p): personal services business expenses
    S69/ShelteredDisposition.lean   69(11)-(13): dispositions below value to use another's deductions
    S129/DividendRefundRules.lean   129(1)-(1.2), (4.1), (4.2), (6): dividend refund conditions, associated payments
    S191/PreferredShareTax.lean   191.1, 191.2, 110(1)(k): the tax on taxable preferred share dividends
    S187/PartIV1.lean   187.2, 187.3, 123.5: Part IV.1 and the personal services business tax
    S88/ControlTime.lean   88(1)(d.1)-(d.3): when control was last acquired
    S89/GripAdditions.lean   89(4)-(6): additions to the general rate income pool
    S110_6/QualifiedShares.lean   110.6(1), 248(1): qualified small business corporation shares
    S110_6/DeductionDenials.lean   110.6(6)-(11): capital gains deduction denials
    S110_6/Additional2024.lean   110.6(2.2), (2.3): the additional 2024 deduction
    S96/PartnershipAllocations.lean   103, 96(1.1), (2.4), (2.5): partnership allocations, retired and limited partners
    S84_1/IntergenerationalTransfer.lean   84.1(2.3)-(2.32), 40(1.2): intergenerational business transfers
    S18/GroupRatio.lean        18.21: the EIFEL group ratio
    S127/ScientificResearch.lean   37(1), 127(10.1)-(10.6), 127.1: SR&ED pool, credit and refund
    S28/CashMethod.lean        28: the cash method for farming and fishing
    S125_1/ManufacturingProcessing.lean   125.1, ITR 5200-5202: manufacturing and processing profits
    S66/ResourcePools.lean     66.1, 66.2, 66.4: resource expense pools
    S66/FlowThroughShares.lean 66(12.6)-(12.73), 211.91: flow-through shares
    S17/NonResidentDebt.lean   17: amounts owed by non-residents
    S212_3/ForeignAffiliateDumping.lean   212.3: foreign affiliate dumping
    S91/ForeignAccrualPropertyIncome.lean   95(1), 91, 92(1), 113(1): FAPI and surplus dividends
    S126/ForeignTaxCredit.lean 126: foreign tax credits
    S247/TransferPricing.lean  247: transfer pricing
    S69/InadequateConsideration.lean   69(1), (1.1), (1.2), (4), (5): inadequate consideration
    S245/GeneralAntiAvoidance.lean   245: the general anti-avoidance rule
    S219/BranchTax.lean        219: the branch tax
    S15/BackToBackLoans.lean   15(2.16)-(2.192), (2.2)-(2.4): back-to-back shareholder loans, exceptions
    S13/GovernmentAssistance.lean   13(7.1), (7.2), 12(1)(t): assistance and credits reduce capital cost
    S93/AffiliateShareDisposition.lean   93(1), (2.01): foreign affiliate share dispositions
    S237_3/MandatoryDisclosure.lean   237.3, 237.4, 237.5: mandatory disclosure
    S95/AffiliateIncomeCharacter.lean   95(1), 95(2)(a): active and passive affiliate income
    S85_1/ShareForShare.lean   85.1: share-for-share exchanges
    S143_3/ExpenditureLimits.lean   143.3, 143.4: options, shares and contingent amounts
    S18/HybridMismatch.lean    18.4, 12.7: hybrid mismatch arrangements
    S79/SurrenderSeizure.lean  79, 79.1: surrenders to and seizures by creditors
    S21/CapitalizedInterest.lean   21: capitalized borrowing costs
    S87/AmalgamationDeemings.lean   87(1.1), (1.2), (4.1)-(4.4): amalgamation deemings
    S88/WindingUpContinuity.lean   88(1)(e.1)-(f): winding-up continuity
    S87/ForeignMerger.lean     87(8)-(8.2), (10): foreign mergers
    S87/AmalgamationPools.lean 87(2)(h), (i), (l), (m), (v), (z): amalgamation pools
    S127/ControlChange.lean    37(6.1), 127(9.1), (9.2): SR&ED after a change of control
    S18/InventoryLossSuspension.lean   18(13)-(16): suspended inventory losses
    S125/CcpcStatus.lean       125(7), 248(1): CCPC and substantive CCPC status
    S13/GoodwillClass.lean     13(34)-(39), 20(1)(b): goodwill and class 14.1
    S181/TaxableCapital.lean   181.2: taxable capital employed in Canada
    S125/AdjustedInvestmentIncome.lean   129(4), 125(7): (adjusted) aggregate investment income
    S125_4/FilmCredits.lean    125.4, 125.5: film and video credits
    S127_45/CleanTechnology.lean   127.45, 127.46: clean technology credit
    S127_48/CleanHydrogen.lean 127.48: clean hydrogen credit
    S127_44/CarbonCapture.lean 127.44, 211.92: CCUS credit and recovery
    S127_491/CleanElectricity.lean   127.491: clean electricity credit
    S127_49/CleanManufacturing.lean   127.49, 127.47: clean manufacturing credit
    S127/CreditCarryover.lean  127(5), 127(9): credit carryover
    S127/InvestmentCredits.lean   127(9): Atlantic and apprenticeship credits
    S66/ForeignResource.lean   66.21: foreign resource expenses
    S66/SuccessorPools.lean    66.7(3)-(5), (10): successor resource pools
    S13/ImmediateExpensing.lean   ITR 1100(0.1), 1104(3.1)-(3.3): immediate expensing
    S13/RentalPropertyCca.lean ITR 1100(11)-(14.2), 1101(1ac): rental property CCA
    S13/LeasingPropertyCca.lean   ITR 1100(1.1), (15)-(17): leasing property CCA
    S125/BusinessCharacter.lean   125(7): specified investment business, active business
    S90/UpstreamLoans.lean        90(6)-(15): upstream loans from foreign affiliates
    S78/UnpaidAmounts.lean        78: unpaid amounts
    S249/DeemedYearEnd.lean       249(3.1), (4): deemed year-ends; short years
    S219/CorporateEmigration.lean 128.1(4), 219.1, 219.3: corporate emigration
    S13/AvailableForUse.lean      13(26)-(32): available-for-use rules
    S20/DebtTransfers.lean        20(14), (21), 18(9.1): debt transfers, prepayment penalties
    S13/LeasedPropertyAcquisitions.lean 13(5)-(5.4): reclassification, leased property
    S157/CorporateInstalments.lean 157, 161(4.1): corporate instalments
    Reg5900/SurplusOrdering.lean  Reg. 5900, 5901: the surplus a foreign affiliate dividend is paid from
    S227/SourceDeductions.lean    227(8), (9), 227.1: withholding penalties, directors' liability
    S261/FunctionalCurrency.lean  261(1)-(9): functional currency reporting
    S66/LimitedPartnerResource.lean 66.8: a limited partner's resource expenses
    S39/ForeignExchange.lean      39(1.1), (2), 40(10), (11): foreign exchange gains and losses
    S95/BaseErosion.lean          95(2)(a.1)-(a.4), (b): base erosion
    S135/PatronageDividends.lean  135: patronage dividends
    S39/UpstreamLoanCurrency.lean 39(2.1)-(2.3): upstream loan currency gains and losses
    S20/LeaseCancellation.lean    18(1)(q), 20(1)(z), (z.1): lease cancellation payments
    S95/AffiliateReorganizations.lean 95(2)(c)-(e): reorganizations among foreign affiliates
    S190/FinancialInstitutionsCapitalTax.lean Part VI: the capital tax on financial institutions
    Reg5900/SurplusAccounts.lean  ITR 5907(1): exempt, taxable and hybrid surplus
    S37/ResearchExpenditures.lean 37(8), 127(9), ITR 2900: SR&ED expenditures and the proxy amount
    S135/CooperativeShares.lean   135.1: tax deferred cooperative shares
    S137/CreditUnions.lean        137: credit unions
    S13/ClassRules.lean           ITR 1101(1), 1102(14): which class a property joins
    S127/ResearchCreditRecapture.lean 127(27)-(35): SR&ED credit recapture
    S95/AffiliateGainCurrency.lean95(2)(f)-(f.15), (i): affiliate gains and currency
    S127/CarbonRebate.lean        127.421: the small business carbon rebate
    S127/RelatedSupplies.lean     127(11.5)-(11.8): SR&ED from related suppliers
    S142/FinancialInstitutionDebt.lean 142.4, 142.5: financial institution debt
    S142/DebtAccrual.lean         142.3, ITR 9100-9102: accruing return on debt
    S142/FinancialInstitutions.lean142.2: financial institutions, mark-to-market property
    S147/EmployerPensionContributions.lean147.2: employer pension contributions
    S127/AssistanceRepayments.lean127(18)-(20), (10.7): SR&ED assistance and repayment
    S161/LateTax.lean             161, 162, 163.1, 235: interest and penalties on late tax
    S233/ForeignReporting.lean    233.3, 233.4: foreign property reporting
    S250/CorporateResidence.lean  250(4), (5), (5.1): corporate residence
    S138/InsuranceReserves.lean   138, 140, ITR 1400, 1404: insurance reserves
    S142/MarkToMarketChanges.lean 142.5, 142.6: mark-to-market changes
    S212/DeemedResidence.lean     212(13.1)-(13.3): Part XIII payers and payees
    S138/DesignatedInsuranceProperty.lean138(9), ITR 2400-2412: designated insurance property
    S219/InsurerBranchTax.lean    219(4)-(8), 138(12): non-resident insurers' branch tax
    S131/MutualFundCorporations.lean131: mutual fund corporations
    S260/SecuritiesLending.lean   260: securities lending arrangements
    S88/WindingUpLosses.lean      88(1.1), (1.2): a subsidiary's losses on winding-up
    S18/LandAndSoftCosts.lean     18(2)-(3.3): land carrying costs and soft costs
    S16_1/LeaseElection.lean      16.1: a lease treated as a purchase
    S18_1/MatchableExpenditures.lean18.1: matchable expenditures
    S143_2/TaxShelterInvestments.lean143.2: tax shelter investments
    S80/DistressPreferredShares.lean80.02: distress preferred shares
    S125_6/JournalismLabourCredit.lean125.6: the journalism labour credit
    S183_1/DividendSubstitutes.lean183.1: Part II.1 dividend substitutes
    S125_2/ZeroEmissionManufacturing.lean125.2: zero-emission technology manufacturing
    S94_1/OffshoreInvestmentFunds.lean94.1: offshore investment fund property
    S80_3/LivestockDeferral.lean  80.3: livestock and bee deferrals
    S125_7/WageSubsidy.lean       125.7(2): the Canada emergency wage subsidy
    S125_7/RentSubsidy.lean       125.7(2.1): the Canada emergency rent subsidy
    S125_7/RecoveryHiring.lean    125.7(2.2): the Canada recovery hiring program
    S122_1/SiftEntities.lean      122.1, 197: SIFT trusts and partnerships
    S20_3/WeakCurrencyDebt.lean   20.3: weak currency debt
    S144_1/EmployeeHealthTrusts.lean144.1: employee life and health trusts
    S94_2/CommercialTrusts.lean   94.2: non-resident commercial trusts
    S160/TransfereeLiability.lean 160, 160.01: transferee liability
    S125_7/ExecutiveCompensation.lean125.7(14): executive compensation repayment
    S211/LifeInvestmentIncome.lean211.1: the tax on life insurers' investment income
    S139_1/Demutualization.lean   139.1: demutualization of insurers
    Reg400/ProvincialAllocation.lean124, Reg 400-413: provincial allocation
    Reg2600/IndividualAllocation.lean120, Reg 2600-2607: individual provincial allocation
    S256_1/AttributeTrading.lean  256.1: deemed acquisition of control
    S214/DeemedPayments.lean      214: amounts deemed paid to non-residents
    S191/ExcludedDividends.lean   191, 191.3: excluded dividends and Part VI.1 transfers
    S70/FarmFishingRollover.lean  70(9)-(9.21), 73(3)-(4.1): farm and fishing property to a child
    S212/BackToBack.lean          212(3.1)-(3.94): back-to-back arrangements
    S18/StapledSecurities.lean    18.3, 12.6: stapled securities
    S127_46/LabourRequirements.lean127.46, 127.47: clean economy labour rules and partnerships
    S127_44/CcusRecovery.lean     211.92, 211.93: CCUS recovery and reporting
    S18/ThinCapExtensions.lean    18(4)-(8), 12(1)(l.1): thin capitalization extensions
    S110_6/QsbcRules.lean         110.6(14)-(16): qualified small business corporation share rules
    S66/SuccessorRules.lean       66.7(1)-(2.3), (6)-(18): successor resource rules
    S93/PartnershipAffiliates.lean93(1.1)-(7), 93.1: foreign affiliate shares through partnerships
    S95/AffiliateStatus.lean      95(1), (2)(m), (2.01)-(13): foreign affiliate status
    S95/FapiInstitutions.lean     95(2.1)-(3.2): FAPI financial institution rules
    S13/CcaAcquisitions.lean      13(3)-(43): deemed acquisitions and the class 14.1 transition
    S127/PartnershipCredits.lean  127(7)-(12.3): investment tax credits through trusts and partnerships
    S127/ResearchTransfers.lean   127(10.4)-(25): SR&ED group limits and expenditure transfers
    S18/HybridExtensions.lean     18.4(8)-(21), 113(2)-(7): hybrid extensions and deductible affiliate dividends
    S18/EifelRules.lean           18.2(3)-(19): EIFEL details and inter-affiliate interest
    S96/PartnershipRules.lean     96(1.01)-(9): partnership rules
    S37/ResearchRules.lean        37(1.1)-(13): SR&ED, the rest of section 37
    S129/RefundTiming.lean        129(2)-(8): dividend refunds, the rest of section 129
    S89/AccountResets.lean        89(1.1)-(15): the rest of section 89
    S247/TransferPricingRules.lean247(1.1)-(15): transfer pricing, the rest of section 247
    S86_1/ForeignSpinOff.lean     86.1: foreign spin-offs
    S12/AccrualRules.lean         12(2)-(14): interest accrual, strip bonds, flipped property
    S20/LendingReserves.lean      20(1)(l)(ii), (l.1), (p)(ii): lenders' reserves
    S20/DeductionRules.lean       20(4.1)-(28): the rest of section 20
    S66/FlowThroughRules.lean     66(12.6001)-(12.75): flow-through shares, the rest
    S66/ResourceAdjustments.lean  66(12.1)-(21): resource pool adjustments
    S66/ResourcePoolRules.lean    66.1-66.5: wells, partners' pools, resource shares
    S127/CreditRules.lean         127(1)-(36): logging credit, carry-forward, association
    S53/ForgivenBaseCarryover.lean53(4)-(6): debt-forgiveness base carry-over
    S218_2/BranchInterestTax.lean 218.2: branch interest tax
    S212_3/DumpingRules.lean      212.3(4)-(26): foreign affiliate dumping, the rest
    S18/StraddleLosses.lean       18(17)-(23): straddle losses
    S18/PrepaidInterest.lean      18(9.2)-(9.8): prepaid interest
    S85_1/ForeignShareExchange.lean85.1(2.2), (4.1), (4.2), (5)-(8): foreign and SIFT share exchanges
    S128_1/CorporateImmigration.lean128.1(1)(a), (c.1)-(c.3), (1.1)-(3): corporate immigration
    S18/ThinCapAttribution.lean   18(5.2)-(5.4), (10), (11): thin cap attribution, plans abroad, registered-plan borrowing
    S111/LossRules.lean           111(5.01), (6), (7), (9), (11): capacity after an LRE, farm losses, non-residents
    S183_3/RepurchaseTax.lean     183.3, 183.4: tax on repurchases of equity
    S123_6/BankSurtax.lean        123.6, 191.5: bank and life insurer surtax, Canada Recovery Dividend
    S127_48/HydrogenRules.lean    127.48(4)-(32): clean hydrogen credit, the rest
    S127_491/ElectricityRules.lean127.491(4)-(36): clean electricity credit, the rest
    S127_45/TechnologyRules.lean  127.45(1.1)-(20): clean technology credit, the rest
    S127_44/CcusRules.lean        127.44(3)-(17): CCUS credit, the rest
    S127_49/ManufacturingRules.lean127.49(2.1)-(19): clean technology manufacturing credit, the rest
    S91/FapiTiming.lean           91(1.1)-(7): FAPI stub periods, blocked currency, FTC generators
    S90/AffiliateDistributions.lean90(1)-(8.1), 92(1.1)-(6): affiliate distributions and cost
    S126/ForeignTaxRestrictions.lean126(1.1), (4)-(9): foreign tax credit restrictions
    S10_1/DerivativesMarkToMarket.lean10.1: mark-to-market election for derivatives
    S212/WithholdingRest.lean     212(2.1), (5)-(5.3), (19)-(23): Part XIII, the rest
    S135/PatronageRules.lean      135(1.1), (4), (6), (8): patronage dividends, the rest
    S130_1/MortgageInvestment.lean130.1: mortgage investment corporations
    S66/ExplorationRules.lean     66(1)-(15.1): exploration rules, joint exploration corporations, trust LREs
    S142_7/ForeignBankBranch.lean 142.7: foreign bank affiliates converting to branches
    S211_6/EnvironmentalTrust.lean211.6, 107.3, 127.41: qualifying environmental trusts
    S27_1/EmissionsAllowances.lean27.1: emissions allowances
    S138/InsuranceTransfers.lean  138(11.1)-(11.94): insurance property and business transfers
    S138/MultinationalInsurers.lean138(1)-(10): insurers in and outside Canada
    S138/TransitionContinuity.lean138(12.1)-(25): IFRS 17 transition continuity
    S131/FundSwitches.lean        131(3)-(11): fund switches, refund interest
    S93_4/ForeignAccrualBusinessIncome.lean93.4: foreign accrual business income
    S93_2/ForeignEntityShares.lean93.2, 93.3: non-share corporations, specified trusts
    S209/CarvedOutIncome.lean     209: carved-out income (Part XII.1)
    S249/TaxationYear.lean        249(1)-(3), 99: taxation years
    S79/SurrenderDefinitions.lean 79(1)-(7), 79.1(1)-(4): surrender definitions
    S115_2/InvestmentServices.lean115.2, 115(2.1)-(6), 115.1: non-resident businesses
    S19/Advertising.lean          19, 19.01, 19.1: advertising in foreign media
    S80_1/ExpropriationAssets.lean80.1: expropriation assets
    S76/PaymentInKind.lean        76, 76.1: payment in kind and debts moved
    S67_7/DeniedOutlays.lean      67.5, 67.7: bribes and non-compliant short-term rentals
    S9/BusinessIncome.lean        9, 11: business and property income
    S237_4/DisclosureFiling.lean  237.3-237.5 filing, 245(6)-(8): disclosure filing and GAAR requests
    S237_1/TaxShelters.lean       237.1: tax shelters
    S97/PartnershipTransfers.lean 97(1), (3)-(5), 100(1.3)-(1.5), 102: partnership transfers
    S116/ClearanceCertificates.lean116(1)-(4), (6): clearance certificates
    S215/PartXIIIRemittance.lean  215, 216(2)-(8): withholding and the NR6 undertaking
    S132_2/MutualFundMergers.lean 132.2: mutual fund mergers
    S132_11/FundYearEnd.lean      132.11: mutual fund trust December 15 year-end
    S137_1/DepositInsurers.lean   137.1, 141: deposit insurers and demutualized insurers
    S210_2/DesignatedBeneficiaries.lean210, 210.2, 210.3: Part XII.2 tax on trusts
    S227/WithholdingTrust.lean    227: withholding trust, refunds and interest
    S153/SourceWithholding.lean   153: withholding at source
    S161/InstalmentInterest.lean  157(3), 161, 161.1: instalments, interest and offset
    S163/FalseStatements.lean     163: false statements and omissions
    S162/InformationReturnPenalties.lean162: information return and other penalties
    S49/Options.lean              49: options
    S233_8/CountryByCountry.lean  233.8: country-by-country reporting
    S144/ProfitSharing.lean       144: employees profit sharing plans
    S233_1/RelatedNonResidents.lean233.1, 233.2: transactions with related non-residents, transfers to foreign trusts
    S20_01/PlanDeductions.lean    20.01, 32.1: PHSP premiums of business owners, employee benefit plans
    S138_1/SegregatedFunds.lean   138.1: segregated funds
    S20_2/ForeignBankInterest.lean20.2: authorized foreign banks: interest
    S181_3/FinancialInstitutionCapital.lean181.3: taxable capital of financial institutions
    S143/Congregations.lean       143: communal organizations
    S261/CurrencyTransitions.lean 261(10) to (22): functional currency transitions
    S152/Reassessment.lean        152: reassessment periods
    S165/Objections.lean          165, 225.1: objections and collection restrictions
    S16/BlendedPayments.lean      16: blended payments, deep discounts and indexed debt
    S59/ResourceDisposals.lean    59: foreign resource property dispositions
    S132/MutualFundTrusts.lean    132: mutual fund trusts
    S220/TaxpayerRelief.lean      220: relief, late elections and security
    S148/LifeInsurancePolicies.lean148: life insurance policies
    S12_2/PolicyAccrual.lean      12.2: policy accrual
    S164/Refunds.lean             164: refunds and refund interest
    S230/BooksAndRecords.lean     230 to 231.7: records, audits and requirements
    S222/Collections.lean         222, 224: collection
    S163_2/ThirdPartyPenalties.lean163.2: third-party penalties
    S152/Determinations.lean      152: determinations
    S7/OptionRules.lean           7, 110: option limits and employer deduction
    S250/InternationalShipping.lean250(6), 81(1)(c): international shipping
    S156/IndividualInstalments.lean155, 156, 156.1: individual instalments
    S125_4/FilmCreditRules.lean   125.4, 125.5: film credit rules
    S222/CollectionMeasures.lean  223, 225, 225.2, 226: collection measures
    S138_1/SegregatedFundMergers.lean138.2: segregated fund mergers
    S128_2/CorporateMigration.lean128.2, 219.1(3) to (5): corporate migration
    S110_6/ExemptionLimits.lean   110.6: exemption limits
    S248/SalesTaxCredits.lean     248(15) to (18.1): input tax credits
    S248/GeneralRules.lean        248: general rules
    S248/SubstitutionAndSeries.lean248: substitution and series
    S239/Offences.lean            239: offences
    S244/Procedure.lean           244: procedure and evidence
    S127/FarmFuelCharge.lean      127.42: farm fuel charge credit
    S127/AirQualityCredit.lean    127.43: air quality improvement credit
    S185/ShareholderLiability.lean185: shareholder liability and Part returns
    S149/ExemptEntities.lean      149: exempt entities
    S149/ExemptStatus.lean        149: exempt status changes
    S169/Appeals.lean             169: extensions and appeals
    S150/ReturnFiling.lean        150: returns of income
    S160_4/RefundsAndTransfers.lean160.4: insolvent transfers and excess refunds
    S150_1/ElectronicFiling.lean  150.1: electronic filing and payment
    S248/InterpretationRules.lean 248: interpretation rules
    S251_2/TrustLossRestriction.lean251.2: trust loss restriction events
    S256/ControlExceptions.lean   256: control exceptions
    S88/AffiliateLiquidation.lean 88: foreign affiliate liquidations
    S88/WindingUpRules.lean       88: winding-up rules
    S87/ForeignMergerRules.lean   87: foreign merger rules
    S112/FinancialInstitutionShares.lean112: financial institution shares
    S84_1/SurplusStrippingRules.lean84, 84.1: surplus stripping rules
    S186/PartIVRules.lean         186: Part IV rules
    S111/ForeignCurrencyDebtLoss.lean111(12): foreign currency debts on a loss restriction event
    S125/PassiveGrindAssociation.lean125(3.1), (5.2): assignments and deemed association for the grind
    S15/LoanBenefitRules.lean     15, 80.4: loan and benefit rules
    S39/CapitalLossRules.lean     39: capital loss rules
    S40/NegativeCostRules.lean    40: negative cost rules
    S52/CostRules.lean            52, 69(14): cost rules
    S127/CreditOrdering.lean      126(2.3), 127(6), (23): credit ordering
    S258/ForeignPreferredDividends.lean258: foreign preferred dividends as interest
    S20/ReserveRecoveryRules.lean 20, 44, 50: reserves and recoveries
    S88/WindUpInterestCapacity.lean88(1.11), (1.12): interest capacity on a winding-up
    S13/VesselClasses.lean        13: vessel classes
    S253_1/LimitedPartnerRules.lean253.1, 100(1.2), 85(1.3): limited partner rules
    S70/FarmTrustRollovers.lean   70(9.1) to (9.31), (9.6), (12), (14): farm trust rollovers
    S107/TrustInterestLosses.lean 107(1), (1.1), (6): trust interest losses
    S107/DistributionExceptions.lean107(2)(d) to (5.1): distribution exceptions
    S107/SiftWindUps.lean         107(3), (3.1), 88.1: SIFT wind-ups
    S94/NonResidentTrusts.lean    94(1), (3), (5) to (8): non-resident trusts
    S94/DeemedContributions.lean  94(2): deemed contributions
    S94/ElectingContributors.lean 94(8.1) to (17): electing contributors
    S110_6/FlowThroughGains2025.lean110.6(32), (33): flow-through gains 2025
    S212/BackToBackLinks.lean     212(3.8) to (3.94): back-to-back links
    S218/ParentLendingSubsidiary.lean218: parent lending subsidiary
    S212/StrippingConduits.lean   212.1(2) to (7), 214(18): stripping conduits
    S80/ForgivenessRemnants.lean  80(14) to (18), 80.01(5.1), 80.04(12) to (14): forgiveness remnants
    S142/InsurerTransition.lean   142.51: insurer transition
    S85/RolloverElections.lean    85(6) to (9), 212.2: rollover elections
    S94/NonResidentTrustLimits.lean94(4), (5.2), (14), (15): non-resident trust limits
    S15/ForeignDivisions.lean     15(1.5), (2.12), (2.13), (2.15): foreign divisions and late PLOI elections
    S85/CostContinuity.lean       85(5), (5.1), 87(2.12), 186(5): cost continuity
    S80/SyntheticDispositions.lean80.6, 248(1), 40(3.14): synthetic dispositions and limited partners
    S218_3/PropertyFundInvestors.lean218.3: Part XIII.2 Canadian property mutual fund investors
    S48_1/GoingPublicElection.lean48.1: going-public election
    S73/FamilyFarmRules.lean      73(2), (5), 70(5.4), (9.8), 75.1: family farm rules
    S67_7/RentalRelief2024.lean   67.7(3), (4): 2024 short-term rental relief
    S127/RefundAssociation.lean   127.1(2.1) to (2.3): refund association
    S88/WindUpPartnerships.lean   88(1)(a)(i), (a.1) to (a.3), (c)(i), (d)(ii.1), (e): wind-up partnerships
    S212/RoyaltyWithholding.lean  212(1)(d), (16): royalty withholding
    S20/WarrantyReserves.lean     20(1)(m.1), 20(6), (7): warranty reserves
    S125/BusinessLimitAllocation.lean125(4), (5)(a): business limit allocation
    S89/GripRemnants.lean         89(1) GRIP E (b), B: GRIP remnants
    S18/PrepaidResearch.lean      18(9)(d), (e): prepaid research
    S7/OptionDispositions.lean    7(1)(b) to (e): option dispositions
    S82/DividendAdjustments.lean  82(1)(a)(ii), (e), 185.1(3), (4): dividend adjustments
    S216/CorporateRentalElection.lean216(1), 219(1): a non-resident corporation's rental election
    S68/ConsiderationAllocation.lean68: allocating a lump sum
    S34_2/StubShortfall.lean      34.3: stub period income shortfall
    S67/JointVehiclesAndFines.lean67.4, 67.41, 67.6: joint vehicles and fines
    S101/PartnershipFarmland.lean 101: partnership farmland losses
    S256/ControlAcquisition.lean  256(7)(b) to (j), 256(8): acquisition of control deemings
    S96/AtRiskReductions.lean     96(2.1)(b), 96(2.3): at-risk reductions
    S212/OtherBusinessWithholding.lean212(1)(e), (g), (i): timber, patronage and covenant withholding
    S97/PartnershipTransferBenefit.lean97(2), 85(1)(e.2): partnership transfer benefits and eligible derivatives
    S214/InterestDividendDesignation.lean214(16)(b), (17)(b): designating thin capitalization dividends
    S12/BadDebtRecovery.lean      12(1)(i.1), 39(11): bad debt recoveries on class 14.1 property
    S13/ReacceleratedIncentive.leanITR 1100(2), 1104(4), (4.01): A.1 and B.1, and A by class and year
    S13/VehicleDisposition.lean   13(2), 20(16.1)(a), 85(1)(e.4), ITR 1100(2.5): vehicles over the limit on disposal
    S13/CostStepAndTerminalLoss.lean13(7)(e)(iii), (f), 20(16.1): step-downs, the control bump and terminal losses
    S191/LiabilityTransfer.lean   191.3: Part VI.1 transfer agreements
    S66/ResourceControlTiming.lean66(11.4), (11.5): resource property before a loss restriction event
    S66/ForeignExplorationDeduction.lean66(4): pre-2001 foreign exploration and development expenses
    S190/InsurerAndForeignBankCapital.lean190.11(b), (c), 190.13(b) to (d): Part VI on life insurers and authorized foreign banks
    S95/ParticipatingPercentage.lean95(1) "participating percentage" and Regulation 5904
    Reg5900/AffiliateBusinessLocation.leanRegulations 5906, 5907(11) to (11.2), 5910: where a foreign affiliate carries on business
    Reg5900/SurplusEntitlement.leanRegulation 5905(1), (5.2) to (5.7), (10) to (14): surplus entitlement percentage and tax-free surplus balance
    S95/QualifyingParticipants.lean95(2)(n) to (t), (v), (y), (z): qualifying members and shareholders
    S95/IntraGroupCurrency.lean   95(2)(g), (g.01), (g.03): currency gains within a foreign affiliate group
    S95/AffiliateRegulatedBusiness.lean95(2)(j.1) to (l): debt trading income and regulated foreign businesses
    Reg5900/ElectedDividend.lean  Regulation 5902(1), (2)(b), (5), (6): the 93(1) elected dividend
    Reg5900/SurplusReorganizations.leanRegulation 5905(5), (7) to (7.4): surplus reorganizations
    Reg5900/SurplusMergers.lean   Regulation 5905(3), (5.1), (7.5) to (7.7): surplus on mergers and amalgamations
    Reg5900/AffiliatesThroughPartnerships.leanRegulation 5908: affiliate shares held through partnerships
    S127/PrescribedInvestmentProperty.leanRegulation 4600: prescribed property for the investment tax credit
    S104/EligibleGains.lean       104(21.2): trust gains that keep the capital gains deduction
    S12/DerivativeForwards.lean   ITA 12(1)(z.7), 20(1)(xx): derivative forward agreements
    S20/IncomeAndDeductionItems.leanITA 12(1), 20(1): remaining business inclusions and deductions
    S110_6/EmployeeOwnershipExemption.leanITA 110.61, 110.62: sales to employee ownership trusts and worker cooperatives
    S157/InstalmentBases.lean     Regulation 5301: corporate instalment bases
    Reg400/PermanentEstablishment.leanRegulations 400(2) and 8201: permanent establishment
    S248/PreferredShareDefinitions.lean248(1) preferred share definitions and Regulation 6201
    S248/DispositionAndCostAmount.lean248(1) "disposition" and "cost amount"
    S112/DividendRentalArrangements.lean248(1) dividend rental arrangements and DRA shares; 260(6.2)
    S66/ResourceExpenseKinds.lean 66(15), 66.1(6), 66.2(5), 66.4(5): which resource expense
    S127/MiningExplorationCredits.lean127(9): mineral exploration tax credits
    S18/HybridDefinitions.lean    18.4(1): ordinary income and the hybrid definitions
    S18/AdjustedTaxableIncome.lean18.2(1): adjusted taxable income
    S129/ForeignInvestmentIncome.lean129(4): foreign investment income and foreign tax credits in non-eligible RDTOH
    S18/ExcludedInterest.lean     18.2(1): excluded interest and lease financing amounts
    S95/SpecifiedPersons.lean     95(1): specified persons or partnerships and specified purchasers
    S66/AcceleratedExpenses.lean  66.2(5), 66.4(5): accelerated and reaccelerated resource expenses
    S125_1/ManufacturingAdjustments.leanReg. 5203, 5204: resource activities and partnerships in M&P profits
    S13/PropertyInClasses.lean    Reg. 1102: what the CCA classes leave out; 1100(1)(a.1), (a.2): non-residential buildings
    S13/ClassElections.lean       Reg. 1103: capital cost allowance class elections
    S127/QualifiedProperty.lean   127(9): qualified property for the Atlantic investment tax credit
    S66/FlowThroughShareDefinition.lean66(15), Reg. 6202.1: what is a flow-through share
    S125_4/CanadianProduction.leanReg. 1106: Canadian film or video production
    S13/ExemptLeasingProperty.leanReg. 1100(1.13)-(1.2), 8200: exempt property and specified leasing property details
    S110_6/PrescribedShares.lean  Reg. 6205: prescribed shares for 110.6(8), (9)
    S17/PertinentLoans.lean       17.1: deemed interest on a pertinent loan or indebtedness
    S22/CeasingBusiness.lean      22, 23, 25: receivables, inventory and the fiscal period on selling a business
    S32/AgentsAndProspectors.lean 32, 35: insurance agents and prospectors
    S12/PrescribedDebtAccrual.lean12(9), Reg. 7000: deemed interest on prescribed debt obligations
    S130/SpecialCorporations.lean 130, 136: investment and cooperative corporations
    S89/CorporationClasses.lean   89(1), ITR 4800, 4803: Canadian, private and public corporations
    S20/MiningTaxes.lean          20(1)(v), ITR 3900: provincial mining taxes
    S138/InsurerCarryingCost.lean ITR 2410: life insurers' carrying cost on idle land and construction
    S18/AutomobileAllowances.lean 18(1)(r), 6(1)(b), ITR 7306: automobile allowances
    S20/SurveyReserve.lean        20(1)(o), 12(1)(h), ITR 3600: vessels' survey reserves
    S95/InsuranceSwaps.lean       95(2)(a.21) to (a.24): insurance swaps and specified Canadian risks
    S126/ForeignOilGas.lean       12(1)(o.1), 126(5): foreign oil and gas production taxes
    S142/ResidualAmortization.leanITR 9200 to 9204: spreading a financial institution's residual gain or loss
    S142/PrescribedMarkToMarket.leanITR 6209, 9000 to 9004: prescribed financial institution persons and property
    S142/DebtAccrualAdjustments.leanITR 9103, 9104: adjusting a financial institution's accrued return on debt
    S20/DesignatedCountryReserve.leanITR 8000 to 8006: a bank's prescribed reserve for designated-country exposures
    S10/PrescribedInventory.lean  ITR 1800 to 1802: the prescribed manner of valuing inventory and livestock
    S95/AffiliateComputation.lean 95(2)(g.04), (g.1), (g.2), (j), (w), (x): computing a foreign affiliate's income
    S13/HalfYearTransfers.lean    ITR 1100(2.01) to (2.4): straddle years and transfers outside the half-year rule
    S13/SpecifiedEnergyProperty.leanITR 1100(24) to (29): specified energy property
    S13/LeasingPropertyRules.lean ITR 1100(8), (9), (9.1), (17) to (20.2): leasing property, computer tax shelters, patents and sidings
    S13/LeaseholdsAndLimitedLife.leanITR 1100(1)(b), (c), (c.1) and Schedule III: leaseholds, limited-life property and Class 14.1
    S12/ResidualBusinessRules.leanITA 12.4, 80.5, 139.2, 141.1, 219.2: five small business rules
    S13/UnitsOfProduction.lean    ITR 1100(1)(e), (f), (g) and Schedules IV to VI: units-of-production allowances
    S110_1/CorporateGiftRules.leanITA 110.1(2), (4), (5), (7), (10)-(18): the rest of a corporation's gifts
    S128/CorporateBankruptcy.lean ITA 128(1): a bankrupt corporation
    S88/AmalgamationControl.lean  ITA 88(4): amalgamations and the bump's control time
    S159/LegalRepresentatives.leanITA 159(1)-(3.1): legal representatives and clearance certificates
    S186/PartIVExemptions.lean    ITA 186.1, 186.2: Part IV exemptions
    S66/RenewableConservation.leanITR 1219, 8200.1: Canadian renewable and conservation expense
    S54/ResidualCorporateRules.leanITA 38.1, 54.2, 66.6, 125.21, 128.3, 187.4, 250.1: residual corporate rules
    S80/SettlementRules.lean      ITA 80(2)(a), (k), (l), (n) to (p): when a debt is settled, and whose debt it is
    S87/ContinuityDeemings.lean   ITA 87(2)(e.41), (e.42), (g.3), (xx), 88(1)(g) to (j): continuity deemings on an amalgamation or a winding-up
    S53/ShareCostBase.lean        ITA 53(1)(c), (d.3), (n), 53(2)(a), (b), (f.1): the adjusted cost base of a share
    S125/SpecifiedCorporateIncome.leanITA 125(7) "specified corporate income" (a)(i), "specified farming or fishing income": sorting active business income for the small business deduction
    S129/RefundablePortion.lean   ITA 129(4) "non-eligible refundable dividend tax on hand" (a), "foreign investment income": the refundable portion of Part I tax with foreign tax credits
    S18/EifelLossesAndLeases.lean ITA 18.2(1) specified pre-regime losses, the (h) and (i) loss add-backs, excluded leases and special purpose loss corporations
    S95/NonQualifyingBusiness.leanITA 95(1) non-qualifying countries and businesses, and specified persons or partnerships
    S52/StockDividendCost.lean    ITA 248(1) amount of a stock dividend, 52(3) cost of a stock dividend, and 51.1 convertible obligations
    S87/ContinuationPurposes.lean ITA 87(2) continuation purposes: the paragraphs deeming an amalgamated corporation to continue its predecessors
    S18/EmployerArrangements.lean ITA 18(1)(n), (o.1)-(o.3), (s), (t), 20(1)(r), (oo), (pp), (nn), (yy) and 12(1)(n.1)-(n.3): employer arrangements and tax under the Act
    S40/ObligationExchange.lean   ITA 40(2)(e.2), (e.3) and 53(1)(f.11), (f.12): a commercial obligation settled with new obligations of the debtor
    Reg5900/AccrualLossCarryover.leanITR 5903 and 5903.1: foreign accrual property and capital losses and their carryover
    S13/CommonClasses.lean        ITR Schedule II: which class common business property is in
    S13/AdditionalAllowances.lean ITR 1100(1)(a.4), (ta): new purpose-built rentals and the Class 29 allowance
    S127/ResearchExclusions.lean  ITR 2902, 2903: what SR&ED expenditures do not qualify
    S13/CleanEnergyClasses.lean   ITR Schedule II, Classes 43.1 and 43.2: clean energy equipment
    S13/InfrastructureClasses.leanITR Schedule II: vessels, aircraft, construction, telecom, electrical and pipeline classes
    ITAR26/ValuationDay.lean      ITAR 20, 24, 26: capital property owned before 1972
    ITCIA/TreatyInterpretation.leanITCIA: reading Canada's tax treaties
    S125_5/AccreditedProduction.leanITR 9300: accredited productions
    S227/PrescribedSecurityInterest.lean227(4.2), ITR 2201: mortgages ahead of the deemed trust
    S142/ConvertibleObligations.leanITR 9103: convertible and amended debt obligations
    S7/PrescribedEmployeeShare.leanITR 6204: prescribed shares for stock options
    Reg400/ServiceSalaries.lean   ITR 402.1, 404.1: service salaries, credit unions
    Reg5900/AffiliateEarnings.leanITR 5907(2): foreign affiliate earnings
    S13/ReacceleratedStraddle.leanITR 1100(2.011), (2.021): straddle years
    S88/AffiliateElectionDeadlines.leanITR 5911: foreign affiliate election deadlines
    S13/CleanEnergyCompliance.leanITR 1102(21), 1104(14)-(17): clean energy compliance
    Reg5900/LiquidationSurplus.leanITR 5907(9): foreign affiliate liquidations
    Reg5900/GroupTaxation.lean    ITR 5907(1.1), (1.2): consolidated groups
    Reg5900/AffiliateEarningsRules.leanITR 5907(2.02), (2.03), (5.1): affiliate earnings rules
    Reg5900/TaxableDesignation.leanITR 5900(2): taxable surplus designations
    S248/SalaryDeferral.lean      ITA 248(1), 6(11)-(14): salary deferral arrangements
    S253/DeemedBusiness.lean      ITA 253, 255: deemed business in Canada
    S67/ReasonableOutlays.lean    ITA 67: reasonable outlays
    S236/CorporateReturns.lean    ITA 181.6, 187.5, 190.2, 236, 242: corporate returns and officers
    S139/Mutualization.lean       ITA 139: insurer mutualization
    Reg5900/ConsolidatedFat.lean  ITR 5907(1.3)-(1.7): consolidated foreign accrual tax
    Reg5900/RecharacterizedPayments.leanITR 5907(2.7), (5.01), (9.1): recharacterized payments
    Reg5900/BookDepreciation.lean ITR 5907(2.1)-(2.6): book depreciation election
    Reg5900/SurplusStubPeriods.leanITR 5907(8), (8.1): surplus stub periods
    Reg5900/SurplusGenerators.leanITR 5907(1.03)-(1.09): surplus tax credit generators
    Reg5900/TransparentAffiliates.leanITR 5907(1.091), (1.092): transparent affiliates
    Reg5900/ImmigratingAffiliate.leanITR 5907(13)-(15): immigrating affiliate FAPI
    Reg5900/GroupTransparency.leanITR 5907(1.11)-(1.22): groups and transparent affiliates
    Reg5900/SurplusGeneralRules.leanITR 5907(1.02), (3)-(6), (11.11): general surplus rules
    Reg5900/DesignatedPersonExceptions.leanITR 5907(2.01), (2.011): designated-person exceptions
    Reg5900/FreshStartEarnings.leanITR 5907(2.9): fresh-start earnings adjustment
    S149/PensionCorporations.lean ITA 149(1)(o.1)-(o.3); ITR 4802(1): pension corporations
    S127/LoggingIncome.lean       ITR 700: income from logging operations
    S181/PrescribedProportion.leanITR 8601: taxable capital employed in Canada
    S27/CrownCorporations.lean    ITA 27, 124(3); ITR 7100: federal Crown corporations
    S20/AccessibilityOutlays.lean ITA 20(1)(qq), (rr); ITR 8800, 8801: accessibility outlays
    S12/PrescribedInducements.leanITR 7300: amounts prescribed out of 12(1)(x)
    S13/ExpensingGroups.lean      ITR 1104(3.4)-(3.6): immediate expensing for associated groups
    S146_2/TaxFreeSavings.lean    ITA 146.2, 207.01 to 207.03: the TFSA
    S146_1/EducationSavings.lean  ITA 146.1, Parts X.4 and X.5: the RESP
    S146_4/DisabilitySavings.lean ITA 146.4: the RDSP
    S146_3/RRIFPayments.lean      ITA 146.3(5) to (6.3): RRIF payments and death
    S204_1/RRSPExcess.lean        ITA 204.1, 204.2: RRSP over-contributions
    S122_61/ChildBenefit.lean     ITA 122.61: the Canada child benefit
    S104/TrustDesignations.lean   ITA 104(12) to (18): designations, preferred beneficiaries, minors
    S146/RRSPDeath.lean           ITA 146(8.2), (8.8) to (8.92): the RRSP on death
    S146_02/LifelongLearning.lean ITA 146.02: the Lifelong Learning Plan
    S105/TrustBenefits.lean       ITA 105, 106: trust benefits and income interests
    S110_7/NorthernResidents.lean ITA 110.7: northern residents deduction
    S122_91/TrainingCredit.lean   ITA 122.91: the Canada training credit
    S74/AttributionLimits.lean    ITA 74.5(6) to (13): reaching and limiting attribution
    S118_02/DigitalNews.lean      ITA 118.02: the digital news subscription credit
    S122_9/SchoolSupplies.lean    ITA 122.9: the eligible educator school supply tax credit
    S122_92/Multigenerational.leanITA 122.92: the multigenerational home renovation tax credit
    S118_041/HomeAccessibility.leanITA 118.041: the home accessibility credit, definitions and caps
    S122_5/GstSpecial.lean        ITA 122.5(3.004) to (6): GST/HST credit top-up, enhanced credit, shared custody
    S207_04/PlanInvestments.lean  ITA 207.04 to 207.07: registered plan investment and advantage taxes
    S70/DeathIncome.lean          ITA 70(1) to (4), (7), (8): income in the year of death
    S127_54/SpecialForeignCredit.leanITA 127.54: the minimum tax special foreign tax credit
    S104/TrustForeignIncome.lean  ITA 104(22) to (22.4): trust foreign income and tax designations
    S60_02/RDSPRollover.lean      ITA 60.011, 60.02: RDSP rollovers and qualifying trust annuities
    S147_3/PensionTransfers.lean  ITA 147.3: transfers out of a registered pension plan
    S147/DeferredProfitSharing.leanITA 147: deferred profit sharing plans
    S147_5/PooledPension.lean     ITA 147.5: pooled registered pension plans
    S122_3/OverseasEmployment.leanITA 122.3: the overseas employment tax credit
    S110_2/LumpSumAveraging.lean  ITA 110.2, 120.31: retroactive lump-sum averaging
    S118/CreditEligibility.lean   ITA 118(5), 118.2(2.2), 118.3(1.1), 63(4): credit eligibility rules
    S104/EstateBenefits.lean      ITA 104(27) to (28), (7.02) to (7.2): estate benefit flow-throughs
    S107/TrustInterests.lean      ITA 107(2.01), 107.4, 108(6), (7): trust interests
    S108/UnitTrust.lean           ITA 108(2): unit trusts
    S118/TopUpCredit.lean         ITA 118(11): the top-up tax credit
    S56/Scholarships.lean         ITA 56(1)(n), (3), (3.1): scholarships and bursaries
    S6/HousingLoss.lean           ITA 6(19)-(23): housing loss reimbursements
    S6/WageLoss.lean              ITA 6(1)(e.1), (f): wage loss replacement plans
    S6/BenefitsInKind.lean        ITA 6(1)(a), (c), (j), 6(4), (9), (15): employment benefits
    S8/EmploymentExpenses.lean    ITA 8(1)(h), (h.1), (i), 8(13): employment expenses
    S8/CommissionExpenses.lean    ITA 8(1)(f), (j): commissioned salespeople
    S8/Tradespeople.lean          ITA 8(1)(s), (t), 8(14): tradespeople
    S8/SpecialDeductions.lean     ITA 8(1)(b), (c), (n), (p), (q): clergy, musicians and artists
    S6/WorkSiteBenefits.lean      ITA 6(6), (16): special work sites
    S5/EmploymentIncome.lean      ITA 5, 6(3), (3.1): employment income
    S147_2/EmployeePensionContributions.leanITA 147.2(4), 8(1)(m): employee RPP contributions
    S114/PartYearResidents.lean   ITA 114, 118.91, 118.94: part-year residents
    S56/PensionIncome.lean        ITA 56(1)(a), 60(j.1): pensions and retiring allowances
    S110/SocialAssistance.lean    ITA 56(1)(u), (v), 110(1)(f): social assistance
    S81/VolunteerAndTravel.lean   ITA 81(3.1), (4): part-time travel and volunteers
    S118_8/SpousalTransfer.lean   ITA 118.8: transfer of a spouse's unused credits
    S118_95/CreditOrder.lean      ITA 118.92, 118.95: credit order and bankruptcy
    S104/DeemedResidentTrusts.leanITA 104(7.01): deemed resident trusts
    S108/TestamentaryTrust.lean   ITA 108(1): testamentary trusts
    S8/ApprenticeMechanics.lean   ITA 8(1)(r): apprentice mechanics' tools
    S8/TransportAndDues.lean      ITA 8(1)(e), (g), (m.2), 8(5), (9): transport employees and dues
    S6/EmployeeBenefitPlans.lean  ITA 6(1)(g), (h), 6(17), (18): employee benefit plans
    S8/GstAndForfeitures.lean     ITA 6(7), (8), 8(11), (12): GST rebates and forfeited securities
    S60/LegalExpenses.lean        ITA 60(o), (o.1): legal expenses
    S56/ResearchGrants.lean       ITA 56(1)(o), 60(q): research grants
    S56/RetirementCompensation.leanITA 56(1)(x)-(z), 60(t), (u): RCAs
    S207_5/RcaRefundableTax.lean  ITA 207.5-207.7: RCA refundable tax
    S207_8/ExcessEpsp.lean        ITA 207.8: excess EPSP amounts
    S60/PensionRepayments.lean    ITA 60(j.02)-(j.04): pension repayments
    S60/OtherIncomeItems.lean     ITA 56(1)(a.3), (g), (z.1), (z.4); 60(d), (f), (v), (v.2), (x), (z): other inclusions and repayments
    S147/DpspRegistration.lean    ITA 147(2)-(4): DPSP registration conditions
    S147_5/PrppRegistration.lean  ITA 147.5(2)-(7), (9), (24)-(28): PRPP registration and revocation
    S147_5/PrppExemptIncome.lean  ITA 147.5(1), (31)-(34): PRPP exempt-income contributions
    S147_5/PrppInvestments.lean   ITA 147.5(1), (12), (20), (23), (29), (30): designated PRPPs and restricted investments
    S147_3/PlanToPlanTransfers.leanITA 147.3(2), (3), (4.1), (6)-(8), (12)-(14.1): other RPP transfers and revocation
    S122_5/GstOneTime.lean        ITA 122.5(3.001)-(3.003), (4.1)-(4.3): GST credit one-time payments
    S207_5/RcaAdvantage.lean      ITA 207.61-207.65: RCA prohibited investment, advantage and strip taxes
    S122_8/ClimateActionIncentive.leanITA 122.8: climate action incentive
    S122_93/PersonalSupportWorker.leanITA 122.93: personal support worker credit
    S160_2/PlanJointLiability.leanITA 160.1(2), 160.2, 160.21, 160.3: joint liability for registered plan amounts
    S146_5/AdvancedLifeAnnuity.leanITA 146.5: advanced life deferred annuities
    S205/AldaExcessTax.lean       ITA 205, 206: excess ALDA transfer tax
    S217/NonResidentBenefits.lean ITA 217: non-resident election on Canadian benefits
    S143_1/AmateurAthleteTrust.leanITA 143.1: amateur athlete trusts
    S145/SubPlans.lean            ITA 145: SUB plans
    S159/DeathInstalments.lean    ITA 159(5)-(7): instalments for tax on death and trust deemed dispositions
    S54_1/JobRelocation.lean      ITA 54.1: principal residence during a job relocation
    S127_4/LabourSponsoredCredit.leanITA 127.4: labour-sponsored funds tax credit
    S127_52/MinimumTaxAdjustments.leanITA 127.52(1)(b)-(c.3), (e), (e.1), (g), (2), (2.1), (3): minimum tax adjustments
    S212/PartXIIIExceptions.lean  ITA 212(10), (12), (17), (17.1): Part XIII exceptions
    S146/RrspRegistration.lean    ITA 146(2) to (4), (10.1), (12) to (15): RRSP registration and the plan trust
    S146/RrspOtherRules.lean      ITA 146(5.201) to (22): other RRSP rules
    S146_3/RrifRules.lean         ITA 146.3(2) to (15): RRIF registration and the fund trust
    S146_6/FhsaAdministration.leanITA 146.6(2) to (18): FHSA administration
    S146_2/TfsaCessation.lean     ITA 146.2(6.1), (10) to (13): TFSA remnants
    S147_4/RppAnnuityContracts.leanITA 147.4: annuity contracts bought with RPP benefits
    S147/DpspRemnants.lean        ITA 147(1) to (18): the remaining DPSP rules
    S147_1/RppRegistration.lean   ITA 147.1(2) to (17): RPP registration and revocation
    S148_1/FuneralArrangements.leanITA 148.1: eligible funeral arrangements
    S118_1/GiftReceipts.lean      ITA 118.1(2), (2.1), (28), (29): gift receipts, ordering and the 2025 extension
    S118_5/TuitionFees.lean       ITA 118.5(1.1) to (4): tuition minimum and ancillary fees
    S108/TrustInterpretation.lean ITA 108(1.1), (3), (4), (4.1): trust interpretation rules
    S122_5/GstCreditAdministration.leanITA 122.5(2) to (7), 122.91(3): GST credit administration and bankruptcy
    S122_7/CwbAdvances.lean       ITA 122.7(1.1) to (12), 122.72: Canada workers benefit special rules and advances
    S3/CorporateYear.lean      2(2), 3, 129(4): a corporation's year, to taxable income, investment income and tax
    S110_6/CapitalGainsDeduction.lean   110.6: qualified small business corporation shares, the gains limits, the deduction
    S251_2/LossRestrictionEvent.lean   251.2(2)(a), 256(7)(a): acquisitions of control, and when they are not
    S50/BadDebtOrShare.lean    50(1): bad debts, and shares of bankrupt or insolvent corporations
    S50/BadDebtPersonalUse.lean   subsection 50(2): a personal-use debt that goes bad
    S40/SuspendedLoss.lean     subsections 40(3.3) to (3.5): suspended losses of corporations, trusts, partnerships
    S40/ShareToAffiliate.lean  40(3.6), 53(1)(f.2): a share disposed of to an affiliated corporation
    S40/RelatedDebt.lean       40(2)(e.1), 53(1)(f.1): a debt disposed of within a related group
    S40/PrincipalResidence.lean   40(2)(b) and 54 "principal residence": the exemption, with family-unit designations
    S54/Timeline.lean          a timeline chart of the superficial loss period
  Lemmas/                  Layer 2: reusable truths about provisions
  Transactions/            Layer 3: concrete transactions, each step a theorem
    SpouseRepurchase.lean    shares sold at a loss and bought by the spouse
    SiblingAndLateRepurchase.lean   a sibling buys, and the taxpayer buys back on day 31
    TfsaContribution.lean    shares contributed in kind to a TFSA at a loss
    HoldcoRepurchase.lean    shares bought back by a holding company the spouses control
    SisterCompanyRepurchase.lean   a company's loss suspended when its sister company buys
    Crystallization.lean     the capital gains exemption crystallized, then a strip caught by 84.1
    SaleThroughHoldco.lean   a sale through Holdco: capital dividends, and a dividend caught by 55(2)
    PostMortemPipeline.lean  the gain at death taxed once, through a pipeline under 84.1
    EstateFreeze.lean        a freeze for minor children: 86, and corporate attribution
    FamilyTrustFreeze.lean   the demo: a freeze to a family trust, through to a sale ten years on
    DonatingShares.lean      donating shares in kind or selling first, with federal tax for the year
    InvestmentIncomeIntegration.lean   interest earned personally or through Holdco: integration, federally
    EligibleDesignation.lean   how much to designate eligible: the pool, and Part III.1 tax
    CrystallizationMinimumTax.lean   the minimum tax on a crystallized exemption
    DebtSwap.lean            a debt swap: mortgage interest made deductible
    AttendantCare.lean       attendant care: the medical expense credit or the disability credit
    PensionSplit.lean        splitting pension income between spouses
    SalaryOrDividend.lean    the owner-manager: a salary or dividends
    SupportArrears.lean      support in arrears: child support first
  Blueprints/              memo-style documents linked to the Lean above
  Graphs/                  the diagram pages
  Tests/                   known-answer, sanity, non-vacuity and read-back tests
statute/                   verbatim statute text for each encoded provision, with its currency date
docs/review/               review notes: statute-to-Lean mapping, interpretation choices, read-back
docs/blueprint/            blueprints rendered to Markdown (generated; do not edit)
docs/graphs/               diagrams rendered to Markdown (generated; do not edit)
tests/should-fail/         files that must fail to compile
scripts/                   CI checks
docs/design.md             the design
```

## Taxation years and indexed amounts

Dollar amounts that 117.1 indexes are not typed in per year. `Canteen/ITA/S117_1/Indexation.lean` holds
each one as the figure in the Act and the year it is for, and computes later years from Statistics
Canada's monthly CPI (`data/statcan-cpi-41690973.json`) by 117.1(1), (3) and (4). The kernel checks
that each year's factor follows from the CPI, that the result reproduces the amounts the CRA published
for 2025, and that each row of `YearAmounts.table` (what an individual's year uses) is the computation.
An individual's year takes every indexed amount from its taxation year; a year beyond the data is
flagged in its explanation, never silently given another year's amounts.

To add a year, once the CPI to September 30 of the year before is published:

1. Fetch the series again (the endpoint is in the JSON file) and update `data/statcan-cpi-41690973.json`.
2. Run `python3 scripts/cpi.py` to regenerate `Canteen/ITA/S117_1/Cpi.lean`.
3. Add the year's factor to `Indexation.factorTable` and its row to `YearAmounts.table`
   (`#eval YearAmounts.computed 2028` prints it); `lake build` proves both.
4. Add the year's EI and CPP maximums to `EmploymentCredits.maxima` (set under those Acts, not this one).

## Writing a rule

The quickest way is the `statute` command, which reads like the provision:

```lean
statute ruleX (f : XFacts) named "Rule X" cites "s.X"
  applies where
    | (a) f.condA => "Condition A is met." else "Condition A is not met."
    | (b) judgment "J-B" f.condB => "Condition B is met." else "Condition B is not met."
  except where
    | (c) f.exception => "The exception applies." else "The exception does not apply."
```

It defines `ruleX : Rule XFacts`, and needs no proof: every rule of this shape is sound by one theorem proven once (`Rule.statuteFinding_conclusion`).
Each clause is cited as the rule's citation plus its label (`s.X(a)`), may rest on a judgment call (`judgment "J-B"`, or `judgments ids` computed from the facts), or may be a whole other rule (`| (i) := (otherRule.comap g)`).
The explanation cites a failure on the facts before one that rests on a judgment call (`Rule.statute_explain_factual`).
Section 54 "superficial loss" and subparagraph 40(2)(g)(i) are written this way in `Canteen/ITA/`, each proven equal to its paragraph-by-paragraph encoding.

For full control over the explanation (dates, amounts, per-item reasons), write the rule by hand.
A `Rule` bundles the rule (`holds`), its explanation (`explain`) and a proof (`sound`) that the two always agree.
Lean will not build a rule whose English could contradict its logic. The pattern, from `Canteen/Examples/RuleX.lean`:

```lean
def ruleX : Rule XFacts where
  name := "Rule X"
  citation := "s.X"
  holds := xHolds
  explain := xExplain
  sound := xExplain_sound   -- ∀ f, (xExplain f).conclusion = xHolds f
```

`#eval (ruleX.explain facts).render` prints the argument. `renderWithJudgments` also lists the judgment calls relied on, with their risk.

## Chaining, branches and series

Rules built from other rules need no further proof: `Rule.and`, `Rule.or` and `Rule.not` are proven sound once.
Where a combined conclusion could be explained either way, the explanation prefers reasons that rest on facts over reasons that rest on judgment (`and_explain_factual`, `or_explain_factual`).

```lean
def ruleZ : Rule ZFacts :=
  Rule.and "Rule Z" "s.Z" (ruleX.comap ZFacts.x) (ruleY.comap ZFacts.y)
```

Judgment calls are declared as `JudgmentCall`s with a risk for each answer. `branches` lists every combination of answers (proven complete by `mem_branches`), and facts are built from a branch with `answerOf`, so the switches always match the judgment calls reported.
`Rule.renderBranches` reports the outcome and risk on each branch. `Rule.SameOnEveryBranch` states that the judgment calls don't matter and is proven `by decide`.

`explainSeries` applies rules after every step of a plan and renders the whole plan as one argument (`reportSeries_sound` proves the report matches the rules). From `Canteen/Examples/ToySeries.lean`, on the branch where J-B is "yes":

```
1. Step 1: Acquire 60 units. [plan, step 1]
2. Condition A is not met, so Rule X does not apply. [s.X(a)]
3. Step 2: Acquire 50 more units. [plan, step 2]
4. Conditions A and B are met and no exception applies, so Rule X applies. [s.X]
5. Step 3: File the election. [plan, step 3]
6. The exception applies, so Rule X does not apply. [s.X(c)]
7. So, across the plan: Rule X applies after step 2 only. [s.X]
Relies on these judgment calls:
- J-B: Is condition B met? Assumed: yes. Risk: medium.
Overall risk: medium.
```

## The provisions encoded

Section 54, "superficial loss", is encoded paragraph by paragraph: the loss, paragraphs (a) and (b), every exception in (c) to (h), and the deeming rules in (i) and (j).
All of paragraph 40(2)(g) is encoded: (i) superficial losses, (ii) debts, (iii) personal-use property (with the s. 54 definitions it uses), and (iv) transfers to TFSAs, RRSPs and other plans, under the carve-out in its opening words.
Paragraph 53(1)(f) adds a superficial loss to the cost of the substituted property.
Section 251.1, paragraphs (a) to (h), decides who is affiliated: spouses, corporations and their controllers, pairs of corporations, partnerships and their majority-interest partners, trusts and their majority-interest beneficiaries, and pairs of trusts. Section 251 decides who is related (by blood, marriage, common-law partnership or adoption, and through control of corporations) and so who is deemed not to deal at arm's length. The tax result follows: 40(1) computes each gain or loss (with reserves), 39(1) and 38 make it a capital gain or loss and apply the inclusion rate, section 41 pools listed personal property, section 3 computes income for the year, and section 111 carries unused capital losses to other years and computes taxable income, so a loss denied by 40(2)(g) or suspended by 40(3.4) visibly changes the taxpayer's income. Amalgamations (251.1(2), 251(3.1), (3.2)) are encoded as the Act frames them: a hypothetical world in which the new corporation existed immediately before, with its later shareholders. Because affiliation and relatedness are each defined in terms of themselves, each is computed for a whole world of persons as the smallest relation closed under the paragraphs, and every pair keeps the chain of paragraphs that makes it so.
Whether a property is "identical" is a judgment call; inputs decided by provisions not yet encoded (affiliation under s. 251.1, for example) are taken as facts.

```
1. The taxpayer disposed of 100 common shares of ABC Ltd. on 2025-06-15 for proceeds of $1,000.00. The adjusted cost base plus outlays and expenses was $1,509.99, so the taxpayer's loss from the disposition is $509.99. [ITA 40(1)(b)]
2. On 2025-06-20, within the period from 2025-05-16 to 2025-07-15, the taxpayer acquired 100 common shares of ABC Ltd. That property is identical to the particular property (judgment call J-ID). [ITA 54 "superficial loss" (a)]
3. At the end of that period, on 2025-07-15, the taxpayer or a person affiliated with the taxpayer owned or had a right to acquire that property. [ITA 54 "superficial loss" (b)]
4. The disposition is not one described in paragraphs (c) to (h), so the taxpayer's loss of $509.99 is a superficial loss. [ITA 54 "superficial loss"]
```

The statute-to-Lean mapping, the interpretation choices to confirm, and the full read-back are in [`docs/review/superficial-loss.md`](docs/review/superficial-loss.md).

## Blueprints: memos linked to Lean

A blueprint (`Canteen/Blueprints/`) is a memo whose statements each name the Lean declarations behind them and the earlier statements they use.
`scripts/blueprint.sh` renders it to Markdown in [`docs/blueprint/`](docs/blueprint/README.md), with a dependency graph that GitHub draws.

- **Status comes from Lean.** A statement backed by a theorem is *proven*; by definitions only, *encoded*; by nothing, *not formalized*. Facts and judgment calls are shown as such.
- **Links can't go stale.** Declarations are written as ``` ``Name ``` literals, so a renamed or deleted theorem is a build error.
- **Gaps are refused.** A statement backed by `sorry` is *unproven*, and the blueprint is not published.
- **Every assumption is visible.** Each statement lists the facts, judgment calls and unformalized statements it rests on.
- **Memos can't understate their dependencies.** Lean reads the proofs to find which statements each one really uses; a memo that leaves one out is refused. Each memo shows this second graph alongside its own.

Memos: [the spouse repurchase](docs/blueprint/spouse-repurchase.md) (the loss is denied and moves to the spouse's cost), [the sibling and day-31 repurchase](docs/blueprint/sibling-and-late-repurchase.md) (the loss stands, resting on no judgment call), [a TFSA contribution in kind](docs/blueprint/tfsa-contribution.md) (the loss is nil under 40(2)(g)(iv) whether or not the TFSA trust is affiliated), [a family holding company's repurchase](docs/blueprint/holdco-repurchase.md) (Holdco is affiliated through 251.1(1)(b)(ii); with a friend as co-owner it would turn on de facto control), [a sister company's repurchase](docs/blueprint/sister-company-repurchase.md) (the company's loss is suspended under 40(3.4) and released when the sister sells), [a crystallization and surplus strip](docs/blueprint/crystallization.md) (85(1), 84.1 and 110.6: the exemption shelters the gain, but 84.1(2)(a.1) turns the later note into a dividend, and the matching loss is superficial), [a sale through a holding company](docs/blueprint/sale-through-holdco.md) (55(2) makes a pre-sale dividend over safe income a capital gain; the capital dividend account carries the untaxed halves out tax-free), [a post-mortem pipeline](docs/blueprint/post-mortem-pipeline.md) (the gain at death is taxed once; the estate's full cost keeps 84.1 from making the note a dividend), [an estate freeze](docs/blueprint/estate-freeze.md) (no gain under 86; corporate attribution turns on whether Opco is a small business corporation), [donating shares in kind](docs/blueprint/donating-shares.md) (federal tax computed for the whole year: $5,858.98 saved against selling first; for a $1,000,000 gift the minimum tax applies either way, and in kind still saves $34,188.00), and [investment income through a holding company](docs/blueprint/investment-income-integration.md) (the refundable tax and dividend credit bring the two routes within $360.16 federally), and [designating eligible dividends](docs/blueprint/eligible-designation.md) (designating exactly the general rate income pool saves $9,909.57; going $65,000 over it costs $13,000 of Part III.1 tax to save $1,789.22, unless the excess is elected to be non-eligible under 185.1(2)), and [the minimum tax on crystallizing the exemption](docs/blueprint/crystallization-minimum-tax.md) (a fully sheltered $1,250,000 gain still costs $39,391.53 of minimum tax, recovered the next year against tax on a $250,000 salary; $600,000 does not), and [a debt swap](docs/blueprint/debt-swap.md) (the new loan's interest is deductible on the position that it earns income from the shares; the gain costs $3,900 net in the first year, then $2,600 a year is saved), and [attendant care](docs/blueprint/attendant-care.md) (claim it all as a medical expense above $20,138 of care; below, claim $10,000 and the disability credit), and [pension splitting](docs/blueprint/pension-split.md) (splitting $40,000 of a $90,000 pension saves $5,268.56 and restores the age credit; with OAS, it also avoids the recovery tax), and [salary or dividends](docs/blueprint/salary-or-dividend.md) (federally, dividends leave the owner $6,552.82 more, mostly CPP, which buys a pension), and [support in arrears](docs/blueprint/support-arrears.md) (child support is paid first, so a payer $6,000 behind deducts $12,000, not $18,000, until caught up).

## Graphs

Every diagram is drawn from the Lean definitions, so it always shows the rules as encoded ([`docs/graphs/`](docs/graphs/README.md)):

- [Flowcharts](docs/graphs/flowcharts.md) of each statute-form rule, from the outline the `statute` command records.
- [Decision trees](docs/graphs/decision-trees.md) over the judgment calls, with the conclusion and risk on each branch.
- [Timelines](docs/graphs/timelines.md) of the superficial loss period: the disposition, the 61 days, and every acquisition.
- [Who is affiliated with whom](docs/graphs/affiliation.md): worlds of persons under section 251.1, each affiliated pair labelled with its paragraph.
- [Who is related to whom](docs/graphs/related.md): a family tree under section 251, with each related pair.
- [A transaction series](docs/graphs/series.md), state by state.
- [The dashboard](docs/graphs/dashboard.md): every statement by status, every judgment call by risk, the transactions by date, and a mind map of the Act as encoded.
- [The provision map](docs/graphs/provisions.md): which encoded provisions build on which.
- [The architecture](docs/graphs/architecture.md), read from the compiled modules.

## Validation (design §6)

| Practice | Where |
|---|---|
| Known-answer tests | `Canteen/Tests/*.lean` (`example … := rfl`, `#guard` on rendered text) |
| Sanity theorems | `Risk` laws in `Core/Risk.lean`; Rule X lemmas in `Examples/RuleX.lean` |
| Non-vacuity | `Rule.NonVacuous`; `ruleX_nonVacuous` in `Tests/RuleX.lean` |
| No hidden gaps | `#audit_axioms` in `Audit.lean` fails the build on any `sorry`, `axiom` or `native_decide` |
| Read-back | Every Rule X branch rendered and checked in `Tests/RuleX.lean` |
| Broken rules caught | `brokenExplain_unsound`, plus `tests/should-fail/` (including a false claim that a judgment call doesn't matter, and a statute-form rule missing a clause) |
| Continuous build | `.github/workflows/build.yml` |
| Memos match the proofs | `docs/blueprint/` and `docs/graphs/` are regenerated and compared in CI; stale links, gaps and hidden dependencies are rejected (`tests/should-fail/`) |

## What Lean does and does not guarantee

Lean guarantees that every proven conclusion follows from the definitions and facts, and that the English explanation agrees with the formal rule.
It does **not** guarantee that the definitions match the statute, that the facts are true, or that the CRA or a court will agree.
Those are managed by the validation practices above.
