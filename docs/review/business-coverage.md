# Business coverage pass: provisions left unencoded

A section-by-section pass over the *Income Tax Act* (consolidated to 2026-10-29) looked for business provisions (sole
proprietors, partnerships and corporations) that no module covers. It started from every subsection cited in the statute
files and module headers, with ranges expanded, and compared them against the Act. Each remaining subsection was then
read. A second pass read every module header's list of what it leaves out, because a subsection can be cited while some
of its paragraphs are not encoded. A third pass looked for sections with no subsections that no module header sets out,
since a passing mention ("section 68 does not apply") had hidden them from the first. The gaps the three passes found
are encoded in R449 to R482, a fourth pass (below) added R483 to R493, and the stale "not encoded" notes were
corrected. What follows is what the passes left out, and why.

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
