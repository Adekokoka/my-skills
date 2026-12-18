## 3. Design & Conversational UX

### 3.1 Interaction Surface & Entry Points
- **Primary Surface:** [Chat-first mobile / web app / side-panel copilot / inline trigger]
- **Entry Points:** [How users enter + suggested starter prompts / contextual triggers]
- **Voice, Tone & Formatting Rules:** [Tone guidelines, brevity anchors, citation/source formatting, emoji policy]

### 3.2 Conversational & State Flow Diagram
```mermaid
flowchart TD
    E["Entry / Starter Prompt"] --> S["Streaming Response + Live Tool Progress"]
    S -->|"Ambiguity"| Q["Structured Choice Chips (Recommended + Other)"]
    S -->|"Tier 2 Write"| C["Editable Approval Card (Approve / Edit / Reject)"]
    S -->|"Tier 3 SafetyCheck"| H["High-Friction Confirmation + Step-Up Auth"]
    S -->|"Read / Auto-Allow"| R["Rich Result Card + Source Attribution"]
    C -->|"Approved"| R
    H -->|"Verified"| R
    C -->|"Rejected + Optional Reason"| S
    R -->|"Reversible Action"| U["Undo Toast / Action History"]
```
*(Replace diagram nodes with the product's concrete UX flow approved in Phase 2.)*

### 3.3 Core UI Component Inventory (Mapped to `§2` Tools)
| Component | Triggered By (`§2` Tool / State) | Key Elements & Inline Controls | Empty / Error / Rejected State |
| :--- | :--- | :--- | :--- |
| **Live Progress Indicator** | Read / multi-step tools | Present-tense activity label (e.g., *"Checking..."*), grouped parallel reads | Graceful retry / partial-result notice |
| **Clarification Chips** | `ask_user_question` / ambiguous intent | Tappable options, `(Recommended)` first, `"Other"` text fallback | Allows user to override in plain text |
| **Editable Approval Card** | Tier 2 write tools | Clear summary + inline-editable fields (`updatedInput`), **Approve** / **Reject** | Shows `"Cancelled"` + optional reason back to AI |
| **Step-Up Confirmation** | Tier 3 `safetyCheck` tools | Explicit blast-radius warning + biometric/OTP/2FA gate | Hard stop; no silent retry |
| **Rich Result Card** | Key read/write tool outputs | Structured visual summary (distinct from raw LLM text) + exact status badge | Distinguishes *Completed* vs. *Pending* vs. *Failed* |

### 3.4 Latency, Streaming & Interruption UX
- **Streaming Behavior:** [Immediate token streaming vs. skeleton card; how parallel read tools collapse visually]
- **Mid-Flight User Interrupts:**
  - *Cancelable tools (`interruptBehavior: 'cancel'`):* [Immediately stop spinner, discard stale result, process new message]
  - *Blocking tools (`interruptBehavior: 'block'`):* [Show *"Finishing current action..."* and queue the new user message]
- **Async / Background Notifications** *(if proactive triggers exist in `§2`)*: [How completed background tasks notify the user without disrupting active chat]

### 3.5 Trust, Transparency & Memory Controls
- **Faithful Status Language:** [UI badges and copy never claim an action is complete while it is queued/pending]
- **Source & Reasoning Visibility:** [Whether/how users expand underlying data sources or tool summaries]
- **Undo & Recovery:** [Which actions expose an Undo toast or history log]
- **Memory Management UI** *(if persistent memory is enabled in `§2`; otherwise mark N/A)*: [Where users view, edit, or delete saved AI memories + explicit *"Ignore memory for this chat"* option]

### 3.6 UX Feedback / Adjustments to `§2` *(If Any)*
- [List any friction tradeoffs discovered during UX design that require adjusting a `§2` permission tier or tool behavior — or state *"None; aligned with §2."* ]
