#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILLS_DIR="${PROJECT_ROOT}/skills"

if [ ! -d "${SKILLS_DIR}" ]; then
  echo "❌ skills ディレクトリが見つかりません: ${SKILLS_DIR}" >&2
  exit 1
fi

TARGET_BASES=(
  "$HOME/.claude"
  "$HOME/.cline"
  "$HOME/.codex"
  "$HOME/.gemini"
)

linked_count=0
skipped_base_count=0

for base in "${TARGET_BASES[@]}"; do
  if [ ! -d "${base}" ]; then
    echo "⚠️  skip: ベースディレクトリが存在しません: ${base}"
    skipped_base_count=$((skipped_base_count + 1))
    continue
  fi

  target_skills_dir="${base}/skills"
  mkdir -p "${target_skills_dir}"

  # Cleanup: Remove links in target that don't exist in source
  while IFS= read -r -d '' link_path; do
    link_name="$(basename "${link_path}")"
    if [ ! -d "${SKILLS_DIR}/${link_name}" ]; then
      rm "${link_path}"
      echo "🗑️  removed stale link: ${link_path}"
    fi
  done < <(find "${target_skills_dir}" -mindepth 1 -maxdepth 1 -type l -print0)

  while IFS= read -r -d '' skill_dir; do
    skill_name="$(basename "${skill_dir}")"
    target_link="${target_skills_dir}/${skill_name}"

    ln -sfn "${skill_dir}" "${target_link}"
    echo "✅ link: ${target_link} -> ${skill_dir}"
    linked_count=$((linked_count + 1))
  done < <(find "${SKILLS_DIR}" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)
done

echo
echo "完了: ${linked_count} 件のリンクを作成/更新しました。"
echo "スキップしたベースディレクトリ: ${skipped_base_count}"
