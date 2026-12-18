import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
