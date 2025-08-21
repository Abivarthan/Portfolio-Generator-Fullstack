<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Portfolio Generator - Register</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #1A1C29;
        color: #F5F5F7;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }
    
    .nav-bar {
        padding: 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: rgb(207, 205, 205);
    }
    
    .nav-bar h1 {
        font-size: 42px;
        font-weight: 600;
        color: #1A1C29;
    }
    
    .main-container {
        flex: 1;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 40px 20px;
    }
    
    .auth-container {
        width: 100%;
        max-width: 500px;
        background-color: #2A2D3E;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
    }
    
    .auth-header {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .auth-header h2 {
        font-size: 28px;
        margin-bottom: 10px;
        color: #F5F5F7;
    }
    
    .form-group {
        margin-bottom: 25px;
    }
    
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: #D1D1D6;
    }
    
    input {
        width: 100%;
        padding: 14px 16px;
        border: 1px solid #3D4052;
        border-radius: 8px;
        background-color: #36394A;
        color: #F5F5F7;
        font-size: 16px;
        transition: all 0.3s ease;
    }
    
    input:focus {
        outline: none;
        border-color: #4a90e2;
        box-shadow: 0 0 0 2px rgba(74, 144, 226, 0.2);
    }
    
    .btn-register {
        padding: 14px 24px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        width: 100%;
        background-color: #4a90e2;
        color: white;
        margin-top: 10px;
    }
    
    .btn-register:hover {
        background-color: #3a7bc8;
        box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
    }
    
    .footer {
        background-color: #111;
        color: #ddd;
        padding: 20px;
        text-align: center;
        font-size: 14px;
    }
    
    .auth-footer {
        margin-top: 20px;
        text-align: center;
    }
    
    .auth-footer a {
        color: #4a90e2;
        text-decoration: none;
        transition: color 0.3s ease;
    }
    
    .auth-footer a:hover {
        color: #3a7bc8;
        text-decoration: underline;
    }
    
    .password-hint {
        font-size: 12px;
        color: #A1A1AA;
        margin-top: 5px;
    }
    
    @media (max-width: 600px) {
        .auth-container {
            padding: 30px 20px;
        }
    }
</style>
</head>
<body>
    <nav class="nav-bar">
        <h1>Portfolio-Generator</h1>
    </nav>
    
    <div class="main-container">
        <div class="auth-container">
            <div class="auth-header">
                <h2>Create Your Account</h2>
                <p>Start building your professional portfolio</p>
            </div>
            
            <form id="registerForm" action="register" method="post">
                <div class="form-group">
                    <label for="username">Full Name</label>
                    <input type="text" id="username" name="username" required placeholder="Enter your full name" />
                </div>

                <div class="form-group">
                    <label for="contactno">Phone Number</label>
                    <input type="text" id="contactno" name="contactno" placeholder="Enter your phone number" />
                </div>
                
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required placeholder="Enter your email address" />
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required placeholder="Create a password" />
                    <p class="password-hint">Use at least 8 characters with a mix of letters and numbers</p>
                </div>

                <button type="submit" class="btn-register">Register</button>
            </form>
            
            <% String error = (String) request.getAttribute("error");
   if (error != null) { %>
   <p style="color:red; text-align:center; margin-top:15px;"><%= error %></p>
<% } %>

<% String success = (String) request.getAttribute("success");
   if (success != null) { %>
   <p style="color:green; text-align:center; margin-top:15px;"><%= success %></p>
<% } %>
            
            
            <div class="auth-footer">
                <p>Already have an account? <a href="login.jsp">Login here</a></p>
            </div>
        </div>
    </div>
    
    <footer class="footer">
        <p>&copy; <span id="year"></span> Portfolio Generator. All rights reserved.</p>
    </footer>
    
    <script>
        document.getElementById("year").textContent = new Date().getFullYear();
    </script>
</body>
</html>