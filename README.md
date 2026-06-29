# GovCareer (Phase 1 Web MVP)

**GovCareer** is a secure, responsive government job search platform built for Indian exam aspirants. 

### 🚀 Live Demo
[https://yashwanthguthula03-sys.github.io/GovCareer/]

### 🛠 Phase 1 Architecture (Current)
This repository currently hosts the Phase 1 Web MVP, completed during a rapid 3-day development sprint.
* **Frontend:** Vanilla HTML5, CSS3 (CSS Grid/Flexbox), and zero-dependency JavaScript.
* **Security:** Implemented custom XSS sanitization (`escHtml` & `safeUrl` composition) to ensure safe DOM injection.
* **CI/CD:** Automated build pipeline utilizing GitHub Actions to minify, obfuscate, and deploy the application to GitHub Pages.

### 🗺 Phase 2 Roadmap (Post-Exams)
The codebase includes architectural documentation (`12_v12_production_schema_and_rls.sql`, `12_seed_data.json`) for the Phase 2 scale-up. Phase 2 will transition GovCareer to a **Flutter Mobile Application**, utilizing an n8n + Gemini Flash AI pipeline to autonomously parse complex PDF notifications into a Supabase backend.

*Note: Active development is currently paused for exam preparation. Phase 2 development will commence in October.*
