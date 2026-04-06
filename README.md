# Session02 - Mini Portal Nhân sự

## Tài khoản demo
- `hr_manager` / `hr123`
- `hr_staff` / `staff456`

## URL chính
- `/login`
- `/employees`
- `/employees/{code}` (VD: `NV001`)
- `/events/search`

## Build WAR (Maven)
```powershell
mvn clean package
```

File WAR: `target/session02.war`

## Ghi chú
- Sử dụng Spring MVC Java Config + JSP/JSTL Jakarta (`jakarta.tags.*`).
- Các trang cần đăng nhập đều kiểm tra session.
- Lỗi được xử lý bằng `@ControllerAdvice` và hiển thị qua `error.jsp`.

