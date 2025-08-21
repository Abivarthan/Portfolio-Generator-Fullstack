<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" buffer="8192kb" autoFlush="true"%> 
<%@ page import="java.sql.*, java.io.*, java.util.Base64,com.portfolio.RegisterBo.RegisterBo" %>

<%
    String name = "", role = "", email = "", contact = "", bio = "", about = "", linkedin = "", github = "", photoBase64 = "";
    String[] skills = {};

    if (session != null && session.getAttribute("id") != null) {
        int userId = (int) session.getAttribute("id");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");

            // Load user details
            PreparedStatement ps = con.prepareStatement("SELECT * FROM register WHERE id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            RegisterBo obj=new RegisterBo();
            if (rs.next()) {
            	
                name=rs.getString("username");
                role = rs.getString("professional");
                bio = rs.getString("bio");
                about = rs.getString("about");
                email = rs.getString("email");
                contact = rs.getString("contactno");
                linkedin = rs.getString("linkedin");
                github = rs.getString("github");

                if (rs.getString("skill") != null)
                    skills = rs.getString("skill").split(",");

                Blob photoBlob = rs.getBlob("photo");
                try {
                    if (photoBlob != null && photoBlob.length() > 0) {
                        InputStream is = photoBlob.getBinaryStream();
                        ByteArrayOutputStream baos = new ByteArrayOutputStream();
                        byte[] buffer = new byte[4096];
                        int bytesRead;
                        while ((bytesRead = is.read(buffer)) != -1) {
                            baos.write(buffer, 0, bytesRead);
                        }
                        byte[] imageBytes = baos.toByteArray();
                        if (imageBytes.length > 0) {
                            photoBase64 = Base64.getEncoder().encodeToString(imageBytes);
                        }
                    }
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            
            session.setAttribute("profile", obj);

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    } else {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Abivarthan portfolio</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Global Styles */
        :root {
            --primary-color: #6c5ce7;
            --secondary-color: #a29bfe;
            --dark-color: #2d3436;
            --light-color: #f5f6fa;
            --accent-color: #fd79a8;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: var(--light-color);
            color: var(--dark-color);
            line-height: 1.6;
            overflow-x: hidden;
        }
        
        a {
            text-decoration: none;
            color: inherit;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 14px;
        }
        
        .btn:hover {
            background: var(--accent-color);
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .section-title {
            font-size: 3rem;
            margin-bottom: 2rem;
            position: relative;
            display: inline-block;
        }
        
        .section-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            width: 50%;
            height: 4px;
            background: linear-gradient(to right, var(--primary-color), var(--accent-color));
            border-radius: 2px;
        }
        
        /* Header */
        header {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;

            transition: all 0.3s ease;
        }
        
        header.scrolled {
            background-color: white;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            padding: 15px 0;
        }
        
        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary-color);
            display: flex;
        }
        
        .port {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--accent-color);
        }
        
        .nav-links {
            display: flex;
            list-style: none;
        }
        
        .nav-links li {
            margin-left: 30px;
        }
        
        .nav-links a {
            font-weight: 600;
            position: relative;
            padding: 5px 0;
        }
        
        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--accent-color);
            transition: width 0.3s ease;
        }
        
        .nav-links a:hover::after {
            width: 100%;
        }
        
        .hamburger {
            display: none;
            cursor: pointer;
        }
        
        /* Hero Section */
        #hero {
            height: 100vh;
            display: flex;
            align-items: center;
            padding-top: 80px;
            background: linear-gradient(135deg, rgba(108, 92, 231, 0.1) 0%, rgba(253, 121, 168, 0.1) 100%);
        }
        
        .hero-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        
        .hero-text {
            flex: 1;
            min-width: 300px;
            padding-right: 50px;
        }
        
        .hero-text h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            line-height: 1.2;
        }
        
        .hero-text h1 span {
            color: var(--primary-color);
        }
        
        .hero-text p {
            font-size: 1.2rem;
            margin-bottom: 30px;
            color: #555;
        }
        
        .hero-image {
            flex: 1;
            min-width: 300px;
            text-align: center;
        }
        
        .hero-image img {
            max-width: 100%;
            height: auto;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-20px);
            }
        }
        
        .social-icons {
            display: flex;
            margin-top: 30px;
        }
        
        .social-icons a {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            margin-right: 15px;
            transition: all 0.3s ease;
        }
        
        .social-icons a:hover {
            background: var(--accent-color);
            transform: translateY(-5px);
        }
        
        /* About Section */
        #about {
            padding: 100px 0;
            background-color: white;
        }
        
        .about-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        
        .about-image {
            flex: 1;
            min-width: 300px;
            padding-right: 50px;
        }
        
        .about-image img {
            max-width: 100%;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }
        
        .about-text {
            flex: 1;
            min-width: 300px;
        }
        
        .about-text h3 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: var(--primary-color);
        }
        
        .about-text p {
            margin-bottom: 20px;
            color: #555;
        }
        
        .skills {
            margin-top: 30px;
        }
        
        .skill-item {
            margin-bottom: 20px;
        }
        
        .skill-info {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
        }
        
        .skill-bar {
            height: 10px;
            background: #e0e0e0;
            border-radius: 5px;
            overflow: hidden;
        }
        
        .skill-progress {
            height: 100%;
            background: linear-gradient(to right, var(--primary-color), var(--accent-color));
            border-radius: 5px;
        }
        
        /* Services Section */
        #services {
            padding: 100px 0;
            background: linear-gradient(135deg, rgba(108, 92, 231, 0.1) 0%, rgba(253, 121, 168, 0.1) 100%);
        }
        
        .services-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 50px;
        }
        
        .service-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            text-align: center;
        }
        
        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.1);
        }
        
        .service-icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 20px;
        }
        
        .service-card h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
        }
        
        .service-card p {
            color: #555;
        }
        
        /* Portfolio Section */
        #portfolio {
            padding: 100px 0;
            background-color: white;
        }
        
        .portfolio-filter {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }
        
        .filter-btn {
            padding: 8px 20px;
            margin: 0 10px;
            background: none;
            border: none;
            color: var(--dark-color);
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border-radius: 30px;
        }
        
        .filter-btn.active, .filter-btn:hover {
            background: var(--primary-color);
            color: white;
        }
        
        .portfolio-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }
        
        .portfolio-item {
            position: relative;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .portfolio-img {
            width: 100%;
            height: 250px;
            object-fit: cover;
            transition: all 0.5s ease;
        }
        
        .portfolio-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(108, 92, 231, 0.9);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            opacity: 0;
            transition: all 0.3s ease;
        }
        
        .portfolio-item:hover .portfolio-overlay {
            opacity: 1;
        }
        
        .portfolio-item:hover .portfolio-img {
            transform: scale(1.1);
        }
        
        .portfolio-overlay h3 {
            color: white;
            font-size: 1.5rem;
            margin-bottom: 10px;
            transform: translateY(20px);
            transition: all 0.3s ease;
        }
        
        .portfolio-overlay p {
            color: white;
            margin-bottom: 20px;
            transform: translateY(20px);
            transition: all 0.3s ease 0.1s;
        }
        
        .portfolio-overlay a {
            color: white;
            font-size: 1.5rem;
            margin: 0 10px;
            transform: translateY(20px);
            transition: all 0.3s ease 0.2s;
        }
        
        .portfolio-item:hover .portfolio-overlay h3,
        .portfolio-item:hover .portfolio-overlay p,
        .portfolio-item:hover .portfolio-overlay a {
            transform: translateY(0);
        }
        
        /* Main Grid Layout */
		.projects-grid {
		  display: grid;
		  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
		  gap: 2rem;
		  padding: 2rem 0;
		}
		
		/* Project Card Style */
		.project-card {
		  background-color: #ffffff;
		  border-radius: 12px;
		  overflow: hidden;
		  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
		  transition: transform 0.3s ease, box-shadow 0.3s ease;
		  display: flex;
		  flex-direction: column;
		}
		
		/* Hover Effects */
		.project-card:hover {
		  transform: translateY(-5px);
		  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
		}
		
		/* Project Image */
		.project-image img {
		  width: 100%;
		  height: auto;
		  display: block;
		  object-fit: cover;
		  border-bottom: 1px solid #eee;
		}
		
		/* Content */
		.project-content {
		  padding: 1.5rem;
		}
		
		.project-title {
		  font-size: 1.25rem;
		  font-weight: 600;
		  margin: 0 0 0.5rem;
		  color: #333;
		}
		
		.project-description {
		  font-size: 0.95rem;
		  color: #666;
		  margin-bottom: 1rem;
		  line-height: 1.5;
		}
		
		/* Tags (optional, uncomment if used) */
		.project-tech {
		  display: flex;
		  flex-wrap: wrap;
		  gap: 0.5rem;
		  margin-bottom: 1rem;
		}
		
		.tech-item {
		  background-color: #f0f0f0;
		  border-radius: 6px;
		  padding: 0.3rem 0.6rem;
		  font-size: 0.8rem;
		  color: #333;
		}
		
		/* Buttons */
		.project-links {
		  display: flex;
		  flex-wrap: wrap;
		  gap: 0.75rem;
		}
		
		.project-links a {
		  text-decoration: none;
		  padding: 0.5rem 1rem;
		  border-radius: 8px;
		  font-size: 0.85rem;
		  transition: background-color 0.3s;
		  white-space: nowrap;
		}
		
		.btn-primary {
		  background-color: #007bff;
		  color: white;
		}
		
		.btn-primary:hover {
		  background-color: #0056b3;
		}
		
		.btn-outline {
		  border: 1px solid #ccc;
		  color: #333;
		  background-color: #fff;
		}
		
		.btn-outline:hover {
		  background-color: #f5f5f5;
		}
		
		/* Animations (Optional) */
		.animate {
		  opacity: 0;
		  transform: translateY(20px);
		  animation: fadeInUp 0.6s ease forwards;
		}
		
		.delay-1 { animation-delay: 0.2s; }
		.delay-2 { animation-delay: 0.4s; }
		
		@keyframes fadeInUp {
		  to {
		    opacity: 1;
		    transform: translateY(0);
		  }
		}
	
        
        /* Contact Section */
        #contact {
            padding: 100px 0;
            background-color: white;
        }
        
        .contact-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            margin-top: 50px;
        }
        
        .contact-info {
            flex: 1;
            min-width: 300px;
            padding-right: 50px;
        }
        
        .contact-info h3 {
            font-size: 1.8rem;
            margin-bottom: 30px;
            color: var(--primary-color);
        }
        
        .contact-details {
            margin-bottom: 30px;
        }
        
        .contact-item {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .contact-icon {
            width: 50px;
            height: 50px;
            background: var(--primary-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            margin-right: 20px;
        }
        
        .contact-text h4 {
            margin-bottom: 5px;
        }
        
        .contact-text p {
            color: #555;
        }
        
        .contact-form {
            flex: 1;
            min-width: 300px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-control {
            width: 100%;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 10px rgba(108, 92, 231, 0.1);
        }
        
        textarea.form-control {
            resize: vertical;
            min-height: 150px;
        }
        
        /* Footer */
        footer {
            background: var(--dark-color);
            color: white;
            padding: 50px 0 20px;
            text-align: center;
        }
        
        .footer-content {
            margin-bottom: 30px;
        }
        
        .footer-logo {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .footer-logo span {
            color: var(--accent-color);
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            list-style: none;
            margin-bottom: 30px;
        }
        
        .footer-links li {
            margin: 0 15px;
        }
        
        .footer-links a {
            transition: all 0.3s ease;
        }
        
        .footer-links a:hover {
            color: var(--accent-color);
        }
        
        .footer-social {
            display: flex;
            justify-content: center;
            margin-bottom: 30px;
        }
        
        .footer-social a {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            margin: 0 10px;
            transition: all 0.3s ease;
        }
        
        .footer-social a:hover {
            background: var(--accent-color);
            transform: translateY(-5px);
        }
        
        .copyright {
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #aaa;
            font-size: 0.9rem;
        }
        
        /* Back to Top Button */
        .back-to-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 50px;
            height: 50px;
            background: var(--primary-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            cursor: pointer;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
            z-index: 999;
        }
        
        .back-to-top.active {
            opacity: 1;
            visibility: visible;
        }
        
        .back-to-top:hover {
            background: var(--accent-color);
            transform: translateY(-5px);
        }
        
        /* Responsive Styles */
        @media (max-width: 992px) {
            .hero-text, .about-text, .contact-info {
                padding-right: 0;
                margin-bottom: 50px;
            }
            
            .hero-content, .about-content, .contact-container {
                flex-direction: column;
            }
            
            .section-title {
                font-size: 2.5rem;
            }
        }
        
        @media (max-width: 768px) {
            .nav-links {
                position: fixed;
                top: 80px;
                left: -100%;
                width: 100%;
                height: calc(100vh - 80px);
                background: white;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                transition: all 0.5s ease;
            }
            
            .nav-links.active {
                left: 0;
            }
            
            .nav-links li {
                margin: 15px 0;
            }
            
            .hamburger {
                display: block;
                font-size: 1.5rem;
            }
            
            .section-title {
                font-size: 2rem;
            }
            
            .hero-text h1 {
                font-size: 2.5rem;
            }
            
            .portfolio-grid {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 576px) {
            .btn {
                padding: 10px 20px;
            }
            
            .hero-text h1 {
                font-size: 2rem;
            }
            
            .filter-btn {
                margin: 5px;
                padding: 5px 15px;
            }
            .project-title {
		    font-size: 1.1rem;
		  }
		  .project-description {
		    font-size: 0.9rem;
		  }
        }
    .download-buttons {
    position: fixed;
    right: 20px;
    bottom: 20px;
    display: flex;
    flex-direction: column;
    gap: 10px;
    z-index: 9999;
  }
  
  .download-btn {
    padding: 10px 15px;
    background: #4a90e2;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-weight: bold;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    transition: all 0.3s ease;
    font-size: 14px;
  }
  
  .download-btn:hover {
    background: #3a7bc8;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.3);
  }
  
  .download-btn:disabled {
    background: #6c757d;
    cursor: not-allowed;
    transform: none;
  }
  .container { width: 90%; margin: auto; padding: 20px; }
    .section-title { font-size: 2rem; margin-bottom: 10px; }
    .section-title span { color: #673ab7; border-bottom: 3px solid #673ab7; display: inline-block; padding-bottom: 5px; }

    /* Skills Styling */
    .skills, .skill-list { margin-top: 10px; }
    .skill-tag {
      display: inline-block;
      background-color: #eee;
      color: #333;
      padding: 6px 12px;
      margin: 4px;
      margin-bottom: 50px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 500;
    }

    /* Projects Styling */
    .portfolio-grid { display: flex; flex-direction: column; gap: 20px; }
    .project-card {
      border: 1px solid #ddd;
      padding: 15px;
      border-radius: 10px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    }
    .project-card img {
      max-width: 100%;
      border-radius: 10px;
      margin-bottom: 10px;
    }
    .project-card h3 { margin: 0; font-size: 1.2rem; }
    .project-card p { margin: 5px 0; }
    .project-card a {
      display: inline-block;
      margin-top: 5px;
      color: #673ab7;
      text-decoration: none;
    }
  </style>
</head>
<body>
    <header id="header">
    <div class="container header-container">
      <div class="logo"><div  id="user-name"><%= name %> </div><span class="port">Portfolio</span></div>
      <ul class="nav-links">
        <li><a href="#hero">Home</a></li>
        <li><a href="#about">About</a></li>
        <li><a href="#portfolio">Project</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
      <div class="hamburger">
        <i class="fas fa-bars"></i>
      </div>
    </div>
  </header>

  <!-- Hero Section -->
  <section id="hero">
    <div class="container hero-content">
      <div class="hero-text">
        <h1>Hi, I'm <span id="user-name"><%= name %></span></h1>
        <p id="user-bio"><%= bio %></p>
        <a href="#portfolio" class="btn">View My Work</a>
        <div class="social-icons">
          <a class="user-github" href="<%= linkedin %>"><i class="fab fa-github"></i></a>
          <a class="user-linkedin" href="<%= github %>"><i class="fab fa-linkedin-in"></i></a>
        </div>
      </div>
    </div>
  </section>

  <!-- About Section -->
  <section id="about">
    <div class="container">
      <h2 class="section-title">About <span>Me</span></h2>
      <div class="about-content">
        <div class="about-image">
          <img id="user-photo" src="data:image/*;base64,<%= photoBase64 %>" alt="About me">
        </div>
        <div class="about-text">
          <h3>I'm a Passionate Designer & Developer</h3>
          <p id="user-about"><%= about %></p>
          <div id="user-skills" class="skills">
          	<p>
			  <% 
			    if (skills != null) {
			      for(String skill : skills) { 
			  %>
			        <span class="skill-tag"><%= skill.trim() %></span>
			  <% 
			      } 
			    }
			  %>
			</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Portfolio Section -->
  <section id="portfolio">
    <div class="container">
      <h2 class="section-title">My <span>Featured Projects</span></h2>
      <p class="section-subtitle">Here are some of my recent works</p>
      <div id="project-list" class="portfolio-grid">
      		<div class="container"> 

  <div class="projects-grid">
    <%
      int delayIndex = 0;
      try {
          Class.forName("com.mysql.jdbc.Driver");
          Connection con = DriverManager.getConnection(
                  "jdbc:mysql://localhost:3306/portfolio", "root", "admin");

          // ✅ FIXED: Removed 'code' from SELECT, assumed 'link' stores live/demo URL and GitHub link
          PreparedStatement ps = con.prepareStatement(
              "SELECT id, title, description, link FROM projects WHERE user_id = ? ORDER BY id DESC LIMIT 3");
          ps.setInt(1, (Integer)session.getAttribute("id"));
          ResultSet rs = ps.executeQuery();

          while (rs.next()) {
              int pid          = rs.getInt("id");
              String title     = rs.getString("title");
              String desc      = rs.getString("description");
              String link      = rs.getString("link");  // assume this is the live demo link

              // If you store GitHub link separately, use this:
             
             

              // ✅ Load project preview image
              String imgBase64 = "";
              PreparedStatement imgPS = con.prepareStatement(
                  "SELECT image FROM project_images WHERE project_id = ? LIMIT 1");
              imgPS.setInt(1, pid);
              ResultSet imgRS = imgPS.executeQuery();
              if (imgRS.next()) {
                  Blob blob   = imgRS.getBlob("image");
                  byte[] data = blob.getBytes(1, (int)blob.length());
                  imgBase64   = Base64.getEncoder().encodeToString(data);
              }
              imgRS.close(); imgPS.close();

              String delayClass = (delayIndex == 0) ? "" : "delay-" + delayIndex;
              delayIndex++;
    %>

    <!-- ★ Project Card -->
    <div class="project-card animate <%= delayClass %>">
      <div class="project-image">
        <% if (!imgBase64.isEmpty()) { %>
            <img src="data:image/jpeg;base64,<%= imgBase64 %>" alt="<%= title %>" loading="lazy" />
        <% } else { %>
            <img src="https://via.placeholder.com/800x450?text=No+Image" alt="No image" loading="lazy" />
        <% } %>
      </div>

      <div class="project-content">
        <h3 class="project-title"><%= title %></h3>
        <p class="project-description"><%= desc %></p>

        <div class="project-links">
          <% if (link != null && !link.trim().isEmpty()) { %>
            <a href="<%= link %>" class="btn btn-primary" target="_blank">
              <i class="fas fa-external-link-alt"></i> Live Demo
            </a>
          <% } %>

          
        </div>
      </div>
    </div>
    <!-- /Project Card -->

    <%
          } // end while
          rs.close(); ps.close(); con.close();
      } catch (Exception e) {
          out.println("<p style='color:red'>Error loading projects: " + e.getMessage() + "</p>");
          e.printStackTrace();
      }
    %>
  </div>
</div>

      </div>
    </div>
  </section>

  <!-- Contact Section -->
  <section id="contact">
    <div class="container">
      <h2 class="section-title">Get In <span>Touch</span></h2>
      <div class="contact-container">
        <div class="contact-info">
          <h3>Contact Information</h3>
          <div class="contact-details">
            <div class="contact-item">
              <div class="contact-icon"><i class="fas fa-envelope"></i></div>
              <div class="contact-text">
                <h4>Email</h4>
                <p id="user-email"><%= email %></p>
              </div>
            </div>
            <div class="contact-item">
              <div class="contact-icon"><i class="fas fa-phone-alt"></i></div>
              <div class="contact-text">
                <h4>Phone</h4>
                <p id="user-phone"><%= contact %></p>
              </div>
            </div>
          </div>
          <div class="social-icons">
            <a class="user-github" href="<%= linkedin %>"><i class="fab fa-github"></i></a>
            <a class="user-linkedin" href="<%= github %>"><i class="fab fa-linkedin-in"></i></a>
          </div>
        </div>
        <div class="contact-form">
          <form id="contactForm" action="https://formsubmit.co/<%= email %>"method="POST">
            <input type="text" id="form-name" class="form-control" placeholder="Your Name" required>
            <input type="email" id="form-email" class="form-control" placeholder="Your Email" required>
            <input type="text" id="form-subject" class="form-control" placeholder="Subject">
            <textarea id="form-message" class="form-control" placeholder="Your Message" required></textarea>
            <button type="submit" class="btn">Send Message</button>
          </form>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    <div class="container">
      <div class="footer-content">
        <div class="footer-logo" id="user-name"><%= name %><span>Portfolio</span></div>
        <ul class="footer-links">
          <li><a href="#hero">Home</a></li>
          <li><a href="#about">About</a></li>
          <li><a href="#services">Services</a></li>
          <li><a href="#portfolio">Portfolio</a></li>
          <li><a href="#contact">Contact</a></li>
        </ul>
        <div class="footer-social">
          <a class="user-github" href="<%= linkedin %>"><i class="fab fa-github"></i></a>
          <a class="user-linkedin" href="<%= github %>"><i class="fab fa-linkedin-in"></i></a>
        </div>
      </div>
      <div class="copyright">
        <p>&copy; <span id="year"></span> <span id="user-name"><%= name %></span> portfolio. All Rights Reserved.</p>
      </div>
    </div>
  </footer>

  <div class="back-to-top"><i class="fas fa-arrow-up"></i></div>
  


  <!-- Include html2pdf.js<div class="download-buttons">
    <button onclick="downloadHTML()" class="download-btn">Download HTML</button>
    
  </div> -->
    <script src="generate.js"></script>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
<script>

  // Navigation Toggle
  document.querySelector('.hamburger').addEventListener('click', () => {
    document.querySelector('.nav-links').classList.toggle('active');
  });

  // Smooth Scroll
  document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
      e.preventDefault();
      document.querySelector(this.getAttribute('href')).scrollIntoView({ behavior: 'smooth' });
    });
  });

  // Sticky Header
  window.addEventListener('scroll', () => {
    document.getElementById('header').classList.toggle('scrolled', window.scrollY > 100);
    document.querySelector('.back-to-top').classList.toggle('active', window.scrollY > 300);
  });

  // Back to Top
  document.querySelector('.back-to-top').addEventListener('click', () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });

  // Inject dynamic data
 

  // Contact Form Submit Handler
  document.getElementById("contactForm").addEventListener("submit", function (e) {
    e.preventDefault();
    const formData = JSON.parse(localStorage.getItem("formData"));
    if (!formData?.email) {
      alert("Missing email. Please go back and complete the form.");
      return;
    }

    this.action = `https://formsubmit.co/${formData.email}`;
    this.method = "POST";

    const fields = [
      ["name", document.getElementById("form-name").value],
      ["email", document.getElementById("form-email").value],
      ["subject", document.getElementById("form-subject").value],
      ["message", document.getElementById("form-message").value],
      ["_captcha", "false"],
      ["_template", "table"]
    ];

    fields.forEach(([key, value]) => {
      const hidden = document.createElement("input");
      hidden.type = "hidden";
      hidden.name = key;
      hidden.value = value;
      this.appendChild(hidden);
    });

    this.submit();
  });
  
</script>
