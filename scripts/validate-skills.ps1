param(
    [string]$SkillsRoot = "skills"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Test-Path $SkillsRoot)) {
    throw "Skills root not found: $SkillsRoot"
}

$errors = @()
$warnings = @()
$nameIndex = @{}
$descriptionIndex = @{}

$stopWords = @(
    "use", "when", "for", "the", "and", "with", "from", "that", "this", "into", "about", "your", "you",
    "khong", "dung", "khi", "cho", "va", "voi", "cac", "de", "cap", "muc", "la", "ve", "trong", "mot",
    "skill", "skills", "system", "design", "java", "spring", "boot", "sql",
    "architecture", "designing", "defining", "writing", "implementing", "application", "service", "boundaries",
    "level", "query", "tuning", "framework", "test", "thiet", "kien", "truc", "dinh", "thong", "viet", "hoac", "gioi", "ranh"
)

function Get-Tokens {
    param([string]$InputText)

    $normalized = $InputText.ToLowerInvariant()
    $tokens = [regex]::Matches($normalized, "[a-z0-9]{4,}") | ForEach-Object { $_.Value }
    return $tokens | Where-Object { $stopWords -notcontains $_ } | Select-Object -Unique
}

function Validate-MarkdownLinks {
    param(
        [string]$FilePath,
        [string]$SkillName
    )

    $content = Get-Content -Path $FilePath -Raw
    $dir = Split-Path -Parent $FilePath
    $matches = [regex]::Matches($content, "\[[^\]]+\]\(([^)]+)\)")

    foreach ($m in $matches) {
        $target = $m.Groups[1].Value.Trim()
        if ([string]::IsNullOrWhiteSpace($target)) { continue }
        if ($target -match "^(https?://|mailto:|#)") { continue }

        $pathOnly = $target.Split("#")[0]
        if ([string]::IsNullOrWhiteSpace($pathOnly)) { continue }

        $resolved = ""
        if ($pathOnly.StartsWith("/")) {
            $root = (Resolve-Path $SkillsRoot).Path
            $resolved = Join-Path $root $pathOnly.TrimStart("/", "\\")
        } else {
            $resolved = Join-Path $dir $pathOnly
        }

        if (-not (Test-Path $resolved)) {
            $script:errors += "[$SkillName] Broken markdown link in $(Split-Path -Leaf $FilePath): $target"
        }
    }
}

Get-ChildItem -Path $SkillsRoot -Directory | ForEach-Object {
    $skillDir = $_.FullName
    $skillName = $_.Name
    $skillFile = Join-Path $skillDir "SKILL.md"

    if (-not (Test-Path $skillFile)) {
        $errors += "[$skillName] Missing SKILL.md"
        return
    }

    $raw = Get-Content -Path $skillFile -Raw

    if ($raw -notmatch "(?ms)^---\s*(.*?)\s*---") {
        $errors += "[$skillName] Missing YAML frontmatter"
        return
    }

    $fm = $Matches[1]

    if ($fm -notmatch "(?m)^name:\s*([a-z0-9-]+)\s*$") {
        $errors += "[$skillName] Missing or invalid 'name'"
    } else {
        $declaredName = $Matches[1]
        if ($declaredName -ne $skillName) {
            $errors += "[$skillName] Folder name and frontmatter name mismatch: $declaredName"
        }
        if ($nameIndex.ContainsKey($declaredName)) {
            $errors += "Duplicate skill name: $declaredName"
        } else {
            $nameIndex[$declaredName] = $true
        }
    }

    if ($fm -notmatch "(?m)^description:\s*.+$") {
        $errors += "[$skillName] Missing 'description'"
    } else {
        $descriptionLine = ([regex]::Match($fm, "(?m)^description:\s*(.+)$")).Groups[1].Value
        $descriptionIndex[$skillName] = $descriptionLine
    }

    # Validate referenced files listed as '- references/<file>.md'.
    $refMatches = [regex]::Matches($raw, "(?m)^-\s+references/[A-Za-z0-9._/-]+\.md\s*$")
    foreach ($m in $refMatches) {
        $line = $m.Value.Trim()
        $relative = $line.Substring(2).Trim()
        $targetRef = Join-Path $skillDir $relative
        if (-not (Test-Path $targetRef)) {
            $errors += "[$skillName] Missing reference file: $relative"
        }
    }

    # Validate markdown links in SKILL.md and all references.
    Validate-MarkdownLinks -FilePath $skillFile -SkillName $skillName
    Get-ChildItem -Path $skillDir -Recurse -File -Filter "*.md" | ForEach-Object {
        if ($_.FullName -ne $skillFile) {
            Validate-MarkdownLinks -FilePath $_.FullName -SkillName $skillName
        }
    }
}

# Detect potential trigger overlap based on description token intersections.
$skillNames = @($descriptionIndex.Keys)
for ($i = 0; $i -lt $skillNames.Count; $i++) {
    for ($j = $i + 1; $j -lt $skillNames.Count; $j++) {
        $a = $skillNames[$i]
        $b = $skillNames[$j]
        $tokensA = Get-Tokens -InputText $descriptionIndex[$a]
        $tokensB = Get-Tokens -InputText $descriptionIndex[$b]
        $overlap = @($tokensA | Where-Object { $tokensB -contains $_ })

        if ($overlap.Count -ge 6) {
            $warnings += "Potential trigger overlap: [$a] <-> [$b] via tokens: $($overlap -join ', ')"
        }
    }
}

if ($errors.Count -gt 0) {
    Write-Host "Validation failed:" -ForegroundColor Red
    $errors | ForEach-Object { Write-Host "- $_" -ForegroundColor Red }
    exit 1
}

if ($warnings.Count -gt 0) {
    Write-Host "Validation warnings:" -ForegroundColor Yellow
    $warnings | ForEach-Object { Write-Host "- $_" -ForegroundColor Yellow }
}

Write-Host "Validation passed." -ForegroundColor Green
