#!/usr/bin/env bash
# Deletes the sample files that ship with this template.
# Only the files listed below are removed. Your own notes, templates,
# categories and references stay where they are.

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

demo_files=(
  "Attachments/momofox.png"
  "Clippings/Riemann hypothesis.md"
  "Daily/2026-12-24.md"
  "Study/Example course.md"
  "Tasks/Example task.md"
  "Thoughts/2026-12-24 1200.md"
)

found=()
for file in "${demo_files[@]}"; do
  if [[ -f "$file" ]]; then
    found+=("$file")
  fi
done

if [[ ${#found[@]} -eq 0 ]]; then
  echo "No sample files left."
  exit 0
fi

echo "These sample files will be deleted for good:"
printf '  %s\n' "${found[@]}"

answer=""
read -r -p "Delete them? [y/N] " answer || true

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
  echo "Cancelled, nothing was deleted."
  exit 0
fi

rm -- "${found[@]}"
echo "Done."
