<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JavaBean Demo - Nông Sản Việt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 40px 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            background: linear-gradient(135deg, #2c5f2d 0%, #1a3a1b 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(44, 95, 45, 0.3);
        }

        .header h1 {
            font-size: 32px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .section h2 {
            color: #2c5f2d;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #2c5f2d;
        }

        .demo-box {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin: 15px 0;
            border-left: 4px solid #2c5f2d;
        }

        .demo-box h3 {
            color: #2c5f2d;
            margin-bottom: 10px;
            font-size: 18px;
        }

        .demo-box p {
            margin: 8px 0;
            line-height: 1.6;
        }

        .code {
            background: #2d2d2d;
            color: #f8f8f2;
            padding: 15px;
            border-radius: 6px;
            font-family: 'Courier New', monospace;
            font-size: 14px;
            overflow-x: auto;
            margin: 10px 0;
        }

        .badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin: 5px;
        }

        .badge-success {
            background: #d4edda;
            color: #155724;
        }

        .badge-info {
            background: #d1ecf1;
            color: #0c5460;
        }

        .badge-warning {
            background: #fff3cd;
            color: #856404;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }

        table th {
            background: #2c5f2d;
            color: white;
            padding: 12px;
            text-align: left;
        }

        table td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }

        table tr:hover {
            background: #f8f9fa;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 24px;
            background: #2c5f2d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            background: #1a3a1b;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <!-- Khởi tạo JavaBeans -->
    <jsp:useBean id="formatUtils" class="bean.FormatUtils" scope="page"/>
    <jsp:useBean id="validationUtils" class="bean.ValidationUtils" scope="page"/>

    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>
                <i class="fas fa-code"></i>
                JavaBean Demo - Nông Sản Việt
            </h1>
            <p style="margin-top: 10px; opacity: 0.9;">
                Demonstration of JavaBean usage in JSP
            </p>
        </div>

        <!-- Section 1: FormatUtils Bean -->
        <div class="section">
            <h2><i class="fas fa-paint-brush"></i> FormatUtils Bean</h2>
            
            <div class="demo-box">
                <h3>Currency Formatting</h3>
                <div class="code">&lt;jsp:useBean id="formatUtils" class="bean.FormatUtils"/&gt;
${formatUtils.formatCurrency(150000)}</div>
                <p><strong>Output:</strong> ${formatUtils.formatCurrency(150000)}</p>
            </div>

            <div class="demo-box">
                <h3>Weight Formatting</h3>
                <div class="code">${formatUtils.formatKg(2.5)}</div>
                <p><strong>Output:</strong> ${formatUtils.formatKg(2.5)}</p>
            </div>

            <div class="demo-box">
                <h3>Number Formatting</h3>
                <div class="code">${formatUtils.formatNumber(1234567.89)}</div>
                <p><strong>Output:</strong> ${formatUtils.formatNumber(1234567.89)}</p>
            </div>

            <div class="demo-box">
                <h3>Text Truncation</h3>
                <div class="code">${formatUtils.truncate("Đây là một đoạn text rất dài cần được rút gọn", 30)}</div>
                <p><strong>Output:</strong> ${formatUtils.truncate("Đây là một đoạn text rất dài cần được rút gọn", 30)}</p>
            </div>

            <div class="demo-box">
                <h3>Capitalize</h3>
                <div class="code">${formatUtils.capitalize("nông sản việt")}</div>
                <p><strong>Output:</strong> ${formatUtils.capitalize("nông sản việt")}</p>
            </div>
        </div>

        <!-- Section 2: ValidationUtils Bean -->
        <div class="section">
            <h2><i class="fas fa-check-circle"></i> ValidationUtils Bean</h2>
            
            <div class="demo-box">
                <h3>Email Validation</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Email</th>
                            <th>Valid?</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>user@example.com</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidEmail('user@example.com')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        <tr>
                            <td>invalid-email</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidEmail('invalid-email')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="demo-box">
                <h3>Phone Validation (Vietnam)</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Phone Number</th>
                            <th>Valid?</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>0901234567</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidPhone('0901234567')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        <tr>
                            <td>123456</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidPhone('123456')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="demo-box">
                <h3>Username Validation</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Username</th>
                            <th>Valid?</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>user123</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidUsername('user123')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        <tr>
                            <td>ab</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isValidUsername('ab')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-check"></i> Valid
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-times"></i> Invalid (too short)
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="demo-box">
                <h3>Password Strength</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Password</th>
                            <th>Strong?</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Password123</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isStrongPassword('Password123')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-shield-alt"></i> Strong
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-exclamation-triangle"></i> Weak
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        <tr>
                            <td>12345</td>
                            <td>
                                <c:choose>
                                    <c:when test="${validationUtils.isStrongPassword('12345')}">
                                        <span class="badge badge-success">
                                            <i class="fas fa-shield-alt"></i> Strong
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning">
                                            <i class="fas fa-exclamation-triangle"></i> Weak
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Section 3: Model Beans -->
        <div class="section">
            <h2><i class="fas fa-database"></i> Model JavaBeans</h2>
            
            <div class="demo-box">
                <h3>Available Model Beans</h3>
                <ul style="line-height: 2;">
                    <li><span class="badge badge-info">model.User</span> - User account information</li>
                    <li><span class="badge badge-info">model.Product</span> - Product information with formatting helpers</li>
                    <li><span class="badge badge-info">model.Order</span> - Order information with status helpers</li>
                    <li><span class="badge badge-info">model.OrderItem</span> - Order item details</li>
                    <li><span class="badge badge-info">model.cart.Cart</span> - Shopping cart</li>
                    <li><span class="badge badge-info">model.cart.CartItem</span> - Cart item</li>
                </ul>
            </div>

            <div class="demo-box">
                <h3>Example: Using Product Bean</h3>
                <div class="code">&lt;jsp:useBean id="product" class="model.Product"/&gt;
&lt;jsp:setProperty name="product" property="name" value="Gạo ST25"/&gt;
&lt;jsp:setProperty name="product" property="price" value="150000"/&gt;

${product.name} - ${product.formattedPricePerKg}</div>
            </div>
        </div>

        <!-- Section 4: Usage Guide -->
        <div class="section">
            <h2><i class="fas fa-book"></i> Usage Guide</h2>
            
            <div class="demo-box">
                <h3>1. Declare JavaBean in JSP</h3>
                <div class="code">&lt;jsp:useBean id="formatUtils" class="bean.FormatUtils" scope="page"/&gt;</div>
                <p><strong>Scopes:</strong> page, request, session, application</p>
            </div>

            <div class="demo-box">
                <h3>2. Set Properties</h3>
                <div class="code">&lt;jsp:setProperty name="product" property="name" value="Gạo ST25"/&gt;</div>
            </div>

            <div class="demo-box">
                <h3>3. Get Properties with EL</h3>
                <div class="code">${product.name}
${product.formattedPricePerKg}
${formatUtils.formatCurrency(150000)}</div>
            </div>

            <div class="demo-box">
                <h3>4. Use in Servlet</h3>
                <div class="code">FormatUtils formatUtils = new FormatUtils();
String formatted = formatUtils.formatCurrency(150000);
request.setAttribute("formattedPrice", formatted);</div>
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/home" class="back-link">
            <i class="fas fa-arrow-left"></i> Về trang chủ
        </a>
    </div>
</body>
</html>
