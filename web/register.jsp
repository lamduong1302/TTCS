<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script>
        function validateForm() {
            const pass = document.getElementById("password").value;
            const confirm = document.getElementById("confirm").value;
            if (pass !== confirm) {
                alert("Mật khẩu không khớp!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <div class="container mt-5" style="max-width: 500px;">
        <h2 class="mb-4 text-center">Đăng ký</h2>

        <form method="post" action="register" onsubmit="return validateForm();">
            <div class="mb-3">
                <input class="form-control" name="username" placeholder="Tên đăng nhập" required>
            </div>
            <div class="mb-3">
                <input class="form-control" type="password" id="password" name="password" placeholder="Mật khẩu" required>
            </div>
            <div class="mb-3">
                <input class="form-control" type="password" id="confirm" placeholder="Nhập lại mật khẩu" required>
            </div>
            <div class="mb-3">
                <input class="form-control" name="email" type="email" placeholder="Email" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Đăng ký</button>
        </form>

        <% 
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
        %>
        <% if (error != null) { %>
            <div class="alert alert-danger mt-3"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="alert alert-success mt-3"><%= success %></div>
            <script>
                setTimeout(() => {
                    window.location.href = 'login.jsp';
                }, 2000); 
            </script>
        <% } %>

        <div class="mt-3 text-center">
            <a href="login.jsp">Đã có tài khoản? Đăng nhập</a>
        </div>
    </div>
</body>
</html>
