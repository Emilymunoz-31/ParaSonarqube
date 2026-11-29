<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VitalDentist - Restablecer Contraseña</title>
    <link rel="icon" type="image/png" href="${ctx}/Vista/Imagenes/logo2.0.png">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" integrity="sha384-XGjxtQfXaH2tnPFa9x+ruJTuLE3Aa6LhHSWRr1XeTyhezb4abCG4ccI5AkVDxqC+" crossorigin="anonymous">
    <link rel="stylesheet" href="${ctx}/Vista/Css/Cssvital.css">

    <style>
        :root,
        body.recover-blue-theme {
            --vital-navy: #1B2A41;
            --vital-navy-deep: #131E33;
            --vital-royal: #274C77;
            --vital-royal-hover: #1D3557;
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
            --recover-error-tint: #FBEBE9;
            --recover-ok: #1D6FA5;
        }

        body.login-page.recover-blue-theme {
            background: radial-gradient(circle at top right, #D4E4F7 0%, transparent 45%),
                        radial-gradient(circle at bottom left, #DCE9F8 0%, transparent 45%),
                        linear-gradient(155deg, var(--recover-bg-a) 0%, var(--recover-bg-b) 100%) !important;
            font-family: 'Outfit', 'Segoe UI', system-ui, -apple-system, sans-serif;
            color: var(--vital-navy);
            padding: 1.5rem 0;
        }

        .otp-wrapper-center {
            max-width: 470px;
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

        .recover-blue-theme .otp-Form {
            background: #FFFFFF;
            border: 1px solid rgba(39, 76, 119, 0.12) !important;
            border-top: 4px solid var(--vital-royal) !important;
            border-radius: 24px !important;
            box-shadow: 0 18px 42px rgba(27, 42, 65, 0.10), 0 4px 12px rgba(27, 42, 65, 0.04) !important;
            padding: 2.25rem 2rem !important;
        }

        .recover-blue-theme .exitBtn {
            position: absolute;
            top: 16px;
            right: 18px;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--vital-sky-pale);
            color: var(--recover-ink-muted);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            font-size: 1.25rem;
            line-height: 1;
            transition: background-color 0.2s, color 0.2s;
        }

        .recover-blue-theme .exitBtn:hover {
            background: var(--vital-sky-soft);
            color: var(--vital-navy);
        }

        .recover-blue-theme .step-track {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-bottom: 0.55rem;
        }

        .recover-blue-theme .step-track .seg {
            height: 5px;
            width: 48px;
            border-radius: 99px;
            background: var(--vital-sky-border) !important;
            transition: background-color 0.3s ease;
        }

        .recover-blue-theme .step-track .seg.done {
            background: linear-gradient(90deg, var(--vital-navy), var(--vital-royal)) !important;
        }

        .recover-blue-theme .step-caption {
            text-align: center;
            font-size: 0.76rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            color: var(--vital-blue-mid) !important;
            margin-top: 0;
            margin-bottom: 1.35rem;
        }

        .otp-header-icon {
            width: 56px;
            height: 56px;
            border-radius: 16px;
            background: linear-gradient(135deg, #E8F0F8 0%, #D5E5F6 100%);
            color: var(--vital-royal);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin: 0 auto 0.85rem;
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.8);
        }

        .recover-blue-theme .mainHeading {
            color: var(--vital-navy) !important;
            font-weight: 700;
            font-size: 1.45rem;
        }

        .recover-blue-theme .otpSubheading {
            color: var(--recover-ink-muted) !important;
            font-size: 0.88rem;
        }

        .recover-blue-theme .inputContainer {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            width: 100%;
            margin: 0.5rem 0;
        }

        .recover-blue-theme .otp-input {
            width: 40px;
            height: 48px;
            padding: 0 !important;
            text-align: center;
            font-size: 1.15rem !important;
            font-weight: 700;
            text-transform: uppercase;
            color: var(--vital-navy) !important;
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-radius: 11px !important;
            box-shadow: inset 0 1px 2px rgba(27, 42, 65, 0.04);
            transition: border-color 0.2s, background-color 0.2s, box-shadow 0.2s, transform 0.15s;
        }

        .recover-blue-theme .otp-input:focus {
            background-color: #FFFFFF !important;
            border-color: var(--vital-royal) !important;
            box-shadow: 0 0 0 3.5px var(--vital-sky-glow) !important;
            transform: translateY(-2px);
            outline: none;
        }

        .recover-blue-theme .otp-error-msg {
            color: var(--recover-error);
            font-weight: 600;
        }

        .recover-blue-theme .verifyButton {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%) !important;
            border: none !important;
            border-radius: 14px !important;
            color: #FFFFFF !important;
            font-weight: 600;
            letter-spacing: 0.01em;
            padding: 0.72rem 1rem !important;
            box-shadow: 0 8px 18px rgba(27, 42, 65, 0.20) !important;
            transition: transform 0.2s, box-shadow 0.2s, filter 0.2s;
        }

        .recover-blue-theme .verifyButton:hover,
        .recover-blue-theme .verifyButton:focus {
            filter: brightness(1.07);
            box-shadow: 0 10px 22px rgba(27, 42, 65, 0.28) !important;
            transform: translateY(-1px);
        }

        .recover-blue-theme .resendBtn {
            color: var(--vital-royal) !important;
            font-size: 0.86rem;
        }

        .recover-blue-theme .resendBtn:hover {
            color: var(--vital-navy) !important;
            text-decoration: underline !important;
        }

        .recover-blue-theme .input-pass-vital {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-right: 0 !important;
            border-radius: 12px 0 0 12px !important;
            color: var(--vital-navy) !important;
            padding: 0.65rem 0.9rem;
        }

        .recover-blue-theme .input-pass-vital:focus {
            background-color: #FFFFFF !important;
            border-color: var(--vital-royal) !important;
            box-shadow: none !important;
            transform: none;
        }

        .recover-blue-theme .pass-toggle-btn {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-left: 0 !important;
            border-radius: 0 12px 12px 0 !important;
            color: var(--vital-blue-mid);
        }

        .recover-blue-theme .pass-toggle-btn:hover {
            color: var(--vital-navy);
        }

        .recover-blue-theme .pass-strength-bar {
            display: flex;
            gap: 5px;
            margin-top: 8px;
        }

        .recover-blue-theme .pass-strength-bar .seg {
            flex: 1;
            height: 4px;
            border-radius: 4px;
            background: var(--vital-sky-border);
            transition: background-color 0.25s;
        }

        .recover-blue-theme .req-list {
            list-style: none;
            padding: 0;
            margin: 8px 0 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4px 10px;
            font-size: 0.76rem;
            color: var(--recover-ink-muted);
        }

        .recover-blue-theme .req-list li {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .recover-blue-theme .req-list li.met {
            color: var(--vital-royal);
            font-weight: 600;
        }

        .recover-blue-theme .match-feedback {
            display: none;
            font-size: 0.78rem;
            font-weight: 600;
            margin-top: 6px;
        }

        .recover-blue-theme .match-feedback.show {
            display: block;
        }

        .recover-blue-theme .match-feedback.ok {
            color: #1D6FA5;
        }

        .recover-blue-theme .match-feedback.bad {
            color: var(--recover-error);
        }

        .recover-blue-theme .alert-info {
            background-color: var(--vital-sky-soft) !important;
            border-color: var(--vital-sky-border) !important;
            color: var(--vital-navy) !important;
        }

        .recover-blue-theme .color-primario {
            color: var(--vital-navy) !important;
        }

        #modalConfirmar {
            z-index: 1060 !important;
        }

        #modalConfirmar.modal-fallback-open {
            display: block !important;
            opacity: 1 !important;
            background-color: rgba(19, 30, 51, 0.55) !important;
        }

        .modal-backdrop {
            z-index: 1050 !important;
        }

        .btn-confirm-blue {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%);
            border: none;
            color: #FFFFFF;
        }

        .btn-confirm-blue:hover {
            filter: brightness(1.08);
            color: #FFFFFF;
        }

        @media (max-width: 460px) {
            .recover-blue-theme .otp-Form {
                padding: 1.75rem 1.15rem !important;
            }

            .recover-blue-theme .inputContainer {
                gap: 4px;
            }

            .recover-blue-theme .otp-input {
                width: 31px;
                height: 42px;
                font-size: 0.95rem !important;
                border-radius: 8px !important;
            }
        }
    </style>
</head>
<body class="login-page recover-blue-theme d-flex align-items-center justify-content-center min-vh-100">

    <div class="container d-flex justify-content-center">
        <div class="otp-wrapper-center w-100">
            <div class="brand-mark">
                <span class="tooth-badge"><i class="bi bi-shield-check" aria-hidden="true"></i></span>
                <span>VitalDentist</span>
            </div>

            <div class="otp-Form shadow-lg bg-white position-relative w-100">
                <a href="${ctx}/Inicio_sesion" class="exitBtn" title="Cancelar y volver" aria-label="Cancelar y volver al inicio de sesión">&times;</a>

                <div class="step-track" aria-hidden="true">
                    <span class="seg done"></span>
                    <span class="seg ${pasoDosCompleto ? 'done' : ''}"></span>
                </div>
                <p class="step-caption">Paso ${pasoDosCompleto ? '2' : '1'} de 2</p>

                <c:if test="${not empty mensaje}">
                    <div class="alert alert-info alert-dismissible fade show w-100 py-2 ps-3 pe-5 small text-center mb-3" role="alert">
                        <i class="bi bi-info-circle-fill me-1" aria-hidden="true"></i>${mensaje}
                        <button type="button" class="btn-close p-2" data-bs-dismiss="alert" aria-label="Cerrar alerta"></button>
                    </div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show w-100 py-2 ps-3 pe-5 small text-center mb-3" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-1" aria-hidden="true"></i>${error}
                        <button type="button" class="btn-close p-2" data-bs-dismiss="alert" aria-label="Cerrar alerta"></button>
                    </div>
                </c:if>

                <c:if test="${not pasoDosCompleto}">
                    <div class="text-center mb-4">
                        <div class="otp-header-icon" aria-hidden="true">
                            <i class="bi bi-envelope-check-fill"></i>
                        </div>
                        <span class="mainHeading d-block mb-1">Verificación OTP</span>
                        <p class="otpSubheading mb-0">Ingresa el código de 8 caracteres enviado a tu correo.</p>
                    </div>

                    <form id="formPaso1" action="${ctx}/RestablecerClave" method="POST" class="w-100 d-flex flex-column align-items-center gap-3" novalidate>
                        <input type="hidden" name="accion" value="validarCodigo">
                        <input type="hidden" name="correo" value="${correoPrecargado}">
                        <input type="hidden" id="codigoCompleto" name="codigo" value="">

                        <div class="inputContainer">
                            <label for="otp-input1" class="visually-hidden">Carácter 1 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input1">

                            <label for="otp-input2" class="visually-hidden">Carácter 2 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input2">

                            <label for="otp-input3" class="visually-hidden">Carácter 3 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input3">

                            <label for="otp-input4" class="visually-hidden">Carácter 4 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input4">

                            <label for="otp-input5" class="visually-hidden">Carácter 5 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input5">

                            <label for="otp-input6" class="visually-hidden">Carácter 6 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input6">

                            <label for="otp-input7" class="visually-hidden">Carácter 7 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input7">

                            <label for="otp-input8" class="visually-hidden">Carácter 8 del código</label>
                            <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input8">
                        </div>

                        <div id="otpError" class="small text-center otp-error-msg d-none" role="alert">
                            <i class="bi bi-exclamation-circle-fill me-1" aria-hidden="true"></i>Completa los 8 caracteres del código.
                        </div>

                        <button class="verifyButton btn w-100 shadow-sm" type="submit" id="btnValidar">
                            <span id="btnText1"><i class="bi bi-check2-circle me-1" aria-hidden="true"></i>Verificar Código</span>
                            <span id="btnSpinner1" class="spinner-border spinner-border-sm ms-1 d-none" role="status" aria-hidden="true"></span>
                        </button>
                    </form>

                    <div class="resendNote text-center mt-3">
                        <span class="text-muted small">¿No recibiste el código?</span>
                        <form action="${ctx}/Recuperar_clave" method="POST" class="d-inline ms-1">
                            <input type="hidden" name="correo" value="${correoPrecargado}">
                            <button type="submit" class="resendBtn btn btn-link p-0 fw-bold text-decoration-none">Reenviar código</button>
                        </form>
                    </div>
                </c:if>

                <c:if test="${pasoDosCompleto}">
                    <div class="text-center mb-4">
                        <div class="otp-header-icon" aria-hidden="true">
                            <i class="bi bi-key-fill"></i>
                        </div>
                        <span class="mainHeading d-block mb-1">Nueva Contraseña</span>
                        <p class="otpSubheading mb-0">Crea y confirma tu nueva clave de acceso.</p>
                    </div>

                    <form id="formPaso2" action="${ctx}/RestablecerClave" method="POST" class="w-100 d-flex flex-column gap-3 text-start" novalidate>
                        <input type="hidden" name="accion" value="cambiarClave">
                        <input type="hidden" name="correo" value="${correoPrecargado}">

                        <div>
                            <label for="nuevaClave" class="form-label mb-1 fw-semibold small">Nueva Clave</label>
                            <div class="input-group">
                                <input type="password" id="nuevaClave" name="nuevaClave" class="input-pass-vital form-control" placeholder="Mínimo 6 caracteres" minlength="6" required autocomplete="new-password">
                                <button type="button" class="btn pass-toggle-btn" data-target="nuevaClave" aria-label="Mostrar u ocultar nueva contraseña">
                                    <i class="bi bi-eye-slash-fill" aria-hidden="true"></i>
                                </button>
                            </div>
                            <div class="pass-strength-bar" aria-hidden="true">
                                <div class="seg" data-seg="1"></div>
                                <div class="seg" data-seg="2"></div>
                                <div class="seg" data-seg="3"></div>
                                <div class="seg" data-seg="4"></div>
                            </div>
                            <ul class="req-list">
                                <li id="req-len"><i class="bi bi-circle" aria-hidden="true"></i>6+ caracteres</li>
                                <li id="req-upper"><i class="bi bi-circle" aria-hidden="true"></i>Una mayúscula</li>
                                <li id="req-num"><i class="bi bi-circle" aria-hidden="true"></i>Un número</li>
                                <li id="req-special"><i class="bi bi-circle" aria-hidden="true"></i>Un símbolo</li>
                            </ul>
                        </div>

                        <div>
                            <label for="confirmarClave" class="form-label mb-1 fw-semibold small">Confirmar Clave</label>
                            <div class="input-group">
                                <input type="password" id="confirmarClave" name="confirmarClave" class="input-pass-vital form-control" placeholder="Repite la clave" minlength="6" required autocomplete="new-password">
                                <button type="button" class="btn pass-toggle-btn" data-target="confirmarClave" aria-label="Mostrar u ocultar confirmación de contraseña">
                                    <i class="bi bi-eye-slash-fill" aria-hidden="true"></i>
                                </button>
                            </div>
                            <div id="matchFeedback" class="match-feedback" role="status">
                                <i class="bi bi-check-circle-fill me-1" aria-hidden="true"></i><span id="matchText"></span>
                            </div>
                        </div>

                        <div id="claveErrorMsg" class="small text-center otp-error-msg d-none" role="alert"></div>

                        <button type="button" id="btnGuardar" class="verifyButton btn w-100 shadow-sm mt-2">
                            <i class="bi bi-save2-fill me-1" aria-hidden="true"></i>Guardar Clave
                        </button>
                    </form>
                </c:if>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalConfirmar" tabindex="-1" aria-labelledby="modalConfirmarLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-sm">
            <div class="modal-content border-0 shadow rounded-4">
                <div class="modal-header border-0 pb-0">
                    <h5 id="modalConfirmarLabel" class="modal-title fw-bold color-primario fs-6">Confirmar Cambio</h5>
                    <button type="button" id="btnCerrarModalX" class="btn-close" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body text-muted small py-3 text-center">
                    ¿Estás seguro de que deseas actualizar tu contraseña?
                </div>
                <div class="modal-footer border-0 justify-content-center pt-0">
                    <button type="button" id="btnRevisarModal" class="btn btn-light btn-sm px-3 fw-semibold rounded-pill">Revisar</button>
                    <button type="button" id="btnConfirmarFinal" class="btn btn-confirm-blue btn-sm px-3 fw-semibold rounded-pill">
                        <span id="btnText2">Sí, Guardar</span>
                        <span id="btnSpinner2" class="spinner-border spinner-border-sm ms-1 d-none" role="status" aria-hidden="true"></span>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmxc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const inputs = document.querySelectorAll('.otp-input');
            const formPaso1 = document.getElementById('formPaso1');
            const otpError = document.getElementById('otpError');

            if (inputs.length > 0 && formPaso1) {
                inputs[0].focus();

                inputs.forEach(function (input, index) {
                    input.addEventListener('input', function () {
                        input.value = input.value.toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 1);
                        if (otpError) {
                            otpError.classList.add('d-none');
                        }
                    });

                    input.addEventListener('keyup', function (e) {
                        if (input.value.length === 1 && index < inputs.length - 1) {
                            inputs[index + 1].focus();
                        }
                        if (e.key === 'Backspace' && index > 0 && input.value === '') {
                            inputs[index - 1].focus();
                        }
                    });

                    input.addEventListener('paste', function (e) {
                        e.preventDefault();
                        const clipboard = e.clipboardData || window.clipboardData;
                        const texto = clipboard.getData('text').trim().toUpperCase().replace(/[^A-Z0-9]/g, '');
                        for (let i = 0; i < inputs.length; i++) {
                            inputs[i].value = texto[i] || '';
                        }
                        const siguiente = Math.min(texto.length, inputs.length - 1);
                        inputs[siguiente].focus();
                    });
                });

                formPaso1.addEventListener('submit', function (e) {
                    let codigo = '';
                    inputs.forEach(function (input) {
                        codigo += input.value.toUpperCase();
                    });

                    if (codigo.length < inputs.length) {
                        e.preventDefault();
                        if (otpError) {
                            otpError.classList.remove('d-none');
                        }
                        return;
                    }

                    document.getElementById('codigoCompleto').value = codigo;
                    document.getElementById('btnText1').innerHTML = '<i class="bi bi-check2-circle me-1" aria-hidden="true"></i>Verificando...';
                    document.getElementById('btnSpinner1').classList.remove('d-none');
                    document.getElementById('btnValidar').disabled = true;
                });
            }

            const formPaso2 = document.getElementById('formPaso2');
            const nuevaClave = document.getElementById('nuevaClave');
            const confirmarClave = document.getElementById('confirmarClave');
            const strengthSegs = document.querySelectorAll('.pass-strength-bar .seg');
            const matchFeedback = document.getElementById('matchFeedback');
            const matchText = document.getElementById('matchText');
            const claveErrorMsg = document.getElementById('claveErrorMsg');
            const reqLen = document.getElementById('req-len');
            const reqUpper = document.getElementById('req-upper');
            const reqNum = document.getElementById('req-num');
            const reqSpecial = document.getElementById('req-special');
            const btnGuardar = document.getElementById('btnGuardar');
            const btnConfirmarFinal = document.getElementById('btnConfirmarFinal');
            const btnRevisarModal = document.getElementById('btnRevisarModal');
            const btnCerrarModalX = document.getElementById('btnCerrarModalX');
            const modalConfirmEl = document.getElementById('modalConfirmar');

            function mostrarModalConfirmacion() {
                if (!modalConfirmEl) {
                    return;
                }
                if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                    bootstrap.Modal.getOrCreateInstance(modalConfirmEl).show();
                } else {
                    modalConfirmEl.classList.add('show', 'modal-fallback-open');
                    modalConfirmEl.removeAttribute('aria-hidden');
                }
            }

            function ocultarModalConfirmacion() {
                if (!modalConfirmEl) {
                    return;
                }
                if (typeof bootstrap !== 'undefined' && bootstrap.Modal) {
                    const inst = bootstrap.Modal.getInstance(modalConfirmEl);
                    if (inst) {
                        inst.hide();
                    }
                }
                modalConfirmEl.classList.remove('show', 'modal-fallback-open');
                modalConfirmEl.style.display = 'none';
                modalConfirmEl.setAttribute('aria-hidden', 'true');
                document.querySelectorAll('.modal-backdrop').forEach(function (bd) {
                    bd.remove();
                });
                document.body.classList.remove('modal-open');
                document.body.style.removeProperty('overflow');
                document.body.style.removeProperty('padding-right');
            }

            document.querySelectorAll('.pass-toggle-btn').forEach(function (btn) {
                btn.addEventListener('click', function () {
                    const targetId = this.getAttribute('data-target');
                    const input = document.getElementById(targetId);
                    const icon = this.querySelector('i');

                    if (!input || !icon) {
                        return;
                    }

                    const isHidden = input.type === 'password';
                    input.type = isHidden ? 'text' : 'password';
                    icon.classList.toggle('bi-eye-fill', isHidden);
                    icon.classList.toggle('bi-eye-slash-fill', !isHidden);
                    input.focus();
                });
            });

            function marcarRequisito(el, cumplido) {
                if (!el) {
                    return;
                }
                const icon = el.querySelector('i');
                el.classList.toggle('met', cumplido);
                if (icon) {
                    icon.classList.toggle('bi-circle', !cumplido);
                    icon.classList.toggle('bi-check-circle-fill', cumplido);
                }
            }

            function actualizarFuerza() {
                if (!nuevaClave) {
                    return;
                }
                const clave = nuevaClave.value;
                const cumpleLargo = clave.length >= 6;
                const cumpleMayus = /[A-Z]/.test(clave);
                const cumpleNum = /[0-9]/.test(clave);
                const cumpleSimbolo = /[^A-Za-z0-9]/.test(clave);

                marcarRequisito(reqLen, cumpleLargo);
                marcarRequisito(reqUpper, cumpleMayus);
                marcarRequisito(reqNum, cumpleNum);
                marcarRequisito(reqSpecial, cumpleSimbolo);

                const puntos = [cumpleLargo, clave.length >= 10, cumpleMayus, cumpleNum, cumpleSimbolo].filter(Boolean).length;
                let activos = 0;
                let color = '#C4453B';

                if (clave.length === 0) {
                    activos = 0;
                } else if (puntos <= 2) {
                    activos = 1;
                    color = '#C4453B';
                } else if (puntos === 3) {
                    activos = 2;
                    color = '#D98A2B';
                } else if (puntos === 4) {
                    activos = 3;
                    color = '#274C77';
                } else {
                    activos = 4;
                    color = '#1D6FA5';
                }

                strengthSegs.forEach(function (seg, i) {
                    seg.style.backgroundColor = i < activos ? color : '';
                });
            }

            function actualizarCoincidencia() {
                if (!confirmarClave || !matchFeedback || !matchText) {
                    return;
                }
                if (confirmarClave.value.length === 0) {
                    matchFeedback.classList.remove('show', 'ok', 'bad');
                    return;
                }
                matchFeedback.classList.add('show');
                if (nuevaClave.value === confirmarClave.value) {
                    matchFeedback.classList.add('ok');
                    matchFeedback.classList.remove('bad');
                    matchText.textContent = 'Las contraseñas coinciden.';
                } else {
                    matchFeedback.classList.add('bad');
                    matchFeedback.classList.remove('ok');
                    matchText.textContent = 'Las contraseñas no coinciden.';
                }
            }

            if (nuevaClave) {
                nuevaClave.addEventListener('input', function () {
                    if (claveErrorMsg) {
                        claveErrorMsg.classList.add('d-none');
                    }
                    actualizarFuerza();
                    actualizarCoincidencia();
                });
            }

            if (confirmarClave) {
                confirmarClave.addEventListener('input', function () {
                    if (claveErrorMsg) {
                        claveErrorMsg.classList.add('d-none');
                    }
                    actualizarCoincidencia();
                });
            }

            function enviarFormularioCambio() {
                if (!formPaso2) {
                    return;
                }
                if (btnConfirmarFinal) {
                    btnConfirmarFinal.disabled = true;
                }
                if (btnGuardar) {
                    btnGuardar.disabled = true;
                }
                const btnText2 = document.getElementById('btnText2');
                const btnSpinner2 = document.getElementById('btnSpinner2');
                if (btnText2) {
                    btnText2.textContent = 'Guardando...';
                }
                if (btnSpinner2) {
                    btnSpinner2.classList.remove('d-none');
                }
                ocultarModalConfirmacion();
                formPaso2.submit();
            }

            function validarYConfirmarCambio() {
                if (!nuevaClave || !confirmarClave || !formPaso2) {
                    return;
                }
                const clave1 = nuevaClave.value.trim();
                const clave2 = confirmarClave.value.trim();

                if (claveErrorMsg) {
                    claveErrorMsg.classList.add('d-none');
                }

                if (!clave1 || clave1.length < 6) {
                    nuevaClave.classList.add('is-invalid');
                    actualizarFuerza();
                    if (claveErrorMsg) {
                        claveErrorMsg.textContent = 'La nueva contraseña debe tener al menos 6 caracteres.';
                        claveErrorMsg.classList.remove('d-none');
                    }
                    nuevaClave.focus();
                    return;
                }
                nuevaClave.classList.remove('is-invalid');

                if (!clave2 || clave1 !== clave2) {
                    confirmarClave.classList.add('is-invalid');
                    actualizarCoincidencia();
                    if (claveErrorMsg) {
                        claveErrorMsg.textContent = 'Las contraseñas deben coincidir para continuar.';
                        claveErrorMsg.classList.remove('d-none');
                    }
                    confirmarClave.focus();
                    return;
                }
                confirmarClave.classList.remove('is-invalid');

                mostrarModalConfirmacion();
            }

            if (btnGuardar) {
                btnGuardar.addEventListener('click', function (e) {
                    e.preventDefault();
                    validarYConfirmarCambio();
                });
            }

            if (formPaso2) {
                formPaso2.addEventListener('submit', function (e) {
                    e.preventDefault();
                    validarYConfirmarCambio();
                });
            }

            if (btnConfirmarFinal) {
                btnConfirmarFinal.addEventListener('click', enviarFormularioCambio);
            }

            if (btnRevisarModal) {
                btnRevisarModal.addEventListener('click', ocultarModalConfirmacion);
            }

            if (btnCerrarModalX) {
                btnCerrarModalX.addEventListener('click', ocultarModalConfirmacion);
            }
        });
    </script>
</body>
</html>