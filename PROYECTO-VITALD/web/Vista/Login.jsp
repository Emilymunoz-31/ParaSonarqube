<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VitalDentist - Iniciar Sesión</title>
    <link rel="icon" type="image/png" href="${ctx}/Vista/Imagenes/logo2.0.png">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" integrity="sha384-XGjxtQfXaH2tnPFa9x+ruJTuLE3Aa6LhHSWRr1XeTyhezb4abCG4ccI5AkVDxqC+" crossorigin="anonymous">

    <style>
        :root {
            --vital-navy: #1B2A41;
            --vital-navy-deep: #131E33;
            --vital-dark-blue: #2A3D55;
            --vital-blue-light: #3E587A;
            --vital-sky-accent: #7CC6FE;
            --vital-bg-blue-soft: #E8F0F8;
            --vital-bg-blue-pale: #F4F7FB;
            --vital-input-bg: #F1F5FA;
            --vital-input-border: #D5E0EC;
            --vital-text-muted: #5A6B82;
            --vital-card-white: #FFFFFF;
            --vital-error-bg: #FBEBE9;
            --vital-error-border: #E5A9A4;
            --vital-error-text: #A63228;
        }

        * {
            box-sizing: border-box;
        }

        html,
        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
        }

        body.login-page-custom {
            min-height: 100vh;
            display: flex;
            font-family: 'Outfit', 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: var(--vital-bg-blue-pale);
            color: var(--vital-navy);
        }

        /* ---------- Panel izquierdo: imagen ---------- */
        .panel-imagen {
            position: relative;
            flex: 1.1;
            min-height: 100vh;
            display: flex;
            align-items: flex-end;
            overflow: hidden;
        }

        .panel-imagen img {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
        }

        .panel-imagen::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(
                180deg,
                rgba(27, 42, 65, 0.20) 0%,
                rgba(27, 42, 65, 0.60) 65%,
                rgba(19, 30, 51, 0.90) 100%
            );
        }

        .panel-imagen-texto {
            position: relative;
            z-index: 2;
            padding: 48px;
            color: #FFFFFF;
        }

        .panel-imagen-texto .marca {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 700;
            font-size: 1.05rem;
            margin-bottom: 18px;
            letter-spacing: 0.2px;
        }

        .panel-imagen-texto .marca i {
            color: var(--vital-sky-accent);
            font-size: 1.3rem;
        }

        .panel-imagen-texto h1 {
            font-size: clamp(1.6rem, 3vw, 2.4rem);
            font-weight: 700;
            line-height: 1.25;
            max-width: 480px;
            margin: 0 0 10px;
        }

        .panel-imagen-texto p {
            max-width: 420px;
            color: rgba(255, 255, 255, 0.85);
            font-size: 0.95rem;
            margin: 0;
        }

        .btn-back-absolute {
            position: absolute;
            top: 24px;
            left: 24px;
            color: #FFFFFF;
            background: rgba(27, 42, 65, 0.45);
            backdrop-filter: blur(6px);
            padding: 8px 14px;
            border-radius: 50px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            z-index: 3;
            transition: background-color 0.2s, transform 0.2s;
        }

        .btn-back-absolute i {
            color: var(--vital-sky-accent);
        }

        .btn-back-absolute:hover {
            color: #FFFFFF;
            background: rgba(27, 42, 65, 0.70);
        }

        /* ---------- Panel derecho: formulario ---------- */
        .panel-formulario {
            flex: 1;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 32px;
            background: linear-gradient(145deg, var(--vital-bg-blue-soft) 0%, var(--vital-bg-blue-pale) 55%, #DCE8F5 100%);
        }

        .login-wrapper-react {
            --form-width: 330px;
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-box-react {
            background: var(--vital-card-white);
            border: 1px solid rgba(42, 61, 85, 0.10);
            border-radius: 24px;
            padding: 34px 28px;
            width: var(--form-width);
            position: relative;
            z-index: 10;
            box-shadow:
                0 12px 32px rgba(27, 42, 65, 0.08),
                0 2px 8px rgba(27, 42, 65, 0.04);
        }

        .form-react-style {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            gap: 12px;
        }

        .logo-react-box {
            width: 62px;
            height: 62px;
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-blue-light) 100%);
            box-shadow: 0 8px 18px rgba(27, 42, 65, 0.18);
            border-radius: 18px;
            border: 2px solid #FFFFFF;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            margin-bottom: 4px;
        }

        .logo-react-box::before {
            content: "";
            position: absolute;
            bottom: 10px;
            width: 50%;
            height: 20%;
            border-radius: 40px 40px 20px 20px;
            border: 2.5px solid #FFFFFF;
        }

        .logo-react-box::after {
            content: "";
            position: absolute;
            top: 10px;
            width: 30%;
            height: 30%;
            border-radius: 50%;
            border: 2.5px solid #FFFFFF;
        }

        .header-react-text {
            width: 100%;
            text-align: center;
            font-size: 22px;
            font-weight: 700;
            color: var(--vital-navy);
        }

        .subheader-react-text {
            width: 100%;
            text-align: center;
            font-size: 13px;
            color: var(--vital-text-muted);
            margin-top: -8px;
            margin-bottom: 4px;
        }

        .input-react-style {
            width: 100%;
            padding: 11px 12px;
            border: 1.5px solid var(--vital-input-border);
            border-radius: 12px;
            background: var(--vital-input-bg);
            color: var(--vital-navy);
            outline: none;
            font-size: 14px;
            font-family: inherit;
            transition: border-color 0.2s, background-color 0.2s, box-shadow 0.2s;
        }

        .input-react-style::placeholder {
            color: #6E8199;
        }

        .input-react-style:focus {
            background: #FFFFFF;
            border-color: var(--vital-blue-light);
            box-shadow: 0 0 0 3px rgba(62, 88, 122, 0.16);
        }

        .password-container-flex {
            position: relative;
            width: 100%;
        }

        .password-container-flex .input-react-style {
            padding-right: 40px;
        }

        .toggle-password-btn {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: transparent;
            border: none;
            color: var(--vital-text-muted);
            cursor: pointer;
            font-size: 1rem;
            padding: 0;
            transition: color 0.2s;
        }

        .toggle-password-btn:hover {
            color: var(--vital-navy);
        }

        .button-react-style {
            width: 100%;
            height: 44px;
            border: none;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-dark-blue) 100%);
            color: #FFFFFF;
            transition: background 0.25s, box-shadow 0.25s, transform 0.2s;
            box-shadow: 0 6px 16px rgba(27, 42, 65, 0.18);
            margin-top: 6px;
        }

        .button-react-style:hover {
            background: linear-gradient(135deg, var(--vital-dark-blue) 0%, var(--vital-blue-light) 100%);
            box-shadow: 0 8px 20px rgba(27, 42, 65, 0.25);
        }

        .footer-react-text {
            width: 100%;
            text-align: center;
            color: var(--vital-text-muted);
            font-size: 12px;
            margin-top: 4px;
            margin-bottom: 0;
        }

        .footer-react-text .link-react {
            position: relative;
            color: var(--vital-blue-light);
            font-weight: 600;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .footer-react-text .link-react:hover {
            color: var(--vital-navy);
            text-decoration: underline;
        }

        .alert-error-react {
            background: var(--vital-error-bg);
            border: 1px solid var(--vital-error-border);
            color: var(--vital-error-text);
            font-size: 0.78rem;
            font-weight: 500;
            border-radius: 10px;
            padding: 8px 10px;
            width: 100%;
            text-align: center;
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 900px) {
            body.login-page-custom {
                flex-direction: column;
            }

            .panel-imagen {
                flex: none;
                height: 34vh;
                min-height: 220px;
            }

            .panel-imagen-texto {
                padding: 24px;
            }

            .panel-imagen-texto h1 {
                font-size: 1.3rem;
            }

            .panel-imagen-texto p {
                display: none;
            }

            .panel-formulario {
                flex: none;
                padding: 24px 16px 40px;
            }

            .btn-back-absolute {
                top: 14px;
                left: 14px;
            }
        }
    </style>
</head>
<body class="login-page-custom">

    <div class="panel-imagen">
        <a href="${ctx}/" class="btn-back-absolute">
            <i class="bi bi-arrow-left-circle-fill" aria-hidden="true"></i> Volver al Inicio
        </a>
        <img src="${ctx}/Vista/Imagenes/sonrisa.jpg" alt="Sonrisa saludable">
        <div class="panel-imagen-texto">
            <div class="marca">
                <i class="bi bi-emoji-smile" aria-hidden="true"></i>
                <span>VitalDentist</span>
            </div>
            <h1>Cada cita es un paso más hacia una sonrisa sana.</h1>
            <p>Accede al panel del personal para gestionar pacientes, agendas y tratamientos.</p>
        </div>
    </div>

    <div class="panel-formulario">
        <div class="login-wrapper-react">
            <div class="login-box-react">
                <form id="loginForm" action="${ctx}/Inicio_sesion" method="POST" class="form-react-style" novalidate>
                    <div class="logo-react-box" aria-hidden="true"></div>

                    <span class="header-react-text">Bienvenido de nuevo</span>
                    <span class="subheader-react-text">Ingresa con tus credenciales de personal</span>

                    <c:if test="${not empty error}">
                        <div class="alert-error-react" role="alert">
                            <span>${error}</span>
                        </div>
                    </c:if>

                    <label for="documento" class="visually-hidden">Número de documento</label>
                    <input type="text"
                           id="documento"
                           name="documento"
                           placeholder="Número de documento"
                           class="input-react-style"
                           required
                           pattern="[0-9]+"
                           inputmode="numeric"
                           autocomplete="off">

                    <div class="password-container-flex">
                        <label for="contrasena" class="visually-hidden">Contraseña</label>
                        <input type="password"
                               id="contrasena"
                               name="contrasena"
                               placeholder="Contraseña"
                               class="input-react-style"
                               required
                               autocomplete="current-password">
                        <button type="button"
                                id="togglePasswordBtn"
                                class="toggle-password-btn"
                                title="Mostrar u ocultar contraseña"
                                aria-label="Mostrar u ocultar contraseña">
                            <i class="bi bi-eye-slash" id="iconoOjo" aria-hidden="true"></i>
                        </button>
                    </div>

                    <button type="submit" class="button-react-style">Iniciar sesión</button>

                    <p class="footer-react-text">
                        <a href="${ctx}/Vista/Recuperar_contrasena.jsp" class="link-react">¿Olvidaste tu contraseña?</a>
                    </p>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const toggleBtn = document.getElementById('togglePasswordBtn');
            const inputPass = document.getElementById('contrasena');
            const icono = document.getElementById('iconoOjo');

            if (toggleBtn && inputPass && icono) {
                toggleBtn.addEventListener('click', function () {
                    const isPassword = inputPass.type === 'password';
                    inputPass.type = isPassword ? 'text' : 'password';
                    icono.classList.toggle('bi-eye-slash', !isPassword);
                    icono.classList.toggle('bi-eye', isPassword);
                });
            }
        });
    </script>
</body>
</html>