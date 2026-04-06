# Giỏi 4 - Báo cáo bảo mật (JSTL/EL/XSS)

## 1) XSS là gì? Vì sao `c:out` an toàn hơn?
XSS là lỗ hổng cho phép chèn và chạy mã JavaScript độc hại trên trình duyệt khi hiển thị dữ liệu người dùng nhập.

- `${keyword}` có thể render HTML thô.
- `<c:out value="${keyword}"/>` (mặc định `escapeXml=true`) sẽ escape ký tự đặc biệt.

Nếu input là `<script>alert(1)</script>`:

- Render thô: `<script>alert(1)</script>` -> script chạy.
- Qua `c:out`: `&lt;script&gt;alert(1)&lt;/script&gt;` -> chỉ hiển thị văn bản.

## 2) `c:if` và `c:choose` khác nhau thế nào?
- `c:if`: dùng cho một điều kiện đơn.
- `c:choose`/`c:when`/`c:otherwise`: dùng cho nhiều nhánh loại trừ nhau (if/else if/else).

Trong bài này, phần "Giá vé" và "Vé còn lại" nên dùng `c:choose` vì có nhiều trạng thái và chỉ nên hiển thị một nhánh.

## 3) `c:url` so với hardcode `href`
`c:url` tự thêm context path, tránh sai link khi đổi môi trường deploy.

- Hardcode: `/events/1/book` có thể sai khi ứng dụng deploy dưới `/ticketing`.
- Dùng `c:url` sẽ sinh đúng `/ticketing/events/1/book`.

## 4) Đã áp dụng trong `search.jsp`
- Không dùng scriptlet.
- Dùng `c:forEach`, `c:if`, `c:choose`, `c:url`, `c:out`, `fmt:formatNumber`, `fn:length`, `fn:toUpperCase`.
- Dùng URI JSTL Jakarta: `jakarta.tags.core`, `jakarta.tags.fmt`, `jakarta.tags.functions`.

