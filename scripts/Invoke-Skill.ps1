<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-livestream-commerce-vneid.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-livestream-commerce-vneid'
)

$ErrorActionPreference = 'Stop'
$SkillId = '080'
$SkillSlug = 'dgt-livestream-commerce-vneid'
$RepoUrl = 'https://github.com/vbc-official/dgt-livestream-commerce-vneid.git'

$RequiredInputs = @(
    @{ Field = 'Mô hình tổ chức livestream'; Detail = 'Sàn cho phép nhà bán tự phát sóng, doanh nghiệp thuê KOL/KOC livestream hay kênh livestream chính thức của thương hiệu.' },
    @{ Field = 'Hạ tầng kỹ thuật định danh'; Detail = 'Phương án tích hợp cổng xác thực VNeID hoặc đối tác eKYC, lưu trữ hồ sơ người phát sóng.' },
    @{ Field = 'Danh mục hàng hóa phát sóng'; Detail = 'Nhóm sản phẩm bán trên live (lưu ý nhóm hàng cấm live hoặc phải có giấy xác nhận nội dung quảng cáo như thực phẩm chức năng, mỹ phẩm).' },
    @{ Field = 'Công cụ kiểm duyệt & lưu trữ'; Detail = 'Cơ chế lọc từ khóa/hình ảnh thời gian thực, nút ngắt luồng (kill-switch) và dung lượng lưu trữ video sau live.' }
)
$Checklist = @(
    'Văn bản Quy chế hoạt động bán hàng qua Livestream chuẩn Luật TMĐT 2025 và NĐ 248/2026/NĐ-CP.',
    'Lộ trình và đặc tả kỹ thuật tích hợp xác thực VNeID cho người livestream từ 2027.',
    'Bảng từ khóa cấm và kịch bản ứng phó ngắt sóng khẩn cấp (Kill-switch SOP).',
    'Phụ lục cam kết tuân thủ dành cho KOC/KOL và nhà bán hàng.'
)

$WorkflowSteps = @(
    @{ Step = 'Thiết lập quy trình định danh người livestream (VNeID/eKYC)'; Actions = @('Yêu cầu chủ tài khoản và người trực tiếp dẫn livestream xác thực danh tính điện tử (chuẩn bị kết nối VNeID theo lộ trình 2027).', 'Lưu trữ hợp đồng ủy quyền/hợp đồng KOC nếu người livestream không phải chủ sở hữu gian hàng.') },
    @{ Step = 'Xây dựng bộ quy tắc kiểm duyệt trước khi lên sóng (Pre-live)'; Actions = @('Kiểm tra giỏ hàng gắn trên phiên live: mọi sản phẩm phải có nguồn gốc, giá niêm yết và giấy phép quảng cáo (nếu thuộc nhóm đặc thù).', 'Bắt buộc hiển thị nhãn thông báo phiên live có yếu tố quảng cáo/tài trợ hoặc tiếp thị liên kết rõ ràng trên màn hình.') },
    @{ Step = 'Thiết lập cơ chế giám sát và ngắt sóng thời gian thực (In-live)'; Actions = @('Triển khai bộ lọc âm thanh/văn bản cảnh báo các từ khóa cấm (thổi phồng công dụng chữa bệnh, hàng giả, phản cảm).', 'Trang bị nút báo cáo vi phạm cho người xem và quyền ngắt phiên live ngay lập tức cho bộ phận kiểm duyệt.') },
    @{ Step = 'Quy định lưu trữ dữ liệu và truy xuất sau phát sóng (Post-live)'; Actions = @('Lưu trữ toàn bộ bản ghi video, bình luận, giỏ hàng và nhật ký giao dịch của phiên live tối thiểu theo thời hạn luật định (tối thiểu 1-3 năm).', 'Thiết lập đầu mối cung cấp dữ liệu phiên live trong vòng 24 giờ khi có yêu cầu từ cơ quan quản lý thị trường hoặc Bộ Công Thương.') },
    @{ Step = 'Ban hành Quy chế livestream và đào tạo KOC/Nhân sự'; Actions = @('Công bố Quy chế livestream bán hàng công khai trên nền tảng và yêu cầu người bán/KOC ký xác nhận tuân thủ.', 'Tổ chức tập huấn danh sách phát ngôn bị cấm cho đội ngũ host/KOC định kỳ hàng quý.') }
)
$Rules = @(
    'Nguyên tắc định danh: Không tài khoản chưa định danh nào được phép mở tính năng gắn giỏ hàng bán hàng qua livestream.',
    'Quy tắc 3 công khai trên màn hình live: Công khai danh tính người bán/nhà tài trợ, công khai giá và điều kiện khuyến mại, công khai rủi ro/khuyến cáo sản phẩm đặc thù.',
    'Quy tắc phản ứng nhanh: Phải dừng phát sóng và ẩn giỏ hàng vi phạm ngay khi phát hiện dấu hiệu hàng giả hoặc quảng cáo sai sự thật.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng Quy chế Livestream bán hàng và định danh VNeID từ 2027'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
