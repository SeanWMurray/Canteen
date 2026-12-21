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

The RRSP on death (`RRSPDeath`, R612): the amount deemed received and the spouse's portion of a matured plan (146(8.8), (8.91)), the refund of premiums deduction and the post-death loss (146(8.9), (8.92), with the formulas of `RRIFPayments`), and the deduction for withdrawn undeducted premiums (146(8.2)).

The Lifelong Learning Plan (`LifelongLearning`, R613): the $10,000 and $20,000 limits, when the repayment period begins, the tenth-a-year repayment schedule, and inclusions on emigration and death with the spouse's takeover (146.02).

Benefits from a trust and income interests (`TrustBenefits`, R614): the value of benefits in income (105(1)), upkeep for a life tenant (105(2)), the cost of an income interest and its deduction (106(1), (1.1)), and disposing of an income interest (106(2), (3)).

The northern residents deduction (`NorthernResidents`, R615): the six-month test, the residency deduction at $11 and $22 a day by zone within 20% of income less tax-free board and lodging, and the travel deduction with the two-trip limit, medical trips and the $1,200 standard amount (110.7).

The Canada training credit (`TrainingCredit`, R616): the $250 yearly accrual for workers aged 26 to 65, the training amount limit within $5,000 for life, the refundable credit of half of tuition fees (122.91), and the matching reduction of the tuition credit (118.5(1.2)).

Reaching and limiting attribution (`AttributionLimits`, R617): back-to-back transfers and guaranteed loans to specified persons, transfers through trusts, the exceptions for spousal RRSP premiums, RDSP contributions, support and TFSA and FHSA gifts within room, reverse attribution and split income (74.5(6) to (13)).

The digital news subscription credit (`DigitalNews`, R618): the definitions, bundles counted at a comparable digital-only price or half, 15% of up to $500 for years before 2025, the shared maximum, and continued qualification until delisting (118.02).

The eligible educator school supply credit (`SchoolSupplies`, R619): eligible educators and supplies, 25% of up to $1,000, the employer's certificate, part-year residents and non-residents (122.9).

The multigenerational home renovation credit (`Multigenerational`, R620): qualifying individuals, renovations, secondary units and expenditures, trust outlays, the credit at the appropriate percentage of up to $50,000, one renovation per lifetime and the shared cap (122.92).

The home accessibility credit (`HomeAccessibility`, R621): qualifying and eligible individuals, eligible dwellings, qualifying renovations and the eleven exclusions from qualifying expenditures, condominium and trust shares, the credit, and the $20,000 caps per person and per dwelling (118.041).

The GST/HST credit's special rules (`GstSpecial`, R622): the January 2026 top-up, the enhanced credit paid from July 2026 to April 2031 in place of the regular one, shared custody, payments under $50 paid at once, the designated spouse and dependants claimed by several (122.5(3.004) to (6)); the 2020 and 2022-23 one-time payments remain.

Prohibited and non-qualified investments and advantages (`PlanInvestments`, R623): the 50% tax and its refund, joint liability, the advantage tax and who pays it, waivers, the income on waived excess, and the return (207.04 to 207.07).

Income in the year of death (`DeathIncome`, R624): periodic amounts accrued to death, rights or things and the separate return, distributions to beneficiaries, the election deadline, and spouse trusts with testamentary debts, the 18-month return and the listed value excess (70(1) to (4), (7), (8)).

The minimum tax special foreign tax credit (`SpecialForeignCredit`, R625): foreign income and taxes, the credit as the greater of the section 126 credits and the lesser of foreign taxes and 20.5% of foreign income, and the minimum amount less the credit (127.5, 127.54).

Flowing a trust's foreign income and tax (`TrustForeignIncome`, R626): designations within the income from each source, the beneficiary's share of foreign tax, and the trust's deductions (104(22) to (22.4)).

RDSP rollovers and trust annuities (`RDSPRollover`, R627): eligible individuals, eligible proceeds and specified RDSP payments, the deduction, lifetime benefit trusts and qualifying trust annuities (60.011, 60.02(1), (2)); the transitional rules (60.02(3) to (6), 60.021, 60.022) remain.

Transfers out of a registered pension plan (`PensionTransfers`, R628): money purchase, defined benefit (to the prescribed amount) and marriage breakdown transfers, the excess deemed paid and contributed, and the offsetting deduction (147.3(1), (4), (5), (9) to (11), (13.1)); the other transfers and revocation rules remain.

Deferred profit sharing plans (`DeferredProfitSharing`, R629): the contribution limits, the employer's deduction, receipts and the employer share election, and tax-free transfers and their taint (147(5.1), (8), (10) to (10.2), (19) to (22)); the registration conditions (147(2)) remain.

Pooled registered pension plans (`PooledPension`, R630): the exempt trust, employer and member contributions, distributions, death with and without a successor member, survivors and others with the administrator's designation, the post-death deduction, and tax-free transfers (147.5(8), (10), (11), (13) to (22)); registration, revocation and exempt-income contributions remain.

The overseas employment tax credit (`OverseasEmployment`, R631): qualifying employment abroad, the specified amount and percentage and their 2013 to 2015 phase-out, and the credit as a proportion of tax (122.3).

Retroactive lump-sum averaging (`LumpSumAveraging`, R632): qualifying amounts, eligible years and specified portions, the $3,000 threshold, and the notional tax with interest (110.2, 120.31).

Personal credit eligibility (`CreditEligibility`, R633): the support payer restriction and its child exception, part-year children, fertility and surrogacy medical expenses, therapy time and type 1 diabetes, and cross-border child care (118(5), (5.1), (9.1), 118.2(2.2), (2.21), 118.3(1.1), (1.2), 63(4)).

Benefits through an estate (`EstateBenefits`, R634): spouse, dependent child and minor treatment of designated pension and DPSP benefits, death benefits, and the limits on the trust deduction for credited gifts and disproportionate capital interests (104(7.02) to (7.2), (27) to (28)).

Trust interests (`TrustInterests`, R635): the principal residence distribution election, same-day splits and transfers between one's own plans, the vested interest value floor, variations and interests acquired for no consideration (107(2.01), 107.4(2), (4), 108(6), (7)).

Unit trusts (`UnitTrust`, R636): the 95% redemption test, the closed-end investment, income, diversification and listing tests, and pre-1994 real estate trusts (108(2), (2.1)).

The top-up tax credit (`TopUpCredit`, R637): the 2025 to 2030 top-up of credits beyond first-bracket tax at 3.45% and 7.14% (118(11)).

Scholarships, bursaries and prizes (`Scholarships`, R638): the full-time and part-time enrolment exemptions, artistic project awards and the $500 basic exemption (56(1)(n), (3), (3.1)).

Employer reimbursement of a housing loss (`HousingLoss`, R639): the housing loss, eligible housing losses on an eligible relocation, half of the amount over $15,000, and housing subsidies (6(19) to (23)).

Wage loss replacement plans (`WageLoss`, R640): periodic benefits under an employer-funded sickness, disability or income maintenance plan less the employee's contributions, and the employer's group plan premiums (6(1)(e.1), (f)).

Employment benefits, fees and reimbursements (`BenefitsInKind`, R641): benefits of any kind and their exclusions, director's fees, reimbursements of deductible expenses, group term life, 80.4 loan benefits and forgiven debts (6(1)(a), (c), (j), 6(4), (9), (15), (15.1)).

Employment expenses (`EmploymentExpenses`, R642): travel and motor vehicle expenses, the twelve-hour meal rule, dues, rent, assistants and supplies, the employer's form, and the home work space with its income limit and carry-forward (8(1)(h), (h.1), (i), 8(2), (4), (10), (13)).

Commissioned salespeople (`CommissionExpenses`, R643): the commission expense claim limited to commissions, the choice against travel and motor vehicle claims, and interest and capital cost allowance on a vehicle or aircraft (8(1)(f), (j)).

Tradespeople (`Tradespeople`, R644): the tool deduction above the indexed threshold and its $1,000 cap, eligible tools, and the labour mobility deduction for temporary relocations (8(1)(s), (t), 8(6.1), (14)).

Other employment deductions (`SpecialDeductions`, R645): legal costs, the clergy residence deduction, repayments of salary, musicians' instruments and artists' expenses (8(1)(b), (c), (n), (p), (q)).

Special work sites and disability-related benefits (`WorkSiteBenefits`, R646): board, lodging and transportation at special work sites and remote locations, and transportation, parking and attendants for employees with disabilities (6(6), (16)).

Employment income (`EmploymentIncome`, R647): remuneration and gratuities, employment losses, payments deemed remuneration and long-outstanding covenant payments (5, 6(3), (3.1)).

Employee RPP contributions (`EmployeePensionContributions`, R648): current service contributions, pre-1990 past service with its $3,500 limits, and the year of death (147.2(4), (6), 8(1)(m)).

Part-year residents and non-residents (`PartYearResidents`, R649): taxable income for a year of arrival or departure, credits for the resident period, and the substantially-all test for non-residents (114, 118.91, 118.94).

Pensions and retiring allowances (`PensionIncome`, R650): pension, OAS, CPP, foreign retirement, Employment Insurance and death benefit income, the $10,000 death benefit exemption, and the retiring allowance rollover (56(1)(a), 60(j.1), 248(1)).

Social assistance and workers' compensation (`SocialAssistance`, R651): who includes social assistance, workers' compensation, the offsetting taxable income deduction for these, treaty-exempt, international organization and deployed mission pay, and kinship and foster care payments (56(1)(u), (v), 81(1)(h), 110(1)(f)).

Part-time travel and emergency volunteers (`VolunteerAndTravel`, R652): tax-free travel allowances for distant part-time work and the $1,000 exemption for volunteer emergency workers (81(3.1), (4)).

Transfer of a spouse's unused credits (`SpousalTransfer`, R653): the tuition transfer and the age, pension, disability and infirm child credits the spouse cannot use (118.8).

The order of the credits and the bankruptcy year (`CreditOrder`, R654): the 118.92 order, which unused credits carry forward, and the split of credits around a bankruptcy (118.92, 118.95).

Deemed resident trusts (`DeemedResidentTrusts`, R655): the limit on the trust deduction for income flowing to non-resident beneficiaries (104(7.01)).

Testamentary and inter vivos trusts (`TestamentaryTrust`, R656): the testamentary trust tests on creation, contributions and non-arm's length debts, and a trust's eligible taxable capital gains (108(1)).

Apprentice mechanics' tools (`ApprenticeMechanics`, R657): the deduction above the threshold, its carry-forward and the reduced cost of the tools (8(1)(r), 8(6), (7)).

Transport employees, RCA contributions, dues and aircraft (`TransportAndDues`, R658): meals and lodging of railway and transport employees, RCA and prescribed plan contributions, the limit on dues and on aircraft costs (8(1)(e), (g), (m.2), 8(5), (9)).

Employee benefit plans and top-up disability payments (`EmployeeBenefitPlans`, R659): receipts from employee benefit plans and employee trusts, and employers' top-ups when a disability insurer fails (6(1)(g), (h), 6(17), (18)).

GST in benefits and rebates, and forfeited securities (`GstAndForfeitures`, R660): sales tax in a benefit's value, the employee GST rebate, and the deduction when unvested shares held in trust are forfeited (6(7), (8), 8(11), (12)).

Legal expenses (`LegalExpenses`, R661): objection and appeal fees and the awards that follow, and legal fees to obtain a retiring allowance or pension with their eight-year limit (56(1)(l), (l.1), 60(o), (o.1)).

Research grants and repayments (`ResearchGrants`, R662): research grants net of research expenses, and repayments of education awards for a failed condition (56(1)(o), (p), 60(q)).

Retirement compensation arrangements, the employee's side (`RetirementCompensation`, R663): RCA payments and dispositions, deemed receipts from the RCA trust, RCAs within broader plans, foreign retirement arrangements and the deduction for the employee's own contributions (56(1)(x), (y), (z), 56(10) to (12), 60(t), (u)).

The RCA refundable tax (`RcaRefundableTax`, R664): half of contributions and net income less half of distributions, the elective amount, the yearly tax and refund, and transfers between RCAs (207.5(1), (2), 207.6(1), (7), 207.7(1) to (3)).

Excess EPSP amounts (`ExcessEpsp`, R665): the excess over 20% of employment income for specified employees, the tax at top rates, waivers and the offsetting deduction (207.8, 8(1)(o.2)).

Pension repayments (`PensionRepayments`, R666): repayments of pre-1990 and post-1989 pension benefits and grandfathered past service contributions (60(j.02) to (j.04)).

Other inclusions and repayments (`OtherIncomeItems`, R667): parents of murdered or missing children payments, SUB plan receipts, arts training benefits and tax informant awards, interest on death duties, bad covenant debts, and repayments of those benefits, the Canada Recovery Benefit and education and disability savings grants (56(1)(a.3), (g), (z.1), (z.4), 60(d), (f), (v), (v.2), (x), (z)).

DPSP registration (`DpspRegistration`, R668): the conditions the Minister applies to register a deferred profit sharing plan, and the conversion of an employees profit sharing plan (147(2) to (4)).

PRPP registration and revocation (`PrppRegistration`, R669): the registration conditions, the events that make a plan revocable, amendments, and the notice of intent and revocation timing (147.5(2) to (7), (9), (24) to (28)).

PRPP exempt-income contributions (`PrppExemptIncome`, R670): contributions out of earned income exempt under the Indian Act, the designation of exempt-income contribution amounts, their treatment under the over-contribution tax, and returned contributions (147.5(1), (31) to (34)).

Designated PRPPs and restricted investments (`PrppInvestments`, R671): the designated plan tests with related employers counted as one, restricted investments and significant interests, the deemed RRSP purposes, the post-death loss deadline and qualifying annuity income (147.5(1), (12), (20), (23), (29), (30)); 147.5(35) only authorizes regulations.

Other RPP transfers (`PlanToPlanTransfers`, R672): transfers to fund defined benefits, plan mergers, surplus allocations and conversions, pre-1991 refunds and surviving spouses, when a transfer makes the plan revocable, and tainted excess allocations (147.3(2), (3), (4.1), (6) to (8), (12) to (14.1)).

GST credit one-time payments (`GstOneTime`, R673): the May 2020 payment on the 2018 return and the October 2022 and January 2023 payments on the 2021 return (122.5(3.001) to (3.003), (4.1) to (4.3)).

RCA prohibited investment and advantage taxes (`RcaAdvantage`, R674): the 50% prohibited investment tax and its refund, the advantage and RCA strip tax, the beneficiary's joint liability, waivers and the deemed distribution (207.61 to 207.65).

Climate action incentive (`ClimateActionIncentive`, R675): the quarterly rebate of the federal fuel charge for individuals, spouses and children, the rural supplement, shared custody and exclusions (122.8).

Personal support worker credit (`PersonalSupportWorker`, R676): the refundable credit of 5% of certified remuneration up to $1,100 for 2026 to 2030, outside Newfoundland and Labrador, the Northwest Territories and British Columbia (122.93).

Joint liability for registered plan amounts (`PlanJointLiability`, R677): recipients of a deceased annuitant's RRSP or RRIF, qualifying trust annuities, RDSP holders and non-arm's-length RCA recipients, and how payments discharge the joint liability (160.1(2), 160.2, 160.21, 160.3).

Advanced life deferred annuities (`AdvancedLifeAnnuity`, R678): the conditions for an ALDA, the taxation of payments, death benefits and refunds, and disqualifying amendments (146.5).

Excess ALDA transfer tax (`AldaExcessTax`, R679): the 25% and dollar limits on transfers to ALDAs and the 1% monthly tax on the cumulative excess (205, 206).

Section 217 election (`NonResidentBenefits`, R680): Part I tax instead of Part XIII withholding for non-residents on Canadian pensions and benefits, taxable income earned in Canada, limited credits and the proration deduction (217).

Amateur athlete trusts (`AmateurAthleteTrust`, R681): when performance income held for a national team athlete is in a deemed trust, the athlete's inclusion of distributions, and the deemed distribution after eight years or on death (143.1).

SUB plans (`SubPlans`, R682): what a supplementary unemployment benefit plan is, the exempt trust, the employer's deduction within 30 days after the year, and the inclusions (145).

Instalments for tax on death (`DeathInstalments`, R683): the election to pay tax from deemed dispositions on death or under 104(4) in up to ten annual instalments (159(5) to (7)).

Principal residence during a job relocation (`JobRelocation`, R684): years away for an unrelated employer that do not count toward the four-year limit on a 45(2) election (54.1).

Labour-sponsored funds credit (`LabourSponsoredCredit`, R685): the 15% credit on original acquisitions of approved shares up to $750 a year, the 60-day rule and the end of the federal credit after 2016 (127.4).

Minimum tax adjustments (`MinimumTaxAdjustments`, R686): the limits on rental, film, tax shelter, partnership and resource deductions and the trust deduction for the minimum tax (127.52(1)(b) to (c.3), (e), (e.1), (g), (2), (2.1), (3)).

Part XIII exceptions (`PartXIIIExceptions`, R687): pre-1949 foreign trusts, attributed income and employee benefit plans, with the spent 2010 Olympic exemption (212(10), (12), (17), (17.1)).

RRSP registration and the plan trust (`RrspRegistration`, R688): the registration conditions and permitted terms, the plan trust's exemption and its exceptions, non-qualified investment income, amended or substituted plans, and premiums and benefits of plans registered late (146(2) to (4), (10.1), (12) to (15)).

Other RRSP rules (`RrspOtherRules`, R689): the pre-2013 premium election, the pension adjustment anti-avoidance cap, prescribed premiums, loans secured by plan property, late reassessment of home buyers' and lifelong learning withdrawals, estate designations, the order of spousal attribution, the post-death deduction's exceptions, off-market trades, credited deposit interest, specified pension plans and directed premium timing (146(5.201), (5.21), (6.1), (7), (8.01), (8.1), (8.5), (8.93), (9), (20), (21.1) to (21.3), (22)).

RRIF registration and the fund trust (`RrifRules`, R690): the registration conditions and permitted sources, retaining the minimum on a transfer, the fund trust's exemption and its exceptions, doubled off-market inclusions, pledges and amendments, the post-death deduction's exceptions, direct transfers to pension plans and ALDAs, and credited deposit interest (146.3(2) to (4), (6.4), (7), (9) to (12), (14.1), (14.2), (15)).

FHSA administration (`FhsaAdministration`, R691): the arrangement's conditions, the trust's tax and the issuer's limited liability, split transfers, pledges, successor holders and death distributions, and when an FHSA ceases (146.6(2) to (4), (8) to (18)).

TFSA remnants (`TfsaCessation`, R692): the holder's joint liability and the issuer's cap for business tax, annuity contracts and deposits that cease to be TFSAs, and the exclusivity rule (146.2(6.1), (10) to (13)).

RPP annuity contracts (`RppAnnuityContracts`, R693): buying an annuity with pension benefits, material amendments and substitutions, and breakdown and commutation transfers (147.4(1) to (5)).

The remaining DPSP rules (`DpspRemnants`, R694): the definitions, the registration date, the employer's deduction limits, connected beneficiaries, elected shares, appropriations, revocation and off-market trades (147(1), (1.1), (5) to (7), (9), (9.1), (10.3) to (10.5), (13) to (18)).

RPP registration and revocation (`RppRegistration`, R695): registration conditions and effective dates, interim status pending a decision, amendments, resident administrators, the notices of intent and revocation, and the plan as registered (147.1(2) to (6), (11) to (17)).

Eligible funeral arrangements (`FuneralArrangements`, R696): the definition and contribution limits, the exemption for growth and services, refunds and transfers (148.1).

Gift receipts, ordering and the 2025 extension (`GiftReceipts`, R697): receipts and certificates, oldest-first carryforward, reassessment for returned gifts, and gifts made before March 2025 claimed for 2024 (118.1(2), (2.1), (28), (29)).

Tuition minimum and ancillary fees (`TuitionFees`, R698): the $100 minimum per institution, deemed residents studying abroad, and ancillary and examination fees with the $250 cap (118.5(1.1) to (4)).

Trust interpretation rules (`TrustInterpretation`, R699): what is not a contribution to a testamentary trust, trust income for the spousal trust tests, what is not a use of a spousal trust, and the start date for sections 63 and 64 (108(1.1), (3), (4), (4.1)).

GST credit administration (`GstCreditAdministration`, R700): who is excluded for a month, the notice of changes, non-residents' income, and income in a bankruptcy year for the GST credit and the Canada training credit (122.5(2), (6.1), (6.2), (7); 122.91(3)).

Canada workers benefit special rules and advances (`CwbAdvances`, R701): the exempt income election, parents on social assistance, shared dependants, bankruptcy and death, and the July, October and January advances (122.7(1.1), (1.2), (10) to (12); 122.72).

## Still to encode

| Area | Provisions |
|---|---|
| Registered plan taxes | over-contributions and non-qualified investments of RRSPs, RRIFs, DPSPs and RESPs (204.1 to 204.7, 207.1 to 207.4); the Part XI.01 rules on advantages and prohibited investments (207.01(2) to (13)); RCA remnants (207.6(2) to (6), 207.71); prohibited investments of PRPPs and RPPs (207.9) |
| Benefits and credits | Canada child benefit special rules (122.61(1.2), (3), (3.1), (4), (6), (6.1), (7), 122.62, 122.63) |

Section 58 (annuity contracts made before June 25, 1940) is obsolete and is left out, as are the late designations for trusts' 1994 capital gains elections (104(21.01) to (21.03)), whose filing deadlines have long passed. So are the transitional rules for RDSP rollovers on deaths from 2008 to 2010 (60.02(3) to (6)) and the RRIF and variable benefit recontribution deductions for 2008 and 2015 (60.021, 60.022). The exempt capital gains balance exists only for years ending before 2005, so 39.1(2) and (7) are spent too.
