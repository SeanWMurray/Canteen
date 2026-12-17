# Business coverage pass: provisions left unencoded

A section-by-section pass over the *Income Tax Act* (consolidated to 2026-10-29) looked for business provisions (sole
proprietors, partnerships and corporations) that no module covers. It started from every subsection cited in the statute
files and module headers, with ranges expanded, and compared them against the Act. Each remaining subsection was then
read. A second pass read every module header's list of what it leaves out, because a subsection can be cited while some
of its paragraphs are not encoded. A third pass looked for sections with no subsections that no module header sets out,
since a passing mention ("section 68 does not apply") had hidden them from the first. The gaps the three passes found
are encoded in R449 to R482, a fourth, a fifth and a sixth pass (below) added R483 to R541 and R543 to R604, and the stale "not encoded" notes
were corrected. What follows is what the passes left out, and why.

## Obsolete or transitional

| Provision | Reason |
|---|---|
| 12.5 | 2006 insurer reserve transition, fully amortized |
| 18(9)(c) | Prepaid expenditures under section 37.1, repealed for years after 1994 |
| 18(3.4) to (3.7) | Soft costs before 1992, construction begun in 1981 |
| 40(3.16) | 1994 and 1995 grandfathering for the negative-ACB rule |
| 47.1(26.1) to (28) | Indexed security investment plans ended before 1986 |
| 83(5) to (7), 84.2 | Tax-deferred preferred series and paid-up capital from before 1977 |
| 87(2.3) | The 2001 Desjardins credit union amalgamation |
| 181.1(1), (1.1), (4) to (7) | Part I.3 tax, whose specified percentage is nil for years after 2005 (181 and 181.2 to 181.4 serve other Parts and are encoded) |
| 34.2(11) to (17) | The transitional reserve for corporate partners' 2011 stub-period income, fully brought into income by 2016 |
| Regulations 4601, 4602 | Equipment for "qualified transportation equipment" (repealed in 1996) and areas for "certified property" (acquired before 1995 or grandfathered from February 22, 1994); saved with `PrescribedInvestmentProperty` |
| 125.3 | Part I.3 credits for years ending before 1992 |
| 134.1, 134.2, 212(9) | Non-resident-owned investment corporations (abolished) |
| 140(2), 138(11.2), 142.6(4) to (10) | Life insurers' property bought before 1969; insurer and financial institution transitions of 1988 and 1994 |
| 157.1 | Instalment deferral for January to March 2002 |
| 212(6) to (8) | Provincial bonds issued before December 21, 1960 |
| 213 | Foreign business corporations under the pre-1972 Act |
| 249.1(9.1) to (11) | The 2011 partnership fiscal period alignment |
| 111(1)(a) before 2006 | Non-capital losses of years ending before 2006, whose 7- and 10-year carry-forwards ran out by 2015 |

## Personal, estate, trust, charity or registered plan rules

| Provision | Area |
|---|---|
| 40(3.61), 40(3.7), 54.1, 70(3.1), (5.31), (6.1), (7), (8), (11), 72(2), 73(1.1), 82(3), 110.2, 110.7, 111.1, 117, 126(2.2) to (2.23), 126(5.1), 127.52, 127.54 | Individuals, death, emigration and the alternative minimum tax |
| 105, 106, 107(1.2), (2.01), (2.12), (4.2), 107.4, 108, 248(8) to (9.2), 248(25.1) to (25.4), 249(4.1), 250(6.1) | Personal trusts and estates |
| 127(3.3), 149.2, 248(36) to (41) | Political contributions, charities and gifts |
| 145, 259 | Supplementary unemployment benefit plans; registered plans' look-through for qualified investments |
| 217, 115(3), 128.1(9), 250(2), (3) | Non-resident individuals' benefits and pilots; emigrants' reporting; residence of individuals |
| 248(22), (23.1), 248(3), 252 | Matrimonial regimes, Quebec property arrangements, family definitions |

## Investment vehicles

| Provision | Area |
|---|---|
| 130(2), 132.1 | Investment corporations and the old mutual fund trust designation |
| 88(2)(a)(i.1), (ii), 133(7.1) | Capital gains dividend accounts carried over on a Canadian winding-up (131(1) itself is in `MutualFundCorporations`) |
| 212(11), 212(18) | Trust distributions to non-residents; securities dealers' information returns |

## Definitional cross-references only

12.7(1), 85(1.4), 87(1.5), 87(2.01), 95(1.1), 95(4.1), 127.1(2.1) (encoded with R456), 138(14).

## Business, but trivial and not encoded

- 212(16) makes the railway rolling stock exemption reciprocal.
- 82(1.1) excludes dividend rental arrangement dividends from the gross-up for shares acquired before May 1989. The
  arrangement itself is in `S112/DividendDeductionDenial`.
- 111(7.4) gives employee life and health trusts their loss carryover. The trusts themselves are in
  `S144_1/EmployeeHealthTrusts`.
- 66(2) covers salt and potash exploration before May 7, 1974, 66(11) acquisitions of control from 1977 to 1981, and
  66(14) amounts under the Income Tax Application Rules. (66(5), on dealers in resource rights, is in
  `ExplorationRules`.)

## Left out by module headers, now encoded

The second pass found these named in the "not encoded" lists of existing modules. R463 to R465 and R470 to R482
encode them, and the module headers now point to them:

- 7(1)(b) to (e): employee stock option dispositions, transfers to non-arm's length persons and options held at death
  (`OptionDispositions`). 7(1.4) and 110(1.1) were already in `OptionRules`.
- 82(1)(a)(ii), (a.1)(ii) and (e): securities lending adjustments to the gross-up and dividends of trusts with
  non-resident beneficiaries; 185.1(3), (4): late and exempt-shareholder elections for excessive designations
  (`DividendAdjustments`).
- 216(1), (8) for corporations, with the 219 branch tax (`CorporateRentalElection`).
- 256(7)(a)(i)(E), (a)(ii)(B), (b) to (j) and 256(8): acquisitions of control deemed on amalgamations, share
  exchanges and conversions, and denied on new holding corporations and trustee changes, and rights treated as
  exercised (`ControlAcquisition`, R470).
- 96(2.1)(b)(ii) to (iv), (f), 96(2.3) and 111(1)(e)(ii): a limited partner's at-risk room after credits, farm losses
  and resource expenses, and a purchaser's cost (`AtRiskReductions`, R471).
- 212(1)(e), (g) and (i): Part XIII on timber royalties, patronage dividends and restrictive covenant amounts
  (`OtherBusinessWithholding`, R472). The 212(1) payments still not encoded are trust income and pension, annuity,
  registered plan and other personal payments.
- 97(2) with 85(1)(e.2) and 10.1(5), (6): the benefit rule on transfers to a partnership, and eligible derivatives
  (`PartnershipTransferBenefit`, R473).
- 214(16)(b) and (17)(b): designating which interest payments are thin capitalization dividends, and interest payable
  when a debt is assigned (`InterestDividendDesignation`, R474).
- 12(1)(i.1) with 39(11): recovering a bad debt on class 14.1 property (`BadDebtRecovery`, R475).
- Regulation 1100(2) A.1 and B.1 (reaccelerated investment incentive property and the newer zero-emission property), A
  computed by class and year rather than given, the classes exempt from the half-year rule, and the 1104(4) and (4.01)
  definitions (`ReacceleratedIncentive`, R476).
- 13(2), 13(7)(h), (i)(ii), 20(4), 20(16.1)(a), 85(1)(e.4) and Regulation 1100(2.5): passenger vehicles over the cost
  limit on acquisition from a related person, disposal and transfer (`VehicleDisposition`, R477).
- 13(7)(e)(iii), 13(7)(f) and 20(16.1)(b), (c): the transferor's cost kept on a related purchase below it, the
  acquisition-of-control bump, and terminal losses on replaced franchises and Class 14.1 (`CostStepAndTerminalLoss`,
  R478).
- 191.3(1)(a), (b), (1.1), (2), (4) and (6): Part VI.1 transfer agreements, their filing, the purpose rule, consideration
  and joint liability (`LiabilityTransfer`, R479).
- 66(11.4), (11.5): resource property bought in the 12 months before a loss restriction event
  (`ResourceControlTiming`, R480).
- 87(2)(aa)(ii) (predecessors whose refundable dividend tax on hand stays behind) and the cash-method farming rule of
  87(2)(b), added to `AmalgamationContinuity`.
- 112(6.1)(b)(iii), (iv): when a redemption dividend on a share a trust or partnership holds is a qualified dividend,
  added to `StopLoss`.
- 66(4): the deduction for foreign exploration and development expenses incurred before 2001
  (`ForeignExplorationDeduction`, R481).
- 18(9)(a)(ii), (iii)(A), (B) and (iv), 18(9.02) and 20(1)(c) for prepaid interest of corporations, partnerships and
  trusts, added to `PrepaidExpenses`.
- 40(3.5)(c)(iii): a foreign affiliate's suspended loss on a share of a corporation liquidated into a Canadian
  taxpayer, added to `SuspendedLoss`.
- 190.11(b), (c), 190.13(b) to (d), 190.14(1)(b), (c), 190.15(5), (6) and Regulations 8600 and 8605: Part VI capital
  tax on life insurers and authorized foreign banks, with the foreign insurance subsidiary amounts
  (`InsurerAndForeignBankCapital`, R482).

A later read of the same lists found more notes that had gone stale as other modules were added (the business limit
allocation, the GRIP remnants, thin capitalization, the stop-loss rules, change of use, partnership allocations,
non-resident surplus stripping, lenders' reserves, Part VI.1 transfers, prepaid research, the back-to-back funder
and licensor definitions, a corporation's emigration and the fixed-place franchise election); they now point to the
modules that encode them.

## Sections without subsections, now encoded

The third pass found these business sections set out in no module header. R466 to R469 encode them:

- 68: allocating a lump sum among property, services and a restrictive covenant (`ConsiderationAllocation`).
- 34.3: the income shortfall adjustment where a corporation designated its stub period accrual down (`StubShortfall`).
- 67.4, 67.41 and 67.6: prorated vehicle limits for joint owners and lessees, and fines and penalties
  (`JointVehiclesAndFines`).
- 101: restricted farm losses on farmland a partnership disposes of (`PartnershipFarmland`).

The other sections that pass turned up are repealed, are the 1987 bank reserve transition (26), or are personal,
registered plan, charity or administrative provisions.

## Regulations and paragraphs, now encoded

The first three passes worked by subsection, so a subsection with many paragraphs (95(2) has more than forty) counted as
covered once any of it was cited, and the regulations that business provisions defer to ("prescribed") were checked only
where a module cited them. A fourth pass read the 95(2) paragraphs one by one and the foreign affiliate regulations in
Part LIX. R483 to R493 encode what it found:

- 95(1) "participating percentage" and Regulation 5904: the share of FAPI each share carries, by distribution
  entitlement where there is more than one class (`ParticipatingPercentage`, R483).
- Regulations 5906, 5907(11) to (11.2) and 5910: where an affiliate carries on its active business, designated treaty
  countries and treaty residence, and deemed foreign oil and gas taxes (`AffiliateBusinessLocation`, R484). 95(2)(w)
  says the same as 5906(1).
- Regulation 5905(1), (5.2) to (5.7) and (10) to (14): the surplus entitlement percentage, opening surplus on share
  trades, the tax-free surplus balance and the reduction on an acquisition of control (`SurplusEntitlement`, R485).
- 95(2)(n) to (t), (v), (y) and (z): qualifying members and shareholders, designated corporations and partnerships,
  related-group extensions and partnership FAPI (`QualifyingParticipants`, R486).
- 95(2)(g), (g.01) and (g.03): currency gains within an affiliate group, their hedges and partnership debts
  (`IntraGroupCurrency`, R487).
- 95(2)(j.1) to (l): debt trading income, and regulated foreign businesses deemed carried on in Canada
  (`AffiliateRegulatedBusiness`, R488).
- Regulation 5902(1), (2)(b), (5) and (6): the surplus a 93(1) elected dividend comes from and the accounts it reduces
  (`ElectedDividend`, R489).
- Regulation 5905(5) and (7) to (7.4): surplus on transfers of affiliate shares within a Canadian group, designated
  liquidations, and exempt deficits pushed down on internal transfers (`SurplusReorganizations`, R490).
- Regulation 5905(3), (5.1) and (7.5) to (7.7): surplus on foreign mergers and Canadian amalgamations, and the cost base
  added when an exempt deficit is pushed down (`SurplusMergers`, R491).
- Regulation 5908: affiliate shares held through partnerships, the 93(1.2) election and the cost base of an affiliate's
  partnership interest (`AffiliatesThroughPartnerships`, R492).
- Regulation 4600: the prescribed buildings, machinery and equipment, and energy property that can be qualified
  property for the investment tax credit (`PrescribedInvestmentProperty`, R493).

The same pass found these trivial: 95(2)(g.1) (FAPI reads section 80 with FAPI in place of income), (g.2) (who files
an affiliate's 86.1 election), (j) (a partnership interest's cost base as prescribed), (x) (losses computed like income)
and 88(2)(c) (12(1)(t) read more widely on a Canadian winding-up).

## Still open

Nothing the fourth pass found remains open.

## Fifth pass: paragraph by paragraph

A fifth pass compared every paragraph of every subsection against the saved text and the modules, so that a paragraph
of a long list (12(1), 18(1), 20(1), 53(1), 53(2)) counts only if it is saved or cited itself. It found:

- 248(1) "derivative forward agreement", 12(1)(z.7), 20(1)(xx), 53(1)(s), (t) and 53(2)(w), (x): derivative forward
  agreements, with the inclusion, the deduction capped until final settlement and the cost base adjustments
  (`DerivativeForwards`, R494).
- 12(1)(d.2), (f), (r), (v), (x.1), (x.2) and 20(1)(e.2), (g), (m.2), (m.3), (bb), (dd), (ee), (ii), (kk), (ll), (vv):
  the remaining business inclusions and deductions, among them the negative SR&ED pool, fuel tax rebates, re-opened bond
  premiums and collateral life insurance (`IncomeAndDeductionItems`, R495).
- 110.61, 110.62, 40(1.3), (1.4) and the 248(1) definitions of employee ownership trusts, worker cooperatives and the
  transfers to them: the $10,000,000 exemption on selling a business to its employees, found because no 248(1) term of
  it appeared in any module (`EmployeeOwnershipExemption`, R496).
- Regulation 5301: the first and second instalment bases, with short years, amalgamations, wind-ups and section 85
  transfers, which `CorporateInstalments` had taken as given (`InstalmentBases`, R497).
- Regulations 400(2) and 8201: which places are permanent establishments, for provincial allocation and for the
  thirteen provisions of the Act that use the term, until now described but not tested (`PermanentEstablishment`, R498).
- 248(1) "short-term preferred share", "taxable preferred share", "term preferred share", "taxable RFI share" and
  "grandfathered share", with Regulation 6201's prescribed shares: the definitions that Parts IV.1 and VI.1 and 112(2.1)
  had taken as given (`PreferredShareDefinitions`, R499).
- 248(1) "disposition" and "cost amount": what is and is not a disposition, and the cost amount of each kind of
  property, found because neither definition was saved (`DispositionAndCostAmount`, R500).
- 248(1) "DRA share", "synthetic equity arrangement", "specified hedging transaction" and "fully collateralized
  arrangement", with 260(6.2): the 2026 dividend rental rules that 112(2.3) applies (`DividendRentalArrangements`,
  R501).
- 66.1(6) "Canadian exploration expense", 66.2(5) "Canadian development expense", 66.4(5) "Canadian oil and gas
  property expense" and 66(15) "Canadian resource property", "foreign resource property" and "principal-business
  corporation": which expense goes to which pool, where the pool modules had taken the additions as given
  (`ResourceExpenseKinds`, R502).
- 127(9) "investment tax credit" (a.2), (a.21) and (a.3), with "flow-through mining expenditure", "flow-through
  critical mineral mining expenditure", "critical mineral" and "pre-production mining expenditure": the 15% and 30%
  mineral exploration credits and the corporate pre-production credit (`MiningExplorationCredits`, R503).
- 18.4(1) "Canadian ordinary income", "foreign ordinary income" and "exempt dealer compensation payment": the amounts
  that the hybrid mismatch modules had taken as given (`HybridDefinitions`, R504).
- 18.2(1) "adjusted taxable income", "specified pre-regime loss" and "exempt interest and financing expenses": the
  EIFEL base, which `InterestLimitation` had taken as given parts (`AdjustedTaxableIncome`, R505).
- 129(4) "foreign investment income" and 248(1) "relevant factor", with the eligible portion of gains: the foreign tax
  credits in non-eligible refundable dividend tax on hand and the substantive CCPC, which `RefundableTax` had taken as
  nil (`ForeignInvestmentIncome`, R506).
- 18.2(1) "excluded interest", "lease financing amount", "excluded lease", "special purpose loss corporation", "fixed
  interest commercial trust" and "public sector authority": the remaining EIFEL definitions, among them the joint
  election that takes intra-group interest out of both parties' expenses and revenues (`ExcludedInterest`, R507).
- 95(1) "specified person or partnership", "specified purchaser", "antecedent corporation", "specified predecessor
  corporation", "designated acquired corporation" and "exempt trust", with 95(2.6): the recursive group definitions that
  95(2)(f.1) and the exempt trust's 10% test rely on, found because none was saved (`SpecifiedPersons`, R508).
- 66.2(5) and 66.4(5) "accelerated" and "reaccelerated" Canadian development and oil and gas property expenses: which
  costs earn the bonus deductions, and on which side of the 2024 and 2030 cutoffs, which `ResourcePools` had taken as
  given pairs (`AcceleratedExpenses`, R509).
- Regulations 5203 and 5204: the resource activities adjustment to manufacturing and processing profits (net resource
  income, the net resource adjustment, refund interest, resource costs) and a partnership member's costs of capital and
  labour with its share of the partnership's (`ManufacturingAdjustments`, R510).
- Regulations 1102(1) to (5.1), (19) to (20.1), (23) to (25), 1100(1)(a.1), (a.2) and 1104(2): what the capital cost
  allowance classes leave out (inventory, land, art, partnership interests), leaseholds, additions and alterations, the
  arm's length deeming rules, and the additional allowance for non-residential buildings (`PropertyInClasses`, R511).
- Regulation 1103: the class elections (Class 1 for a business, Classes 19, 21 and 20, out of Classes 44 and 54 to 56,
  Class 7 into 35), the replacement transfer that lets a disposed property leave from its replacement's class, and the
  return of pooled office equipment to Class 8 (`ClassElections`, R512).
- 127(9) "qualified property" with Regulations 4609 and 4610: which prescribed property, acquired when, used how and
  leased by whom, earns the Atlantic investment tax credit, which `InvestmentCredits` had taken as given
  (`QualifiedProperty`, R513).
- 66(15) "flow-through share" with Regulation 6202.1: the prescribed share and right tests (fixed entitlements,
  conversions, guarantees, expected returns of capital, late pricing, financing) that decide whether a share can carry
  renounced expenses at all (`FlowThroughShareDefinition`, R514).
- Regulation 1106: what is a Canadian film or video production (the points for Canadian key creative positions, the
  live-action and animation key-position rules, the documentary exception, the 75% cost tests, excluded productions and
  prescribed taxable Canadian corporations), which the film credit modules had taken as certified (`CanadianProduction`,
  R515).
- Regulations 1100(1.13) to (1.2) and 8200: which leased property is exempt from the specified leasing property rules,
  when a lease is for more than a year, split leases, the leasing corporation election, acquirers, replacements,
  breakdowns, additions and renegotiations, and the property a 16.1 election cannot cover, which had been taken as
  given (`ExemptLeasingProperty`, R516).
- Regulation 6205: which shares are prescribed and so outside the 110.6(8) and (9) denial of the capital gains deduction
  for withheld dividends (open entitlements, no retraction or redemption rights, freeze shares, mutual fund shares,
  amalgamations and changed terms), which `DeductionDenials` had left to the caller (`PrescribedShares`, R517).
- 17.1 with Regulation 4301(b.1): deemed interest on a pertinent loan or indebtedness owed by a non-resident corporation
  (the greater of prescribed-rate and funding interest, the 180-day grace after an acquisition of control, and the
  treaty exception), which `NonResidentDebt` had left out (`PertinentLoans`, R518).
- Sections 22, 23 and 25: receivables sold with a business under a joint election, inventory sold on or after ceasing a
  business, and a proprietor's election to keep the fiscal period of a business disposed of (`CeasingBusiness`, R519).
- Sections 32 and 35: insurance agents' and brokers' reserve for unearned commissions, and shares prospectors and
  grubstakers receive for mining properties (`AgentsAndProspectors`, R520).
- 12(9) with Regulation 7000: the interest deemed to accrue on zero-coupon, stripped, step-up and contingent debt
  obligations, which `AccrualRules` had left out (`PrescribedDebtAccrual`, R521).
- Sections 130 and 136: investment corporations (their tests, required distributions and 20% deduction) and cooperative
  corporations (the definition and the provisions for which they stay private) (`SpecialCorporations`, R522).
- 89(1) "Canadian corporation", "taxable Canadian corporation", "private corporation" and "public corporation",
  with the Regulation 4800 conditions for electing to be or not to be public and the 4803 blocks, groups and
  distribution to the public (`CorporationClasses`, R523).
- 20(1)(v) with Regulation 3900: provincial taxes on income from mining operations and on non-Crown royalties,
  including late payments for statute-barred years and interest (`MiningTaxes`, R524).
- Regulation 2410: the carrying cost a life insurer includes under 138(4.4) for idle land and buildings under
  construction, which `MultinationalInsurers` had taken as an input (`InsurerCarryingCost`, R525).
- 18(1)(r) with Regulation 7306 and the 6(1)(b) motor vehicle allowance rules: the limit on a payer's deduction for
  tax-free automobile allowances (`AutomobileAllowances`, R526).
- 20(1)(o) and 12(1)(h) with Regulation 3600: the reserve for vessels' quadrennial surveys (`SurveyReserve`, R527).
- 95(2)(a.21) to (a.24): insurance swaps and the anti-avoidance rules deeming specified Canadian risks
  (`InsuranceSwaps`, R528).
- 12(1)(o.1) and 126(5) with the 126(7) definitions: foreign oil and gas production taxes, included in income and
  deemed foreign income tax (`ForeignOilGas`, R529).
- Regulations 9200 to 9204: the amortization date, the transition amount, the obligations whose gain or loss is
  recognized at once, the weighted average amortization date and the reorganization rules for spreading a financial
  institution's residual portion under 142.4(4) (`ResidualAmortization`, R530).
- Regulations 6209 and 9000 to 9004: the prescribed persons, shares and debts that the 142.2(1) definitions and the
  248(1) "lending asset" definition leave out (`PrescribedMarkToMarket`, R531).
- Regulations 9103 and 9104: exchange rights, amended terms, the first year under 142.3(1) and the foreign exchange
  adjustment on a financial institution's specified debt obligations (`DebtAccrualAdjustments`, R532).
- Regulations 8000 to 8006: a bank's prescribed reserve amount for designated-country exposures, which
  `LendingReserves` had taken as an input (`DesignatedCountryReserve`, R533).
- Regulations 1800 to 1802: the prescribed manner of valuing inventory (all at fair market value) and the
  unit-price method for a breeder's livestock (`PrescribedInventory`, R534).
- 95(2)(g.04), (g.1), (g.2), (j), (w) and (x): the creditor affiliate's side of an upstream loan's currency gain or loss,
  debt forgiveness in FAPI, foreign spin-off elections, where an active business is carried on, and losses
  (`AffiliateComputation`, R535).
- Regulations 1100(2.01) to (2.4): the first-year factor in a year straddling a change, amounts incurred before the
  cutoff left out of the accelerated additions, and property from a non-arm's-length person or a butterfly that skips
  the half-year rule (`HalfYearTransfers`, R536).
- Regulations 1100(24) to (29): specified energy property (Classes 34, 43.1, 43.2, 47 and 48 not used in the owner's
  own business), whose capital cost allowance is limited to the income from it (`SpecifiedEnergyProperty`, R537).
- Regulations 1100(8), (9), (9.1) and (17) to (20.2): the full definition of leasing property, rent from the use of
  property, computer tax shelter property and its limit, patents paid for by use, and railway sidings
  (`LeasingPropertyRules`, R538).
- Regulation 1100(1)(b), (c), (c.1) and Schedule III: leasehold improvements (Class 13) by 12-month periods to the end
  of the lease and its first renewal, limited-life property (Class 14) and the Class 14.1 additional allowance
  (`LeaseholdsAndLimitedLife`, R539).
- 12.4, 80.5, 139.2, 141.1 and 219.2: written-down inventory sold, deemed interest on 80.4 loans, mutual holding
  corporation distributions, non-life insurers as not private, and the treaty-limited branch tax rate, found because
  no module cited them (`ResidualBusinessRules`, R540). 80.2 (Crown charge reimbursements before 2008) is spent.
- Regulation 1100(1)(e), (f), (g) and Schedules IV to VI: units-of-production allowances on timber limits, Class 15
  woods assets and industrial mineral mines (`UnitsOfProduction`, R541).

The rest of what it listed is employee and personal plans (12(1)(n) to (n.3), 18(1)(h) to (k), (o.1) to (o.3), 20(1)(r),
(s), (w) to (y), (oo), (pp), (rr), 56(1)), cross-references to modules that encode the rule under its own section
(12(1)(k), (l), (z.3) to (z.6), 18(1)(f), (w), (y), 20(1)(u), (yy), 53), and the transitional rules in the table
above.

## Sixth pass: provisions cited nowhere

A sixth pass searched every module, statute file and review note for each subsection, each section without
subsections and each regulation section, and read the ones cited nowhere. The earlier passes had counted a section as
covered when any of it was cited, or had filed it under charities, administration or another Part. It found:

- 110.1(2), (4), (5), (7) and (10) to (18): the receipt and certificates a corporation's gift needs, a corporate
  partner's share of a partnership's gifts, the Minister of the Environment's value for an ecological gift, a gift
  counted after the corporation ceased to exist, options granted to a donee, property a donee returns, and cash gifts
  made early in 2025 (`CorporateGiftRules`, R543).
- 128(1): a bankrupt corporation, whose trustee acts as its agent, whose year ends on the bankruptcy, which is not
  associated while bankrupt, and whose losses an absolute discharge wipes out (`CorporateBankruptcy`, R544).
- 88(4): an amalgamation is not an acquisition of control for the bump, except a triangular one bringing in an outside
  corporation (`AmalgamationControl`, R545).
- 159(1) to (3.1): a liquidator's or other legal representative's liability and the clearance certificate before
  distributing (`LegalRepresentatives`, R546).
- 186.1, 186.2 and Regulations 6703, 6704: the corporations that pay no Part IV tax, and venture capital corporations'
  exempt dividends (`PartIVExemptions`, R547).
- Regulations 1219 and 8200.1: Canadian renewable and conservation expense, which is Canadian exploration expense
  (`RenewableConservation`, R548).
- 38.1, 54.2, 66.6, 125.21, 128.3, 187.4 and 250.1: shares received for a business as capital property, replaced shares
  of former residents, resource property bought from a tax-exempt person, Part IV.1 partnerships, flow-through
  exemption thresholds on rollovers, the bank affiliate deduction and non-residents' years (`ResidualCorporateRules`,
  R549).

A paragraph-level reading of the core corporate subsections (53(1), 53(2), 80(2), 84(1), 85(1), 86(1), 87(2), 88(1), 88(1.1), 89(1),
111(4), 112(1), 113(1), 125(7), 129(4), 186(1), 256(1)) then found paragraphs no module cites:

- 80(2)(a), (k), (l) and (n) to (p): when a debt is settled (not by bequest), foreign currency debts at the issue-time
  rate, a guarantor's payment as a new commercial obligation, and partnership, joint and estate debts
  (`SettlementRules`, R550).
- 87(2)(e.41), (e.42), (g.3), (xx) and 88(1)(g) to (j): eligible derivatives, the 10.1(7) transition, suspended losses
  and Part VI.2 across an amalgamation, and an insurer's, mark-to-market shares' and derivatives' treatment on an 88(1)
  winding-up (`ContinuityDeemings`, R551).
- 53(1)(c), (d.3), (n) and 53(2)(a), (b), (f.1): a share's adjusted cost base, including the allocation of a
  contribution of capital, which no module computed (`ShareCostBase`, R552).

A reading of every defined term in the corporate definition subsections (53, 55(1), 84.1(2), 87(1.4), 88(3.1), 89(1),
95(1), 112(6), 125(7), 129(4), 186(3), 251.1(3), 251.2(1), 256(1.1)) for terms no module uses found "specified farming
or fishing income" and the tests of "specified corporate income" (a)(i), which `SmallBusinessDeduction` took as a given
total (`SpecifiedCorporateIncome`, R553).
It also found "foreign investment income" (129(4)), whose absence had left `RefundableTax` assuming no foreign tax
credits (`RefundablePortion`, R554).
And it found the 18.2(1) terms "specified pre-regime loss", "excluded lease" and "special purpose loss corporation", with
the (h) and (i) add-backs for loss carryforwards in adjusted taxable income (`EifelLossesAndLeases`, R555).
And the 95(1) terms "non-qualifying country", "non-qualifying business", "income from a non-qualifying business" and
"specified person or partnership", which `AffiliateIncomeCharacter` names but no module defined (`NonQualifyingBusiness`,
R556). The other unused 95(1) terms ("antecedent corporation", "specified predecessor corporation", "specified
purchaser", "specified fixed interest") feed provisions whose facts are given where they are used. 95(1.1), which deems
the British Virgin Islands to have had an exchange agreement in force early in 2014, is in the same module.

A check of every subsection, paragraph and 248(1) definition against the modules' citations, with cited ranges expanded,
found four more:

- 248(1) "amount" and "stock dividend", 52(3) and 51.1: the amount of a stock dividend (the paid-up capital increase,
  or the greater of that and value where 112(2.1), 187.2, 258(3) and the like apply), the shareholder's cost of the
  shares received (for a corporation, net of the 112(1) deduction outside safe income, plus the 55(2) amounts), and a
  convertible obligation exchanged at its adjusted cost base (`StockDividendCost`, R557).
- 87(2)'s continuation paragraphs: forty-one paragraphs deeming the new corporation to continue its predecessors for
  named provisions, with (x) (stop-loss holding periods and dividends), (o) (options), (d.1) (depreciable property),
  (kk) (control dates) and the carried-over accounts of (bb), (cc), (nn) and (pp), and 87(9)(a.1) to (a.5) for a
  triangular amalgamation (`ContinuationPurposes`, R558).
- 18(1)(n), (o.1) to (o.3), (s), (t), 20(1)(r), (s), (u), (nn), (oo), (pp), (yy) and 12(1)(n.1) to (n.3), (z.3):
  political contributions, employer salary deferral, retirement compensation and health trust arrangements, lending
  asset write-downs, tax and interest under this and other Acts, and the reversal of a hybrid mismatch denial
  (`EmployerArrangements`, R559).
- 40(2)(e.2), (e.3) and 53(1)(f.11), (f.12): a commercial obligation settled partly with new obligations of the same
  debtor, whose loss is scaled down and the reduction carried into the new obligations' cost, and a related-party debt
  loss that 40(2)(e.1) nils and no other paragraph restores (`ObligationExchange`, R560).

The same check of the Regulations found that 5903 and 5903.1, which compute a controlled foreign affiliate's foreign
accrual property losses and capital losses and carry them 20 years forward and 3 back as F and F.1, were taken as given
(`AccrualLossCarryover`, R561), and that Schedule II itself, which says which class a property is in, was read only as
a given class. Its classes for common business property are now encoded: buildings (1, 3, 6), parking areas (17), other
tangible property (8), vehicles (10, 10.1, 16, 54, 55, 56), computers and data networks (10, 45, 46, 50, 52), Class 12
software and small tools, leaseholds (13), limited-period rights (14), patents (44), goodwill (14.1), and the
manufacturing and processing classes 29, 39, 43 and 53 (`CommonClasses`, R562). Of the 1100(1) allowances, two more were missing: the 6% additional allowance for each new
purpose-built residential rental (1100(1)(a.4), 1101(1ac.1), 1104(2)) and the 25-50-25 write-off of Class 29 (1100(1)(ta))
(`AdditionalAllowances`, R563); the rest are spent or for resource, railway, liquefaction or other specialized classes. Of the SR&ED Regulations, the list of prescribed expenditures that 127(9) excludes from qualified expenditures
(2902), the directly-attributable tests (2900(2), (3)), the property that is not shared-use equipment (2900(11)) and the
special-purpose building that 37(8)(e) admits (2903) had been taken as a given total (`ResearchExclusions`, R564). The clean energy classes 43.1 and 43.2, on which the clean technology and other investment
tax credits rest, now decide which generating, storage, charging, heat pump and biofuel equipment qualifies
(`CleanEnergyClasses`, R565). Vessels, aircraft, earth-moving equipment, telecom cable, electrical generation and transmission
equipment and pipelines are assigned to Classes 7, 9, 22, 38, 42, 17, 47, 48, 49, 51, 1 and 2 (`InfrastructureClasses`,
R566).

The Income Tax Application Rules had not been read at all. Their rules for capital property owned before 1972 still
govern long-held shares of family corporations: the median cost of 26(3), the 26(7) election, the non-arm's length
successor of 26(5) (an amalgamation or a section 85 transfer counting as one), and the continuity of 26(21) to (27)
through amalgamations and 51, 85.1 and 86 exchanges, and the exclusion of pre-1972 gains on depreciable property
by 20(1) (`ValuationDay`, R567). Nor had the Income Tax Conventions Interpretation Act: its rules that undefined treaty terms take
their current Income Tax Act meaning, that permanent establishment profits follow domestic inclusion and deduction rules,
that GAAR reaches treaty benefits, and that gains on taxable Canadian property arise in Canada are now encoded
(`TreatyInterpretation`, R568).
The production services credit of 125.5 took "accredited production" as given; Regulation 9300's spending floors ($1
million, or $100,000 or $200,000 an episode, within 24 or 36 months of principal filming) and its excluded genres are
now encoded (`AccreditedProduction`, R569). Part LXXX (8000 to 8006), the prescribed reserve for a bank's exposures to
designated countries under the 1992 OSFI guidelines and the Mexican collateralized bonds that matured in 2019, is left as
the given prescribed reserve amount of 20(1)(l)(ii)(C). The deemed trust for unremitted source deductions ranked ahead
of every security interest; Regulation 2201 now carves out the registered mortgage on land or buildings that 227(4.2)
puts first, reduced by the lender's other security and post-default collections (`PrescribedSecurityInterest`, R570). For a financial institution's specified debt obligations, Regulation 9103 strips a
conversion right worth 5% or more out of the cost to be accrued, redetermines the accrual after an amendment, and keeps
interest from before the institution rules applied from being counted twice (`ConvertibleObligations`, R571). The stock option deduction of 110(1)(d) took "prescribed share" as given; Regulation
6204's conditions on the share's dividend and liquidation entitlements, conversion, puts, calls and paid-up capital,
the two-year redemption and amendment expectations, and the carve-out for protective puts to arm's length employees
now decide it (`PrescribedEmployeeShare`, R572). The provincial allocation lacked 402.1, which moves the salaries of a
related employer's staff serving a corporation into the corporation's wages in the province of service, and 404(2) to
(4) and 404.1, the monthly averaging of a bank's loans and deposits and the bank formula for federal credit unions
(`ServiceSalaries`, R573). Of the foreign affiliate surplus rules, 5907(1) was encoded only from given earnings: which
country's law computes an affiliate's active business earnings, and the 5907(2) adjustments that add back foreign tax,
accelerated write-offs, carried losses, untaxed revenue and assistance and take out refunds, gains, FAPI amounts and
non-deductible outlays, are now encoded (`AffiliateEarnings`, R574). The reaccelerated investment incentive read A.1 from one calendar year; 1100(2.011) blends the
factors of the two calendar years a 2026-27, 2029-30 or 2031-32 taxation year spans, and 1100(2.021) moves pre-2025
and already-deducted costs of property that qualifies only through 1104(4.01)(b)(i) from D.1 to F
(`ReacceleratedStraddle`, R575). The immediate expensing limits of 1104(3.5) and (3.6) (short years, multiple years
in a calendar year, partnerships and individuals as associated corporations) govern property available for use before
2024 and are spent. The deadlines for the foreign affiliate elections of 88(3.1), (3.3) and (3.5), 95(4) and 90(3), and
the ten-year window to amend an 88(3.3) election, are in Regulation 5911 (`AffiliateElectionDeadlines`, R576). The clean energy classes now also limit used property bought within them to the
seller's capital cost (1102(21), (22)), keep a cogeneration system that fails its operating test through a shutdown
beyond the taxpayer's control in the class (1104(14) to (16)), and exclude property placed in service in substantial
breach of environmental law (1104(17)) (`CleanEnergyCompliance`, R577). A foreign affiliate's liquidation now ends its surplus year once 90% of its property by
value has been distributed, with each property disposed of at its 88(3), 95(2)(e) or market proceeds and acquired at
that cost; stock dividends are nil, and pre-1976 development incentive earnings stay exempt (5907(7), (9), (10),
`LiquidationSurplus`, R578). Where affiliates file a foreign consolidated return, or one deducts another's loss
under group relief, 5907(1.1) and (1.2) put each member's stand-alone tax, its loss savings and the payments between
them into the right affiliate's surplus and underlying foreign tax (`GroupTaxation`, R579). Three more 5907 rules shape the earnings themselves: avoidance dispositions to designated persons
are taxable rather than exempt (2.02), Part I computations take every deduction at its maximum for years after August
19, 2011 (2.03), and a disposition the foreign law rolls over to a designated person is at cost, with the cost and
acquisition date carried over (5.1) (`AffiliateEarningsRules`, R580). The designation by which a Canadian corporation treats part of an exempt surplus
dividend as paid out of taxable surplus (5900(2), 5901(3)), the taxable surplus rule for individuals' dividends
(5900(3)), and the Minister's acceptance of late 5901(2.1) elections (5901(2.2)) are in `TaxableDesignation` (R581).
Salary deferral arrangements, which take deferred pay outside the 180-day rule of 78(4), are now classified under
248(1), with the three-year bonus exclusion and the prescribed leave, NHL official and deferred share unit plans of
Regulation 6801, and the employee's annual inclusion under 6(11) to (14) (`SalaryDeferral`, R582).
A non-resident that makes anything in Canada, solicits orders through an agent or servant here, or sells Canadian
resource, timber or inventory real property is deemed to carry on business in Canada (section 253), with Canada
extended to the licensed offshore (section 255) (`DeemedBusiness`, R583).
The general rule that an otherwise deductible outlay is deductible only to the extent it is reasonable in the
circumstances (section 67), with the reasonable amount a judgment call for family salaries and related-party fees, is
in `ReasonableOutlays` (R584).
The returns for Parts I.3, IV.1 and VI (due with the Part I return, and filed under Parts I.3 and VI even when the
Part I surtax shelters the tax), who signs for a corporation (section 236), and the officers, directors and agents who
are parties to its offences (section 242) are in `CorporateReturns` (R585).
An insurer's purchase of its own shares on a mutualization gives its shareholders proceeds of disposition rather than
a section 84 dividend or a section 15 benefit (section 139, `Mutualization`, R586).
Pension plan funding corporations, pension investment corporations holding real property, resource properties or
pension-permitted investments and owned only by pension plans, their trusts and the persons prescribed by Regulation
4802(1) (the CPP and PSP investment boards, provincial pension bodies, workers' compensation boards, provinces), and
prescribed small business investment corporations are exempt (149(1)(o.1) to (o.3), `PensionCorporations`, R598).
The income from logging operations in a province on which the 127(1) logging tax credit is measured (log and timber
sales, exported logs at the province's value less costs, and the processing income left after a Schedule II allowance
of 8% held between 35% and 65%, split among provinces by quantity), and the British Columbia and Quebec logging taxes
it credits, are in `LoggingIncome` (Regulation 700, R599).
The prescribed proportion that turns taxable capital into taxable capital employed in Canada for the business limit
and expenditure limit grinds (taxable capital times the taxable income allocated to Canadian permanent establishments
over taxable income, deemed $1,000 when nil) is computed from the Regulation 402 allocation in `PrescribedProportion`
(Regulation 8601, R600); Regulation 8602 serves the Part I.3 surtax credit of 125.3, which is spent.
Federal Crown corporations are taxed on their agency income as their own (27(1)); the twelve prescribed by Regulation
7100 and their subsidiaries are never private corporations and lose 149(1)(d) to (d.4) (27(2)), their Crown land sales
are on capital account (27(3)), and prescribed agents and statutorily exempt income get no provincial abatement
(124(3)) (`CrownCorporations`, R601).
Ramps, door openers and wheelchair modifications to income-earning buildings, and the prescribed devices for sight and
hearing impairments and disability-specific software and hardware, are deducted in full when paid (20(1)(qq), (rr),
Regulations 8800 and 8801), and a refunded countervailing or anti-dumping duty that was deducted is income again
(12(1)(z.6)) (`AccessibilityOutlays`, R602).
The amounts prescribed out of 12(1)(x) (Aboriginal capital corporation funding, provincial venture capital share
assistance, forgiven student loans, emissions allowances and two 2023 battery production contributions) are in
`PrescribedInducements` (Regulation 7300, R603).
For associated groups, the Minister's allocation of the immediate expensing limit when no agreement is filed, the limit
for later years ending in the same calendar year and for short years, and the deemed corporations that partnerships and
individuals become for association, are in `ExpensingGroups` (Regulations 1104(3.4) to (3.6), R604).

The last scans of the Regulations (every section and every Part XI, Part IV and Part LIX subsection that no module or
statute extract cites) left only these, judged spent, definitional or lists read as givens: Regulations 4601 to 4605
and 4607 (for 127(9) definitions repealed in 1996), 6202 (prescribed shares for pre-1987 flow-through rules; 6202.1
governs), 6700 to 6705 (the venture capital and stock savings plan lists, which `CorporationClasses` and
`CapitalLossRules` take as givens), 8602 (the spent Part I.3 surtax credit), 1102(14.2) and (14.3) (the prescribed
property `CcaAcquisitions` takes as given for 13(7.5)), 13(10) and 1102(15), (16) (1970 to 1972 acquisitions), 87(2.3)
(Quebec credit union investment deposits on a Desjardins amalgamation), and 88(2)(a)(i.1) and (ii) (investment
corporation and non-resident-owned investment corporation capital gains dividend accounts on a winding-up).
Payments a foreign affiliate makes within a foreign consolidated group or for a transferred loss count as foreign
accrual tax on its FAPI, reduced for losses that are not foreign accrual losses and recovered once the group's losses
are absorbed within five years (5907(1.3) to (1.7), `ConsolidatedFat`, R587).
A payment whose receipt 95(2)(a) makes active business income is deducted by the paying affiliate once, in its
earliest year paid or payable (5907(2.7)); Canadian-currency gains are converted at the disposition-date rate
(5907(5.01)); and 95(2)(d.1) governs the earnings on its dispositions (5907(9.1)) (`RecharacterizedPayments`, R588).
A treaty-country affiliate's group may instead elect to use the depreciation in the affiliate's own financial
statements, with reversals on disposal, a catch-up for late elections, and successors bound (5907(2.1) to (2.4), (2.6),
`BookDepreciation`, R589).
For the surplus accounts, a foreign merger starts a new affiliate's year, and where 91(1.2) ends a FAPI stub period,
the stub period's FAPI-relevant amounts, gains on non-excluded property and their foreign tax are computed as if the
affiliate's year ended then (5907(8), (8.1), `SurplusStubPeriods`, R590).
Tax on an affiliate's FAPI drops out of its underlying foreign tax when a specified owner holds a pertinent entity
that foreign law treats as less than fully owned, the surplus counterpart of the 91(4.1) generator rule (5907(1.03)
to (1.09), `SurplusGenerators`, R591).
Where a shareholder affiliate pays foreign tax on a transparent affiliate's income, it bears only its own stand-alone
tax and the transparent affiliate's tax, losses and payments are reflected in its surplus as for a consolidated group
(5907(1.091), (1.092), `TransparentAffiliates`, R592).
The FAPI that 128.1(1)(d) adds when a foreign affiliate becomes resident in Canada, previously given, is now
computed from its taxable and hybrid surplus and underlying taxes under 5907(13) to (15) (`ImmigratingAffiliate`,
R593).
Consolidated groups also reach affiliates of related Canadian corporations (5907(1.11)), and a transparent affiliate
below a group member or a group relief claimant has its income, tax and losses treated as that member's in the same
kind of surplus (5907(1.12), (1.13), (1.21), (1.22), `GroupTransparency`, R594).
The general surplus rules (arm's length acquisitions resident in a treaty country all year, the 1972 acquisition date,
subnational taxes, the calculating currency, and information exchange agreements taking effect from the start of the
affiliate's year) are in `SurplusGeneralRules` (5907(1.01), (1.02), (3) to (6), (11.11), R595).
The exceptions that switch off the designated-person exclusions in 5907(2)(f)(ii), (j)(iii) and (5.1) for a transfer to
a sister affiliate that leaves the group within 90 days (by a share sale) or 180 days (after a foreign merger) are in
`DesignatedPersonExceptions` (5907(2.01), (2.011), R596).
The surplus side of the 95(2)(k.1) fresh start (excess reserves and the income part of deemed-disposition gains added
to the preceding year's earnings, deemed reserves and value shortfalls added to its loss, and the reacquisition at fair
market value) is in `FreshStartEarnings` (5907(2.9), R597), so every subsection of 5907 in force now has a module ((2.5), (2.8), (7.1) and (12) are repealed).
The other Regulations no module cites are withholding and information-return rules,
elections' forms, registered plans, pensions, spent resource allowances (1201 to 1212) and prescribed lists.

Every other subsection no module cites is repealed or spent (18(3.4) to (3.7) for construction before 1982, 83(6), (7),
84.2, 88(1.4), 134.1, 134.2, 137.2, 181.1(1) at a nil rate after 2005), personal (111(2), 126(2.2), (3), 128.1(5) to
(9), 249(4.1)), or administrative (the return and "provisions applicable" sections of each Part).

The rest it found is spent (66(12) before 1974, 80.2 before 2008, 142.5(8), (9) and 142.6 for 1994, 212(15) before 1975,
Regulations 4603 and 4604 for property acquired before 1995), personal, registered-plan or charity rules, definitional
or "for greater certainty" text (112(6), 142.5(4), 190(1.1), (2)), the administrative provisions that apply Divisions I
and J to each Part, and the prescribed lists and election forms of Regulations 2101 to 2107, 4606 to 4608, 6700 to 6702,
7100, 7900 and 8603, each read as a given where the Act uses it.
