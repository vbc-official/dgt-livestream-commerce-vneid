#!/usr/bin/env python3
"""Python runner and input validator for dgt-livestream-commerce-vneid."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "080",
  "slug": "dgt-livestream-commerce-vneid",
  "title": "Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027",
  "description": "Soạn thảo Quy chế quản lý hoạt động bán hàng qua livestream, thiết lập quy trình xác thực danh tính người phát sóng qua VNeID/eKYC (lộ trình bắt buộc từ 2027), kiểm soát nội dung thời gian thực và lưu trữ video.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Mô hình tổ chức livestream",
      "detail": "Sàn cho phép nhà bán tự phát sóng, doanh nghiệp thuê KOL/KOC livestream hay kênh livestream chính thức của thương hiệu."
    },
    {
      "field": "Hạ tầng kỹ thuật định danh",
      "detail": "Phương án tích hợp cổng xác thực VNeID hoặc đối tác eKYC, lưu trữ hồ sơ người phát sóng."
    },
    {
      "field": "Danh mục hàng hóa phát sóng",
      "detail": "Nhóm sản phẩm bán trên live (lưu ý nhóm hàng cấm live hoặc phải có giấy xác nhận nội dung quảng cáo như thực phẩm chức năng, mỹ phẩm)."
    },
    {
      "field": "Công cụ kiểm duyệt & lưu trữ",
      "detail": "Cơ chế lọc từ khóa/hình ảnh thời gian thực, nút ngắt luồng (kill-switch) và dung lượng lưu trữ video sau live."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết lập quy trình định danh người livestream (VNeID/eKYC)",
      "actions": [
        "Yêu cầu chủ tài khoản và người trực tiếp dẫn livestream xác thực danh tính điện tử (chuẩn bị kết nối VNeID theo lộ trình 2027).",
        "Lưu trữ hợp đồng ủy quyền/hợp đồng KOC nếu người livestream không phải chủ sở hữu gian hàng."
      ]
    },
    {
      "stepTitle": "Xây dựng bộ quy tắc kiểm duyệt trước khi lên sóng (Pre-live)",
      "actions": [
        "Kiểm tra giỏ hàng gắn trên phiên live: mọi sản phẩm phải có nguồn gốc, giá niêm yết và giấy phép quảng cáo (nếu thuộc nhóm đặc thù).",
        "Bắt buộc hiển thị nhãn thông báo phiên live có yếu tố quảng cáo/tài trợ hoặc tiếp thị liên kết rõ ràng trên màn hình."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế giám sát và ngắt sóng thời gian thực (In-live)",
      "actions": [
        "Triển khai bộ lọc âm thanh/văn bản cảnh báo các từ khóa cấm (thổi phồng công dụng chữa bệnh, hàng giả, phản cảm).",
        "Trang bị nút báo cáo vi phạm cho người xem và quyền ngắt phiên live ngay lập tức cho bộ phận kiểm duyệt."
      ]
    },
    {
      "stepTitle": "Quy định lưu trữ dữ liệu và truy xuất sau phát sóng (Post-live)",
      "actions": [
        "Lưu trữ toàn bộ bản ghi video, bình luận, giỏ hàng và nhật ký giao dịch của phiên live tối thiểu theo thời hạn luật định (tối thiểu 1-3 năm).",
        "Thiết lập đầu mối cung cấp dữ liệu phiên live trong vòng 24 giờ khi có yêu cầu từ cơ quan quản lý thị trường hoặc Bộ Công Thương."
      ]
    },
    {
      "stepTitle": "Ban hành Quy chế livestream và đào tạo KOC/Nhân sự",
      "actions": [
        "Công bố Quy chế livestream bán hàng công khai trên nền tảng và yêu cầu người bán/KOC ký xác nhận tuân thủ.",
        "Tổ chức tập huấn danh sách phát ngôn bị cấm cho đội ngũ host/KOC định kỳ hàng quý."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc định danh: Không tài khoản chưa định danh nào được phép mở tính năng gắn giỏ hàng bán hàng qua livestream.",
    "Quy tắc 3 công khai trên màn hình live: Công khai danh tính người bán/nhà tài trợ, công khai giá và điều kiện khuyến mại, công khai rủi ro/khuyến cáo sản phẩm đặc thù.",
    "Quy tắc phản ứng nhanh: Phải dừng phát sóng và ẩn giỏ hàng vi phạm ngay khi phát hiện dấu hiệu hàng giả hoặc quảng cáo sai sự thật."
  ],
  "pitfalls": [
    "Cho phép KOC/Streamer phát ngôn thổi phồng thực phẩm bảo vệ sức khỏe như thuốc chữa bệnh dẫn đến bị xử phạt liên đới cả sàn và nhãn hàng.",
    "Không lưu lại bản ghi video livestream và lịch sử giá bán tại thời điểm khách đặt hàng nên không có bằng chứng khi xảy ra tranh chấp.",
    "Chưa tách bạch luồng xác thực chủ gian hàng và người trực tiếp xuất hiện trên sóng livestream."
  ],
  "checklist": [
    "Văn bản Quy chế hoạt động bán hàng qua Livestream chuẩn Luật TMĐT 2025 và NĐ 248/2026/NĐ-CP.",
    "Lộ trình và đặc tả kỹ thuật tích hợp xác thực VNeID cho người livestream từ 2027.",
    "Bảng từ khóa cấm và kịch bản ứng phó ngắt sóng khẩn cấp (Kill-switch SOP).",
    "Phụ lục cam kết tuân thủ dành cho KOC/KOL và nhà bán hàng."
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
