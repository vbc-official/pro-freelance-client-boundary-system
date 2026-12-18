import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "490",
  "slug": "pro-freelance-client-boundary-system",
  "title": "Managing Freelance Client Expectations, Revisions, and Payment Terms",
  "description": "Establishes airtight freelance client onboarding, scope-of-work boundaries, revision caps, change-order workflows, and milestone payment terms to prevent scope creep and late invoices.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Service Type & Pricing Model",
      "detail": "Fixed-fee project, monthly retainer, or hourly/day-rate consulting."
    },
    {
      "field": "Core Deliverables & Timeline",
      "detail": "What is included, target milestones, and expected client feedback turnaround."
    },
    {
      "field": "Common Friction Points",
      "detail": "Issues experienced previously (endless revisions, weekend pings, late payments, missing client assets)."
    },
    {
      "field": "Payment Schedule Preference",
      "detail": "Preferred split (e.g., 50/50, 40/30/30, or 100% upfront monthly retainer)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Scope, Exclusions, and Revision Caps",
      "actions": [
        "Write a clear Deliverables table paired with an explicit 'Out of Scope / Not Included' section.",
        "Cap revisions (e.g., 2 consolidated rounds of feedback per milestone) and specify what counts as a revision vs. a new direction."
      ]
    },
    {
      "stepTitle": "Lock Payment Terms, Late Fees, and Pause Clauses",
      "actions": [
        "Set milestone triggers tied to calendar dates or delivery (not subjective 'final client perfection' if client stalls).",
        "Include a 'Client Delay / Dormancy Clause' pausing timelines if feedback is delayed >7-10 business days."
      ]
    },
    {
      "stepTitle": "Build the Day-1 Client Onboarding Packet",
      "actions": [
        "Create a 1-page Welcome Guide covering communication channels (email/Slack, no random texts), working hours, 24-hour response SLA, and weekly status cadence.",
        "Include a kickoff asset checklist specifying exact logins, brand files, and stakeholder sign-offs needed before Day 1."
      ]
    },
    {
      "stepTitle": "Draft Scope-Creep & Change-Order Scripts",
      "actions": [
        "Write 3 polite scripts for responding to out-of-scope requests with estimated cost and timeline impact.",
        "Create a simple 1-paragraph Change Order addendum template for fast email approval."
      ]
    },
    {
      "stepTitle": "Install Polite Overdue Invoice Escalation Sequence",
      "actions": [
        "Prepare Day 1 (friendly reminder), Day 7 (firm follow-up + late fee notice), and Day 14 (work-pause notice) email templates.",
        "Configure automated invoice reminders in your billing tool so follow-ups never rely on awkward manual chasing."
      ]
    }
  ],
  "rules": [
    "50% Upfront Rule: Never start project work without 40-50% deposit cleared.",
    "Consolidated Feedback Rule: Client stakeholders must submit one consolidated list of edits per revision round.",
    "Scope Pivot Formula: 'I love that idea. Since it sits outside our current Phase 1 scope, I can either swap out [X] or send a quick Change Order for [$Y / +Z days]. Which do you prefer?'"
  ],
  "pitfalls": [
    "Starting work on a verbal 'we'll sort out the paperwork next week' promise.",
    "Tying final payment to 'launch' when the client delays launching for 4 months.",
    "Absorbing 'just one tiny tweak' 12 times until effective hourly rate drops by half.",
    "Responding to client Slack messages at 10 PM on Sundays during week one, setting an unsustainable expectation."
  ],
  "checklist": [
    "Scope of Work & Exclusions clause template.",
    "Client Welcome & Communication Boundaries 1-pager.",
    "3 Change-Order / Scope-Creep response scripts.",
    "3-stage overdue invoice follow-up email sequence."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
