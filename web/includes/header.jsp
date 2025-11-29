<%@ page pageEncoding="UTF-8" %>
<%@ page import="model.User" %>
<%
    User headerUser = (User) session.getAttribute("user");
    Integer headerCartCount = (Integer) session.getAttribute("cartCount");
    if (headerCartCount == null) headerCartCount = 0;
    String headerCurrentPage = (String) request.getAttribute("headerCurrentPage");
    if (headerCurrentPage == null) {
        String uri = request.getRequestURI();
        if (uri.contains("home")) headerCurrentPage = "home";
        else if (uri.contains("my-tickets")) headerCurrentPage = "my-tickets";
        else if (uri.contains("cart")) headerCurrentPage = "cart";
        else headerCurrentPage = "";
    }
%>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600;700&display=swap');

    :root {
        --header-bg: rgba(26, 26, 26, 0.95);
        --header-highlight: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        --header-text: #ffffff;
        --header-accent: #ff6b6b;
    }

    .navbar {
        background: var(--header-bg) !important;
        backdrop-filter: blur(10px);
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.35);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .navbar-brand {
        font-size: 1.8rem;
        font-weight: 700;
        background: var(--header-highlight);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        letter-spacing: 0.5px;
    }

    .navbar-nav .nav-link {
        color: var(--header-text);
        font-weight: 500;
        margin: 0 0.3rem;
        padding: 0.6rem 1rem;
        transition: all 0.25s ease;
        border-radius: 999px;
        display: flex;
        align-items: center;
        gap: 0.35rem;
    }

    .navbar-nav .nav-link:hover,
    .navbar-nav .nav-link.active {
        color: #fff;
        background: rgba(255, 255, 255, 0.08);
        transform: translateY(-1px);
    }

    .navbar-nav .nav-link i {
        font-size: 1rem;
    }

    .badge-cart {
        position: absolute;
        top: -6px;
        right: -6px;
        background: var(--header-accent);
        border-radius: 999px;
        padding: 2px 8px;
        font-size: 0.7rem;
        color: #fff;
        border: 2px solid #1a1a1a;
    }

    .navbar-toggler {
        border: none;
        box-shadow: none !important;
    }

    .navbar-toggler-icon {
        filter: brightness(0) invert(1);
    }

    @media (max-width: 991px) {
        .navbar-nav .nav-link {
            margin: 0.25rem 0;
            border-radius: 12px;
        }
    }
</style>
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="home">
            <i class="bi bi-film"></i> CGG Cinema
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link <%= "home".equals(headerCurrentPage) ? "active" : "" %>" href="home">
                        <i class="bi bi-house-door"></i> Trang chủ
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <%= "today-movies".equals(headerCurrentPage) ? "active" : "" %>" href="today-movies?page=1">
                        <i class="bi bi-calendar-check"></i> Suất chiếu hôm nay
                    </a>
                </li>
                <% if (headerUser != null) { %>
                <li class="nav-item">
                    <a class="nav-link <%= "my-tickets".equals(headerCurrentPage) ? "active" : "" %>" href="my-tickets">
                        <i class="bi bi-ticket-perforated"></i> Vé của tôi
                    </a>
                </li>
                <% } %>
                <li class="nav-item">
                    <a class="nav-link position-relative <%= "cart".equals(headerCurrentPage) ? "active" : "" %>" href="<%= (headerUser != null) ? "cart.jsp" : "login.jsp" %>">
                        <i class="bi bi-cart3"></i> Giỏ hàng
                        <% if (headerCartCount > 0) { %>
                        <span class="badge-cart"><%= headerCartCount %></span>
                        <% } %>
                    </a>
                </li>
                <% if (headerUser != null) { %>
                <li class="nav-item">
                    <a class="nav-link text-warning">
                        <i class="bi bi-person-circle"></i> <strong><%= headerUser.getUsername() %></strong>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="logout">Đăng xuất</a>
                </li>
                <% } else { %>
                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">Đăng nhập</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="register.jsp">Đăng ký</a>
                </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>

