# Worked Example — §3 Design & Conversational UX (ClearBank Support Assistant)

> **Purpose:** Shows how every `§2` tool and guardrail maps 1:1 to a concrete, low-friction mobile UX component—including a real `§3.6` pushback loop to `§2`.

---

## 3. Design & Conversational UX

### 3.1 Interaction Surface & Entry Points
- **Primary Surface:** Full-screen chat inside the ClearBank iOS/Android app (reachable via Support tab or **"Get Help"** button on any transaction detail screen).
- **Entry Points:** Contextual entry from a transaction pre-attaches `transaction_id` silently; blank Support tab opens with 3 tappable starter chips (*"Explain a charge"*, *"Freeze my card"*, *"Request a fee waiver"*).
- **Voice & Formatting:** Calm, reassuring plain English; no emojis; currency always formatted as `USD 35.00`; exact status pills on every action card.

### 3.2 Conversational & State Flow Diagram
```mermaid
flowchart TD
    E["Tap 'Get Help' on Transaction"] --> S["Live Progress Pill: 'Checking transaction & eligibility...'"]
    S -->|"Ambiguous Fee / Card"| Q["Choice Chips: Select Transaction (Recommended + Other)"]
    S -->|"Eligible Waiver (Tier 2)"| C["Editable Waiver Card (Edit Reason / Confirm / Cancel)"]
    S -->|"Dispute > USD 250 (Tier 3)"| H["Dispute Summary + FaceID / OTP Sheet"]
    C -->|"Confirm"| R["Result Card: Badge 'Submitted (1–2 Business Days)' + Ref ID"]
    H -->|"Verified"| R
    C -->|"Cancel"| CAN["Collapsed 'Request Cancelled' Pill -> Chat Continues"]
```

### 3.3 Core UI Component Inventory (Mapped to `§2` Tools)
| Component | Triggered By (`§2` Tool) | Key Elements & Inline Controls | Empty / Error / Rejected State |
| :--- | :--- | :--- | :--- |
| **Grouped Progress Pill** | `get_recent_transactions` + `check_waiver_eligibility` | Collapses parallel reads into one animated pill: *"Reviewing your recent activity..."* | Shows *"Couldn't load transactions — Retry or Chat with a Specialist"* |
| **Transaction Choice Chips** | `ask_user_question` | Shows merchant, date, and amount for up to 3 matching items + *"Different charge"* | Allows customer to type date/merchant in plain text |
| **Editable Dispute / Waiver Card** | `submit_fee_waiver`, `file_transaction_dispute` | Read-only transaction summary + inline dropdown for reason code & editable notes (`updatedInput`), **Submit** / **Cancel** | Shows *"Cancelled"* pill; optional *"Tell us what to change"* quick reply |
| **Step-Up Auth Sheet** | Tier 3 `safetyCheck` (dispute > USD 250) | Clear summary + native FaceID / TouchID or SMS OTP prompt | Hard stop on failed auth; offers human callback |
| **Action Receipt Card** | Completed Tier 2/3 tool | Reference number, timestamp, exact badge (**Submitted — Pending Review** or **Card Frozen**) | Never shows green "Refunded" until core ledger settles |

### 3.4 Latency, Streaming & Interruption UX
- **Streaming:** Stream explanatory prose immediately while parallel read tools show a single compact progress pill above the message.
- **Mid-Flight Interrupts:**
  - *Cancelable reads (`get_recent_transactions`):* Immediately cancel spinner if customer sends a correction (*"Actually check my savings card"*).
  - *Blocking writes (`submit_fee_waiver`):* Disable duplicate taps and show *"Submitting your request..."* while queueing any follow-up message so no double-submission occurs.

### 3.5 Trust, Transparency & Memory Controls
- **Faithful Status Language:** Badges strictly distinguish **Submitted**, **In Review**, and **Completed**.
- **Human Escape Hatch:** Persistent **"Talk to a Specialist"** button in the chat header (passes full structured transcript summary on tap).
- **Memory Management UI:** N/A for v1 (cross-session memory disabled in `§2.6`).

### 3.6 UX Feedback / Adjustments to `§2`
- **Adjustment Recommended & Approved:** Downgrade `freeze_debit_card` from a multi-field approval form to a **1-tap Confirm Card** paired with an instant **"Unfreeze Card"** undo button in the receipt card—since temporary freezes are immediately reversible and panicked customers need speed. (`§2.5` updated to reflect 1-tap confirm.)

---

## Quality Calibration (Good vs. Bad)

- **Bad UX Spec:** *"Show a clean chat interface with nice cards for actions and loading spinners."* (Unbuildable by design/engineering.)
- **Good UX Spec:** Maps every `§2` tool to exact card fields, specifies which fields are inline-editable (`updatedInput`), defines exact status badge wording, and handles mid-flight interrupts.
