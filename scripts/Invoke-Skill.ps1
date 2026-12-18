<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-schema-markup-structured-data.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-schema-markup-structured-data'
)

$ErrorActionPreference = 'Stop'
$SkillId = '307'
$SkillSlug = 'seo-schema-markup-structured-data'
$RepoUrl = 'https://github.com/vbc-official/seo-schema-markup-structured-data.git'

$RequiredInputs = @(
    @{ Field = 'Page Type & Template'; Detail = 'Target template (Article, Product, SoftwareApplication, FAQPage, HowTo, LocalBusiness, Event, BreadcrumbList).' },
    @{ Field = 'Visible Page Data Fields'; Detail = 'Exact values rendered on the page (title, author, publish/modified date, price, currency, availability, SKU, rating).' },
    @{ Field = 'Canonical Entity URLs'; Detail = 'Site base URL, organization logo URL, social `sameAs` links, and author profile URLs.' },
    @{ Field = 'Existing Schema Output'; Detail = 'Current JSON-LD blocks emitted by CMS plugins or custom code to detect conflicts.' }
)
$Checklist = @(
    'Production-ready JSON-LD `@graph` template with dynamic field bindings documented.',
    'Visible-content parity verification table mapping each JSON-LD property to its DOM element.',
    'Zero-error validation confirmation from Schema.org Validator and Google Rich Results Test.',
    'Cleanup plan for any redundant or conflicting CMS schema plugins.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Implementing Validated JSON-LD Schema for Rich Search Results'
            Category = 'SEO, Content & Copywriting'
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
