<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portfolio-Generator</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=account_circle" />    
    <link href='https://cdn.boxicons.com/fonts/brands/boxicons-brands.min.css' rel='stylesheet'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            background-color: #1A1C29;
            color: #F5F5F7;
            font-family: Arial, sans-serif;
        }
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 600, 'GRAD' 0, 'opsz' 24;
        }
        #profile {
            font-size: 42px;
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
        .first-container {
            margin-top: 20px;
            text-align: center;
        }
        .headline {
            height: 30px;
            margin: 30px;
        }
        .typed-cursor {
            pointer-events: none;
            visibility: hidden;
        }
        .para {
            text-align: justify;
            max-width: 80%;
            margin: 60px auto 0;
        }
        .Start-Building {
            font-size: 20px;
            padding: 15px;
            border-radius: 20px;
            border: none;
            margin-top: 50px;
            margin-bottom: 50px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .Start-Building:hover {
            background-color: rgb(2, 192, 192);
            color: white;
            box-shadow: 0 0 20px aqua, 0 0 30px aqua;
            transform: scale(1.05);
        }
        a {
            text-decoration: none;
            color: inherit;
        }
        .template-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            padding: 30px;
            max-width: 1400px;
            margin: 0 auto;
        }
        .templates {
            position: relative;
            width: 450px;
            height: 450px;
            background-color: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }
        .templates:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
        }
        .templates h2 {
            color: #1A1C29;
            margin: 20px;
            font-size: 24px;
        }
        .templates img {
            width: 100%;
            height: 250px;
            object-fit: contain;
        }
        .preview-link {
            position: absolute;
            left: 20px;
            bottom: 80px;
            color: #4a90e2;
            text-decoration: underline;
            font-size: 16px;
        }
        .select-btn {
            position: absolute;
            left: 20px;
            bottom: 20px;
            padding: 10px 20px;
            background-color: #4a90e2;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }
        .select-btn:hover {
            background-color: #3a7bc8;
        }
        .download-btn {
            position: absolute;
            right: 20px;
            bottom: 20px;
            padding: 10px 15px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: background-color 0.3s;
        }
        .download-btn:hover {
            background-color: #218838;
        }
        .profile {
            width: 30px;
            height: 30px;
        }
        .error-message {
            display: none;
            background-color: #dc3545;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin: 20px auto;
            max-width: 80%;
            text-align: center;
        }
        
        /* Fullscreen Video Modal */
        .video-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.9);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }
        .video-container {
            width: 80%;
            max-width: 1200px;
            position: relative;
        }
        .video-container video {
            width: 100%;
            border-radius: 8px;
        }
        .close-btn {
            position: absolute;
            top: -40px;
            right: 0;
            color: white;
            font-size: 30px;
            cursor: pointer;
            background: none;
            border: none;
        }
        .close-btn:hover {
            color: #4a90e2;
        }
        
        /* Footer styles */
        .footer {
            margin-top: 50px;
            background-color: #111;
            color: #ddd;
            padding: 60px 20px 20px;
        }
        .footer .container {
            max-width: 1200px;
            margin: auto;
        }
        .footer-content {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            gap: 30px;
        }
        .footer-about {
            flex: 1 1 250px;
        }
        .footer-about .logo {
            font-size: 24px;
            font-weight: bold;
            color: #fff;
        }
        .footer-about .logo span {
            color: #4a90e2;
        }
        .footer-about p {
            margin-top: 10px;
            font-size: 15px;
            line-height: 1.6;
        }
        .footer-services {
            flex: 1 1 200px;
        }
        .footer-services h3 {
            color: #fff;
            font-size: 18px;
            margin-bottom: 15px;
        }
        .footer-services ul {
            list-style: none;
        }
        .footer-services ul li {
            margin-bottom: 10px;
        }
        .footer-services ul li a {
            color: #bbb;
            text-decoration: none;
            transition: 0.3s;
        }
        .footer-services ul li a:hover {
            color: #4a90e2;
        }
        .footer-bottom {
            margin-top: 40px;
            border-top: 1px solid #444;
            padding-top: 20px;
            text-align: center;
            font-size: 14px;
            color: #aaa;
        }
        .back-to-top {
            display: inline-block;
            margin-top: 15px;
            color: #4a90e2;
            cursor: pointer;
            transition: 0.3s;
        }
        .back-to-top:hover {
            color: #fff;
        }
        @media screen and (max-width: 768px) {
            .templates {
                width: 100%;
                max-width: 450px;
                height: 400px;
            }
            .nav-bar h1 {
                font-size: 32px;
            }
            .para {
                max-width: 90%;
            }
            .video-container {
                width: 95%;
            }
        }
    </style>
</head>
<body>
    <div class="main-container">
        <nav class="nav-bar">
            <h1>Portfolio-Generator</h1> 
            <div class="profile">
                <a href="profile.jsp">
                    <span id="profile" class="material-symbols-outlined">account_circle</span>
                </a>
            </div>  
        </nav>
        <div class="first-container">
            <h1 class="headline"></h1>
            <p class="para">
                Here, you have the incredible opportunity to craft a truly wonderful portfolio that perfectly showcases your talents, 
                projects, and professional journey. Best of all, this powerful tool is completely free, allowing you to build a 
                stunning online presence without any cost. Start creating your impressive portfolio today and make a lasting impression!
            </p>
            <button class="Start-Building">
                <a href="profile.jsp">Start Building</a>
            </button>
        </div>
        <div class="template-container" id="template-container">
            <!-- Template 1 -->
            <div class="templates" onclick="selectTemplate('minimal')">
                <h2>Minimal</h2>
                <img src="image/images/minimal.png" alt="Minimal Portfolio Template">
                <a href="Ex/perview1.html" class="preview-link">Preview</a>
                <button class="select-btn">
                    <a href="preview/minimal.jsp">Select</a>
                </button>
                <button class="download-btn" onclick="showVideo(event)">
                    <i class="fas fa-download"></i> How to save
                </button>
            </div>
            <!-- Template 2 -->
            <div class="templates" onclick="selectTemplate('modern')">
                <h2>Modern</h2>
                <img src="image/images/modern.png" alt="Modern Portfolio Template">
                <a href="Ex/perview2.html" class="preview-link">Preview</a>
                <button class="select-btn">
                    <a href="preview/modern.jsp">Select</a>
                </button>
                <button class="download-btn" onclick="showVideo(event)">
                    <i class="fas fa-download"></i> How to save
                </button>
            </div>
            <!-- Template 3 -->
            <div class="templates" onclick="selectTemplate('dark')">
                <h2>Dark</h2>
                <img src="image/images/dark.png" alt="Dark Portfolio Template">
                <a href="Ex/perview3.html" class="preview-link">Preview</a>
                <button class="select-btn">
                    <a href="preview/dark.jsp">Select</a>
                </button>
                <button class="download-btn" onclick="showVideo(event)">
                    <i class="fas fa-download"></i> How to save
                </button>
            </div>
            <!-- Template 4 -->
            <div class="templates" onclick="selectTemplate('creative')">
                <h2>Creative</h2>
                <img src="image/images/creative.png" alt="Creative Portfolio Template">
                <a href="Ex/perview4.html" class="preview-link">Preview</a>
                <button class="select-btn">
                    <a href="preview/creative.jsp">Select</a>
                </button>
                <button class="download-btn" onclick="showVideo(event)">
                    <i class="fas fa-download"></i> How to save
                </button>
            </div>
        </div>
        <div id="error-message" class="error-message">
            <i class="fas fa-exclamation-circle"></i>
            <span id="error-text"></span>
        </div>
        
        <!-- Video Modal -->
        <div id="videoModal" class="video-modal">
            <div class="video-container">
                <button class="close-btn" onclick="closeVideo()">
                    <i class="fas fa-times"></i>
                </button>
                <video id="tutorialVideo" controls>
                    <source src="image/portfolio-download.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
        </div>
    </div>
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-about">
                    <a href="#" class="logo">Abi<span>varthan</span></a>
                    <p>Freelance developer and designer creating digital experiences that matter.</p>
                </div>
                <div class="footer-services">
                    <h3>Services</h3>
                    <ul>
                        <li><a href="https://abivarthan.github.io/portfolio/">Web Development</a></li>
                        <li><a href="https://abivarthan.github.io/portfolio/">UI/UX Design</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>© <span id="year"></span> Abivarthan. All Rights Reserved.</p>
                <div class="back-to-top" onclick="scrollToTop()">
                    <i class="fas fa-arrow-up"></i> Back to Top
                </div>
            </div>
        </div>
    </footer>
    <script src="https://unpkg.com/typed.js@2.1.0/dist/typed.umd.js"></script>
    <script>
        // Typed.js initialization
        const typed = new Typed(".headline", {
            strings: ["You Can Create Your Own Portfolio For Free!"],
            typeSpeed: 50,
            backSpeed: 0,
            loop: true
        });

        // Set current year in footer
        document.getElementById("year").textContent = new Date().getFullYear();

        // Scroll to top function
        function scrollToTop() {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        // Template selection function
        function selectTemplate(templateName) {
            // Only navigate if the click wasn't on a button
            if (!event.target.closest('button')) {
                if (!templateName) {
                    alert("Please select a template");
                    return;
                }
                localStorage.setItem("selectedTemplate", templateName);
                window.location.href = "detail.html";
            }
        }

        // Video functions
        function showVideo(event) {
            event.stopPropagation();
            const modal = document.getElementById('videoModal');
            const video = document.getElementById('tutorialVideo');
            
            modal.style.display = 'flex';
            video.play();
            
            // Close modal when clicking outside video
            modal.addEventListener('click', function(e) {
                if (e.target === modal) {
                    closeVideo();
                }
            });
            
            // Close modal when pressing Escape key
            document.addEventListener('keydown', function(e) {
                if (e.key === 'Escape') {
                    closeVideo();
                }
            });
        }

        function closeVideo() {
            const modal = document.getElementById('videoModal');
            const video = document.getElementById('tutorialVideo');
            
            video.pause();
            video.currentTime = 0;
            modal.style.display = 'none';
        }
    </script>
</body>
</html>