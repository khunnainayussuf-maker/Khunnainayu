<!DOCTYPE html>
<html lang="sw">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nayom - Vifaa vya Umeme Zanzibar</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f4f4f4;
        }

        /* Rangiza za kuvutia - Blue & Orange Theme */
        :root {
            --primary-color: #0066cc;
            --secondary-color: #ff6600;
            --accent-color: #3399ff;
            --dark-color: #003366;
            --light-color: #f8f9fa;
            --success-color: #28a745;
        }

        /* Header na Navigation */
        header {
            background: linear-gradient(135deg, var(--dark-color), var(--primary-color));
            color: white;
            padding: 1rem 0;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: bold;
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
        }

        .logo i {
            margin-right: 0.5rem;
            color: var(--secondary-color);
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
            padding: 0.5rem 1rem;
            border-radius: 5px;
        }

        nav a:hover {
            color: var(--secondary-color);
            background: rgba(255,255,255,0.1);
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,51,102,0.85), rgba(0,51,102,0.85)), url('https://images.pexels.com/photos/3747506/pexels-photo-3747506.jpeg');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 10rem 2rem 5rem;
            text-align: center;
            margin-top: 60px;
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
            animation: fadeInUp 1s ease;
        }

        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            animation: fadeInUp 1s ease 0.3s;
            animation-fill-mode: both;
        }

        .cta-button {
            background: var(--secondary-color);
            color: white;
            padding: 1rem 2.5rem;
            text-decoration: none;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: bold;
            transition: all 0.3s;
            display: inline-block;
            animation: fadeInUp 1s ease 0.6s;
            animation-fill-mode: both;
        }

        .cta-button:hover {
            background: #e55a00;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255,102,0,0.4);
        }

        /* Sections */
        section {
            padding: 4rem 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 3rem;
            color: var(--dark-color);
            position: relative;
        }

        .section-title::after {
            content: '';
            display: block;
            width: 80px;
            height: 4px;
            background: var(--secondary-color);
            margin: 1rem auto;
            border-radius: 2px;
        }

        /* Services Section */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .service-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            border-top: 4px solid var(--secondary-color);
        }

        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .service-card i {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }

        .service-card h3 {
            color: var(--dark-color);
            margin-bottom: 1rem;
        }

        /* About Section */
        .about {
            background: white;
        }

        .about-content {
            display: flex;
            align-items: center;
            gap: 3rem;
            flex-wrap: wrap;
        }

        .about-text {
            flex: 1;
            min-width: 300px;
        }

        .about-text p {
            margin-bottom: 1rem;
            color: #555;
        }

        .about-logo {
            flex: 0 0 300px;
            text-align: center;
        }

        .logo-box {
            width: 250px;
            height: 250px;
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
            font-weight: bold;
            margin: 0 auto;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        /* Contact Section */
        .contact {
            background: var(--light-color);
        }

        .contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .contact-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }

        .contact-card:hover {
            transform: translateY(-5px);
        }

        .contact-card i {
            font-size: 2.5rem;
            color: var(--secondary-color);
            margin-bottom: 1rem;
        }

        .contact-card h3 {
            color: var(--dark-color);
            margin-bottom: 0.5rem;
        }

        .contact-card p {
            color: #555;
        }

        .whatsapp-button {
            background: var(--success-color);
            color: white;
            padding: 0.8rem 1.5rem;
            text-decoration: none;
            border-radius: 25px;
            display: inline-block;
            margin-top: 1rem;
            transition: all 0.3s;
        }

        .whatsapp-button:hover {
            background: #218838;
            transform: scale(1.05);
        }

        .whatsapp-button i {
            font-size: 1.2rem;
            margin-right: 0.5rem;
            color: white;
        }

        /* Footer */
        footer {
            background: var(--dark-color);
            color: white;
            padding: 3rem 2rem 1rem;
            text-align: center;
        }

        .social-links {
            margin: 2rem 0;
        }

        .social-links a {
            color: white;
            font-size: 1.8rem;
            margin: 0 1rem;
            transition: all 0.3s;
            display: inline-block;
        }

        .social-links a:hover {
            color: var(--secondary-color);
            transform: translateY(-5px);
        }

        .social-links .fa-instagram:hover { color: #E4405F; }
        .social-links .fa-facebook:hover { color: #1877F2; }
        .social-links .fa-youtube:hover { color: #FF0000; }
        .social-links .fa-whatsapp:hover { color: #25D366; }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                gap: 1rem;
            }

            nav ul {
                flex-wrap: wrap;
                justify-content: center;
            }

            .hero h1 {
                font-size: 2rem;
            }

            .hero p {
                font-size: 1.1rem;
            }

            .section-title {
                font-size: 2rem;
            }

            .about-content {
                flex-direction: column;
            }

            .logo-box {
                width: 200px;
                height: 200px;
                font-size: 2rem;
            }
        }

        /* Floating WhatsApp Button */
        .float-whatsapp {
            position: fixed;
            bottom: 30px;
            right: 30px;
            background: #25D366;
            color: white;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            transition: all 0.3s;
            z-index: 999;
        }

        .float-whatsapp:hover {
            transform: scale(1.1);
            box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
    <!-- Header na Navigation -->
    <header>
        <div class="nav-container">
            <a href="#" class="logo">
                <i class="fas fa-bolt"></i>
                NAYOM ELECTRICS
            </a>
            <nav>
                <ul>
                    <li><a href="#home">Home</a></li>
                    <li><a href="#services">Huduma</a></li>
                    <li><a href="#products">Vifaa</a></li>
                    <li><a href="#about">Kuhusu Sisi</a></li>
                    <li><a href="#contact">Mawasiliano</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- Hero Section -->
    <section id="home" class="hero">
        <h1>NAYOM - Vifaa vya Umeme Zanzibar</h1>
        <p>Ubora, Uaminifu na Huduma Bora kwa Wateja Wetu</p>
        <a href="#contact" class="cta-button">Wasiliana Nasi</a>
    </section>

    <!-- Services Section -->
    <section id="services">
        <h2 class="section-title">Huduma Zetu</h2>
        <div class="services-grid">
            <div class="service-card">
                <i class="fas fa-plug"></i>
                <h3>Uuzaji wa Vifaa vya Umeme</h3>
                <p>Tunauza vifaa vya umeme vya ubora wa juu kwa gharama nafuu kutoka kwa wazalishaji wenye sifa.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-tools"></i>
                <h3>Ufungaji na Utengenezaji</h3>
                <p>Wafanyakazi wetu wenye uzoefu wanatoa huduma za ufungaji na matengenezo ya kitaalamu.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-shipping-fast"></i>
                <h3>Usafirishaji Haraka</h3>
                <p>Tunatoa huduma za usafirishaji haraka na salama hadi kwenye eneo lako.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-headset"></i>
                <h3>Ushauri wa Kiufundi</h3>
                <p>Tunashauri wateja wetu kuchagua vifaa sahihi kwa mahitaji yao ya umeme.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-shield-alt"></i>
                <h3>Waranti ya Vifaa</h3>
                <p>Vifaa vyote tunavotoa warranti ya muda kama uhakika wa ubora wa bidhaa zetu.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-dollar-sign"></i>
                <h3>Gharama Nafuu</h3>
                <p>Tunatoa bei rahisi na za kushindana katika soko la vifaa vya umeme.</p>
            </div>
        </div>
    </section>

    <!-- Products Section -->
    <section id="products" style="background: white;">
        <h2 class="section-title">Vifaa Vinavyopatikana</h2>
        <div class="services-grid">
            <div class="service-card">
                <i class="fas fa-lightbulb" style="color: #FFD700;"></i>
                <h3>Miamala Mbalimbali</h3>
                <p>Switch, socket, circuit breakers, na miamala mengine ya umeme.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-cable-car" style="color: #FF6347;"></i>
                <h3>Wayaa na Cable</h3>
                <p>Wayaa mbalimbali za umeme za ubora wa juu kwa matumizi ya ndani na nje.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-broadcast-tower" style="color: #4169E1;"></i>
                <h3>Vifaa vya Nguvu</h3>
                <p>Transformer, generator na vifaa vya kusambaza nguvu za umeme.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-solar-panel" style="color: #FFA500;"></i>
                <h3>Mbolea za Solar</h3>
                <p>Mbolea za nishati ya jua, batteries na vifaa vyote vya solar.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-home" style="color: #8B4513;"></i>
                <h3>Vifaa vya Nyumbani</h3>
                <p>Mashuka ya umeme, bulbs, chandeliers na vifaa vya kupambana nyumbani.</p>
            </div>
            <div class="service-card">
                <i class="fas fa-industry" style="color: #2F4F4F;"></i>
                <h3>Vifaa vya Viwanda</h3>
                <p>Vifaa vya nguvu za juu kwa matumizi ya viwanda na uuzaji mkubwa.</p>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about">
        <h2 class="section-title">Kuhusu Nayom Electrics</h2>
        <div class="about-content">
            <div class="about-text">
                <p><strong>Nayom Electrics</strong> ni kampuni ya kibiashara iliyosajiliwa Zanzibar chini ya mmiliki Khunnaina Mussa. Tumejikita katika kuuza vifaa vya umeme vya ubora wa juu, kutoa huduma za kitaalamu na kukidhi mahitaji ya wateja wetu.</p>
                <br>
                <p>Tukiwa na uzoefu wa miaka mingi katika sekta ya umeme, tunajivunia kutoa:</p>
                <ul style="margin-left: 2rem; color: #555;">
                    <li>Vifaa vya umeme vya kiwango cha juu</li>
                    <li>Huduma za kitaalamu na za haraka</li>
                    <li>Bei nafuu na kwa kushindana</li>
                    <li>Ushauri wa kiufundi bure</li>
                    <li>Waranti ya bidhaa zetu</li>
                </ul>
                <br>
                <p><strong>Dira yetu:</strong> Kuwa kampuni ya kipekee na inayotegemewa zaidi katika usambazaji wa vifaa vya umeme Zanzibar na kanda ya jirani.</p>
            </div>
            <div class="about-logo">
                <div class="logo-box">
                    <i class="fas fa-bolt" style="font-size: 4rem;"></i>
                    <div style="font-size: 1.5rem; margin-top: 1rem;">NAYOM</div>
                </div>
                <p style="margin-top: 1rem; color: #666; font-weight: bold;">Nayom Electrics Zanzibar</p>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="contact">
        <h2 class="section-title">Wasiliana Nasi</h2>
        <div class="contact-grid">
            <div class="contact-card">
                <i class="fas fa-phone-alt"></i>
                <h3>Simu</h3>
                <p>+255 755 765 946</p>
                <a href="tel:+255755765946" class="whatsapp-button">
                    <i class="fas fa-phone"></i> Piga Sasa
                </a>
            </div>
            <div class="contact-card">
                <i class="fab fa-whatsapp"></i>
                <h3>WhatsApp</h3>
                <p>+255 755 765 946</p>
                <a href="https://wa.me/255755765946?text=Habari%2C%20ninasikia%20kuhusu%20Nayom%20Electrics" target="_blank" class="whatsapp-button">
                    <i class="fab fa-whatsapp"></i> Jadili Sasa
                </a>
            </div>
            <div class="contact-card">
                <i class="fas fa-envelope"></i>
                <h3>Email</h3>
                <p>khunnainayussuf@gmail.com</p>
                <a href="mailto:khunnainayussuf@gmail.com" class="whatsapp-button">
                    <i class="fas fa-envelope"></i> Tumia Email
                </a>
            </div>
            <div class="contact-card">
                <i class="fas fa-map-marker-alt"></i>
                <h3>Mahali</h3>
                <p>Zanzibar, Tanzania</p>
                <p style="margin-top: 0.5rem;">Karibu kwenye duka letu!</p>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <p>&copy; 2024 Nayom Electrics. Haki zote zimehifadhiwa.</p>
        <p style="margin-top: 0.5rem;">Imeundwa na Khunnaina Mussa | Zanzibar, Tanzania</p>
        
        <div class="social-links">
            <a href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
            <a href="#" title="Facebook"><i class="fab fa-facebook"></i></a>
            <a href="#" title="YouTube"><i class="fab fa-youtube"></i></a>
            <a href="https://wa.me/255755765946" target="_blank" title="WhatsApp"><i class="fab fa-whatsapp"></i></a>
        </div>
        
        <p style="margin-top: 2rem; font-size: 0.9rem; color: #ccc;">
            Tunapatikana kupitia mitandao ya kijamii
        </p>
    </footer>

    <!-- Floating WhatsApp Button -->
    <a href="https://wa.me/255755765946?text=Habari%2C%20ninasikia%20kuhusu%20Nayom%20Electrics" target="_blank" class="float-whatsapp">
        <i class="fab fa-whatsapp"></i>
    </a>

</body>
</html>
