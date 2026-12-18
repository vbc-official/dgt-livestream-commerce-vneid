# Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027

> **Nhóm chuyên môn:** TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân | **Kho độc lập:** `vbc-official/dgt-livestream-commerce-vneid` | **Giấy phép:** MIT

Soạn thảo Quy chế quản lý hoạt động bán hàng qua livestream, thiết lập quy trình xác thực danh tính người phát sóng qua VNeID/eKYC (lộ trình bắt buộc từ 2027), kiểm soát nội dung thời gian thực và lưu trữ video.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Sàn TMĐT, mạng xã hội hoặc doanh nghiệp tổ chức bán hàng qua livestream cần ban hành Quy chế tuân thủ Luật TMĐT 2025.
- Chuẩn bị hạ tầng tích hợp định danh người livestream qua VNeID hoặc căn cước điện tử trước mốc bắt buộc năm 2027.
- Cần quy trình kiểm duyệt kịch bản, công bố tài trợ/quảng cáo và ngắt sóng khẩn cấp khi livestream vi phạm pháp luật.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `dgt-livestream-commerce-vneid` để thực hiện: Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thương mại điện tử 2025 - quy định trách nhiệm của nền tảng, người bán và người livestream bán hàng.
- Nghị định 248/2026/NĐ-CP - quy định chi tiết về xác thực danh tính người livestream, công khai thông tin sản phẩm và lưu trữ dữ liệu phát sóng.
- Luật Quảng cáo sửa đổi và Luật Bảo vệ quyền lợi người tiêu dùng 2023 - nghĩa vụ công khai nội dung tài trợ và trung thực về công dụng hàng hóa.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mô hình tổ chức livestream** | Sàn cho phép nhà bán tự phát sóng, doanh nghiệp thuê KOL/KOC livestream hay kênh livestream chính thức của thương hiệu. |
| **Hạ tầng kỹ thuật định danh** | Phương án tích hợp cổng xác thực VNeID hoặc đối tác eKYC, lưu trữ hồ sơ người phát sóng. |
| **Danh mục hàng hóa phát sóng** | Nhóm sản phẩm bán trên live (lưu ý nhóm hàng cấm live hoặc phải có giấy xác nhận nội dung quảng cáo như thực phẩm chức năng, mỹ phẩm). |
| **Công cụ kiểm duyệt & lưu trữ** | Cơ chế lọc từ khóa/hình ảnh thời gian thực, nút ngắt luồng (kill-switch) và dung lượng lưu trữ video sau live. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Mô hình tổ chức livestream": "<Sàn cho phép nhà bán tự phát sóng, doanh nghiệp >",
  "Hạ tầng kỹ thuật định danh": "<Phương án tích hợp cổng xác thực VNeID hoặc đối >",
  "Danh mục hàng hóa phát sóng": "<Nhóm sản phẩm bán trên live (lưu ý nhóm hàng cấm>",
  "Công cụ kiểm duyệt & lưu trữ": "<Cơ chế lọc từ khóa/hình ảnh thời gian thực, nút >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết lập quy trình định danh người livestream (VNeID/eKYC)
  - Yêu cầu chủ tài khoản và người trực tiếp dẫn livestream xác thực danh tính điện tử (chuẩn bị kết nối VNeID theo lộ trình 2027).
  - Lưu trữ hợp đồng ủy quyền/hợp đồng KOC nếu người livestream không phải chủ sở hữu gian hàng.

### Bước 2: Xây dựng bộ quy tắc kiểm duyệt trước khi lên sóng (Pre-live)
  - Kiểm tra giỏ hàng gắn trên phiên live: mọi sản phẩm phải có nguồn gốc, giá niêm yết và giấy phép quảng cáo (nếu thuộc nhóm đặc thù).
  - Bắt buộc hiển thị nhãn thông báo phiên live có yếu tố quảng cáo/tài trợ hoặc tiếp thị liên kết rõ ràng trên màn hình.

### Bước 3: Thiết lập cơ chế giám sát và ngắt sóng thời gian thực (In-live)
  - Triển khai bộ lọc âm thanh/văn bản cảnh báo các từ khóa cấm (thổi phồng công dụng chữa bệnh, hàng giả, phản cảm).
  - Trang bị nút báo cáo vi phạm cho người xem và quyền ngắt phiên live ngay lập tức cho bộ phận kiểm duyệt.

### Bước 4: Quy định lưu trữ dữ liệu và truy xuất sau phát sóng (Post-live)
  - Lưu trữ toàn bộ bản ghi video, bình luận, giỏ hàng và nhật ký giao dịch của phiên live tối thiểu theo thời hạn luật định (tối thiểu 1-3 năm).
  - Thiết lập đầu mối cung cấp dữ liệu phiên live trong vòng 24 giờ khi có yêu cầu từ cơ quan quản lý thị trường hoặc Bộ Công Thương.

### Bước 5: Ban hành Quy chế livestream và đào tạo KOC/Nhân sự
  - Công bố Quy chế livestream bán hàng công khai trên nền tảng và yêu cầu người bán/KOC ký xác nhận tuân thủ.
  - Tổ chức tập huấn danh sách phát ngôn bị cấm cho đội ngũ host/KOC định kỳ hàng quý.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc định danh: Không tài khoản chưa định danh nào được phép mở tính năng gắn giỏ hàng bán hàng qua livestream.
- Quy tắc 3 công khai trên màn hình live: Công khai danh tính người bán/nhà tài trợ, công khai giá và điều kiện khuyến mại, công khai rủi ro/khuyến cáo sản phẩm đặc thù.
- Quy tắc phản ứng nhanh: Phải dừng phát sóng và ẩn giỏ hàng vi phạm ngay khi phát hiện dấu hiệu hàng giả hoặc quảng cáo sai sự thật.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cho phép KOC/Streamer phát ngôn thổi phồng thực phẩm bảo vệ sức khỏe như thuốc chữa bệnh dẫn đến bị xử phạt liên đới cả sàn và nhãn hàng.
- [!] Không lưu lại bản ghi video livestream và lịch sử giá bán tại thời điểm khách đặt hàng nên không có bằng chứng khi xảy ra tranh chấp.
- [!] Chưa tách bạch luồng xác thực chủ gian hàng và người trực tiếp xuất hiện trên sóng livestream.

### Checklist đầu ra bắt buộc
- [ ] Văn bản Quy chế hoạt động bán hàng qua Livestream chuẩn Luật TMĐT 2025 và NĐ 248/2026/NĐ-CP.
- [ ] Lộ trình và đặc tả kỹ thuật tích hợp xác thực VNeID cho người livestream từ 2027.
- [ ] Bảng từ khóa cấm và kịch bản ứng phó ngắt sóng khẩn cấp (Kill-switch SOP).
- [ ] Phụ lục cam kết tuân thủ dành cho KOC/KOL và nhà bán hàng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/dgt-livestream-commerce-vneid.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\dgt-livestream-commerce-vneid` (Windows) hoặc `~/.gemini/config/plugins/dgt-livestream-commerce-vneid` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/dgt-livestream-commerce-vneid/` vào `.agents/skills/dgt-livestream-commerce-vneid` hoặc `.claude/skills/dgt-livestream-commerce-vneid`.

### Cấu trúc tệp trong Repository
```text
dgt-livestream-commerce-vneid/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/dgt-livestream-commerce-vneid/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
