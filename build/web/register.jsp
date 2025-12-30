<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #e50914;
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: var(--gradient-1);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .register-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 500px;
            width: 100%;
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .register-header h2 {
            background: var(--gradient-2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: bold;
            margin-bottom: 10px;
        }
        
        .form-control {
            border-radius: 10px;
            border: 2px solid #e0e0e0;
            padding: 12px 20px;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(229, 9, 20, 0.25);
        }
        
        .btn-register {
            background: var(--gradient-2);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: all 0.3s;
        }
        
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(245, 87, 108, 0.4);
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
        }
        
        .login-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
    <script>
        function validateForm() {
            const pass = document.getElementById("password").value;
            const confirm = document.getElementById("confirm").value;
            if (pass !== confirm) {
                alert("Mật khẩu không khớp!");
                return false;
            }
            if (pass.length < 6) {
                alert("Mật khẩu phải có ít nhất 6 ký tự!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <h2><i class="bi bi-film"></i> CGG Cinema</h2>
            <p class="text-muted">Tạo tài khoản mới</p>
        </div>

        <form method="post" action="register" onsubmit="return validateForm();">
            <div class="mb-3">
                <label class="form-label"><i class="bi bi-person"></i> Tên đăng nhập</label>
                <input class="form-control" name="username" placeholder="Nhập tên đăng nhập" required>
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="bi bi-envelope"></i> Email</label>
                <input class="form-control" name="email" type="email" placeholder="Nhập email" required>
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="bi bi-lock"></i> Mật khẩu</label>
                <input class="form-control" type="password" id="password" name="password" placeholder="Nhập mật khẩu (tối thiểu 6 ký tự)" required>
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="bi bi-lock-fill"></i> Xác nhận mật khẩu</label>
                <input class="form-control" type="password" id="confirm" placeholder="Nhập lại mật khẩu" required>
            </div>
            <button type="submit" class="btn btn-register">
                <i class="bi bi-person-plus"></i> Đăng ký
            </button>
        </form>

        <% 
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
        %>
        <% if (error != null) { %>
            <div class="alert alert-danger mt-3" role="alert">
                <i class="bi bi-exclamation-triangle"></i> <%= error %>
            </div>
        <% } else if (success != null) { %>
            <div class="alert alert-success mt-3" role="alert">
                <i class="bi bi-check-circle"></i> <%= success %>
            </div>
            <script>
                setTimeout(() => {
                    window.location.href = 'login.jsp';
                }, 2000); 
            </script>
        <% } %>

        <div class="login-link">
            <p class="mb-0">Đã có tài khoản? <a href="login.jsp">Đăng nhập ngay</a></p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
