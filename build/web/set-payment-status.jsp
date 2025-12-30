<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    session.setAttribute("paymentStatus", "Chờ thanh toán");

    String amount = request.getParameter("amount");

    String redirectUrl = "http://sandbox.vnpayment.vn/tryitnow/Home/CreateOrder"
        + "?Amount=" + amount
        + "&OrderDescription=Thanh+toan+ve+CGG+Cinema"
        + "&OrderType=billpayment"
        + "&Locale=vn"
        + "&BankCode=VNPAYQR";

    response.sendRedirect(redirectUrl);
%>
