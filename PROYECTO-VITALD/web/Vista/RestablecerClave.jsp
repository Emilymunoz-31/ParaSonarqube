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
                            <c:forEach var="i" begin="1" end="8">
                                <label for="otp-input${i}" class="visually-hidden">Carácter ${i} del código</label>
                                <input required maxlength="1" type="text" inputmode="text" autocapitalize="characters" autocomplete="off" class="otp-input form-control" id="otp-input${i}">
                            </c:forEach>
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