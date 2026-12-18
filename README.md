# Managing Freelance Client Expectations, Revisions, and Payment Terms (Quản lý kỳ vọng khách hàng Freelance, số lần sửa và điều khoản thanh toán)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-freelance-client-boundary-system` | **License:** MIT

- **EN:** Establishes airtight freelance client onboarding, scope-of-work boundaries, revision caps, change-order workflows, and milestone payment terms to prevent scope creep and late invoices.
- **VI:** **Quản lý kỳ vọng khách hàng Freelance, số lần sửa và điều khoản thanh toán** - Thiết lập quy trình onboarding khách hàng freelance chặt chẽ, ranh giới phạm vi công việc, giới hạn vòng chỉnh sửa, quy trình phát sinh và thanh toán theo cột mốc để chống trượt phạm vi.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Managing Freelance Client Expectations, Revisions, and Payment Terms** (**Quản lý kỳ vọng khách hàng Freelance, số lần sửa và điều khoản thanh toán**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Onboarding a new freelance, consulting, or agency client with clear expectations from Day 1.
- Handling mid-project scope creep ('Could we also quickly add...?') professionally without burning goodwill.
- Standardizing revision rounds, response SLAs, and kill-fee/late-fee terms in proposals and contracts.
- Following up calmly on overdue invoices.

**Sample Prompts (EN / VI):**
- *"Use `pro-freelance-client-boundary-system` to execute Managing Freelance Client Expectations, Revisions, and Payment Terms for my current project."*
- *"Áp dụng skill `pro-freelance-client-boundary-system` (Quản lý kỳ vọng khách hàng Freelance, số lần sửa và điều khoản thanh toán) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Managing Freelance Client Expectations, Revisions, and Payment Terms."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Clarity Is Kindness: Ambiguous scopes create resentment; explicit deliverables and exclusions protect both sides.
- Say Yes Via Change Orders: Never say 'No, that's out of scope' bluntly - say 'Yes, we can add that as a Phase 2 or Change Order for $X / +Y days'.
- Deposit Before Work Starts: Never begin discovery or production without a signed agreement and upfront deposit.
- Separate Delivery From Admin: Automate invoicing, reminders, and status updates on a predictable cadence.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Service Type & Pricing Model** | Fixed-fee project, monthly retainer, or hourly/day-rate consulting. |
| **Core Deliverables & Timeline** | What is included, target milestones, and expected client feedback turnaround. |
| **Common Friction Points** | Issues experienced previously (endless revisions, weekend pings, late payments, missing client assets). |
| **Payment Schedule Preference** | Preferred split (e.g., 50/50, 40/30/30, or 100% upfront monthly retainer). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Service Type & Pricing Model": "<Fixed-fee project, monthly retainer, or hourly/d>",
  "Core Deliverables & Timeline": "<What is included, target milestones, and expecte>",
  "Common Friction Points": "<Issues experienced previously (endless revisions>",
  "Payment Schedule Preference": "<Preferred split (e.g., 50/50, 40/30/30, or 100% >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Scope, Exclusions, and Revision Caps
  - Write a clear Deliverables table paired with an explicit 'Out of Scope / Not Included' section.
  - Cap revisions (e.g., 2 consolidated rounds of feedback per milestone) and specify what counts as a revision vs. a new direction.

### Step 2: Lock Payment Terms, Late Fees, and Pause Clauses
  - Set milestone triggers tied to calendar dates or delivery (not subjective 'final client perfection' if client stalls).
  - Include a 'Client Delay / Dormancy Clause' pausing timelines if feedback is delayed >7-10 business days.

### Step 3: Build the Day-1 Client Onboarding Packet
  - Create a 1-page Welcome Guide covering communication channels (email/Slack, no random texts), working hours, 24-hour response SLA, and weekly status cadence.
  - Include a kickoff asset checklist specifying exact logins, brand files, and stakeholder sign-offs needed before Day 1.

### Step 4: Draft Scope-Creep & Change-Order Scripts
  - Write 3 polite scripts for responding to out-of-scope requests with estimated cost and timeline impact.
  - Create a simple 1-paragraph Change Order addendum template for fast email approval.

### Step 5: Install Polite Overdue Invoice Escalation Sequence
  - Prepare Day 1 (friendly reminder), Day 7 (firm follow-up + late fee notice), and Day 14 (work-pause notice) email templates.
  - Configure automated invoice reminders in your billing tool so follow-ups never rely on awkward manual chasing.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- 50% Upfront Rule: Never start project work without 40-50% deposit cleared.
- Consolidated Feedback Rule: Client stakeholders must submit one consolidated list of edits per revision round.
- Scope Pivot Formula: 'I love that idea. Since it sits outside our current Phase 1 scope, I can either swap out [X] or send a quick Change Order for [$Y / +Z days]. Which do you prefer?'

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Starting work on a verbal 'we'll sort out the paperwork next week' promise.
- [!] Tying final payment to 'launch' when the client delays launching for 4 months.
- [!] Absorbing 'just one tiny tweak' 12 times until effective hourly rate drops by half.
- [!] Responding to client Slack messages at 10 PM on Sundays during week one, setting an unsustainable expectation.

### Verification Checklist
- [ ] Scope of Work & Exclusions clause template.
- [ ] Client Welcome & Communication Boundaries 1-pager.
- [ ] 3 Change-Order / Scope-Creep response scripts.
- [ ] 3-stage overdue invoice follow-up email sequence.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-freelance-client-boundary-system.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-freelance-client-boundary-system` (Windows) or `~/.gemini/config/plugins/pro-freelance-client-boundary-system` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-freelance-client-boundary-system/` into `.agents/skills/pro-freelance-client-boundary-system` or `.claude/skills/pro-freelance-client-boundary-system`.

### Repository Layout / Cấu trúc tệp
```text
pro-freelance-client-boundary-system/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-freelance-client-boundary-system/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
