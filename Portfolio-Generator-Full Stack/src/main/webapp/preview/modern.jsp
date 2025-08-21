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
	<html>
	<head>
	<meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Abivarthan | Modern Portfolio</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    :root {
      --primary: #6366f1;
      --primary-dark: #4f46e5;
      --secondary: #10b981;
      --dark: #1e293b;
      --dark-alt: #334155;
      --light: #f1f5f9;
      --light-alt: #f8fafc;
      --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
      --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      line-height: 1.6;
      color: var(--dark);
      background-color: var(--light);
      transition: var(--transition);
    }

    body.dark-mode {
      color: var(--light);
      background-color: var(--dark);
    }

    h1, h2, h3, h4 {
      line-height: 1.2;
    }

    a {
      text-decoration: none;
      color: inherit;
    }

    ul {
      list-style: none;
    }

    img {
      max-width: 100%;
      height: auto;
      display: block;
    }

    .container {
      width: 100%;
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 1.5rem;
    }

    .section {
      padding: 6rem 0;
    }

    .section-title {
      font-size: clamp(1.8rem, 5vw, 2.5rem);
      margin-bottom: 3rem;
      position: relative;
      display: inline-block;
    }

    .section-title::after {
      content: '';
      position: absolute;
      bottom: -10px;
      left: 0;
      width: 60px;
      height: 4px;
      background: var(--primary);
      border-radius: 2px;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      padding: 0.75rem 1.75rem;
      border-radius: 50px;
      font-weight: 600;
      transition: var(--transition);
      border: none;
      cursor: pointer;
    }

    .btn-primary {
      background: var(--primary);
      color: white;
      box-shadow: var(--shadow);
    }

    .btn-primary:hover {
      background: var(--primary-dark);
      transform: translateY(-2px);
    }

    .btn-outline {
      background: transparent;
      color: var(--primary);
      border: 2px solid var(--primary);
    }

    .btn-outline:hover {
      background: var(--primary);
      color: white;
    }

    /* Header */
    header {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      z-index: 1000;
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(10px);
      box-shadow: var(--shadow);
      transition: var(--transition);
    }

    body.dark-mode header {
      background: rgba(30, 41, 59, 0.9);
    }

    .header-container {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1rem 1.5rem;
    }

    .logo {
      font-size: 1.5rem;
      font-weight: 700;
      color: var(--primary);
    }

    .nav-links {
      display: flex;
      gap: 2rem;
    }

    .nav-link {
      font-weight: 500;
      position: relative;
      padding: 0.5rem 0;
    }

    .nav-link::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      width: 0;
      height: 2px;
      background: var(--primary);
      transition: var(--transition);
    }

    .nav-link:hover::after {
      width: 100%;
    }

    .theme-toggle {
      background: none;
      border: none;
      color: var(--dark);
      font-size: 1.25rem;
      cursor: pointer;
      transition: var(--transition);
      margin-left: 1rem;
    }

    body.dark-mode .theme-toggle {
      color: var(--light);
    }

	 .mobile-menu-btn {
	      display: none;
	      background: none;
	      border: none;
	      color: var(--light);
	      font-size: 1.5rem;
	      cursor: pointer;
	      z-index: 1001;
	    }

    body.dark-mode .mobile-menu-btn {
      color: var(--light);
    }

    /* Hero Section */
    #hero {
      min-height: 100vh;
      display: flex;
      align-items: center;
      padding-top: 80px;
      background: linear-gradient(135deg, rgba(99, 102, 241, 0.1) 0%, rgba(16, 185, 129, 0.1) 100%);
    }

    .hero-content {
      display: flex;
      align-items: center;
      gap: 3rem;
    }

    .hero-text {
      flex: 1;
    }

    .hero-image {
      flex: 1;
      position: relative;
    }

    .hero-image img {
      border-radius: 20px;
      box-shadow: var(--shadow);
      transform: perspective(1000px) rotateY(-10deg);
      transition: var(--transition);
    }

    .hero-image:hover img {
      transform: perspective(1000px) rotateY(0deg);
    }

    .hero-title {
      font-size: clamp(2.5rem, 6vw, 4rem);
      margin-bottom: 1.5rem;
    }

    .hero-subtitle {
      font-size: clamp(1.25rem, 3vw, 1.75rem);
      color: var(--dark-alt);
      margin-bottom: 2rem;
      font-weight: 400;
    }

    body.dark-mode .hero-subtitle {
      color: rgba(255, 255, 255, 0.7);
    }

    .hero-cta {
      display: flex;
      gap: 1rem;
      margin-top: 2rem;
    }

    .social-links {
      display: flex;
      gap: 1rem;
      margin-top: 2rem;
    }

    .social-link {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      background: var(--light);
      color: var(--dark);
      transition: var(--transition);
      box-shadow: var(--shadow);
    }

    body.dark-mode .social-link {
      background: var(--dark-alt);
      color: var(--light);
    }

    .social-link:hover {
      background: var(--primary);
      color: white;
      transform: translateY(-3px);
    }

    /* About Section */
    #about {
      background: var(--light-alt);
    }

    body.dark-mode #about {
      background: var(--dark-alt);
    }

    .about-content {
      display: flex;
      align-items: center;
      gap: 3rem;
    }

    .about-text {
      flex: 1;
    }

    .about-image {
      flex: 1;
    }

    .about-image img {
      border-radius: 20px;
      box-shadow: var(--shadow);
    }

    .about-text p {
      margin-bottom: 1.5rem;
      font-size: 1.1rem;
    }

    .skills {
      display: flex;
      flex-wrap: wrap;
      gap: 1rem;
      margin-top: 2rem;
    }

    .skill {
      background: var(--primary);
      color: white;
      padding: 0.5rem 1rem;
      border-radius: 50px;
      font-size: 0.9rem;
      font-weight: 500;
    }
.skill-tag {
    display: inline-block;
    background-color: #6c63ff;
    color: white;
    padding: 10px 20px;
    border-radius: 50px;
    font-weight: 500;
    margin: 5px;
    font-family: 'Segoe UI', sans-serif;
    transition: all 0.3s ease;
}

    /* Projects Section */
    .projects-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
      gap: 2rem;
    }

    .project-card {
      background: white;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: var(--shadow);
      transition: var(--transition);
    }

    body.dark-mode .project-card {
      background: var(--dark-alt);
    }

    .project-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
    }

    .project-image {
      height: 220px;
      overflow: hidden;
    }

    .project-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: var(--transition);
    }

    .project-card:hover .project-image img {
      transform: scale(1.05);
    }

    .project-content {
      padding: 1.5rem;
    }

    .project-title {
      font-size: 1.25rem;
      margin-bottom: 0.5rem;
    }

    .project-description {
      color: var(--dark-alt);
      margin-bottom: 1rem;
    }

    body.dark-mode .project-description {
      color: rgba(255, 255, 255, 0.7);
    }

    .project-tech {
      display: flex;
      flex-wrap: wrap;
      gap: 0.5rem;
      margin-bottom: 1.5rem;
    }

    .tech-item {
      background: var(--light);
      color: var(--dark);
      padding: 0.25rem 0.75rem;
      border-radius: 50px;
      font-size: 0.75rem;
      font-weight: 600;
    }

    body.dark-mode .tech-item {
      background: var(--dark);
      color: var(--light);
    }

    .project-links {
      display: flex;
      gap: 1rem;
    }

    /* Contact Section */
    #contact {
      background: var(--light-alt);
    }

    body.dark-mode #contact {
      background: var(--dark-alt);
    }

    .contact-container {
      display: flex;
      gap: 3rem;
    }

    .contact-info {
      flex: 1;
    }

    .contact-form {
      flex: 1;
      background: white;
      padding: 2rem;
      border-radius: 10px;
      box-shadow: var(--shadow);
    }

    body.dark-mode .contact-form {
      background: var(--dark-alt);
    }

    .contact-item {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-bottom: 1.5rem;
    }

    .contact-icon {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      background: var(--primary);
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.25rem;
    }

    .form-group {
      margin-bottom: 1.5rem;
    }

    .form-control {
      width: 100%;
      padding: 0.75rem 1rem;
      border: 1px solid #ddd;
      border-radius: 5px;
      font-family: inherit;
      transition: var(--transition);
    }

    body.dark-mode .form-control {
      background: var(--dark);
      border-color: var(--dark);
      color: var(--light);
    }

    .form-control:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.2);
    }

    textarea.form-control {
      min-height: 150px;
      resize: vertical;
    }

    /* Footer */
    footer {
      background: var(--dark);
      color: white;
      padding: 3rem 0;
      text-align: center;
    }

    .footer-content {
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    .footer-logo {
      font-size: 1.5rem;
      font-weight: 700;
      color: white;
      margin-bottom: 1.5rem;
    }

    .footer-links {
      display: flex;
      gap: 2rem;
      margin-bottom: 2rem;
    }

    .footer-link {
      transition: var(--transition);
    }

    .footer-link:hover {
      color: var(--primary);
    }

    .footer-social {
      display: flex;
      gap: 1.5rem;
      margin-bottom: 2rem;
    }

    .footer-social-link {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      background: rgba(255, 255, 255, 0.1);
      color: white;
      transition: var(--transition);
    }

    .footer-social-link:hover {
      background: var(--primary);
      transform: translateY(-3px);
    }

    .copyright {
      color: rgba(255, 255, 255, 0.7);
      font-size: 0.9rem;
    }

    /* Animations */
    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .animate {
      animation: fadeIn 1s ease forwards;
    }

    .delay-1 {
      animation-delay: 0.2s;
    }
    .delay-2 {
      animation-delay: 0.4s;
    }
    .delay-3 {
      animation-delay: 0.6s;
    }

    /* Responsive Design */
    @media (max-width: 992px) {
      .hero-content, .about-content, .contact-container {
        flex-direction: column;
      }

      .hero-image, .about-image {
        order: -1;
        width: 100%;
        max-width: 500px;
        margin-bottom: 2rem;
      }

      .projects-grid {
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      }
    }

    @media (max-width: 768px) {
      .nav-links {
        position: fixed;
        top: 80px;
        left: 0;
        width: 100%;
        background: white;
        flex-direction: column;
        align-items: center;
        padding: 2rem 0;
        gap: 1.5rem;
        box-shadow: var(--shadow);
        transform: translateY(-150%);
        transition: var(--transition);
        z-index: 999;
      }

      body.dark-mode .nav-links {
        background: var(--dark-alt);
      }

      .nav-links.active {
        transform: translateY(0);
      }

      .mobile-menu-btn {
        display: block;
      }

      .section {
        padding: 4rem 0;
      }

      .hero-cta {
        flex-direction: column;
      }

      .btn {
        width: 100%;
      }
    }

    @media (max-width: 576px) {
      .projects-grid {
        grid-template-columns: 1fr;
      }

      .project-links {
        flex-direction: column;
      }

      .footer-links {
        flex-direction: column;
        gap: 1rem;
      }
    }
  </style>
</head>
<body>
  <!-- Header -->
  <header>
    <div class="container header-container">
      <a href="#" class="logo"><%= name %></a>
      <nav>
        <ul class="nav-links">
          <li><a href="#hero" class="nav-link">Home</a></li>
          <li><a href="#about" class="nav-link">About</a></li>
          <li><a href="#projects" class="nav-link">Projects</a></li>
          <li><a href="#contact" class="nav-link">Contact</a></li>
          <button id="mode-toggle" class="theme-toggle">Switch Theme</button>
          <button class="mobile-menu-btn" aria-label="Toggle menu">
        <i class="fas fa-bars"></i>
      </button>
        </ul>
      </nav>
    </div>
  </header>

  <!-- Hero Section -->
  <section id="hero" class="section">
    <div class="container">
      <div class="hero-content">
        <div class="hero-text">
          <h1 class="hero-title animate">Hi, I'm <span style="color: var(--primary);"><%= name %></span></h1>
          <h2 class="hero-subtitle animate delay-1"><%= bio %></h2>
          <p class="animate delay-2">I create beautiful, responsive websites and applications with modern technologies and user-centered design principles.</p>
          <div class="hero-cta animate delay-3">
            <a href="#projects" class="btn btn-primary">View My Work</a>
            <a href="#contact" class="btn btn-outline">Contact Me</a>
          </div>
          <div class="social-links animate delay-3">
            <a href="<%= linkedin %>" class="social-link"><i class="fab fa-github"></i></a>
            <a href="<%= github %>" class="social-link"><i class="fab fa-linkedin-in"></i></a>
          </div>
        </div>
        <div class="hero-image animate">
          <img src="https://images.unsplash.com/photo-1571171637578-41bc2dd41cd2?auto=format&fit=crop&w=800&q=80" alt="User Photo" />
        </div>
      </div>
    </div>
  </section>

  <!-- About Section -->
  <section id="about" class="section">
    <div class="container">
      <h2 class="section-title animate">About Me</h2>
      <div class="about-content">
        <div class="about-text">
          <p class="animate delay-1">I<%= about %></p>
          <div class="skills animate delay-3">
           <div class="skill">
    <% for (String skill : skills) { %>
        <span class="skill-tag"><%= skill.trim() %></span>
    <% } %>
</div>


          </div>
        </div>
        <div class="about-image animate">
          <img src="data:image/*;base64,<%= photoBase64 %>" alt="About me">
        </div>
      </div>
    </div>
  </section>

  <!-- Projects Section -->
  <section id="projects" class="section">
    	<div class="container">
  <h2 class="section-title animate">My Projects</h2>
  <div class="projects-grid">

    <%
      try {
          Class.forName("com.mysql.jdbc.Driver");
          Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolio", "root", "admin");

          PreparedStatement pps = con.prepareStatement("SELECT * FROM projects WHERE user_id = ?");
          pps.setInt(1, (int) session.getAttribute("id"));
          ResultSet prs = pps.executeQuery();

          while (prs.next()) {
              int pid = prs.getInt("id");
              String title = prs.getString("title");
              String description = prs.getString("description");
              String link = prs.getString("link");
              

              // Fetch project image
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

    <div class="project-card animate">
      <div class="project-image">
        <% if (!imageBase64.isEmpty()) { %>
          <img src="data:image/jpeg;base64,<%= imageBase64 %>" alt="<%= title %>" />
        <% } else { %>
          <img src="https://via.placeholder.com/300x180.png?text=No+Image" alt="No Image" />
        <% } %>
      </div>
      <div class="project-content">
        <h3 class="project-title"><%= title %></h3>
        <p class="project-description"><%= description %></p>

        <div class="project-links">
          <% if (link != null && !link.trim().isEmpty()) { %>
            <a href="<%= link %>" class="btn btn-primary" target="_blank">Live Demo</a>
          <% } %>
          
        </div>
      </div>
    </div>

    <%
          } // end while
          prs.close();
          pps.close();
          con.close();
      } catch (Exception e) {
          out.println("<p style='color:red;'>Error loading projects: " + e.getMessage() + "</p>");
          e.printStackTrace();
      }
    %>

  </div>
</div>
  </section>

  <!-- Contact Section -->
  <section id="contact" class="section">
    <div class="container">
      <h2 class="section-title animate">Get In Touch</h2>
      <div class="contact-container">
        <div class="contact-info">
          <div class="contact-item animate delay-1">
            <div class="contact-icon">
              <i class="fas fa-envelope"></i>
            </div>
            <div>
              <h3>Email</h3>
              <p><%= email %></p>
            </div>
          </div>
          <div class="contact-item animate delay-2">
            <div class="contact-icon">
              <i class="fas fa-phone"></i>
            </div>
            <div>
              <h3>Phone</h3>
              <p><%= contact %></p>
            </div>
          </div>
        </div>
        <div class="contact-form animate delay-2">
          <form  id="contactForm"  action="https://formsubmit.co/<%= email %>">
            <div class="form-group">
              <input type="text" class="form-control" placeholder="Your Name" required>
            </div>
            <div class="form-group">
              <input type="email" class="form-control" placeholder="Your Email" required>
            </div>
            <div class="form-group">
              <input type="text" class="form-control" placeholder="Subject">
            </div>
            <div class="form-group">
              <textarea class="form-control" placeholder="Your Message" required></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Send Message</button>
          </form>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    <div class="container">
      <div class="footer-content">
        <a href="#" class="footer-logo"><%= name %></a>
        <div class="footer-links">
          <a href="#hero" class="footer-link">Home</a>
          <a href="#about" class="footer-link">About</a>
          <a href="#projects" class="footer-link">Projects</a>
          <a href="#contact" class="footer-link">Contact</a>
        </div>
        <div class="footer-social">
          <a href="<%= linkedin %>" class="footer-social-link"><i class="fab fa-github"></i></a>
          <a href="<%= github %>" class="footer-social-link"><i class="fab fa-linkedin-in"></i></a>
        </div>
        <p class="copyright">© <span id="year"></span> <%= name %>. All rights reserved.</p>
      </div>
    </div>
  </footer>

  <script>
    // Mobile menu toggle
    const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
    const navLinks = document.querySelector('.nav-links');
    const navLinksItems = document.querySelectorAll('.nav-link');

    mobileMenuBtn.addEventListener('click', () => {
      navLinks.classList.toggle('active');
      mobileMenuBtn.innerHTML = navLinks.classList.contains('active') ? 
        '<i class="fas fa-times"></i>' : '<i class="fas fa-bars"></i>';
    });

    // Close mobile menu when clicking a link
    navLinksItems.forEach(item => {
      item.addEventListener('click', () => {
        navLinks.classList.remove('active');
        mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
      });
    });

    // Dark mode toggle
    const themeToggle = document.querySelector('.theme-toggle');
    const body = document.body;

    // Check for saved user preference
    if (localStorage.getItem('darkMode') === 'enabled') {
      body.classList.add('dark-mode');
      themeToggle.innerHTML = '<i class="fas fa-sun"></i>';
    }

    themeToggle.addEventListener('click', () => {
      body.classList.toggle('dark-mode');
      
      if (body.classList.contains('dark-mode')) {
        localStorage.setItem('darkMode', 'enabled');
        themeToggle.innerHTML = '<i class="fas fa-sun"></i>';
      } else {
        localStorage.setItem('darkMode', 'disabled');
        themeToggle.innerHTML = '<i class="fas fa-moon"></i>';
      }
    });

    // Smooth scrolling for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', function(e) {
        e.preventDefault();
        
        const targetId = this.getAttribute('href');
        const target = document.querySelector(targetId);
        
        if (target) {
          window.scrollTo({
            top: target.offsetTop - 80,
            behavior: 'smooth'
          });
        }
      });
    });

    // Form submission
    const contactForm = document.getElementById('contactForm');
    
    contactForm.addEventListener('submit', function(e) {
      e.preventDefault();
      
      // Get form values
      const formData = new FormData(contactForm);
      const formValues = Object.fromEntries(formData.entries());
      
      // In a real application, you would send this data to a server
      console.log('Form submitted:', formValues);
      
      // Show success message
      alert('Thank you for your message! I will get back to you soon.');
      
      // Reset form
      contactForm.reset();
    });

    // Update copyright year
    document.getElementById('year').textContent = new Date().getFullYear();

    // Intersection Observer for animations
    const observerOptions = {
      threshold: 0.1,
      rootMargin: '0px 0px -100px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('animate');
          observer.unobserve(entry.target);
        }
      });
    }, observerOptions);

    document.querySelectorAll('.animate').forEach(element => {
      observer.observe(element);
    });

    // Header scroll effect
    window.addEventListener('scroll', () => {
      if (window.scrollY > 50) {
        document.querySelector('header').style.boxShadow = '0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06)';
      } else {
        document.querySelector('header').style.boxShadow = 'none';
      }
    });
  </script>
</body>
</html>