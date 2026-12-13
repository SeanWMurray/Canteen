# Memo: John Smith's estate freeze in favour of a family trust

> Generated from the Lean sources by `scripts/blueprint.sh`. Do not edit by hand.

**Issue.** John Smith owns Smith Manufacturing Ltd. (worth $5,000,000; his shares cost $100). He exchanges his common shares for $5,000,000 of preferred shares under section 86, and a new family trust for his spouse and children subscribes $100 for new common shares. What does it cost now, each year, and when Opco is sold ten years on for $8,700,000?

**Conclusion.** Nothing now: 86(1) carries John's $100 cost over and the price adjustment clause keeps 86(2) out (A1, A2). Nothing each year while Opco is a small business corporation (A3), and 75(2) does not apply because the trust used borrowed money (A4). On the sale, the trust's $3,699,900 gain flows out to Mary, Emma and Liam under 104(21) and (21.2); each shelters it with the capital gains exemption and pays only $37,614.72 of minimum tax. **The family's federal tax falls from $1,562,283.77 to $916,627.93, a saving of $645,655.84** (K).

Every number in this memo is computed and proved in Lean from the encoded Act; the one judgment call is J-SBC. Federal tax only, at 2026 rates and amounts. This is a constructed example, not advice on a real transaction.

**Status of the 34 statements:** 19 proven, 9 encoded, 5 fact, 1 judgment call.

## Dependency graph

```mermaid
graph TD
  n0["L1 · Share exchanges"]:::encoded
  n1["L2 · Corporate attribution"]:::encoded
  n2["L3 · Reversionary trusts"]:::encoded
  n3["L4 · The 21-year rule"]:::encoded
  n4["L5 · Trust income paid out"]:::encoded
  n5["L6 · Gains that keep the exemption"]:::proven
  n6["L7 · The capital gains exemption"]:::encoded
  n7["L8 · Tax on split income"]:::encoded
  n8["L9 · Federal tax and the minimum tax"]:::encoded
  n9["L10 · Death"]:::encoded
  n10["F1 · Before"]:::fact
  n11["F2 · Step 1: the trust"]:::fact
  n12["F3 · Step 2: the exchange"]:::fact
  n13["F4 · Step 3: the subscription"]:::fact
  n14["F5 · Ten years on: the sale"]:::fact
  n15["J-SBC · Opco is a small business corporation"]:::judgment
  n16["A1 · No gain on the exchange"]:::proven
  n17["A2 · No benefit"]:::proven
  n18["A3 · No corporate attribution"]:::proven
  n19["A4 · No reversionary trust"]:::proven
  n20["A5 · The trust's 21-year date"]:::proven
  n21["S1 · The trust's gain"]:::proven
  n22["S2 · Paid out, the trust owes nothing"]:::proven
  n23["S3 · Each keeps the exemption"]:::proven
  n24["S4 · Each beneficiary: $37,614.72"]:::proven
  n25["S5 · No tax on split income"]:::proven
  n26["S6 · John, with no freeze: $1,562,283.77"]:::proven
  n27["S7 · John, frozen: $803,783.77"]:::proven
  n28["K · $645,655.84 saved"]:::proven
  n29["W1 · No price adjustment clause"]:::proven
  n30["W2 · Opco is not a small business corporation"]:::proven
  n31["W3 · John funds the trust"]:::proven
  n32["W4 · A sale to family while Liam is a minor"]:::proven
  n33["W5 · If John died instead"]:::proven
  n6 --> n8
  n7 --> n8
  n10 --> n12
  n10 --> n16
  n12 --> n16
  n0 --> n16
  n12 --> n17
  n0 --> n17
  n12 --> n18
  n13 --> n18
  n15 --> n18
  n1 --> n18
  n11 --> n19
  n13 --> n19
  n2 --> n19
  n11 --> n20
  n3 --> n20
  n12 --> n21
  n13 --> n21
  n14 --> n21
  n15 --> n21
  n6 --> n21
  n21 --> n22
  n4 --> n22
  n21 --> n23
  n22 --> n23
  n5 --> n23
  n23 --> n24
  n6 --> n24
  n7 --> n24
  n8 --> n24
  n23 --> n25
  n7 --> n25
  n10 --> n26
  n14 --> n26
  n15 --> n26
  n6 --> n26
  n7 --> n26
  n8 --> n26
  n16 --> n27
  n14 --> n27
  n15 --> n27
  n6 --> n27
  n7 --> n27
  n8 --> n27
  n16 --> n28
  n17 --> n28
  n18 --> n28
  n19 --> n28
  n24 --> n28
  n25 --> n28
  n26 --> n28
  n27 --> n28
  n12 --> n29
  n0 --> n29
  n12 --> n30
  n13 --> n30
  n15 --> n30
  n1 --> n30
  n11 --> n31
  n12 --> n31
  n13 --> n31
  n14 --> n31
  n2 --> n31
  n23 --> n32
  n7 --> n32
  n10 --> n33
  n14 --> n33
  n16 --> n33
  n9 --> n33
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
  classDef unproven fill:#ffcdd2,stroke:#c62828,color:#b71c1c
```

Green: proven in Lean. Blue: encoded (definitions). Grey: facts. Orange: judgment calls. Dashed red: not yet formalized. An arrow points from a statement to the statements that use it.

### What the Lean proofs use

The same statements, with the dependencies Lean finds in the proofs themselves (solid) and those stated only in the memo's reasoning (dotted). Every dependency a proof has is also stated in the memo: `Blueprint.check` refuses a memo that hides one.

```mermaid
graph TD
  n0["L1"]:::encoded
  n1["L2"]:::encoded
  n2["L3"]:::encoded
  n3["L4"]:::encoded
  n4["L5"]:::encoded
  n5["L6"]:::proven
  n6["L7"]:::encoded
  n7["L8"]:::encoded
  n8["L9"]:::encoded
  n9["L10"]:::encoded
  n10["F1"]:::fact
  n11["F2"]:::fact
  n12["F3"]:::fact
  n13["F4"]:::fact
  n14["F5"]:::fact
  n15["J-SBC"]:::judgment
  n16["A1"]:::proven
  n17["A2"]:::proven
  n18["A3"]:::proven
  n19["A4"]:::proven
  n20["A5"]:::proven
  n21["S1"]:::proven
  n22["S2"]:::proven
  n23["S3"]:::proven
  n24["S4"]:::proven
  n25["S5"]:::proven
  n26["S6"]:::proven
  n27["S7"]:::proven
  n28["K"]:::proven
  n29["W1"]:::proven
  n30["W2"]:::proven
  n31["W3"]:::proven
  n32["W4"]:::proven
  n33["W5"]:::proven
  n7 --> n8
  n6 --> n8
  n10 --> n12
  n12 --> n16
  n0 --> n16
  n10 -.-> n16
  n12 --> n17
  n0 --> n17
  n12 --> n18
  n15 --> n18
  n1 --> n18
  n13 -.-> n18
  n2 --> n19
  n13 --> n19
  n11 -.-> n19
  n3 --> n20
  n11 --> n20
  n14 --> n21
  n13 --> n21
  n15 --> n21
  n6 --> n21
  n12 --> n21
  n21 --> n22
  n14 --> n22
  n13 --> n22
  n15 --> n22
  n4 --> n22
  n6 --> n22
  n12 --> n22
  n22 --> n23
  n21 --> n23
  n14 --> n23
  n13 --> n23
  n15 --> n23
  n5 --> n23
  n4 --> n23
  n6 --> n23
  n12 --> n23
  n8 --> n24
  n14 --> n24
  n13 --> n24
  n23 --> n24
  n5 --> n24
  n7 --> n24
  n6 --> n24
  n4 --> n24
  n12 --> n24
  n7 --> n25
  n23 -.-> n25
  n8 --> n26
  n10 --> n26
  n14 --> n26
  n7 --> n26
  n6 --> n26
  n15 -.-> n26
  n8 --> n27
  n12 --> n27
  n16 --> n27
  n0 --> n27
  n7 --> n27
  n6 --> n27
  n14 -.-> n27
  n15 -.-> n27
  n8 --> n28
  n12 --> n28
  n10 --> n28
  n14 --> n28
  n13 --> n28
  n5 --> n28
  n0 --> n28
  n24 --> n28
  n7 --> n28
  n26 --> n28
  n27 --> n28
  n6 --> n28
  n4 --> n28
  n16 -.-> n28
  n17 -.-> n28
  n18 -.-> n28
  n19 -.-> n28
  n25 -.-> n28
  n12 --> n29
  n0 --> n29
  n12 --> n30
  n1 --> n30
  n15 --> n30
  n13 -.-> n30
  n14 --> n31
  n2 --> n31
  n13 --> n31
  n12 --> n31
  n11 -.-> n31
  n7 --> n32
  n23 -.-> n32
  n12 --> n33
  n16 --> n33
  n10 --> n33
  n14 --> n33
  n9 --> n33
  n0 --> n33
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

## The argument, step by step

Each step's statements, with what they use: solid where the Lean proof itself uses it, dotted where only the memo's reasoning does. Only the nearest inputs are drawn: an input that another input already rests on is left out.

### Step 1: the trust is settled

Settling the trust (F2) starts its 21-year clock under 104(4): the first deemed disposition is June 29, 2047 (A5).

```mermaid
graph LR
  n3["<b>L4</b> · The 21-year rule<br/>ITA 104(4)"]:::encoded
  n11["<b>F2</b> · Step 1: the trust"]:::fact
  n20["<b>A5</b> · The trust's 21-year date<br/>ITA 104(4)"]:::proven
  n3 --> n20
  n11 --> n20
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### Step 2: the section 86 exchange

John's $100 cost and $5,000,000 value (F1) go into the exchange (F3); 86(1) carries the cost over to the preferred shares (A1) and 86(2) finds no benefit (A2).

```mermaid
graph LR
  n0["<b>L1</b> · Share exchanges<br/>ITA 86(1), (2), (2.1)"]:::encoded
  n12["<b>F3</b> · Step 2: the exchange"]:::fact
  n16["<b>A1</b> · No gain on the exchange<br/>ITA 86(1), (2.1)"]:::proven
  n17["<b>A2</b> · No benefit<br/>ITA 86(2)"]:::proven
  n12 --> n16
  n0 --> n16
  n12 --> n17
  n0 --> n17
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### Step 3: the trust subscribes for new common shares

The trust (F2) subscribes with borrowed money (F4) after the exchange (F3): no corporate attribution while Opco is a small business corporation (A3), and no reversionary trust (A4).

```mermaid
graph LR
  n1["<b>L2</b> · Corporate attribution<br/>ITA 74.4(2)"]:::encoded
  n2["<b>L3</b> · Reversionary trusts<br/>ITA 75(2)"]:::encoded
  n11["<b>F2</b> · Step 1: the trust"]:::fact
  n12["<b>F3</b> · Step 2: the exchange"]:::fact
  n13["<b>F4</b> · Step 3: the subscription"]:::fact
  n15["<b>J-SBC</b> · Opco is a small business corporation"]:::judgment
  n18["<b>A3</b> · No corporate attribution<br/>ITA 74.4(2)(c)"]:::proven
  n19["<b>A4</b> · No reversionary trust<br/>ITA 75(2)"]:::proven
  n12 --> n18
  n15 --> n18
  n1 --> n18
  n13 -.-> n18
  n2 --> n19
  n13 --> n19
  n11 -.-> n19
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### Ten years on: the trust's gain flows out

The buyer's price (F5) less the frozen value (F3) and the subscription (F4) is the trust's gain (S1); paid out (S2), it keeps the exemption in each beneficiary's hands (S3), leaving only minimum tax (S4) and no split income (S5).

```mermaid
graph LR
  n4["<b>L5</b> · Trust income paid out<br/>ITA 104(6)(b), (13), (21)"]:::encoded
  n5["<b>L6</b> · Gains that keep the exemption<br/>ITA 104(21.2)"]:::proven
  n6["<b>L7</b> · The capital gains exemption<br/>ITA 110.6(1), (2.1)"]:::encoded
  n7["<b>L8</b> · Tax on split income<br/>ITA 120.4"]:::encoded
  n8["<b>L9</b> · Federal tax and the minimum tax<br/>ITA 117(2), 118(1), 127.5 to 127.531"]:::encoded
  n12["<b>F3</b> · Step 2: the exchange"]:::fact
  n13["<b>F4</b> · Step 3: the subscription"]:::fact
  n14["<b>F5</b> · Ten years on: the sale"]:::fact
  n15["<b>J-SBC</b> · Opco is a small business corporation"]:::judgment
  n21["<b>S1</b> · The trust's gain<br/>ITA 110.6(1)"]:::proven
  n22["<b>S2</b> · Paid out, the trust owes nothing<br/>ITA 104(6)(b), (13), (21)"]:::proven
  n23["<b>S3</b> · Each keeps the exemption<br/>ITA 104(21.2)"]:::proven
  n24["<b>S4</b> · Each beneficiary: $37,614.72<br/>ITA 110.6(2.1); 127.5"]:::proven
  n25["<b>S5</b> · No tax on split income<br/>ITA 120.4(1) #quot;excluded amount#quot;"]:::proven
  n14 --> n21
  n13 --> n21
  n15 --> n21
  n6 --> n21
  n12 --> n21
  n21 --> n22
  n4 --> n22
  n22 --> n23
  n5 --> n23
  n8 --> n24
  n23 --> n24
  n7 --> n25
  n23 -.-> n25
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### Ten years on: John's tax, with and without the freeze

Without the freeze John sells the common shares at his $100 cost (F1, S6). With it, he sells the preferred shares at their frozen value with the $100 cost the exchange gave them: the proof of S7 uses A1.

```mermaid
graph LR
  n8["<b>L9</b> · Federal tax and the minimum tax<br/>ITA 117(2), 118(1), 127.5 to 127.531"]:::encoded
  n10["<b>F1</b> · Before"]:::fact
  n14["<b>F5</b> · Ten years on: the sale"]:::fact
  n15["<b>J-SBC</b> · Opco is a small business corporation"]:::judgment
  n16["<b>A1</b> · No gain on the exchange<br/>ITA 86(1), (2.1)"]:::proven
  n26["<b>S6</b> · John, with no freeze: $1,562,283.77<br/>ITA 110.6(2.1); 127.5"]:::proven
  n27["<b>S7</b> · John, frozen: $803,783.77<br/>ITA 110.6(2.1); 127.5"]:::proven
  n8 --> n26
  n10 --> n26
  n14 --> n26
  n15 -.-> n26
  n8 --> n27
  n16 --> n27
  n14 -.-> n27
  n15 -.-> n27
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### The saving

K is proved from the three tax computations (S4, S6, S7); the freeze's other steps (A2 to A4, S5) are why nothing else is payable.

```mermaid
graph LR
  n17["<b>A2</b> · No benefit<br/>ITA 86(2)"]:::proven
  n18["<b>A3</b> · No corporate attribution<br/>ITA 74.4(2)(c)"]:::proven
  n19["<b>A4</b> · No reversionary trust<br/>ITA 75(2)"]:::proven
  n24["<b>S4</b> · Each beneficiary: $37,614.72<br/>ITA 110.6(2.1); 127.5"]:::proven
  n25["<b>S5</b> · No tax on split income<br/>ITA 120.4(1) #quot;excluded amount#quot;"]:::proven
  n26["<b>S6</b> · John, with no freeze: $1,562,283.77<br/>ITA 110.6(2.1); 127.5"]:::proven
  n27["<b>S7</b> · John, frozen: $803,783.77<br/>ITA 110.6(2.1); 127.5"]:::proven
  n28["<b>K</b> · $645,655.84 saved"]:::proven
  n24 --> n28
  n26 --> n28
  n27 --> n28
  n17 -.-> n28
  n18 -.-> n28
  n19 -.-> n28
  n25 -.-> n28
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### What could go wrong: the exchange and the attribution rules

Each what-if changes one fact and re-runs the same rules.

```mermaid
graph LR
  n0["<b>L1</b> · Share exchanges<br/>ITA 86(1), (2), (2.1)"]:::encoded
  n1["<b>L2</b> · Corporate attribution<br/>ITA 74.4(2)"]:::encoded
  n12["<b>F3</b> · Step 2: the exchange"]:::fact
  n13["<b>F4</b> · Step 3: the subscription"]:::fact
  n15["<b>J-SBC</b> · Opco is a small business corporation"]:::judgment
  n29["<b>W1</b> · No price adjustment clause<br/>ITA 86(2)"]:::proven
  n30["<b>W2</b> · Opco is not a small business corporation<br/>ITA 74.4(2)"]:::proven
  n12 --> n29
  n0 --> n29
  n12 --> n30
  n1 --> n30
  n15 --> n30
  n13 -.-> n30
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### What could go wrong: the trust, split income and death

Each what-if changes one fact and re-runs the same rules.

```mermaid
graph LR
  n2["<b>L3</b> · Reversionary trusts<br/>ITA 75(2)"]:::encoded
  n7["<b>L8</b> · Tax on split income<br/>ITA 120.4"]:::encoded
  n9["<b>L10</b> · Death<br/>ITA 70(5)"]:::encoded
  n11["<b>F2</b> · Step 1: the trust"]:::fact
  n12["<b>F3</b> · Step 2: the exchange"]:::fact
  n13["<b>F4</b> · Step 3: the subscription"]:::fact
  n14["<b>F5</b> · Ten years on: the sale"]:::fact
  n16["<b>A1</b> · No gain on the exchange<br/>ITA 86(1), (2.1)"]:::proven
  n23["<b>S3</b> · Each keeps the exemption<br/>ITA 104(21.2)"]:::proven
  n31["<b>W3</b> · John funds the trust<br/>ITA 75(2)"]:::proven
  n32["<b>W4</b> · A sale to family while Liam is a minor<br/>ITA 120.4(4)"]:::proven
  n33["<b>W5</b> · If John died instead<br/>ITA 70(5)"]:::proven
  n14 --> n31
  n2 --> n31
  n13 --> n31
  n12 --> n31
  n11 -.-> n31
  n7 --> n32
  n23 -.-> n32
  n16 --> n33
  n14 --> n33
  n9 --> n33
  classDef proven fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef encoded fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef notFormalized fill:#ffffff,stroke:#c62828,color:#b71c1c,stroke-dasharray:5 5
```

### Before the freeze

```mermaid
flowchart TD
  J["<b>John Smith</b><br/>100 common shares<br/>cost $100 · worth $5,000,000"]:::person
  O["<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC<br/>worth $5,000,000"]:::corp
  M["Mary<br/>spouse"]:::other
  E["Emma<br/>19"]:::other
  L["Liam<br/>15"]:::other
  J -->|"100% of the common shares: all the value and all the growth"| O
  J ~~~ M
  M ~~~ E
  E ~~~ L
  classDef person fill:#eeeeee,stroke:#616161,color:#212121
  classDef corp fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef trust fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef other fill:#ffffff,stroke:#9e9e9e,color:#616161,stroke-dasharray:4 4

```

### After the freeze

```mermaid
flowchart TD
  G["Margaret Smith<br/>settlor"]:::other
  K["Bank"]:::other
  J["<b>John Smith</b><br/>5,000,000 Class A preferred<br/>fixed at $5,000,000 · voting"]:::person
  T["<b>Smith Family Trust</b><br/>discretionary · trustees John, Mary<br/>and the accountant, by majority"]:::trust
  O["<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC<br/>worth $5,000,000"]:::corp
  M["Mary<br/>spouse"]:::person
  E["Emma<br/>19"]:::person
  L["Liam<br/>15"]:::person
  G -.->|"silver coin"| T
  K -.->|"$100 loan"| T
  J -->|"preferred: frozen at $5,000,000, control"| O
  T -->|"100 new common for $100: all future growth"| O
  T -.->|"beneficiaries"| M
  T -.->|"beneficiaries"| E
  T -.->|"beneficiaries"| L
  classDef person fill:#eeeeee,stroke:#616161,color:#212121
  classDef corp fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef trust fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef other fill:#ffffff,stroke:#9e9e9e,color:#616161,stroke-dasharray:4 4

```

### Ten years on: the sale

```mermaid
flowchart TD
  B["Arm's-length buyer<br/>pays $8,700,000"]:::other
  J["<b>John Smith</b><br/>preferred: $5,000,000<br/>gain $4,999,900"]:::person
  T["<b>Smith Family Trust</b><br/>common: $3,700,000<br/>gain $3,699,900 · tax $0"]:::trust
  M["Mary<br/>$616,650 taxable gain<br/>exempt"]:::person
  E["Emma<br/>$616,650 taxable gain<br/>exempt"]:::person
  L["Liam<br/>$616,650 taxable gain<br/>exempt"]:::person
  B -->|"$5,000,000"| J
  B -->|"$3,700,000"| T
  T -->|"104(21), (21.2)"| M
  T -->|"104(21), (21.2)"| E
  T -->|"104(21), (21.2)"| L
  classDef person fill:#eeeeee,stroke:#616161,color:#212121
  classDef corp fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef trust fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef other fill:#ffffff,stroke:#9e9e9e,color:#616161,stroke-dasharray:4 4

```

### Flowchart: subsection 74.4(2)

```mermaid
flowchart TD
  S(["subsection 74.4(2) · ITA 74.4(2)"]):::start
  C0["<b>main purpose</b> One of the main purposes of the transfer or<br/>loan may reasonably be considered to be to<br/>reduce the individual's income and benefit a<br/>designated person<br/><i>judgment call: judgment calls computed from the facts</i><br/>[ITA 74.4(2) main purpose]"]:::judgment
  C1["<b>(a)</b> A designated person (a spouse or common-law<br/>partner, or a minor child, niece or nephew)<br/>is a specified shareholder of the<br/>corporation<br/>[ITA 74.4(2)(a)]"]:::fact
  C2["<b>(b)</b> The individual was resident in Canada<br/>[ITA 74.4(2)(b)]"]:::fact
  E0["<b>(c)</b> The corporation was a small business<br/>corporation throughout the period<br/><i>judgment call: judgment calls computed from the facts</i><br/>[ITA 74.4(2)(c)]"]:::judgment
  E1["<b>74.5(4)</b> The designated person is the spouse or<br/>common-law partner, living apart throughout<br/>because of a breakdown<br/>[ITA 74.4(2) 74.5(4)]"]:::fact
  Y(["subsection 74.4(2) applies"]):::yes
  N(["subsection 74.4(2) does not apply"]):::no
  S --> C0
  C0 -->|met| C1
  C0 -->|not met| N
  C1 -->|met| C2
  C1 -->|not met| N
  C2 -->|met| E0
  C2 -->|not met| N
  E0 -->|does not apply| E1
  E0 -->|applies| N
  E1 -->|does not apply| Y
  E1 -->|applies| N
  classDef fact fill:#eeeeee,stroke:#616161,color:#212121
  classDef judgment fill:#ffe0b2,stroke:#ef6c00,color:#e65100
  classDef rule fill:#bbdefb,stroke:#1565c0,color:#0d47a1
  classDef yes fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20
  classDef no fill:#ffcdd2,stroke:#c62828,color:#b71c1c
  classDef start fill:#ffffff,stroke:#212121,color:#212121
```

## The law

### L1. Share exchanges

**Status:** encoded · **Citation:** ITA 86(1), (2), (2.1)

In a reorganization of capital, old shares exchanged for new shares go at their cost, and the new shares keep the old paid-up capital; a benefit to a related person is taxed.

**Lean:** [`Canteen.ITA.ShareExchange.applies`](../../Canteen/ITA/S86/ShareExchange.lean#L84), [`Canteen.ITA.ShareExchange.proceeds`](../../Canteen/ITA/S86/ShareExchange.lean#L121), [`Canteen.ITA.ShareExchange.newCost`](../../Canteen/ITA/S86/ShareExchange.lean#L115), [`Canteen.ITA.ShareExchange.excess`](../../Canteen/ITA/S86/ShareExchange.lean#L104)

### L2. Corporate attribution

**Status:** encoded · **Citation:** ITA 74.4(2)

A transfer to a corporation that benefits a spouse or minor child is taxed as prescribed-rate interest each year, unless the corporation is a small business corporation.

**Lean:** [`Canteen.ITA.CorporateAttribution.applies`](../../Canteen/ITA/S74/CorporateAttribution.lean#L96), [`Canteen.ITA.CorporateAttribution.deemedInterest`](../../Canteen/ITA/S74/CorporateAttribution.lean#L126)

### L3. Reversionary trusts

**Status:** encoded · **Citation:** ITA 75(2)

Income and gains on property a person contributes to a trust are taxed to that person if it can revert to them or they decide who gets it.

**Lean:** [`Canteen.ITA.ReversionaryTrust.applies`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L54), [`Canteen.ITA.ReversionaryTrust.toContributor`](../../Canteen/ITA/S75/ReversionaryTrust.lean#L57)

### L4. The 21-year rule

**Status:** encoded · **Citation:** ITA 104(4)

A trust is deemed to sell its capital property every 21 years.

**Lean:** [`Canteen.ITA.TwentyOneYear.dayIn`](../../Canteen/ITA/S104/TwentyOneYear.lean#L41)

### L5. Trust income paid out

**Status:** encoded · **Citation:** ITA 104(6)(b), (13), (21)

A trust deducts what it pays its beneficiaries, who include it, and designated gains keep their character.

**Lean:** [`Canteen.ITA.TrustIncome.deduction`](../../Canteen/ITA/S104/TrustIncome.lean#L81), [`Canteen.ITA.TrustIncome.gainsTo`](../../Canteen/ITA/S104/TrustIncome.lean#L102), [`Canteen.ITA.TrustIncome.tax`](../../Canteen/ITA/S104/TrustIncome.lean#L142)

### L6. Gains that keep the exemption

**Status:** proven · **Citation:** ITA 104(21.2)

A designated gain on qualified small business corporation shares is the beneficiary's own, for 110.6.

**Lean:** [`Canteen.ITA.EligibleGains.sharesGain`](../../Canteen/ITA/S104/EligibleGains.lean#L76), [`Canteen.ITA.EligibleGains.shares_le`](../../Canteen/ITA/S104/EligibleGains.lean#L106)

### L7. The capital gains exemption

**Status:** encoded · **Citation:** ITA 110.6(1), (2.1)

An individual may deduct taxable gains on qualified small business corporation shares, up to the lifetime limit ($1,275,000 of gains in 2026).

**Lean:** [`Canteen.ITA.CapitalGainsDeduction.qualifiedShare`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L97), [`Canteen.ITA.CapitalGainsDeduction.deduction`](../../Canteen/ITA/S110_6/CapitalGainsDeduction.lean#L226)

### L8. Tax on split income

**Status:** encoded · **Citation:** ITA 120.4

Income split to family members is taxed at the top rate, except excluded amounts such as gains on exempt shares sold at arm's length.

**Lean:** [`Canteen.ITA.SplitIncome.splitIncome`](../../Canteen/ITA/S120_4/SplitIncome.lean#L119)

### L9. Federal tax and the minimum tax

**Status:** encoded · **Citation:** ITA 117(2), 118(1), 127.5 to 127.531 · **Uses:** L7, L8

Tax is the greater of regular tax and the minimum tax, which counts gains in full and allows only 7/5 of the capital gains deduction.

**Lean:** [`Canteen.ITA.IndividualYear.federalTax`](../../Canteen/ITA/S3/IndividualYear.lean#L385), [`Canteen.ITA.MinimumTax.taxPayable`](../../Canteen/ITA/S127_5/MinimumTax.lean#L76)

### L10. Death

**Status:** encoded · **Citation:** ITA 70(5)

At death, capital property is deemed sold at its value.

**Lean:** [`Canteen.ITA.Death.disposition`](../../Canteen/ITA/S70/Death.lean#L116)

## Facts

### F1. Before

**Status:** fact

John owns all 100 common shares of Opco, a manufacturing CCPC: cost and paid-up capital $100, worth $5,000,000.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.johnCost`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L62), [`Canteen.Transactions.FamilyTrustFreeze.opcoValue`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L64)

### F2. Step 1: the trust

**Status:** fact

June 29, 2026: John's mother settles the Smith Family Trust for Mary, Emma and Liam. John is not a beneficiary; the trustees decide by majority.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.trustKind`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L105)

### F3. Step 2: the exchange

**Status:** fact · **Uses:** F1

June 30: John exchanges his common shares for 5,000,000 voting preferred shares redeemable at $1, with a price adjustment clause; $100 of stated capital.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.prefs`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L74), [`Canteen.Transactions.FamilyTrustFreeze.exchange`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L78)

**Rests on:** facts F1.

### F4. Step 3: the subscription

**Status:** fact

June 30: the trust borrows $100 from a bank and subscribes for 100 new common shares.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.subscription`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L66), [`Canteen.Transactions.FamilyTrustFreeze.reversion`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L94)

### F5. Ten years on: the sale

**Status:** fact

A buyer pays $8,700,000: $5,000,000 to John, $3,700,000 to the trust, which pays its gain out to Mary, Emma and Liam equally. Compared with John selling everything himself.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.salePrice`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L69)

## Judgment call

### J-SBC. Opco is a small business corporation

**Status:** judgment call

All or substantially all of Opco's assets' value is in its active business in Canada. Risk: low.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.calls`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L50), [`Canteen.Transactions.FamilyTrustFreeze.position`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L54)

## The freeze

### A1. No gain on the exchange

**Status:** proven · **Citation:** ITA 86(1), (2.1) · **Uses:** F1, F3, L1

The preferred shares take over John's $100 cost and $100 of paid-up capital.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.freeze_no_gain`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L181)

**Rests on:** facts F1, F3.

### A2. No benefit

**Status:** proven · **Citation:** ITA 86(2) · **Uses:** F3, L1

With the price adjustment clause, the preferred shares are worth what the common shares were.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.no_benefit`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L186)

**Rests on:** facts F3, F1.

### A3. No corporate attribution

**Status:** proven · **Citation:** ITA 74.4(2)(c) · **Uses:** F3, F4, J-SBC, L2

Opco is a small business corporation, so 74.4(2) deems nothing each year.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.no_attribution`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L195), [`Canteen.Transactions.FamilyTrustFreeze.relies_on_sbc`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L282)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4.

### A4. No reversionary trust

**Status:** proven · **Citation:** ITA 75(2) · **Uses:** F2, F4, L3

The trust's shares were bought with borrowed money; John cannot get them back or decide alone.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.no_reversion`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L201)

**Rests on:** facts F2, F4.

### A5. The trust's 21-year date

**Status:** proven · **Citation:** ITA 104(4) · **Uses:** F2, L4

June 29, 2047: the trust must distribute or sell before then.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.twenty_one_years`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L212)

**Rests on:** facts F2.

## Ten years on

### S1. The trust's gain

**Status:** proven · **Citation:** ITA 110.6(1) · **Uses:** F3, F4, F5, J-SBC, L7

$3,699,900, a $1,849,950 taxable gain, on qualified small business corporation shares.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.trust_gain`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L218)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### S2. Paid out, the trust owes nothing

**Status:** proven · **Citation:** ITA 104(6)(b), (13), (21) · **Uses:** S1, L5

$616,650 to each beneficiary; kept, it would cost the trust $610,483.50.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.trust_pays_nothing`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L223)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### S3. Each keeps the exemption

**Status:** proven · **Citation:** ITA 104(21.2) · **Uses:** S1, S2, L6

Each beneficiary's $616,650 is a gain on qualified small business corporation shares.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.eligible_each`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L230)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### S4. Each beneficiary: $37,614.72

**Status:** proven · **Citation:** ITA 110.6(2.1); 127.5 · **Uses:** S3, L7, L8, L9

The exemption covers the gain, so no regular tax; the minimum tax is $37,614.72, recoverable later.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.beneficiary_tax`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L235)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### S5. No tax on split income

**Status:** proven · **Citation:** ITA 120.4(1) "excluded amount" · **Uses:** S3, L8

A gain on exempt shares sold at arm's length is an excluded amount.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.no_tosi`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L242)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### S6. John, with no freeze: $1,562,283.77

**Status:** proven · **Citation:** ITA 110.6(2.1); 127.5 · **Uses:** F1, F5, J-SBC, L7, L8, L9

An $8,699,900 gain, one exemption, and the minimum tax governs.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.john_alone`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L249)

**Rests on:** judgment calls J-SBC; facts F1, F5.

### S7. John, frozen: $803,783.77

**Status:** proven · **Citation:** ITA 110.6(2.1); 127.5 · **Uses:** A1, F5, J-SBC, L7, L8, L9

His gain is capped at $4,999,900.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.john_frozen`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L255)

**Rests on:** judgment calls J-SBC; facts F1, F3, F5.

## Conclusion

### K. $645,655.84 saved

**Status:** proven · **Uses:** A1, A2, A3, A4, S4, S5, S6, S7

The freeze costs nothing now or each year, and on the sale the family's federal tax falls from $1,562,283.77 to $916,627.93.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.family_saving`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L262), [`Canteen.Transactions.FamilyTrustFreeze.regular_saving`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L268)

**Rests on:** judgment calls J-SBC; facts F1, F3, F4, F2, F5.

## What could go wrong

### W1. No price adjustment clause

**Status:** proven · **Citation:** ITA 86(2) · **Uses:** F3, L1

If the preferred shares were worth only $4,500,000, John would have a $499,900 gain now and preferred shares costing nil.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.benefit_without_clause`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L189)

**Rests on:** facts F3, F1.

### W2. Opco is not a small business corporation

**Status:** proven · **Citation:** ITA 74.4(2) · **Uses:** F3, F4, J-SBC, L2

John would be deemed to receive $150,000 of interest every year.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.attribution_if_not_sbc`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L198)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4.

### W3. John funds the trust

**Status:** proven · **Citation:** ITA 75(2) · **Uses:** F2, F3, F4, F5, L3

Had John given the $100 and been sole trustee, the whole $1,849,950 taxable gain would be his.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.reversion_if_john_funded`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L207)

**Rests on:** facts F2, F3, F1, F4, F5.

### W4. A sale to family while Liam is a minor

**Status:** proven · **Citation:** ITA 120.4(4) · **Uses:** S3, L8

His whole $616,650 would be split income, taxed at the top rate.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.tosi_if_minor_related`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L245)

**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.

### W5. If John died instead

**Status:** proven · **Citation:** ITA 70(5) · **Uses:** F1, F5, A1, L10

His deemed gain would be $4,999,900 rather than $8,699,900: the growth is the trust's.

**Lean:** [`Canteen.Transactions.FamilyTrustFreeze.death_capped`](../../Canteen/Transactions/FamilyTrustFreeze.lean#L275)

**Rests on:** facts F1, F5, F3.

## Appendix: the argument as Lean renders it

### Subsection 86(1)

```
1. The shares were disposed of in the course of a reorganization of the capital of the corporation. [ITA 86(1) reorganization]
2. They were capital property, all the shares of their class the taxpayer owned. [ITA 86(1) old shares]
3. Property receivable for them includes other shares of the corporation. [ITA 86(1) new shares]
4. Subsection 85(1) or (2) does not apply. [ITA 86(3)]
5. Therefore subsection 86(1) applies. [ITA 86(1)]
6. The new shares cost the old shares' adjusted cost base of $100.00 less the boot of $0.00: $100.00. [ITA 86(1)(a), (b)]
7. So the proceeds for the old shares are $100.00. [ITA 86(1)(c)]
Relies on no judgment calls.
```

### Subsection 104(21.2), for Emma

```
1. A = lesser of $1,849,950.00 designated under 104(21) (net of 104(13.2)) and $1,849,950.00 of eligible taxable capital gains = $1,849,950.00; B for Emma = $616,650.00 of D = $1,849,950.00. [ITA 104(21.2)(b)(ii)]
2. Emma is deemed to have a taxable capital gain of $616,650.00 from qualified small business corporation shares and $0.00 from qualified farm or fishing property, for 110.6. [ITA 104(21.2)(b)(ii)(A), (B)]
Relies on no judgment calls.
```

### Subsection 74.4(2), if Opco is not a small business corporation

```
1. One of the main purposes of the transfer or loan may reasonably be considered to be to reduce the individual's income and benefit a designated person. [ITA 74.4(2) main purpose]
2. A designated person (a spouse or common-law partner, or a minor child, niece or nephew) is a specified shareholder of the corporation. [ITA 74.4(2)(a)]
3. The individual was resident in Canada. [ITA 74.4(2)(b)]
4. The corporation was not a small business corporation. [ITA 74.4(2)(c)]
5. The designated person is not a spouse or partner living apart because of a breakdown. [ITA 74.4(2) 74.5(4)]
6. Therefore subsection 74.4(2) applies. [ITA 74.4(2)]
7. Interest at the prescribed rate on $5,000,000.00 for 12 months would be $150,000.00; less interest received of $0.00, dividends included of $0.00, and split income dividends of $0.00, the individual is deemed to receive $150,000.00 of interest. [ITA 74.4(2)(d)–(g)]
Relies on these judgment calls:
- J-SBC: Is all or substantially all of the fair market value of Opco's assets attributable to assets used principally in an active business carried on primarily in Canada, at all relevant times? Assumed: no. Risk: high.
Overall risk: high.
```

