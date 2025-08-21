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
            	
                obj.setUsername(rs.getString("username"));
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
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <title>Portfolio</title>
  <style>
    :root {
      --primary-color: #007bff;
      --primary-dark: #0056b3;
      --text-color: #333;
      --text-light: #555;
      --bg-light: #f5f7fa;
      --shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
      --transition: all 0.3s ease;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      line-height: 1.6;
      color: var(--text-color);
      overflow-x: hidden;
    }

    /* Navigation */
    nav {
      background: #fff;
      box-shadow: var(--shadow);
      position: fixed;
      width: 100%;
      top: 0;
      z-index: 1000;
      padding: 0.5rem 1rem;
    }

    .nav-container {
      max-width: 1200px;
      margin: 0 auto;
    }

    nav ul {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      list-style: none;
    }

    nav ul li {
      margin: 0.3rem 0.8rem;
    }

    nav ul li a {
      text-decoration: none;
      color: var(--text-color);
      font-weight: 500;
      transition: var(--transition);
      font-size: clamp(0.9rem, 2vw, 1rem);
      padding: 0.3rem 0;
      position: relative;
    }

    nav ul li a::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      width: 0;
      height: 2px;
      background: var(--primary-color);
      transition: var(--transition);
    }

    nav ul li a:hover::after,
    nav ul li a:focus::after {
      width: 100%;
    }

    nav ul li a:hover {
      color: var(--primary-color);
    }

    /* Sections */
    section {
      padding: 5rem 1.5rem;
      min-height: 100vh;
      display: flex;
      align-items: center;
    }

    .container {
      width: 100%;
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 1rem;
    }

    /* Hero Section */
    #hero {
      background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
      text-align: center;
      padding-top: 6rem;
    }

    #hero h1 {
      font-size: clamp(2rem, 6vw, 3.5rem);
      margin-bottom: 1rem;
      line-height: 1.2;
    }

    #hero p {
      font-size: clamp(1.1rem, 3vw, 1.5rem);
      margin-bottom: 2rem;
      color: var(--text-light);
      max-width: 700px;
      margin-left: auto;
      margin-right: auto;
    }

    /* Buttons */
    .btn {
      display: inline-block;
      padding: 0.8rem 1.8rem;
      background: var(--primary-color);
      color: #fff;
      text-decoration: none;
      border-radius: 50px;
      transition: var(--transition);
      font-size: 1rem;
      border: none;
      cursor: pointer;
      font-weight: 500;
      box-shadow: 0 4px 6px rgba(0, 123, 255, 0.2);
    }

    .btn:hover, .btn:focus {
      background: var(--primary-dark);
      transform: translateY(-2px);
      box-shadow: 0 6px 8px rgba(0, 123, 255, 0.3);
    }

    .btn:active {
      transform: translateY(0);
    }

    /* About Section */
    #about {
      background: #fff;
    }

    #about .container {
      text-align: center;
    }

    #about p {
      font-size: clamp(1rem, 2.5vw, 1.2rem);
      max-width: 800px;
      margin: 0 auto 2rem;
      line-height: 1.8;
    }

    /* Section Headings */
    .section-heading {
      font-size: clamp(1.8rem, 5vw, 2.5rem);
      margin-bottom: 2rem;
      position: relative;
      display: inline-block;
    }

    .section-heading::after {
      content: '';
      position: absolute;
      bottom: -10px;
      left: 50%;
      transform: translateX(-50%);
      width: 80px;
      height: 3px;
      background: var(--primary-color);
    }

    /* Projects Section */
    #projects {
      background: var(--bg-light);
      padding: 5rem 1.5rem;
    }

    .project-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 2rem;
      width: 100%;
    }

    .project-card {
      background: #fff;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: var(--shadow);
      transition: var(--transition);
      padding: 1.5rem;
    }

    .project-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
    }

    .project-card img {
      width: 100%;
      height: 200px;
      object-fit: cover;
      display: block;
      margin-bottom: 1rem;
      border-radius: 5px;
    }

    .project-card h3 {
      font-size: 1.3rem;
      margin-bottom: 0.5rem;
    }

    .project-card p {
      color: var(--text-light);
      font-size: 0.95rem;
      margin-bottom: 1rem;
    }

    /* Skills */
    .skill-tag {
      display: inline-block;
      background-color: #e9f0f9;
      color: var(--primary-dark);
      padding: 0.3rem 0.8rem;
      border-radius: 50px;
      margin: 0.3rem;
      font-size: 0.9rem;
    }

    /* Contact Section */
    #contact {
      background: #fff;
    }

    #contact form {
      max-width: 600px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 1.2rem;
    }

    .form-group {
      position: relative;
    }

    #contact input,
    #contact textarea {
      padding: 1rem;
      border: 1px solid #ddd;
      border-radius: 8px;
      width: 100%;
      font-size: 1rem;
      transition: var(--transition);
    }

    #contact input:focus,
    #contact textarea:focus {
      outline: none;
      border-color: var(--primary-color);
      box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.2);
    }

    #contact textarea {
      resize: vertical;
      min-height: 150px;
    }

    /* Footer */
    footer {
      background: #333;
      color: #fff;
      text-align: center;
      padding: 1.5rem;
      font-size: 0.95rem;
    }

    /* Mobile Menu */
     .menu-toggle {
      display: none;
      cursor: pointer;
      padding: 1rem;
    }

    .hamburger {
      width: 25px;
      height: 3px;
      background: var(--text-color);
      position: relative;
      transition: var(--transition);
    }

    .hamburger::before,
    .hamburger::after {
      content: '';
      position: absolute;
      width: 100%;
      height: 100%;
      background: var(--text-color);
      transition: var(--transition);
    }

    .hamburger::before {
      top: -8px;
    }

    .hamburger::after {
      top: 8px;
    }

    /* Mobile navigation */
    nav ul {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      list-style: none;
      transition: var(--transition);
    }

    @media (max-width: 768px) {
      .menu-toggle {
        display: block;
      }

      nav ul {
        position: fixed;
        top: 0;
        right: -100%;
        width: 70%;
        height: 100vh;
        background: #fff;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        transition: var(--transition);
        box-shadow: -5px 0 15px rgba(0, 0, 0, 0.1);
        padding-top: 60px;
      }

      nav ul.active {
        right: 0;
      }

      nav ul li {
        margin: 1.5rem 0;
      }

      nav ul li a {
        font-size: 1.2rem;
        padding: 0.5rem 1rem;
      }
    }

    /* Animations */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .fade-in {
      animation: fadeIn 0.8s ease forwards;
    }

    .delay-1 { animation-delay: 0.2s; }
    .delay-2 { animation-delay: 0.4s; }
    .delay-3 { animation-delay: 0.6s; }

    /* Loading Spinner */
    .spinner {
      width: 40px;
      height: 40px;
      margin: 2rem auto;
      border: 4px solid rgba(0, 0, 0, 0.1);
      border-radius: 50%;
      border-top-color: var(--primary-color);
      animation: spin 1s ease-in-out infinite;
    }

    @keyframes spin {
      to { transform: rotate(360deg); }
    }

    /* Alert Messages */
    .alert {
      padding: 1rem;
      border-radius: 5px;
      margin-bottom: 1rem;
      text-align: center;
    }

    .alert-success {
      background-color: #d4edda;
      color: #155724;
    }

    .alert-error {
      background-color: #f8d7da;
      color: #721c24;
      max-width: 600px;
      margin: 0 auto 2rem;
    }

    /* Project Placeholder */
    .project-placeholder {
      grid-column: 1 / -1;
      text-align: center;
      padding: 2rem;
      color: var(--text-light);
    }

    /* Social Links */
    .social-links {
      display: flex;
      justify-content: center;
      gap: 1.5rem;
      margin-top: 1.5rem;
    }

    .social-links a {
      color: var(--text-color);
      font-size: 1.5rem;
      transition: var(--transition);
    }

    .social-links a:hover {
      color: var(--primary-color);
      transform: translateY(-3px);
    }

    /* Responsive Adjustments */
     @media (max-width: 768px) {
      section {
        padding: 4rem 1rem;
        min-height: auto;
      }

      #hero {
        padding-top: 5rem;
        padding-bottom: 3rem;
      }

      .project-grid {
        grid-template-columns: 1fr;
      }

      .menu-toggle {
        display: block;
        position: fixed;
        top: 0.5rem;
        right: 1rem;
        z-index: 1100;
      }

      nav ul {
        position: fixed;
        top: 0;
        right: -100%;
        width: 70%;
        height: 100vh;
        background: #fff;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        transition: var(--transition);
        box-shadow: -5px 0 15px rgba(0, 0, 0, 0.1);
      }

      nav ul.active {
        right: 0;
      }

      nav ul li {
        margin: 1rem 0;
      }

      nav ul li a {
        font-size: 1.2rem;
      }

      .menu-toggle.active .hamburger {
        background: transparent;
      }

      .menu-toggle.active .hamburger::before {
        transform: rotate(45deg);
        top: 0;
      }

      .menu-toggle.active .hamburger::after {
        transform: rotate(-45deg);
        top: 0;
      }
    }


    @media (max-width: 480px) {
      #hero h1 {
        font-size: 2.2rem;
      }

      #hero p {
        font-size: 1.1rem;
      }

      .btn {
        padding: 0.7rem 1.5rem;
      }

      .project-card img {
        height: 180px;
      }

      .social-links {
        gap: 1rem;
      }
    }
  </style>
</head>
<body>
  <nav>
    <div class="nav-container">
      <div class="menu-toggle">
        <div class="hamburger"></div>
      </div>
      <ul class="nav-links">
        <li><a href="#hero" class="nav-link">Home</a></li>
        <li><a href="#about" class="nav-link">About</a></li>
        <li><a href="#projects" class="nav-link">Projects</a></li>
        <li><a href="#contact" class="nav-link">Contact</a></li>
        
      </button>
      </ul>
    </div>
  </nav>

  <section id="hero">
    <div class="container">
      <div id="error-message" class="alert-error" style="display: none;"></div>
      <img id="user-photo" src="data:image/*;base64,<%= photoBase64 %>" class="profile-avatar"  alt="Profile Photo" style="width: 250px; height: 250px; border-radius: 50%; object-fit: cover; margin-bottom: 1rem; box-shadow: 0 0 10px rgba(0,0,0,0.2);"/>
      <h1 class="fade-in" id="user-name"><%= name %></h1>
      <p class="fade-in delay-1" id="user-profession"><%= role %></p>
      <div class="social-links fade-in delay-2">
        <a href="<%= linkedin %>" id="linkedin-link" target="_blank"><i class="fab fa-linkedin"></i></a>
        <a href="<%= github %>" id="github-link" target="_blank"><i class="fab fa-github"></i></a>
      </div>
      <a href="#contact" class="btn fade-in delay-3">Get in Touch</a>
    </div>
  </section>

  <section id="about">
    <div class="container">
      <h2 class="section-heading">About Me</h2>
      <p id="user-about">
        <%= about %>
      </p>
      <p class="delay-1" id="user-bio">
        <%= bio %>
      </p>
    </div>
  </section>
  <section id="about">
  		<div class="container">
        <h2 class="section-heading">Skills</h2>
        
        <p>
        	 <% for(String skill : skills) { %>
            <span class="skill-tag"><%= skill.trim() %></span>
        <% } %>
        </p>
       
    </div>
  </section>
	
  <section id="projects">
    <div class="container">
        <h2 class="section-heading">Projects</h2>
        <div class="project-grid">
        <% 
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");
                PreparedStatement pps = con.prepareStatement("SELECT * FROM projects WHERE user_id = ?");
                pps.setInt(1, (int)session.getAttribute("id"));
                ResultSet prs = pps.executeQuery();
                while (prs.next()) {
                    int pid = prs.getInt("id");
                    PreparedStatement imgStmt = con.prepareStatement("SELECT image FROM project_images WHERE project_id = ?");
                    imgStmt.setInt(1, pid);
                    ResultSet imgRs = imgStmt.executeQuery();
                    String imageBase64 = "";
                    if (imgRs.next()) {
                        Blob blob = imgRs.getBlob("image");
                        byte[] bytes = blob.getBytes(1, (int) blob.length());
                        imageBase64 = Base64.getEncoder().encodeToString(bytes);
                    }
                    imgRs.close();
                    imgStmt.close();
        %>
        <div class="project-card">
            <h3><%= prs.getString("title") %></h3>
            <p><%= prs.getString("description") %></p>
            <% if (prs.getString("link") != null && !prs.getString("link").isEmpty()) { %>
                <p><a href="<%= prs.getString("link") %>" style="color:#4a90e2;" target="_blank">Project Link</a></p>
            <% } %>
            <% if (!imageBase64.isEmpty()) { %>
                <img src="data:image/jpeg;base64,<%= imageBase64 %>" alt="<%= prs.getString("title") %>" />
            <% } %>
        </div>        
        <% 
                }
                prs.close();
                pps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
        </div>
    </div>
  </section>

  <section id="contact">
    <div class="container">
      <h2 class="section-heading">Contact Me</h2>
      <form action="https://formsubmit.co/<%= email %>"  id="contact-form">
        <div class="form-group">
          <input type="text" id="name" placeholder="Your Name" required />
        </div>
        <div class="form-group">
          <input type="email" id="email" placeholder="Your Email" required />
        </div>
        <div class="form-group">
          <textarea id="message" placeholder="Your Message" rows="5" required></textarea>
        </div>
        <button type="button" class="btn" onclick="sendMessage()">Send Message</button>
      </form>
    </div>
  </section>

  <footer>
    <p>&copy; <span id="year"></span> <span id="footer-name"><%= name %>Portfolio</span>. All rights reserved.</p>
  </footer>

  <!-- Font Awesome for icons -->
  
  
  <script>
  document.addEventListener('DOMContentLoaded', function() {
	  const mobileMenuBtn = document.querySelector('.menu-toggle');
	  const navLinks = document.querySelector('.nav-links');
	  const navLinksItems = document.querySelectorAll('.nav-link');

	  mobileMenuBtn.addEventListener('click', () => {
	    navLinks.classList.toggle('active');
	    mobileMenuBtn.classList.toggle('active');
	    
	    // Toggle between bars and times icons
	    const icon = mobileMenuBtn.querySelector('i');
	    if (navLinks.classList.contains('active')) {
	      icon.classList.remove('fa-bars');
	      icon.classList.add('fa-times');
	    } else {
	      icon.classList.remove('fa-times');
	      icon.classList.add('fa-bars');
	    }
	  });

	  // Close mobile menu when clicking a link
	  navLinksItems.forEach(item => {
	    item.addEventListener('click', () => {
	      navLinks.classList.remove('active');
	      mobileMenuBtn.classList.remove('active');
	      const icon = mobileMenuBtn.querySelector('i');
	      icon.classList.remove('fa-times');
	      icon.classList.add('fa-bars');
	    });
	  });

	  // Set current year in footer
	  document.getElementById('year').textContent = new Date().getFullYear();

	  function showError(message) {
	    const errorElement = document.getElementById('error-message');
	    errorElement.textContent = message;
	    errorElement.style.display = 'block';
	    
	    setTimeout(() => {
	      errorElement.style.display = 'none';
	    }, 5000);
	  }

	  function sendMessage() {
	    const name = document.getElementById('name').value.trim();
	    const email = document.getElementById('email').value.trim();
	    const message = document.getElementById('message').value.trim();
	    const errorElement = document.getElementById('error-message');
	    
	    if (!name || !email || !message) {
	      showError('Please fill in all fields');
	      return;
	    }
	    
	    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
	      showError('Please enter a valid email address');
	      return;
	    }
	    
	    // In a real application, you would send this data to your server
	    console.log('Message data:', { name, email, message });
	    
	    // Show success message
	    showError('Message sent successfully!');
	    errorElement.className = 'alert alert-success';
	    
	    // Reset form
	    document.getElementById('contact-form').reset();
	    
	    // Reset error style after showing success
	    setTimeout(() => {
	      errorElement.className = 'alert-error';
	    }, 5000);
	  }
	});
  </script>
</body>
</html>