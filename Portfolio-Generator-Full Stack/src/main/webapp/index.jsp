<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Portfolio Generator - Authentication</title>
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
        margin-bottom: 20px;
    }
    
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: #D1D1D6;
    }
    
    input, textarea {
        width: 100%;
        padding: 12px 15px;
        border: 1px solid #3D4052;
        border-radius: 8px;
        background-color: #36394A;
        color: #F5F5F7;
        font-size: 16px;
        transition: all 0.3s ease;
    }
    
    input:focus, textarea:focus {
        outline: none;
        border-color: #4a90e2;
        box-shadow: 0 0 0 2px rgba(74, 144, 226, 0.2);
    }
    
    .btn-group {
        display: flex;
        justify-content:center;
        align-items:center;
        gap: 15px;
        margin-top: 30px;
    }
    
    button {
        padding: 12px 24px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        flex: 1;
    }
    
    .btn-primary {
        background-color: #4a90e2;
        color: white;
    }
    
    .btn-primary:hover {
        background-color: #3a7bc8;
        box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
    }
    
    .btn-secondary {
        background-color: #4a90e2;
        color: #F5F5F7;
    }
    
    .btn-secondary:hover {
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
    
    @media (max-width: 600px) {
        .auth-container {
            padding: 30px 20px;
        }
        
        .btn-group {
            flex-direction: column;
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
                <h2>Welcome to Portfolio Generator</h2>
                <p>Create your professional portfolio in minutes</p>
            </div>
            
            <div class="btn-group">
                <a href="register.jsp"><button class="btn-primary">Register</button></a>
                <a href="login.jsp"><button class="btn-secondary">Login</button></a>
            </div>
        </div>
    </div>
    
    <footer class="footer">
        <p>&copy; <span id="year"></span> Abivarthan Portfolio Generator. All rights reserved.</p>
    </footer>
    
    <script>
        document.getElementById("year").textContent = new Date().getFullYear();
    </script>
</body>
</html>