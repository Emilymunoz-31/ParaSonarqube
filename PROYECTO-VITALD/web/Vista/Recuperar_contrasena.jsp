<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VitalDentist - Recuperar Contraseña</title>
    <link rel="icon" type="image/png" href="${ctx}/Vista/Imagenes/logo2.0.png">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" integrity="sha384-XGjxtQfXaH2tnPFa9x+ruJTuLE3Aa6LhHSWRr1XeTyhezb4abCG4ccI5AkVDxqC+" crossorigin="anonymous">
    <link rel="stylesheet" href="${ctx}/Vista/Css/Cssvital.css">

    <style>
        :root,
        body.recover-blue-theme {
            --vital-navy: #1B2A41;
            --vital-royal: #274C77;
            --vital-blue-mid: #3E587A;
            --vital-sky-soft: #E8F0F8;
            --vital-sky-pale: #F4F8FC;
            --vital-sky-border: #C9DAEC;
            --vital-sky-glow: rgba(39, 76, 119, 0.18);
            --recover-bg-a: #DCE8F5;
            --recover-bg-b: #F2F7FC;
            --recover-ink: #1B2A41;
            --recover-ink-muted: #5A6B82;
            --recover-primary: #274C77;
            --recover-primary-dark: #1B2A41;
            --recover-primary-tint: #E8F0F8;
            --recover-border: #D2E1F0;
            --recover-error: #C4453B;
            --recover-ok: #1D6FA5;
        }

        body.recover-page.recover-blue-theme {
            background: radial-gradient(circle at top right, #D4E4F7 0%, transparent 45%),
                        radial-gradient(circle at bottom left, #DCE9F8 0%, transparent 45%),
                        linear-gradient(155deg, var(--recover-bg-a) 0%, var(--recover-bg-b) 100%) !important;
            font-family: 'Outfit', 'Segoe UI', system-ui, -apple-system, sans-serif;
            color: var(--vital-navy);
            padding: 1.5rem 0;
        }

        .recover-blue-theme .brand-mark {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.65rem;
            margin-bottom: 1.35rem;
        }

        .recover-blue-theme .tooth-badge {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%) !important;
            box-shadow: 0 6px 16px rgba(27, 42, 65, 0.22);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #FFFFFF;
            font-size: 1.15rem;
        }

        .recover-blue-theme .brand-mark span:last-child {
            font-weight: 700;
            font-size: 1.2rem;
            color: var(--vital-navy) !important;
            letter-spacing: -0.01em;
        }

        .recover-blue-theme .recover-card {
            background: #FFFFFF;
            border: 1px solid rgba(39, 76, 119, 0.12) !important;
            border-top: 4px solid var(--vital-royal) !important;
            border-radius: 24px !important;
            box-shadow: 0 18px 42px rgba(27, 42, 65, 0.10), 0 4px 12px rgba(27, 42, 65, 0.04) !important;
        }

        .recover-blue-theme .icon-circle-recover {
            width: 58px;
            height: 58px;
            border-radius: 16px;
            background: linear-gradient(135deg, #E8F0F8 0%, #D5E5F6 100%) !important;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 0.9rem;
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.8);
        }

        .recover-blue-theme .icon-circle-recover i {
            font-size: 1.55rem;
            color: var(--vital-royal) !important;
        }

        .recover-blue-theme h1.color-primario {
            color: var(--vital-navy) !important;
            font-size: 1.45rem;
            font-weight: 700;
        }

        .recover-blue-theme .input-group-text {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-right: 0 !important;
            border-radius: 12px 0 0 12px !important;
            color: var(--vital-royal) !important;
        }

        .recover-blue-theme .form-control {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-left: 0 !important;
            border-radius: 0 12px 12px 0 !important;
            color: var(--vital-navy) !important;
            padding: 0.68rem 0.9rem;
        }

        .recover-blue-theme .form-control:focus {
            background-color: #FFFFFF !important;
            border-color: var(--vital-royal) !important;
            box-shadow: none !important;
        }

        .recover-blue-theme .input-group:focus-within {
            border-radius: 12px;
            box-shadow: 0 0 0 3.5px var(--vital-sky-glow);
        }

        .recover-blue-theme .form-control.is-valid-custom {
            border-color: var(--recover-ok) !important;
        }

        .recover-blue-theme #correoFeedbackOk {
            color: var(--recover-ok) !important;
            font-weight: 600;
        }

        .recover-blue-theme .info-box-blue {
            background-color: var(--vital-sky-pale) !important;
            border: 1px solid var(--vital-sky-border) !important;
            border-radius: 12px;
            color: var(--recover-ink-muted);
        }

        .recover-blue-theme .info-box-blue i {
            color: var(--vital-royal);
        }

        .recover-blue-theme .btn-send-blue {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%) !important;
            border: none !important;
            border-radius: 14px !important;
            color: #FFFFFF !important;
            padding: 0.72rem 1rem !important;
            box-shadow: 0 8px 18px rgba(27, 42, 65, 0.20) !important;
            transition: transform 0.2s, box-shadow 0.2s, filter 0.2s;
        }

        .recover-blue-theme .btn-send-blue:hover,
        .recover-blue-theme .btn-send-blue:focus {
            filter: brightness(1.07);
            box-shadow: 0 10px 22px rgba(27, 42, 65, 0.28) !important;
            transform: translateY(-1px);
        }

        .recover-blue-theme .btn-back-blue {
            border: 1.5px solid var(--vital-sky-border) !important;
            border-radius: 14px !important;
            color: var(--vital-blue-mid) !important;
            background-color: #FFFFFF !important;
            font-weight: 600;
            padding: 0.65rem 1rem !important;
            transition: background-color 0.2s, color 0.2s, border-color 0.2s;
        }

        .recover-blue-theme .btn-back-blue:hover {
            background-color: var(--vital-sky-soft) !important;
            border-color: var(--vital-royal) !important;
            color: var(--vital-navy) !important;
        }

        .recover-blue-theme .alert-info {
            background-color: var(--vital-sky-soft) !important;
            border-color: var(--vital-sky-border) !important;
            color: var(--vital-navy) !important;
        }
    </style>
</head>
<body class="recover-page recover-blue-theme d-flex align-items-center min-vh-100">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12 col-md-7 col-lg-5 col-xl-4">

                <div class="brand-mark">
                    <span class="tooth-badge"><i class="bi bi-shield-check" aria-hidden="true"></i></span>
                    <span>VitalDentist</span>
                </div>

                <div class="card recover-card shadow-lg border-0">
                    <div class="card-body p-4 p-md-5">

                        <div class="text-center mb-4">
                            <div class="icon-circle-recover" aria-hidden="true">
                                <i class="bi bi-shield-lock-fill"></i>
                            </div>
                            <h1 class="color-primario mb-2">Recuperar Contraseña</h1>
                            <p class="text-muted small mb-0">Ingresa tu correo registrado para enviarte el código de verificación.</p>
                        </div>

                        <c:if test="${not empty mensaje}">
                            <div class="alert alert-info alert-dismissible fade show small text-center" role="alert">
                                <i class="bi bi-info-circle-fill me-1" aria-hidden="true"></i><strong>${mensaje}</strong>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar alerta"></button>
                            </div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show small text-center" role="alert">
                                <i class="bi bi-exclamation-triangle-fill me-1" aria-hidden="true"></i><strong>${error}</strong>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar alerta"></button>
                            </div>
                        </c:if>

                        <form id="formRecuperar" action="${ctx}/Recuperar_clave" method="POST" class="needs-validation" novalidate>

                            <div class="mb-3">
                                <label for="correo" class="form-label fw-semibold small">Correo Electrónico</label>
                                <div class="input-group has-validation">
                                    <span class="input-group-text">
                                        <i class="bi bi-envelope-at" aria-hidden="true"></i>
                                    </span>
                                    <input
                                        type="email"
                                        id="correo"
                                        name="correo"
                                        class="form-control ps-0"
                                        placeholder="ejemplo@correo.com"
                                        autocomplete="email"
                                        maxlength="150"
                                        required>
                                    <div class="invalid-feedback">
                                        Ingresa un correo electrónico válido (ej: nombre@dominio.com).
                                    </div>
                                </div>
                                <div id="correoFeedbackOk" class="form-text small d-none mt-1">
                                    <i class="bi bi-check-circle-fill me-1" aria-hidden="true"></i>Correo con formato válido.
                                </div>
                            </div>

                            <div class="alert info-box-blue small mb-4 d-flex align-items-start gap-2">
                                <i class="bi bi-lock-fill mt-1" aria-hidden="true"></i>
                                <span>Te enviaremos un código temporal de 8 caracteres a tu bandeja de entrada. Revisa también la carpeta de spam o promociones.</span>
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" id="btnEnviar" class="btn btn-send-blue fw-semibold">
                                    <span id="btnText"><i class="bi bi-send-fill me-1" aria-hidden="true"></i> Enviar Código</span>
                                    <span id="btnSpinner" class="spinner-border spinner-border-sm ms-1 d-none" role="status" aria-hidden="true"></span>
                                </button>
                                <a href="${ctx}/Inicio_sesion" class="btn btn-back-blue">
                                    <i class="bi bi-arrow-left me-1" aria-hidden="true"></i> Volver al Login
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmxc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const form = document.getElementById('formRecuperar');
            const btnEnviar = document.getElementById('btnEnviar');
            const btnText = document.getElementById('btnText');
            const btnSpinner = document.getElementById('btnSpinner');
            const inputCorreo = document.getElementById('correo');
            const correoFeedbackOk = document.getElementById('correoFeedbackOk');

            const REGEX_CORREO = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

            function validarCorreo() {
                const valor = inputCorreo.value.trim();
                const esValido = REGEX_CORREO.test(valor);

                if (esValido) {
                    inputCorreo.classList.remove('is-invalid');
                    inputCorreo.classList.add('is-valid-custom');
                    correoFeedbackOk.classList.remove('d-none');
                } else {
                    inputCorreo.classList.remove('is-valid-custom');
                    correoFeedbackOk.classList.add('d-none');
                    if (valor.length > 0) {
                        inputCorreo.classList.add('is-invalid');
                    }
                }
                return esValido;
            }

            inputCorreo.addEventListener('input', validarCorreo);
            inputCorreo.addEventListener('blur', validarCorreo);

            form.addEventListener('submit', function (e) {
                const correoValido = validarCorreo();

                if (!correoValido || !form.checkValidity()) {
                    form.classList.add('was-validated');
                    e.preventDefault();
                    inputCorreo.focus();
                    return;
                }

                btnEnviar.disabled = true;
                btnText.innerHTML = '<i class="bi bi-send-fill me-1" aria-hidden="true"></i> Enviando correo...';
                btnSpinner.classList.remove('d-none');
            });
        });
    </script>
</body>
</html>