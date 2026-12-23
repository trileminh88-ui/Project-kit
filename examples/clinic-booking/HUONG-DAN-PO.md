# Hướng dẫn PO review PRD mẫu

Bạn được nhờ review **cách bộ kit viết PRD**, thông qua một PRD mẫu. Dự án trong mẫu là giả lập, nên bạn không cần kiểm tra nghiệp vụ phòng khám có đúng ngoài đời hay không. Điều cần biết là: nếu nhận một PRD viết theo cách này, bạn có dùng được để làm việc không.

Bạn không cần cài gì. Xem thì không cần tài khoản, comment thì cần tài khoản GitHub.

## 1. Hiểu context

**Bộ kit là gì.** Một bộ skill để Claude hỗ trợ PM, PO và BA làm tài liệu dự án phần mềm. Luồng chính: tài liệu đầu vào (hợp đồng, brief, họp) → context dự án → phân tích hệ thống → **PRD** → epic hoặc user story. Bạn đang review bước PRD.

**Nguyên tắc.**
- Claude không được tự giả định. Mỗi ý phải có nguồn, thiếu nguồn thì để mở và đặt câu hỏi.
- **PO kiểm soát PRD**: nội dung, mức ưu tiên và cách chia nhỏ. PM kiểm tra khớp với scope, hợp đồng và thời hạn.
- Ý kiến riêng của Claude nằm trong bảng Insights, không lẫn vào yêu cầu.

**Dự án mẫu.** Một phòng khám có 4 chi nhánh đang nhận lịch hẹn qua điện thoại và ghi vào Excel, nên hay bị trùng lịch. Họ thuê làm web đặt lịch. Trong mẫu, Tuan là PM, Jade là PO, Hoa là khách hàng, Mai là lễ tân, Binh là IT của khách.

**Cách đọc ký hiệu.**

| Ký hiệu | Nghĩa |
|---|---|
| `REQ-01` | Một yêu cầu trong PRD |
| `CTX-02.1` | Một mục trong [context dự án](01-context.md) |
| `SA-08` | Một mục trong [bản phân tích](02-system-analysis.md) |
| `D1, Hoa, 00:14:00` | Lời Hoa nói ở phút 14 trong [buổi họp](03-meeting-2027-01-08.md) |
| `Inherited` | Lấy từ tài liệu đã duyệt |
| `Proposed` | Có nguồn, đang chờ PM và PO xác nhận |
| `Open` | Chưa rõ hoặc đang mâu thuẫn, cần người trả lời |

## 2. Đọc PRD

Mở [PRD mẫu](04-PRD-01-online-booking.md) và đọc theo thứ tự này:

1. **Mục 1 đến 4**: vấn đề, mục tiêu, phạm vi. Đọc xong bạn có nói lại được PRD này làm gì không?
2. **Mục 7, Requirements**: phần quan trọng nhất. Chọn 2 hoặc 3 dòng rồi lần theo cột Source về buổi họp hoặc bản phân tích.
3. **Mục 11, Open questions**: các câu hỏi có đúng là những điều PO phải làm rõ không?
4. **Mục 13, Proposed breakdown**: cách chia story và lý do tách có hợp lý không?

Các mục còn lại đọc lướt là đủ.

**Những chỗ cố ý để dở**, không phải lỗi: mọi dòng đều chờ xác nhận, thời hạn hủy lịch mâu thuẫn (24 giờ hoặc 2 giờ), mục tiêu chưa có ngày, vài ràng buộc chưa ai trả lời. Mẫu muốn cho thấy PRD xử lý thông tin thiếu như thế nào.

## 3. Trả lời 6 câu hỏi

1. Bạn có lần được mỗi yêu cầu về người đã nói ra nó không? Việc đó có đáng để thêm các cột Source, Status và Confirmed by không?
2. PO quyết định nội dung, ưu tiên và cách chia nhỏ, PM kiểm tra scope, hợp đồng và thời hạn. Cách chia này có khớp với cách bạn làm việc không?
3. Quy tắc nghiệp vụ, phân quyền, dữ liệu và yêu cầu phi chức năng nằm chung một bảng `REQ`, phân biệt bằng cột Type. Bạn thấy dễ đọc, hay muốn tách bảng?
4. Có thông tin nào designer, dev hoặc QA hay hỏi bạn mà PRD này thiếu không?
5. PRD và phần chia story được duyệt thành hai bước riêng. Bạn có cần cả hai bước không?
6. Bạn có ghi chú bằng Obsidian không? Nếu có, phần thuộc tính ở đầu file là đủ, hay bạn cần link kiểu `[[...]]`?

## 4. Comment

**Trả lời 6 câu hỏi và nhận xét chung**
1. Mở [PR 12](https://github.com/trileminh88-ui/project-kit/pull/12) và đăng nhập GitHub.
2. Kéo xuống ô comment ở cuối trang, dán mẫu dưới đây, điền rồi bấm **Comment**.

```text
Review PRD mẫu, vai trò PO

1. Lần theo nguồn:
2. Phân vai PO và PM:
3. Một bảng REQ chung:
4. Thông tin còn thiếu:
5. Duyệt hai bước:
6. Obsidian:

Kết luận: Dùng được / Dùng được sau khi sửa / Chưa dùng được
Điều cần sửa nhất:
```

**Góp ý vào một dòng cụ thể** (không bắt buộc)
1. Mở [PRD mẫu trong tab Files changed](https://github.com/trileminh88-ui/project-kit/pull/12/files#diff-7ad2f53229336f8aa3a02c3da8f08d18bfc4aa59af50601e0276eb0b630b006e).
2. Rê chuột vào dòng cần góp ý, bấm dấu **+** màu xanh, viết comment.
3. Chọn **Add single comment** để gửi ngay. Nếu chọn **Start a review**, nhớ gửi cả lượt review ở cuối, nếu không người khác chưa thấy comment của bạn.

Một góp ý dễ xử lý nhất khi nói rõ ba điều, ví dụ: "REQ-10: nên là Should, vì quản lý cần số liệu này mỗi tháng."
- dòng nào (mã `REQ` hoặc số mục)
- muốn đổi thành gì
- vì sao

Không có tài khoản GitHub thì điền mẫu trên và gửi cho người đã nhờ bạn review.

**Repo này công khai, ai cũng đọc được comment.** Đừng nhắc tên khách hàng, dự án thật, giá hay dữ liệu cá nhân.

## 5. Sau khi bạn comment

Góp ý được sửa vào skill hoặc trả lời ngay trên PR. Nếu góp ý của PO khác với quyết định trước đó của PM, hai bên thống nhất trước khi sửa. PM merge PR khi cả hai đã đồng ý, và các skill epic và user story sẽ được làm tiếp dựa trên cách viết PRD này.
