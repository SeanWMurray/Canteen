# Personal coverage pass: individuals and trusts

The business pass (`business-coverage.md`) closed the corporate gaps. This pass does the same for individuals and
trusts. It starts from every subsection of the *Income Tax Act* (consolidated to 2026-10-29) that no statute file or
module cites, keeps those that govern individuals, trusts and their registered plans, and encodes them in order of how
often they arise: registered plans and their penalty taxes first, then refundable benefits and credits, then the trust
rules in sections 104 to 108, then the remaining inclusions and deductions.

## Encoded in this pass

The TFSA (`TaxFreeSavings`, R605): the dollar limit, unused contribution room, the excess TFSA amount with the
qualifying portion of in-year withdrawals, the 207.02 monthly tax on the highest excess, the 207.03 tax on a
non-resident's contributions, the trust's exemption under 146.2(6), and the income inclusion for payments after the
holder's death under 146.2(9)(b).

The RESP (`EducationSavings`, R606): educational assistance and accumulated income payments in income (146.1(7) to (7.2)), the trust's exemption (146.1(5), (6)), the Part X.5 tax with its $50,000 RRSP offset, and the Part X.4 lifetime limit, excess amount, subscriber's share and monthly tax.

The RDSP (`DisabilitySavings`, R607): the $200,000 contribution limit and the yearly cap on lifetime disability assistance payments (146.4(4)(g), (l)), the trust's exemption and its loss on borrowing (146.4(5)), the non-taxable portion of a payment and the income from the rest (146.4(6), (7)), and tax-free transfers (146.4(9)).

RRIF payments (`RRIFPayments`, R608): withdrawals in income (146.3(5)), attribution of withdrawals over the minimum to the contributing spouse and its exceptions (146.3(5.1), (5.4), (5.5)), the amount deemed received on death and the designated benefit deduction (146.3(6) to (6.2)), and the deduction for a fall in value after death (146.3(6.3)).

RRSP over-contributions (`RRSPExcess`, R609): undeducted RRSP premiums through the year, the cumulative excess amount over room, new room, the pension adjustment reversal and the $2,000 cushion, and the 1% monthly tax (204.1(2.1), 204.2(1.1), (1.2)).

The Canada child benefit (`ChildBenefit`, R610): the monthly benefit (A + M) / 12 with its two income thresholds and four reduction schedules, the child disability benefit and its reduction, shared custody (122.61(1), (1.1)), and indexing (122.61(5)) through given amounts.

Keeping income in a trust (`TrustDesignations`, R611): designations that keep income and gains in the trust to absorb its losses, and their invalidity when the trust has taxable income (104(13.1) to (13.3)); the preferred beneficiary, accumulating income, the allocable amount, the joint election and the trust's deduction (104(12), (14), (15), 108(1)); and income deemed payable to a minor (104(18)).

## Still to encode

| Area | Provisions |
|---|---|
| Registered plans | DPSPs (147), PRPPs (147.5), transfers between plans (147.3), rollovers on death (60.011 to 60.022), the other Part XI.01 taxes (207.04 to 207.07) |
| Benefits and credits | the GST credit's special payments and shared custody (122.5), the Canada training credit (122.91), the northern residents deduction (110.7) |
| Trusts | foreign source income (104(22) to (22.4)), benefits and income interests (105, 106), definitions (108) |
