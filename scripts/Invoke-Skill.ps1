<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-freelance-client-boundary-system.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-freelance-client-boundary-system'
)

$ErrorActionPreference = 'Stop'
$SkillId = '490'
$SkillSlug = 'pro-freelance-client-boundary-system'
$RepoUrl = 'https://github.com/vbc-official/pro-freelance-client-boundary-system.git'

$RequiredInputs = @(
    @{ Field = 'Service Type & Pricing Model'; Detail = 'Fixed-fee project, monthly retainer, or hourly/day-rate consulting.' },
    @{ Field = 'Core Deliverables & Timeline'; Detail = 'What is included, target milestones, and expected client feedback turnaround.' },
    @{ Field = 'Common Friction Points'; Detail = 'Issues experienced previously (endless revisions, weekend pings, late payments, missing client assets).' },
    @{ Field = 'Payment Schedule Preference'; Detail = 'Preferred split (e.g., 50/50, 40/30/30, or 100% upfront monthly retainer).' }
)
$Checklist = @(
    'Scope of Work & Exclusions clause template.',
    'Client Welcome & Communication Boundaries 1-pager.',
    '3 Change-Order / Scope-Creep response scripts.',
    '3-stage overdue invoice follow-up email sequence.'
)

$WorkflowSteps = @(
    @{ Step = 'Define Scope, Exclusions, and Revision Caps'; Actions = @('Write a clear Deliverables table paired with an explicit ''Out of Scope / Not Included'' section.', 'Cap revisions (e.g., 2 consolidated rounds of feedback per milestone) and specify what counts as a revision vs. a new direction.') },
    @{ Step = 'Lock Payment Terms, Late Fees, and Pause Clauses'; Actions = @('Set milestone triggers tied to calendar dates or delivery (not subjective ''final client perfection'' if client stalls).', 'Include a ''Client Delay / Dormancy Clause'' pausing timelines if feedback is delayed >7-10 business days.') },
    @{ Step = 'Build the Day-1 Client Onboarding Packet'; Actions = @('Create a 1-page Welcome Guide covering communication channels (email/Slack, no random texts), working hours, 24-hour response SLA, and weekly status cadence.', 'Include a kickoff asset checklist specifying exact logins, brand files, and stakeholder sign-offs needed before Day 1.') },
    @{ Step = 'Draft Scope-Creep & Change-Order Scripts'; Actions = @('Write 3 polite scripts for responding to out-of-scope requests with estimated cost and timeline impact.', 'Create a simple 1-paragraph Change Order addendum template for fast email approval.') },
    @{ Step = 'Install Polite Overdue Invoice Escalation Sequence'; Actions = @('Prepare Day 1 (friendly reminder), Day 7 (firm follow-up + late fee notice), and Day 14 (work-pause notice) email templates.', 'Configure automated invoice reminders in your billing tool so follow-ups never rely on awkward manual chasing.') }
)
$Rules = @(
    '50% Upfront Rule: Never start project work without 40-50% deposit cleared.',
    'Consolidated Feedback Rule: Client stakeholders must submit one consolidated list of edits per revision round.',
    'Scope Pivot Formula: ''I love that idea. Since it sits outside our current Phase 1 scope, I can either swap out [X] or send a quick Change Order for [$Y / +Z days]. Which do you prefer?'''
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Managing Freelance Client Expectations, Revisions, and Payment Terms'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
