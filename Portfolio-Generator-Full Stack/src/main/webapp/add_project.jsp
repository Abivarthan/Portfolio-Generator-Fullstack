<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Project | Portfolio Generator</title>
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
            max-width: 800px;
            margin: 40px auto;
            padding: 0 20px;
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .form-header h2 {
            font-size: 32px;
            color: #F5F5F7;
            margin-bottom: 10px;
        }
        
        .project-form {
            background-color: #2A2D3E;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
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
        
        input, textarea {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid #3D4052;
            border-radius: 8px;
            background-color: #36394A;
            color: #F5F5F7;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        textarea {
            min-height: 120px;
            resize: vertical;
        }
        
        input:focus, textarea:focus {
            outline: none;
            border-color: #4a90e2;
            box-shadow: 0 0 0 2px rgba(74, 144, 226, 0.2);
        }
        
        .file-input {
            padding: 10px;
        }
        
        .file-input::-webkit-file-upload-button {
            padding: 10px 15px;
            background-color: #3D4052;
            color: #F5F5F7;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        
        .file-input::-webkit-file-upload-button:hover {
            background-color: #4D5062;
        }
        
        .btn-submit {
            width: 100%;
            padding: 14px;
            background-color: #4a90e2;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }
        
        .btn-submit:hover {
            background-color: #3a7bc8;
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
        }
        
        .footer {
            background-color: #111;
            color: #ddd;
            padding: 20px;
            text-align: center;
            margin-top: 50px;
            font-size: 14px;
        }
        
        @media (max-width: 600px) {
            .project-form {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <nav class="nav-bar">
        <h1>Portfolio-Generator</h1>
    </nav>
    
    <div class="main-container">
        <div class="form-header">
            <h2>Add New Project</h2>
            <p>Showcase your work in your portfolio</p>
        </div>
        
        <form class="project-form" method="post" action="addProject" enctype="multipart/form-data">
            <div class="form-group">
                <label for="title">Project Title</label>
                <input type="text" id="title" name="title" required placeholder="Enter project title">
            </div>
            
            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" required placeholder="Describe your project..."></textarea>
            </div>
            
            <div class="form-group">
                <label for="link">Project Link</label>
                <input type="url" id="link" name="link" placeholder="https://example.com">
            </div>
            
            <div class="form-group">
                <label for="image">Upload Image</label>
                <input type="file" id="image" name="image" accept="image/*" class="file-input">
            </div>
            
            <button type="submit" class="btn-submit">Save Project</button>
        </form>
    </div>
    
    <footer class="footer">
        <p>&copy; <span id="year"></span> Portfolio Generator. All rights reserved.</p>
    </footer>
    
    <script>
        document.getElementById("year").textContent = new Date().getFullYear();
    </script>
</body>
</html>