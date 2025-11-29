<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String paymentMethod = request.getParameter("paymentMethod");
    String bookingIds = request.getParameter("bookingIds");
    String totalAmount = request.getParameter("totalAmount");
    
    if (paymentMethod == null) paymentMethod = "Unknown";
    if (bookingIds == null) bookingIds = "";
    if (totalAmount == null) totalAmount = "0";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán <%= paymentMethod %> - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .payment-window {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 500px;
            width: 90%;
            text-align: center;
        }
        .payment-icon {
            font-size: 4rem;
            margin-bottom: 20px;
        }
        .countdown {
            font-size: 3rem;
            font-weight: bold;
            color: #007bff;
            margin: 20px 0;
        }
        .progress-bar-container {
            height: 10px;
            background: #e9ecef;
            border-radius: 5px;
            overflow: hidden;
            margin: 20px 0;
        }
        .progress-bar {
            height: 100%;
            background: linear-gradient(90deg, #28a745, #20c997);
            transition: width 0.5s ease;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="payment-window">
        <div class="payment-icon">
            <% if ("PayPal".equals(paymentMethod)) { %>
                <i class="bi bi-paypal text-primary"></i>
            <% } else { %>
                <i class="bi bi-credit-card text-success"></i>
            <% } %>
        </div>
        <h2>Đang xử lý thanh toán <%= paymentMethod %></h2>
        <p class="text-muted">Vui lòng đợi trong giây lát...</p>
        
        <div class="countdown" id="countdown">15</div>
        <div class="progress-bar-container">
            <div class="progress-bar" id="progressBar" style="width: 0%"></div>
        </div>
        
        <div class="alert alert-info mt-4">
            <i class="bi bi-info-circle"></i> Đây là trang thanh toán mô phỏng. 
            Trong môi trường thực tế, bạn sẽ được chuyển đến cổng thanh toán <%= paymentMethod %>.
        </div>
        
        <input type="hidden" id="paymentMethod" value="<%= paymentMethod %>">
        <input type="hidden" id="bookingIds" value="<%= bookingIds %>">
        <input type="hidden" id="totalAmount" value="<%= totalAmount %>">
    </div>

    <script>
        let timeLeft = 15;
        const countdownEl = document.getElementById('countdown');
        const progressBar = document.getElementById('progressBar');
        const paymentMethod = document.getElementById('paymentMethod').value;
        const bookingIds = document.getElementById('bookingIds').value;
        const totalAmount = document.getElementById('totalAmount').value;
        
        const interval = setInterval(() => {
            timeLeft--;
            countdownEl.textContent = timeLeft;
            const progress = ((15 - timeLeft) / 15) * 100;
            progressBar.style.width = progress + '%';
            
            if (timeLeft <= 0) {
                clearInterval(interval);
                // Simulate successful payment
                completePayment();
            }
        }, 1000);
        
        function completePayment() {
            countdownEl.textContent = '✓';
            countdownEl.style.color = '#28a745';
            progressBar.style.width = '100%';
            
            // Show success message
            setTimeout(() => {
                document.querySelector('.payment-window').innerHTML = 
                    '<div class="text-center"><div class="payment-icon"><i class="bi bi-check-circle text-success" style="font-size: 4rem;"></i></div>' +
                    '<h2 class="text-success">Thanh toán thành công!</h2>' +
                    '<p class="text-muted">Đang chuyển hướng...</p></div>';
            }, 500);
            
            // Call payment callback via AJAX to update booking status
            const callbackUrl = paymentMethod === 'PayPal' 
                ? 'paypal-callback?paymentId=PAYID-MOCK123&PayerID=MOCKPAYER&token=' + new Date().getTime()
                : 'vnpay-callback?vnp_ResponseCode=00&vnp_TransactionStatus=00&vnp_TxnRef=' + (bookingIds.split(',')[0] || '');
            
            // Process payment completion
            fetch(callbackUrl, {
                method: 'GET',
                credentials: 'same-origin',
                redirect: 'manual'
            })
            .then(response => {
                // Wait a moment then close and redirect
                setTimeout(() => {
                    if (window.opener && !window.opener.closed) {
                        window.opener.location.href = 'my-tickets';
                        window.close();
                    } else {
                        window.location.href = 'my-tickets';
                    }
                }, 1000);
            })
            .catch(error => {
                console.error('Payment callback error:', error);
                // Still redirect even if callback fails
                setTimeout(() => {
                    if (window.opener && !window.opener.closed) {
                        window.opener.location.href = 'my-tickets';
                        window.close();
                    } else {
                        window.location.href = 'my-tickets';
                    }
                }, 1000);
            });
        }
    </script>
</body>
</html>

