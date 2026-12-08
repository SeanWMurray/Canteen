# Business coverage pass: provisions left unencoded

A section-by-section pass over the *Income Tax Act* (consolidated to 2026-10-29) looked for business provisions (sole
proprietors, partnerships and corporations) that no module covers. It started from every subsection cited in the
statute files and module headers, with ranges expanded, and compared them against the Act. Each remaining subsection
was then read. A second pass read every module header's list of what it leaves out, because a subsection can be cited
while some of its paragraphs are not encoded. The gaps the two passes found are encoded in R449 to R462, and the stale
"not encoded" notes were corrected. What follows is what the passes left out, and why.

## Obsolete or transitional

| Provision | Reason |
|---|---|
| 12.5 | 2006 insurer reserve transition, fully amortized |
| 18(3.4) to (3.7) | Soft costs before 1992, construction begun in 1981 |
| 40(3.16) | 1994 and 1995 grandfathering for the negative-ACB rule |
| 47.1(26.1) to (28) | Indexed security investment plans ended before 1986 |
| 83(5) to (7), 84.2 | Tax-deferred preferred series and paid-up capital from before 1977 |
| 87(2.3) | The 2001 Desjardins credit union amalgamation |
| 125.3 | Part I.3 credits for years ending before 1992 |
| 134.1, 134.2, 212(9) | Non-resident-owned investment corporations (abolished) |
| 140(2), 138(11.2), 142.6(4) to (10) | Life insurers' property bought before 1969; insurer and financial institution transitions of 1988 and 1994 |
| 157.1 | Instalment deferral for January to March 2002 |
| 212(6) to (8) | Provincial bonds issued before December 21, 1960 |
| 213 | Foreign business corporations under the pre-1972 Act |
| 249.1(9.1) to (11) | The 2011 partnership fiscal period alignment |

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
| 212(11), 212(18) | Trust distributions to non-residents; securities dealers' information returns |

## Definitional cross-references only

12.7(1), 85(1.4), 87(1.5), 87(2.01), 95(1.1), 95(4.1), 127.1(2.1) (encoded with R456), 138(14).

## Business, but trivial and not encoded

- 212(16) makes the railway rolling stock exemption reciprocal.
- 82(1.1) excludes dividend rental arrangement dividends from the gross-up for shares acquired before May 1989. The
  arrangement itself is in `S112/DividendDeductionDenial`.
- 111(7.4) gives employee life and health trusts their loss carryover. The trusts themselves are in
  `S144_1/EmployeeHealthTrusts`.
- 66(5) excludes dealers in resource rights from the resource deductions, and 66(2) covers salt and potash
  exploration before May 7, 1974.

## Left out by module headers, still open

These are named in the "not encoded" lists of existing modules and were judged peripheral or mainly personal:

- 7(1)(b) to (e) and 7(1.4): employee stock option dispositions and exchanges.
- 185.1(4): the 30-month window for a 185.1(2) election when every shareholder is tax-exempt.
- 216 elections by corporations, which also bring in the 219 branch tax.
- 18(9)(c): prepaid expenditures under the repealed section 37.1.
- 82(1)(a)(ii), (a.1)(ii) and (e): securities lending adjustments to the gross-up.
- 88(2)(a)(i.1), (ii), 131(1) and 133(7.1): capital gains dividend accounts on a Canadian winding-up.
- Losses of years ending before 2006.
