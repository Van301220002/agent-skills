#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-skills}"

if [[ ! -d "$ROOT" ]]; then
  echo "Skills root not found: $ROOT" >&2
  exit 1
fi

errors=0
warnings=0
declare -A names
declare -A descriptions

tmpdir="$(mktemp -d)"
cleanup() {
  rm -rf "$tmpdir"
}
trap cleanup EXIT

is_stopword() {
  local t="$1"
  case "$t" in
    use|when|for|the|and|with|from|that|this|into|about|your|you|khong|dung|khi|cho|va|voi|cac|de|cap|muc|la|ve|trong|mot|skill|skills|system|design|java|spring|boot|sql|architecture|designing|defining|writing|implementing|application|service|boundaries|level|query|tuning|framework|test|thiet|kien|truc|dinh|thong|viet|hoac|gioi|ranh)
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

validate_links_in_file() {
  local skill="$1"
  local file="$2"
  local dir
  dir="$(dirname "$file")"

  local links
  links="$(grep -Eo '\[[^]]+\]\(([^)]+)\)' "$file" | sed -E 's/^\[[^]]+\]\(([^)]+)\)$/\1/' || true)"

  while IFS= read -r target; do
    [[ -n "$target" ]] || continue
    if [[ "$target" =~ ^https?:// ]] || [[ "$target" =~ ^mailto: ]] || [[ "$target" =~ ^# ]]; then
      continue
    fi

    local path_only="${target%%#*}"
    [[ -n "$path_only" ]] || continue

    local resolved
    if [[ "$path_only" =~ ^/ ]]; then
      resolved="$ROOT/${path_only#/}"
    else
      resolved="$dir/$path_only"
    fi

    if [[ ! -e "$resolved" ]]; then
      echo "[$skill] Broken markdown link in $(basename "$file"): $target"
      errors=1
    fi
  done <<< "$links"
}

for dir in "$ROOT"/*; do
  [[ -d "$dir" ]] || continue
  skill="$(basename "$dir")"
  file="$dir/SKILL.md"

  if [[ ! -f "$file" ]]; then
    echo "[$skill] Missing SKILL.md"
    errors=1
    continue
  fi

  frontmatter="$(awk 'BEGIN{p=0} /^---$/{if(p==0){p=1;next}else{exit}} p{print}' "$file")"
  if [[ -z "$frontmatter" ]]; then
    echo "[$skill] Missing YAML frontmatter"
    errors=1
    continue
  fi

  declared_name="$(printf '%s\n' "$frontmatter" | sed -n 's/^name:[[:space:]]*\([a-z0-9-]*\)[[:space:]]*$/\1/p')"
  if [[ -z "$declared_name" ]]; then
    echo "[$skill] Missing or invalid name"
    errors=1
  elif [[ "$declared_name" != "$skill" ]]; then
    echo "[$skill] Name mismatch: $declared_name"
    errors=1
  elif [[ -n "${names[$declared_name]+x}" ]]; then
    echo "Duplicate skill name: $declared_name"
    errors=1
  else
    names[$declared_name]=1
  fi

  if ! printf '%s\n' "$frontmatter" | grep -Eq '^description:[[:space:]]+.+'; then
    echo "[$skill] Missing description"
    errors=1
  else
    desc="$(printf '%s\n' "$frontmatter" | sed -n 's/^description:[[:space:]]*//p' | head -n 1)"
    descriptions[$skill]="$desc"
  fi

  validate_links_in_file "$skill" "$file"
  while IFS= read -r md; do
    [[ "$md" == "$file" ]] && continue
    validate_links_in_file "$skill" "$md"
  done < <(find "$dir" -type f -name '*.md')
done

# Trigger overlap detection using description token intersections.
for skill in "${!descriptions[@]}"; do
  token_file="$tmpdir/$skill.tokens"
  : > "$token_file"
  printf '%s' "${descriptions[$skill]}" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9' '\n' | while IFS= read -r tok; do
    [[ ${#tok} -ge 4 ]] || continue
    if ! is_stopword "$tok"; then
      echo "$tok"
    fi
  done | sort -u > "$token_file"
done

skill_list=("${!descriptions[@]}")
for ((i = 0; i < ${#skill_list[@]}; i++)); do
  for ((j = i + 1; j < ${#skill_list[@]}; j++)); do
    a="${skill_list[$i]}"
    b="${skill_list[$j]}"
    overlap="$(comm -12 "$tmpdir/$a.tokens" "$tmpdir/$b.tokens" | head -n 6 | tr '\n' ',' | sed 's/,$//')"
    overlap_count="$(comm -12 "$tmpdir/$a.tokens" "$tmpdir/$b.tokens" | wc -l | tr -d ' ')"
    if [[ "$overlap_count" -ge 6 ]]; then
      echo "Warning: potential trigger overlap [$a] <-> [$b] via tokens: $overlap"
      warnings=1
    fi
  done
done

if [[ "$errors" -ne 0 ]]; then
  echo "Validation failed."
  exit 1
fi

if [[ "$warnings" -ne 0 ]]; then
  echo "Validation passed with warnings."
  exit 0
fi

echo "Validation passed."
