#!/usr/bin/env python3
"""Python runner and input validator for pro-freelance-client-boundary-system."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
