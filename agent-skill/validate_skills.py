from __future__ import annotations

import sys
from pathlib import Path

from skills_ref.validator import validate


def main() -> int:
    project_root = Path(__file__).resolve().parent
    skills_root = project_root / "skills"

    if not skills_root.exists() or not skills_root.is_dir():
        print(f"❌ skills ディレクトリが見つかりません: {skills_root}")
        return 1

    skill_dirs = sorted(
        path for path in skills_root.iterdir() if path.is_dir()
    )
    if not skill_dirs:
        print(f"❌ 検証対象のスキルディレクトリがありません: {skills_root}")
        return 1

    has_error = False
    error_count = 0

    for skill_dir in skill_dirs:
        errors = validate(skill_dir)
        relative_dir = skill_dir.relative_to(project_root)

        if errors:
            has_error = True
            print(f"\n❌ {relative_dir}")
            for error in errors:
                error_count += 1
                print(f"  - {error}")
        else:
            print(f"✅ {relative_dir}")

    if has_error:
        print(f"\nValidation failed: {error_count} error(s) found.")
        return 1

    print("\nValidation passed: all skills are valid.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
