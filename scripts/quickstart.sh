#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="080"
SKILL_SLUG="dgt-livestream-commerce-vneid"
REPO_URL="https://github.com/vbc-official/dgt-livestream-commerce-vneid.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Mô hình tổ chức livestream" "Sàn cho phép nhà bán tự phát sóng, doanh nghiệp thuê KOL/KOC livestream hay kênh livestream chính thức của thương hiệu."
  printf '  - %s: %s\n' "Hạ tầng kỹ thuật định danh" "Phương án tích hợp cổng xác thực VNeID hoặc đối tác eKYC, lưu trữ hồ sơ người phát sóng."
  printf '  - %s: %s\n' "Danh mục hàng hóa phát sóng" "Nhóm sản phẩm bán trên live (lưu ý nhóm hàng cấm live hoặc phải có giấy xác nhận nội dung quảng cáo như thực phẩm chức năng, mỹ phẩm)."
  printf '  - %s: %s\n' "Công cụ kiểm duyệt & lưu trữ" "Cơ chế lọc từ khóa/hình ảnh thời gian thực, nút ngắt luồng (kill-switch) và dung lượng lưu trữ video sau live."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Văn bản Quy chế hoạt động bán hàng qua Livestream chuẩn Luật TMĐT 2025 và NĐ 248/2026/NĐ-CP."
  printf '%s\n' "2. [ ] Lộ trình và đặc tả kỹ thuật tích hợp xác thực VNeID cho người livestream từ 2027."
  printf '%s\n' "3. [ ] Bảng từ khóa cấm và kịch bản ứng phó ngắt sóng khẩn cấp (Kill-switch SOP)."
  printf '%s\n' "4. [ ] Phụ lục cam kết tuân thủ dành cho KOC/KOL và nhà bán hàng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
