<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Karl Shandrick A. Bathan - Resume</title>
  <!-- Google Fonts & Icons -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    :root {
      --bg-dark: #0b0f19;
      --card-bg: rgba(22, 30, 46, 0.75);
      --card-border: rgba(56, 189, 248, 0.15);
      --accent: #38bdf8;
      --accent-glow: rgba(56, 189, 248, 0.2);
      --text-main: #f8fafc;
      --text-muted: #94a3b8;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: var(--bg-dark);
      background-image: 
        radial-gradient(at 10% 10%, rgba(56, 189, 248, 0.08) 0px, transparent 40%),
        radial-gradient(at 90% 90%, rgba(99, 102, 241, 0.08) 0px, transparent 40%);
      background-attachment: fixed;
      color: var(--text-main);
      padding: 40px 20px;
    }

    /* Top Progress Bar */
    .progress-bar {
      position: fixed;
      top: 0;
      left: 0;
      height: 4px;
      background: linear-gradient(90deg, #38bdf8, #818cf8);
      width: 0%;
      z-index: 1000;
      transition: width 0.1s ease-out;
    }

    .container {
      max-width: 800px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 24px;
    }

    /* Base Card Layout & Scroll Animation */
    .resume-card {
      background: var(--card-bg);
      backdrop-filter: blur(12px);
      border: 1px solid var(--card-border);
      border-radius: 16px;
      padding: 30px;
      box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.4);
      opacity: 0;
      transform: translateY(35px);
      transition: all 0.6s cubic-bezier(0.16, 1, 0.3, 1);
      position: relative;
      overflow: hidden;
    }

    .resume-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 2px;
      background: linear-gradient(90deg, transparent, var(--accent), transparent);
      opacity: 0;
      transition: opacity 0.3s ease;
    }

    .resume-card:hover::before {
      opacity: 1;
    }

    .resume-card.visible {
      opacity: 1;
      transform: translateY(0);
    }

    /* Card Titles */
    .card-title {
      font-size: 1.15rem;
      font-weight: 700;
      color: var(--text-main);
      text-transform: uppercase;
      letter-spacing: 0.8px;
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 20px;
      padding-bottom: 10px;
      border-bottom: 1px solid rgba(255, 255, 255, 0.08);
    }

    .card-title i {
      color: var(--accent);
      font-size: 1.1rem;
    }

    /* 1. NAME SECTION */
    .name-card {
      text-align: center;
      padding: 40px 30px;
    }

    .name-card h1 {
      font-size: 2.2rem;
      font-weight: 700;
      letter-spacing: -0.5px;
      color: #ffffff;
      margin-bottom: 8px;
    }

    .name-card p {
      color: var(--accent);
      font-size: 0.95rem;
      font-weight: 500;
    }

    /* 2. CONTACT NUMBER SECTION */
    .contact-card {
      display: flex;
      justify-content: space-around;
      align-items: center;
      flex-wrap: wrap;
      gap: 15px;
    }

    .contact-btn {
      display: flex;
      align-items: center;
      gap: 10px;
      background: rgba(255, 255, 255, 0.03);
      border: 1px solid var(--card-border);
      padding: 12px 20px;
      border-radius: 12px;
      color: var(--text-main);
      font-size: 0.95rem;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .contact-btn:hover {
      background: rgba(56, 189, 248, 0.1);
      border-color: var(--accent);
      transform: translateY(-2px);
      box-shadow: 0 4px 15px var(--accent-glow);
    }

    .contact-btn i {
      color: var(--accent);
    }

    /* WORK EXPERIENCE, EDUCATION, PROJECTS ITEMS */
    .item-block {
      padding-left: 16px;
      border-left: 2px solid rgba(255, 255, 255, 0.1);
      margin-bottom: 20px;
      transition: border-color 0.3s ease;
    }

    .item-block:last-child {
      margin-bottom: 0;
    }

    .item-block:hover {
      border-left-color: var(--accent);
    }

    .item-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 6px;
      flex-wrap: wrap;
      gap: 5px;
    }

    .item-title {
      font-weight: 600;
      font-size: 1rem;
      color: #ffffff;
    }

    .item-sub {
      color: var(--accent);
      font-size: 0.88rem;
    }

    .date-badge {
      font-size: 0.78rem;
      background: rgba(255, 255, 255, 0.05);
      padding: 3px 10px;
      border-radius: 10px;
      color: var(--text-muted);
    }

    ul.clean-list {
      list-style: none;
      margin-top: 8px;
    }

    ul.clean-list li {
      position: relative;
      padding-left: 18px;
      color: var(--text-muted);
      font-size: 0.9rem;
      margin-bottom: 6px;
    }

    ul.clean-list li::before {
      content: "▹";
      position: absolute;
      left: 0;
      color: var(--accent);
    }

    /* ADDITIONAL INFORMATION SUB-SECTION FORMATTING */
    .info-group {
      margin-bottom: 20px;
    }

    .info-group:last-child {
      margin-bottom: 0;
    }

    .info-group-title {
      font-size: 0.95rem;
      color: #ffffff;
      font-weight: 600;
      margin-bottom: 10px;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .info-sub-label {
      font-size: 0.85rem;
      color: var(--accent);
      font-weight: 600;
      margin: 10px 0 6px 0;
    }

    .skills-grid {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }

    .skill-chip {
      background: rgba(255, 255, 255, 0.04);
      border: 1px solid var(--card-border);
      padding: 8px 14px;
      border-radius: 8px;
      font-size: 0.85rem;
      color: #e2e8f0;
      transition: all 0.3s ease;
    }

    .skill-chip:hover {
      background: rgba(56, 189, 248, 0.12);
      border-color: var(--accent);
      color: var(--accent);
      transform: translateY(-2px);
      box-shadow: 0 4px 12px var(--accent-glow);
    }

    /* Toast Notification */
    .toast {
      position: fixed;
      bottom: 20px;
      right: 20px;
      background: var(--accent);
      color: #000000;
      padding: 10px 18px;
      border-radius: 8px;
      font-weight: 600;
      font-size: 0.85rem;
      opacity: 0;
      transform: translateY(20px);
      transition: all 0.3s ease;
      pointer-events: none;
      z-index: 1000;
    }

    .toast.show {
      opacity: 1;
      transform: translateY(0);
    }
  </style>
</head>
<body>

  <div class="progress-bar" id="progressBar"></div>

  <div class="container">

    <!-- 1. NAME -->
    <header class="resume-card name-card">
      <h1>KARL SHANDRICK A. BATHAN</h1>
      <p>Electronics & Communications Engineer</p>
    </header>

    <!-- 2. CONTACT NUMBER & DETAILS -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-address-book"></i> Contact Details</div>
      <div class="contact-card">
        <div class="contact-btn" onclick="copyText('09468734810', 'Phone number')">
          <i class="fa-solid fa-phone"></i> 09468734810
        </div>
        <div class="contact-btn" onclick="copyText('LEROUCHE100@GMAIL.COM', 'Email')">
          <i class="fa-solid fa-envelope"></i> LEROUCHE100@gmail.com
        </div>
        <div class="contact-btn" onclick="copyText('Naga City, Camarines Sur', 'Location')">
          <i class="fa-solid fa-location-dot"></i> Naga City, Philippines
        </div>
      </div>
    </section>

    <!-- 3. WORK EXPERIENCE -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-briefcase"></i> Work Experience</div>

      <div class="item-block">
        <div class="item-header">
          <div>
            <div class="item-title">Technical Support</div>
            <div class="item-sub">Quantrics Enterprise Inc.</div>
          </div>
          <span class="date-badge">Mar 2025 - May 2026</span>
        </div>
        <ul class="clean-list">
          <li>Delivered omni-channel <strong>technical and billing support via phone and chat</strong>, diagnosing complex issues for internet routers, TV/satellite receivers, and landlines.</li>
          <li>Utilized specialized tools (Webcare, TTD, MDR) within a <strong>Citrix environment</strong> to analyze network health, log CRM tickets, and coordinate hardware replacements.</li>
          <li>Managed account modifications and billing adjustments, accurately investigating disputes and issuing credits.</li>
          <li>Earned the bi-yearly Bell Allstars Award as the #1 Performer out of 200+ employees, maintaining Quartile 1 status for 10 consecutive months.</li>
        </ul>
      </div>

      <div class="item-block" style="margin-top: 20px;">
        <div class="item-header">
          <div>
            <div class="item-title">Intern</div>
            <div class="item-sub">Department of Information and Communication Technology (DICT)</div>
          </div>
          <span class="date-badge">May 2024 - Aug 2024</span>
        </div>
        <ul class="clean-list">
          <li>Monitored free Wi-Fi installed by DICT using Omada Cloud, iMaster NCE, and Ruijie.</li>
          <li>Installed Starlink satellite systems.</li>
          <li>Performed office tasks and organized seminars using Canva, OBS, MS Excel, and MS Word.</li>
        </ul>
      </div>
    </section>

    <!-- 4. EDUCATION -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-graduation-cap"></i> Education</div>

      <div class="item-block">
        <div class="item-header">
          <div>
            <div class="item-title">Bachelor of Science in Electronics Engineering</div>
            <div class="item-sub">Ateneo De Naga University</div>
          </div>
          <span class="date-badge">Graduated May 2026</span>
        </div>
      </div>
    </section>

    <!-- 5. PROJECTS -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-diagram-project"></i> Projects</div>

      <div class="item-block">
        <div class="item-header">
          <div>
            <div class="item-title">Thesis Project</div>
            <div class="item-sub">IOT-Based Surface Methane Emissions Monitoring System with Environmental Data Visualization</div>
          </div>
          <span class="date-badge">San Isidro Naga City Sanitary Landfill</span>
        </div>
        <ul class="clean-list">
          <li>Awarded and funded by <strong>Idea2Startup</strong>, Naga City.</li>
          <li>Tested, calibrated, and successfully implemented the system.</li>
        </ul>
      </div>
    </section>

    <!-- 6. CERTIFICATIONS -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-certificate"></i> Certifications</div>
      <ul class="clean-list">
        <li><strong>Civil Service Passer - Professional Level</strong> | Civil Service Commission <em>(Mar 2024)</em></li>
        <li><strong>Switching, Wireless, and Routing Essentials</strong> | Cisco Networking Academy <em>(Jan-May 2023)</em></li>
        <li><strong>Introduction to Networks</strong> | Cisco Networking Academy <em>(Aug-Dec 2022)</em></li>
      </ul>
    </section>

    <!-- 7. ADDITIONAL INFORMATION -->
    <section class="resume-card">
      <div class="card-title"><i class="fa-solid fa-circle-info"></i> Additional Information</div>

      <!-- Technical Skills Group -->
      <div class="info-group">
        <div class="info-group-title"><i class="fa-solid fa-gears" style="color: var(--accent);"></i> Technical Skills</div>
        
        <div class="info-sub-label">Electronics Designing</div>
        <div class="skills-grid">
          <span class="skill-chip"><i class="fa-solid fa-microchip"></i> Eagle</span>
          <span class="skill-chip"><i class="fa-solid fa-wave-square"></i> LTspice</span>
          <span class="skill-chip"><i class="fa-solid fa-bolt"></i> Proteus</span>
          <span class="skill-chip"><i class="fa-solid fa-flask"></i> LabVIEW</span>
          <span class="skill-chip"><i class="fa-solid fa-drafting-compass"></i> LibreCAD / AutoCAD</span>
          <span class="skill-chip"><i class="fa-solid fa-network-wired"></i> Cisco</span>
        </div>

        <div class="info-sub-label">Programming Languages / Tools</div>
        <div class="skills-grid">
          <span class="skill-chip"><i class="fa-brands fa-square-js"></i> C++</span>
          <span class="skill-chip"><i class="fa-brands fa-java"></i> Java</span>
          <span class="skill-chip"><i class="fa-brands fa-html5"></i> HTML</span>
          <span class="skill-chip"><i class="fa-brands fa-git-alt"></i> Git & GitHub</span>
          <span class="skill-chip"><i class="fa-solid fa-code"></i> VS Code</span>
          <span class="skill-chip"><i class="fa-solid fa-robot"></i> Arduino UNO</span>
          <span class="skill-chip"><i class="fa-solid fa-square-root-variable"></i> MATLAB</span>
          <span class="skill-chip"><i class="fa-brands fa-linux"></i> Linux</span>
          <span class="skill-chip"><i class="fa-brands fa-aws"></i> AWS / IaaS</span>
          <span class="skill-chip"><i class="fa-solid fa-cloud"></i> Adafruit IO</span>
          <span class="skill-chip"><i class="fa-solid fa-infinity"></i> CI/CD Pipeline</span>
        </div>

        <div class="info-sub-label">Microsoft</div>
        <div class="skills-grid">
          <span class="skill-chip"><i class="fa-solid fa-file-excel"></i> MS Office</span>
          <span class="skill-chip"><i class="fa-solid fa-cloud"></i> MS 365</span>
          <span class="skill-chip"><i class="fa-solid fa-server"></i> MS Azure</span>
        </div>

        <div class="info-sub-label">Editing Tools</div>
        <div class="skills-grid">
          <span class="skill-chip"><i class="fa-solid fa-palette"></i> Canva</span>
          <span class="skill-chip"><i class="fa-solid fa-video"></i> Filmora</span>
          <span class="skill-chip"><i class="fa-solid fa-scissors"></i> CapCut</span>
        </div>
      </div>

      <!-- Soft Skills Group -->
      <div class="info-group" style="margin-top: 25px;">
        <div class="info-group-title"><i class="fa-solid fa-user-check" style="color: var(--accent);"></i> Soft Skills</div>
        <div class="skills-grid">
          <span class="skill-chip"><i class="fa-solid fa-comments"></i> Communication Skills</span>
          <span class="skill-chip"><i class="fa-solid fa-wrench"></i> Troubleshooting (Software & Hardware Support)</span>
        </div>
      </div>
    </section>

  </div>

  <div class="toast" id="toast">Copied to clipboard!</div>

  <script>
    // Scroll progress bar
    window.addEventListener('scroll', () => {
      const winScroll = document.body.scrollTop || document.documentElement.scrollTop;
      const height = document.documentElement.scrollHeight - document.documentElement.clientHeight;
      const scrolled = (winScroll / height) * 100;
      document.getElementById('progressBar').style.width = scrolled + '%';
    });

    // Intersection observer to animate each section as it enters screen
    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('visible');
        }
      });
    }, { threshold: 0.1 });

    document.querySelectorAll('.resume-card').forEach(card => {
      observer.observe(card);
    });

    // Copy to clipboard notification
    function copyText(text, label) {
      navigator.clipboard.writeText(text);
      const toast = document.getElementById('toast');
      toast.textContent = `${label} copied!`;
      toast.classList.add('show');
      setTimeout(() => {
        toast.classList.remove('show');
      }, 2000);
    }
  </script>
</body>
</html>