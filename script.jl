/* ==========================================
   HOLY GHOST BELIEVERS CHURCH
   PROFESSIONAL WEBSITE JAVASCRIPT
========================================== */

document.addEventListener("DOMContentLoaded", () => {

    /* =========================
       MOBILE MENU TOGGLE
    ========================= */

    const menuBtn = document.querySelector(".menu-btn");
    const nav = document.querySelector("nav");

    if (menuBtn) {
        menuBtn.addEventListener("click", () => {
            nav.classList.toggle("active");
        });
    }

    // Close mobile menu when link is clicked
    document.querySelectorAll("nav ul li a").forEach(link => {
        link.addEventListener("click", () => {
            nav.classList.remove("active");
        });
    });


    /* =========================
       HERO IMAGE SLIDER
    ========================= */

    const slides = document.querySelectorAll(".slide");
    let currentSlide = 0;

    function showSlide(index) {

        slides.forEach(slide => {
            slide.classList.remove("active");
        });

        slides[index].classList.add("active");
    }

    function nextSlide() {

        currentSlide++;

        if (currentSlide >= slides.length) {
            currentSlide = 0;
        }

        showSlide(currentSlide);
    }

    if (slides.length > 0) {
        setInterval(nextSlide, 5000);
    }


    /* =========================
       GALLERY POPUP VIEWER
    ========================= */

    const galleryImages = document.querySelectorAll(".gallery-grid img");
    const popup = document.querySelector(".popup-image");
    const popupImg = document.querySelector(".popup-image img");
    const closePopup = document.querySelector(".popup-image span");

    galleryImages.forEach(image => {

        image.addEventListener("click", () => {

            popup.style.display = "flex";
            popupImg.src = image.src;

        });

    });

    if (closePopup) {
        closePopup.addEventListener("click", () => {
            popup.style.display = "none";
        });
    }

    if (popup) {
        popup.addEventListener("click", (e) => {

            if (e.target === popup) {
                popup.style.display = "none";
            }

        });
    }


    /* =========================
       SCROLL REVEAL ANIMATION
    ========================= */

    const revealElements = document.querySelectorAll(
        ".about, .founder, .zones, .events, .gallery, .testimonies, .live-service, .donate, .contact"
    );

    revealElements.forEach(element => {
        element.classList.add("reveal");
    });

    function revealOnScroll() {

        const windowHeight = window.innerHeight;

        revealElements.forEach(element => {

            const elementTop = element.getBoundingClientRect().top;

            if (elementTop < windowHeight - 100) {
                element.classList.add("active");
            }

        });

    }

    window.addEventListener("scroll", revealOnScroll);
    revealOnScroll();


    /* =========================
       ANIMATED COUNTERS
    ========================= */

    const counters = document.querySelectorAll(".stat-box h3");

    let counterStarted = false;

    function runCounters() {

        const statsSection = document.querySelector(".stats");

        if (!statsSection) return;

        const sectionTop = statsSection.getBoundingClientRect().top;

        if (sectionTop < window.innerHeight - 100 && !counterStarted) {

            counterStarted = true;

            counters.forEach(counter => {

                const targetText = counter.innerText;

                const targetNumber = parseInt(targetText.replace(/\D/g, ""));

                let count = 0;

                const speed = Math.max(20, targetNumber / 100);

                const updateCounter = () => {

                    if (count < targetNumber) {

                        count += speed;

                        counter.innerText =
                            Math.ceil(count) +
                            (targetText.includes("+") ? "+" : "");

                        requestAnimationFrame(updateCounter);

                    } else {

                        counter.innerText = targetText;

                    }
                };

                updateCounter();

            });

        }

    }

    window.addEventListener("scroll", runCounters);
    runCounters();


    /* =========================
       STICKY HEADER EFFECT
    ========================= */

    const header = document.querySelector("header");

    window.addEventListener("scroll", () => {

        if (window.scrollY > 50) {

            header.style.padding = "10px 7%";
            header.style.background = "rgba(11,31,58,0.98)";

        } else {

            header.style.padding = "15px 7%";
            header.style.background = "rgba(11,31,58,0.95)";
        }

    });


    /* =========================
       SMOOTH SCROLLING
    ========================= */

    document.querySelectorAll('a[href^="#"]').forEach(anchor => {

        anchor.addEventListener("click", function (e) {

            e.preventDefault();

            const target = document.querySelector(
                this.getAttribute("href")
            );

            if (target) {

                window.scrollTo({
                    top: target.offsetTop - 80,
                    behavior: "smooth"
                });

            }

        });

    });


    /* =========================
       BACK TO TOP BUTTON
    ========================= */

    const backToTop = document.createElement("button");

    backToTop.innerHTML = "↑";

    backToTop.id = "backToTop";

    document.body.appendChild(backToTop);

    Object.assign(backToTop.style, {
        position: "fixed",
        bottom: "30px",
        right: "30px",
        width: "50px",
        height: "50px",
        border: "none",
        borderRadius: "50%",
        background: "#D4AF37",
        color: "#0B1F3A",
        fontSize: "22px",
        cursor: "pointer",
        display: "none",
        zIndex: "999",
        boxShadow: "0 5px 15px rgba(0,0,0,0.3)"
    });

    window.addEventListener("scroll", () => {

        if (window.scrollY > 400) {
            backToTop.style.display = "block";
        } else {
            backToTop.style.display = "none";
        }

    });

    backToTop.addEventListener("click", () => {

        window.scrollTo({
            top: 0,
            behavior: "smooth"
        });

    });


    /* =========================
       PAGE LOADER
    ========================= */

    const loader = document.createElement("div");
    loader.id = "loader";

    loader.innerHTML = `
        <div class="loader-content">
            <div class="spinner"></div>
            <h2>HOLY GHOST BELIEVERS CHURCH</h2>
        </div>
    `;

    document.body.prepend(loader);

    Object.assign(loader.style, {
        position: "fixed",
        top: "0",
        left: "0",
        width: "100%",
        height: "100%",
        background: "#0B1F3A",
        display: "flex",
        justifyContent: "center",
        alignItems: "center",
        zIndex: "99999",
        flexDirection: "column",
        transition: "all 0.8s ease"
    });

    const spinner = loader.querySelector(".spinner");

    Object.assign(spinner.style, {
        width: "70px",
        height: "70px",
        border: "5px solid rgba(255,255,255,0.2)",
        borderTop: "5px solid #D4AF37",
        borderRadius: "50%",
        animation: "spin 1s linear infinite"
    });

    const style = document.createElement("style");

    style.innerHTML = `
        @keyframes spin{
            from{transform:rotate(0deg);}
            to{transform:rotate(360deg);}
        }

        .loader-content{
            text-align:center;
            color:white;
        }

        .loader-content h2{
            margin-top:20px;
            font-size:1.2rem;
        }
    `;

    document.head.appendChild(style);

    window.addEventListener("load", () => {

        setTimeout(() => {

            loader.style.opacity = "0";
            loader.style.visibility = "hidden";

        }, 1200);

    });


    /* =========================
       CURRENT YEAR IN FOOTER
    ========================= */

    const footerText = document.querySelector("footer p");

    if (footerText) {

        footerText.innerHTML =
            `© ${new Date().getFullYear()} Holy Ghost Believers Church. All Rights Reserved.`;

    }

});