# Hướng dẫn dùng thử bộ kit

Dành cho PM, PO, BA và người chưa quen dùng dòng lệnh. Bản tiếng Anh ngắn gọn nằm ở mục [Try it](README.md#try-it) trong README.

Bạn sẽ tạo một thư mục thử trên máy mình, cài kit vào đó, rồi để Claude dựng một dự án giả lập từ brief có sẵn. Không ảnh hưởng tới dự án thật nào.

**Bộ kit đang ở giai đoạn đầu** và chưa được thử trên dự án thật. Skill nào dùng được thì có chữ **Ready** trong [Catalog](README.md#kit-skills). Các phần QA, dev, design, release chưa có; governance mới có `raid-log`.

## 1. Chuẩn bị

| Cần có | Ghi chú |
|---|---|
| Tài khoản Claude trả phí (Pro trở lên) | Gói miễn phí không có Claude Code |
| Ứng dụng Claude trên máy tính, hoặc Claude Code trong terminal | [Tải ứng dụng](https://code.claude.com/docs/en/desktop-quickstart) hoặc [cài bản terminal](https://code.claude.com/docs/en/setup) |
| Git | macOS: gõ `git --version` trong Terminal, máy sẽ hỏi cài nếu thiếu. Windows: cài [Git for Windows](https://git-scm.com/downloads/win), có kèm **Git Bash** |

## 2. Cài kit

Mở **Terminal** (macOS) hoặc **Git Bash** (Windows; không dùng PowerShell cho bước này). Dán lần lượt:

```bash
cd ~
git clone https://github.com/trileminh88-ui/project-kit.git
git init kit-trial
cd kit-trial
../project-kit/install.sh --agents core ba
cp ../project-kit/examples/try-it/brief.md .
```

Bây giờ trong thư mục cá nhân của bạn có hai thư mục:

- `project-kit`: bản tải về của bộ kit. Không làm việc trong này.
- `kit-trial`: dự án thử, đã cài kit và có sẵn `brief.md`.

Cài đúng thì bạn thấy các dòng `Installed ...` cho các skill và 2 agent (`kit-lead`, `kit-ba`).

**Không dùng được dòng lệnh?** Trên [trang GitHub của kit](https://github.com/trileminh88-ui/project-kit), chọn **Code > Download ZIP** rồi giải nén. Tạo thư mục `kit-trial`, trong đó tạo `.claude/skills`, rồi chép từng thư mục skill trong `kits/core` và `kits/ba` (thư mục nào có file `SKILL.md`) vào đó. Chép cả `examples/try-it/brief.md` vào `kit-trial`. Cách này không có agent. Kit sẽ báo thư mục chưa có Git và hỏi có tiếp tục không, bạn trả lời có.

## 3. Mở dự án thử

- **Ứng dụng Claude**: mở tab **Code**, chọn môi trường **Local**, chọn **Open folder…** rồi chọn thư mục `kit-trial`.
- **Terminal**: đang ở trong `kit-trial`, gõ `claude`.

Nếu Claude hỏi có tin tưởng thư mục này không, hãy đồng ý. Không đồng ý thì phần chặn agent ghi sai thư mục sẽ không chạy.

Gõ `/` và tìm `project-kit`. Thấy nó trong danh sách là cài thành công.

## 4. Khởi tạo dự án

Gõ:

```text
/project-kit init
```

Claude trả lời theo ngôn ngữ bạn dùng, nên cứ viết tiếng Việt. Tài liệu tạo ra mặc định là tiếng Anh. Gợi ý trả lời cho dự án thử:

| Claude hỏi về | Trả lời |
|---|---|
| Có khởi tạo ở thư mục này không | Có |
| Tên dự án | Meeting room booking |
| Loại dự án | Nội bộ, không có khách hàng |
| Làm một mình hay theo nhóm | Một mình (`solo`) |
| Giai đoạn | `discovery` |
| Tài liệu đầu vào | `brief.md` |
| Tracker, thiết kế, CI, môi trường | Chưa có |
| Câu nào chưa biết | "Chưa biết". Kit ghi lại thành câu hỏi mở, không tự đoán |

Kit chưa ghi gì cho tới khi đưa bản tóm tắt và bạn đồng ý. Sau đó bạn sẽ có file cấu hình `.project-kit.yml` và thư mục `docs/` chứa context, RAID, RACI và danh sách câu hỏi mở.

**Điều nên kiểm tra:** brief cố ý ghi hai con số khác nhau về việc đặt phòng trước bao lâu (30 và 90 ngày). Kit phải chỉ ra mâu thuẫn này và hỏi bạn, không được tự chọn một số.

## 5. Làm tiếp

Gõ từng câu, xong câu này mới sang câu sau:

1. `Xác nhận context cùng tôi`: Claude đi qua từng mục, bạn xác nhận hoặc sửa. Cần duyệt phạm vi (CTX-02) trước khi viết PRD.
2. `/project-kit`: xem dự án đang ở đâu và việc tiếp theo là gì. Gõ lại bất cứ lúc nào bị lạc.
3. `Viết PRD cho việc đặt phòng`: ra danh sách yêu cầu có mã và nguồn, câu hỏi mở và đề xuất chia thành user story. Trả lời các câu hỏi, rồi duyệt PRD và phần chia story. Đây là hai lần duyệt riêng.
4. `Viết user story và AC cho việc đặt phòng`: ra một user story có tiêu chí nghiệm thu, dựa trên PRD bạn vừa duyệt. Nếu PRD hoặc phần chia story chưa được duyệt, kit phải dừng và báo còn thiếu gì. Chỗ nào thiếu thông tin thì kit đánh dấu, không tự điền.

Muốn xem trước một PRD hoàn chỉnh trông thế nào, mở [PRD mẫu về đặt lịch phòng khám](examples/clinic-booking/04-PRD-01-online-booking.md).

Ngay cả khi dùng thử, bạn vẫn là người duyệt. Claude chuẩn bị và hỏi, không tự duyệt, không tự push.

## 6. Khi gặp trục trặc

| Hiện tượng | Cách xử lý |
|---|---|
| Không thấy `/project-kit` | Kiểm tra đã mở đúng thư mục `kit-trial`, rồi đóng và mở lại phiên Claude |
| `install.sh: No such file or directory` | Bạn đang không đứng trong `kit-trial`. Gõ `cd ~/kit-trial` rồi chạy lại |
| `Permission denied` | Chạy `bash ../project-kit/install.sh --agents core ba` |
| `Sub-kit '...' has no skills yet` | Không phải lỗi. Phần đó chưa được xây |
| Cài nhầm vào thư mục `project-kit` | Xóa thư mục `.claude` trong đó, vào `kit-trial` rồi cài lại |

## 7. Cập nhật và gỡ bỏ

Lấy bản mới (lệnh cài sẽ ghi đè các skill cũ, tài liệu trong `docs/` giữ nguyên):

```bash
cd ~/project-kit
git pull
cd ~/kit-trial
../project-kit/install.sh --agents core ba
```

Gỡ bỏ: xóa hai thư mục `kit-trial` và `project-kit`. Kit không cài gì ở chỗ khác khi bạn làm theo hướng dẫn này.

## 8. Trước khi dùng cho dự án thật

- Dùng repository **private** của dự án đó. Repository của bộ kit là public, không đưa tài liệu dự án vào đây.
- Kiểm tra hợp đồng hoặc NDA có cho phép dùng AI với tài liệu của khách không.
- Một người, thường là PM, chạy init rồi push. Người khác clone repository của dự án, không init lại.
- Commit cả `.claude/` để mọi người có cùng phiên bản kit.

Góp ý: tạo [issue trên GitHub](https://github.com/trileminh88-ui/project-kit/issues), ghi bạn đã gõ gì, mong đợi gì và nhận được gì. Không dán tên khách hàng hay nội dung tài liệu thật.
