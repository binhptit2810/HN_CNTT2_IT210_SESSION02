# Bài 3 - Scope và Implicit Objects

## 1) Vì sao lỗi đăng nhập lưu Request Scope?
- `errorMessage` chỉ dùng cho một lần submit đăng nhập sai.
- Request scope tự mất sau request hiện tại, đúng yêu cầu "hiển thị một lần".
- Nếu lưu Session scope, lỗi sẽ còn ở các request sau và gây nhầm cho người dùng.

## 2) Vì sao `totalViewCount` lưu Application Scope?
- `totalViewCount` là dữ liệu dùng chung cho toàn hệ thống.
- Application scope (`ServletContext`) được chia sẻ cho tất cả user/session.
- Nếu lưu Session scope, mỗi nhân viên thấy một bộ đếm riêng, không còn là "tổng toàn hệ thống".

## 3) Race Condition và cách phòng tránh
Race Condition là hiện tượng nhiều request cùng cập nhật một dữ liệu chia sẻ mà không đồng bộ, làm mất dữ liệu.

Đoạn code `get -> increment -> set` có thể bị chen giữa các thread, nên kết quả tăng bị sai.

Cách sửa đã áp dụng:

```java
synchronized (application) {
    Integer count = (Integer) application.getAttribute("totalViewCount");
    if (count == null) count = 0;
    application.setAttribute("totalViewCount", count + 1);
}
```

`synchronized` đảm bảo mỗi thời điểm chỉ một thread được cập nhật bộ đếm.

