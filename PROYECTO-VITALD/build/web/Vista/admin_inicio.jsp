<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page import="Modelo.Usuario"%>
<%@page import="Controlador.UsuarioDAO"%>
<%@page import="java.util.List"%>
<%
    Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
    if (usuarioLogueado == null) {
        response.sendRedirect(request.getContextPath() + "/Inicio_sesion");
        return;
    }
    String hoyStr = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
    request.setAttribute("hoyStr", hoyStr);
    if (request.getAttribute("totalPacientes") == null) {
        try {
            UsuarioDAO uDao = new UsuarioDAO();
            List<Usuario> pacientes = uDao.buscarPacientes("");
            request.setAttribute("totalPacientes", pacientes != null ? pacientes.size() : 0);
        } catch (Exception e) {
            request.setAttribute("totalPacientes", 0);
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VitalDentist - Dashboard</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" integrity="sha384-XGjxtQfXaH2tnPFa9x+ruJTuLE3Aa6LhHSWRr1XeTyhezb4abCG4ccI5AkVDxqC+" crossorigin="anonymous">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Vista/Css/Cssvital.css">
</head>
<body class="dashboard-page admin-module-page">
    <c:set var="rolUsuario" value="${empty usuarioLogueado.descripcionRol ? 'Usuario' : usuarioLogueado.descripcionRol}" />
    <c:set var="esAdmin" value="${fn:toLowerCase(rolUsuario) == 'administrador' || fn:toLowerCase(rolUsuario) == 'administrador.'}" />
    <c:set var="citasHoy" value="0" />
    <c:set var="totalProgramadas" value="0" />
    <c:set var="totalReprogramadas" value="0" />
    <c:set var="totalCanceladas" value="0" />
    <c:set var="totalAtendidas" value="0" />
    <c:set var="totalOtras" value="0" />
    <c:forEach var="citaConteo" items="${citas}">
        <c:if test="${fn:startsWith(citaConteo.fecha_hora, hoyStr)}">
            <c:set var="citasHoy" value="${citasHoy + 1}" />
        </c:if>
        <c:set var="estadoConteoTexto" value="${empty citaConteo.descripcionEstadoCita ? '' : citaConteo.descripcionEstadoCita}" />
        <c:set var="estadoConteoLower" value="${fn:toLowerCase(estadoConteoTexto)}" />
        <c:choose>
            <c:when test="${fn:contains(estadoConteoLower, 'programada') && !fn:contains(estadoConteoLower, 'reprogramada')}">
                <c:set var="totalProgramadas" value="${totalProgramadas + 1}" />
            </c:when>
            <c:when test="${fn:contains(estadoConteoLower, 'reprogramada')}">
                <c:set var="totalReprogramadas" value="${totalReprogramadas + 1}" />
            </c:when>
            <c:when test="${fn:contains(estadoConteoLower, 'cancelada')}">
                <c:set var="totalCanceladas" value="${totalCanceladas + 1}" />
            </c:when>
            <c:when test="${fn:contains(estadoConteoLower, 'atendida') || fn:contains(estadoConteoLower, 'tomada')}">
                <c:set var="totalAtendidas" value="${totalAtendidas + 1}" />
            </c:when>
            <c:otherwise>
                <c:set var="totalOtras" value="${totalOtras + 1}" />
            </c:otherwise>
        </c:choose>
    </c:forEach>
    <c:set var="totalPacientesMostrar" value="${empty totalPacientes ? 0 : totalPacientes}" />

    <div class="offcanvas offcanvas-start dashboard-sidebar-v2" tabindex="-1" id="sidebarMenu" aria-labelledby="sidebarMenuLabel" data-bs-scroll="true">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div class="sidebar-brand-row mb-0">
                <span class="sidebar-brand-icon">
                    <img src="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png" alt="Logo VitalDentist">
                </span>
                <span id="sidebarMenuLabel" class="sidebar-brand-text">VitalDentist</span>
            </div>
            <button type="button" id="btnCerrarMenuMovil" class="btn-close btn-close-white" aria-label="Cerrar menú"></button>
        </div>
        <c:import url="/Vista/SidebarAdmin.jsp" />
        <div class="sidebar-footer mt-auto">
            <a class="sidebar-user btn-abrir-perfil" href="#modalMiPerfil" role="button">
                <span class="sidebar-user-avatar">${fn:substring(fn:toUpperCase(usuarioLogueado.nombreus), 0, 1)}</span>
                <span>
                    <span class="d-block sidebar-user-name">${usuarioLogueado.nombreus}</span>
                    <span class="d-block sidebar-user-role">${rolUsuario}</span>
                </span>
            </a>
            <a class="sidebar-nav-link mt-2 sidebar-logout-link" href="${pageContext.request.contextPath}/Inicio_sesion?accion=cerrar">
                <i class="bi bi-box-arrow-right" aria-hidden="true"></i> Cerrar sesión
            </a>
        </div>
    </div>

    <div class="d-flex dashboard-shell">
        <aside class="dashboard-sidebar-v2 desktop-only d-none d-md-flex">
            <div class="sidebar-brand-row">
                <span class="sidebar-brand-icon">
                    <img src="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png" alt="Logo VitalDentist">
                </span>
                <span class="sidebar-brand-text fs-5">VitalDentist</span>
            </div>
            <c:import url="/Vista/SidebarAdmin.jsp" />
            <div class="sidebar-footer">
                <a class="sidebar-user btn-abrir-perfil" href="#modalMiPerfil" role="button">
                    <span class="sidebar-user-avatar">${fn:substring(fn:toUpperCase(usuarioLogueado.nombreus), 0, 1)}</span>
                    <span>
                        <span class="d-block sidebar-user-name">${usuarioLogueado.nombreus}</span>
                        <span class="d-block sidebar-user-role">${rolUsuario}</span>
                    </span>
                </a>
                <a class="sidebar-nav-link mt-2 sidebar-logout-link" href="${pageContext.request.contextPath}/Inicio_sesion?accion=cerrar">
                    <i class="bi bi-box-arrow-right" aria-hidden="true"></i> Cerrar sesión
                </a>
            </div>
        </aside>

        <main class="dashboard-main-v2">
            <div class="mobile-topbar d-md-none">
                <button id="btnAbrirMenuMovil" class="btn btn-light btn-sm d-inline-flex align-items-center gap-2 fw-semibold shadow-sm" type="button" aria-controls="sidebarMenu" aria-label="Abrir menú lateral">
                    <i class="bi bi-list fs-5" aria-hidden="true"></i>
                    <span>Menú</span>
                </button>
                <span class="fw-bold d-inline-flex align-items-center gap-2">
                    <img src="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png" alt="Logo VitalDentist" width="24" height="24">
                    VitalDentist
                </span>
            </div>

            <div class="hero-card d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div>
                    <p class="hero-eyebrow mb-1">Dashboard clínico</p>
                    <h1 class="hero-title mb-1">¡Buen día, ${usuarioLogueado.nombreus}!</h1>
                    <p class="hero-subtitle">Aquí tienes un resumen de la actividad clínica de hoy.</p>
                </div>
                <div class="d-flex align-items-stretch gap-2 flex-wrap">
                    <div class="hero-metric-pill">
                        <div class="hero-metric-value">${citasHoy}</div>
                        <div class="hero-metric-label">Citas hoy</div>
                    </div>
                    <div class="hero-metric-pill">
                        <div class="hero-metric-value">${totalPacientesMostrar}</div>
                        <div class="hero-metric-label">Pacientes</div>
                    </div>
                    <a class="btn btn-nueva-cita d-flex align-items-center fw-semibold" href="${pageContext.request.contextPath}/AgendarCitaServlet">
                        <i class="bi bi-plus-lg me-1" aria-hidden="true"></i> Nueva cita
                    </a>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-lg-8">
                    <div class="panel-card">
                        <p class="panel-title"><i class="bi bi-calendar-week text-success" aria-hidden="true"></i> Próximas citas vigentes</p>
                        <c:choose>
                            <c:when test="${not empty citas}">
                                <c:set var="citasMostradas" value="0" />
                                <c:forEach var="cita" items="${citas}">
                                    <c:set var="descEstado" value="${fn:toLowerCase(cita.descripcionEstadoCita)}" />
                                    <c:set var="esCancelada" value="${fn:contains(descEstado, 'cancelada')}" />
                                    <c:set var="esAtendida" value="${fn:contains(descEstado, 'atendida') || fn:contains(descEstado, 'tomada')}" />
                                    <c:if test="${cita.fecha_hora >= hoyStr && !fn:startsWith(cita.fecha_hora, '0001') && !esCancelada && !esAtendida}">
                                        <c:if test="${citasMostradas < 3}">
                                            <c:set var="nombrePacienteTexto" value="${empty cita.nombrePaciente ? 'Paciente' : cita.nombrePaciente}" />
                                            <c:set var="esReprogramada" value="${fn:contains(descEstado, 'reprogramada')}" />
                                            <c:set var="colorPunto" value="${esReprogramada ? 'text-warning' : 'text-primary'}" />
                                            <div class="appointment-row">
                                                <div class="appointment-left">
                                                    <span class="appointment-avatar">${fn:substring(fn:toUpperCase(nombrePacienteTexto), 0, 1)}</span>
                                                    <div class="min-w-0">
                                                        <div class="appointment-name">${nombrePacienteTexto}</div>
                                                        <div class="appointment-sub">
                                                            <i class="bi bi-circle-fill ${colorPunto} me-1 dot-indicador-cita" aria-hidden="true"></i>
                                                            ${empty cita.descripcionTratamiento ? 'Tratamiento por asignar' : cita.descripcionTratamiento}
                                                        </div>
                                                    </div>
                                                </div>
                                                <span class="appointment-time ${colorPunto} fw-bold">${cita.fecha_hora}</span>
                                            </div>
                                            <c:set var="citasMostradas" value="${citasMostradas + 1}" />
                                        </c:if>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${citasMostradas == 0}">
                                    <p class="text-muted mb-0">No hay próximas citas vigentes programadas.</p>
                                </c:if>
                            </c:when>
                            <c:otherwise>
                                <p class="text-muted mb-0">No hay citas próximas registradas.</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="panel-card">
                        <p class="panel-title"><i class="bi bi-pie-chart-fill text-success" aria-hidden="true"></i> Estados de citas</p>
                        <c:if test="${not empty citas}">
                            <div class="distribution-bar">
                                <c:if test="${totalProgramadas > 0}"><div class="distribution-segment" data-status="programada" data-grow="${totalProgramadas}" title="Programadas: ${totalProgramadas}"></div></c:if>
                                <c:if test="${totalReprogramadas > 0}"><div class="distribution-segment" data-status="reprogramada" data-grow="${totalReprogramadas}" title="Reprogramadas: ${totalReprogramadas}"></div></c:if>
                                <c:if test="${totalCanceladas > 0}"><div class="distribution-segment" data-status="cancelada" data-grow="${totalCanceladas}" title="Canceladas: ${totalCanceladas}"></div></c:if>
                                <c:if test="${totalAtendidas > 0}"><div class="distribution-segment" data-status="atendida" data-grow="${totalAtendidas}" title="Atendidas: ${totalAtendidas}"></div></c:if>
                            </div>
                        </c:if>
                        <div class="legend-chip">
                            <div class="d-flex align-items-center">
                                <i class="legend-dot" data-status="programada"></i>
                                <span>Programadas</span>
                            </div>
                            <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-1 fw-bold fs-6">${totalProgramadas}</span>
                        </div>
                        <div class="legend-chip">
                            <div class="d-flex align-items-center">
                                <i class="legend-dot" data-status="reprogramada"></i>
                                <span>Reprogramadas</span>
                            </div>
                            <span class="badge bg-warning bg-opacity-10 text-warning rounded-pill px-3 py-1 fw-bold fs-6 badge-reprogramada-text">${totalReprogramadas}</span>
                        </div>
                        <div class="legend-chip">
                            <div class="d-flex align-items-center">
                                <i class="legend-dot" data-status="cancelada"></i>
                                <span>Canceladas</span>
                            </div>
                            <span class="badge bg-danger bg-opacity-10 text-danger rounded-pill px-3 py-1 fw-bold fs-6">${totalCanceladas}</span>
                        </div>
                        <div class="legend-chip">
                            <div class="d-flex align-items-center">
                                <i class="legend-dot" data-status="atendida"></i>
                                <span>Atendidas</span>
                            </div>
                            <span class="badge bg-success bg-opacity-10 text-success rounded-pill px-3 py-1 fw-bold fs-6">${totalAtendidas}</span>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4 mb-2">
                <div class="col-sm-6 col-lg-4">
                    <a href="${pageContext.request.contextPath}/ControlOrtodonciaServlet" class="feature-card">
                        <div class="feature-icon"><i class="bi bi-clipboard2-pulse" aria-hidden="true"></i></div>
                        <div class="feature-title">Ortodoncia</div>
                        <p class="feature-sub">Historial por paciente</p>
                    </a>
                </div>
                <div class="col-sm-6 col-lg-4">
                    <a href="${pageContext.request.contextPath}/RegistroUsuarioServlet" class="feature-card">
                        <div class="feature-icon"><i class="bi bi-people-fill" aria-hidden="true"></i></div>
                        <div class="feature-title">Usuarios y pacientes</div>
                        <p class="feature-sub">Datos y accesos</p>
                    </a>
                </div>
                <div class="col-sm-6 col-lg-4">
                    <a href="${pageContext.request.contextPath}/RegistroTipoTratamientoServlet" class="feature-card">
                        <div class="feature-icon"><i class="bi bi-hospital" aria-hidden="true"></i></div>
                        <div class="feature-title">Tratamientos</div>
                        <p class="feature-sub">Catálogo y costos</p>
                    </a>
                </div>
            </div>

            <a href="#cronogramaCitas" class="scroll-hint" title="Ver cronograma completo" aria-label="Ver cronograma completo">
                <i class="bi bi-chevron-down" aria-hidden="true"></i>
            </a>

            <section class="card admin-card mb-4 overflow-hidden border" id="cronogramaCitas">
                <div class="card-header admin-card-header d-flex justify-content-between align-items-center flex-wrap gap-3">
                    <div>
                        <h2 class="h5 mb-0 fw-bold text-primary"><i class="bi bi-table me-2" aria-hidden="true"></i> Cronograma de Citas</h2>
                    </div>
                    <div class="d-flex align-items-center gap-2 flex-wrap">
                        <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-2 fw-semibold">${fn:length(citas)} registros</span>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th scope="col" class="ps-4 py-3">Fecha y Hora</th>
                                    <th scope="col" class="py-3">Paciente</th>
                                    <th scope="col" class="py-3">Tratamiento</th>
                                    <th scope="col" class="py-3">Estado</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="cita" items="${citas}">
                                    <tr>
                                        <td class="ps-4 py-3 fw-semibold">${cita.fecha_hora}</td>
                                        <td class="py-3">${empty cita.nombrePaciente ? 'Paciente' : cita.nombrePaciente}</td>
                                        <td class="py-3">${empty cita.descripcionTratamiento ? 'Tratamiento por asignar' : cita.descripcionTratamiento}</td>
                                        <td class="py-3">${empty cita.descripcionEstadoCita ? 'Programada' : cita.descripcionEstadoCita}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty citas}">
                                    <tr>
                                        <td colspan="4" class="text-center py-4 text-muted">No hay citas registradas en el cronograma.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <div class="modal fade" id="modalMiPerfil" tabindex="-1" aria-labelledby="modalMiPerfilLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg modal-perfil-content">
                <div class="modal-header border-0 pb-2">
                    <h5 id="modalMiPerfilLabel" class="modal-title fw-bold">Mi Perfil</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body pt-2">
                    <p class="mb-1"><strong>Nombre:</strong> ${usuarioLogueado.nombreus} ${usuarioLogueado.apellido}</p>
                    <p class="mb-1"><strong>Rol:</strong> ${rolUsuario}</p>
                    <p class="mb-0"><strong>Correo:</strong> ${usuarioLogueado.correo}</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmxc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script src="${pageContext.request.contextPath}/Vista/Javascript/dashboard.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const sidebarEl = document.getElementById("sidebarMenu");
            const btnAbrir = document.getElementById("btnAbrirMenuMovil");
            const btnCerrar = document.getElementById("btnCerrarMenuMovil");

            if (btnAbrir && sidebarEl && typeof bootstrap !== "undefined" && bootstrap.Offcanvas) {
                btnAbrir.addEventListener("click", function () {
                    bootstrap.Offcanvas.getOrCreateInstance(sidebarEl).show();
                });
            }
            if (btnCerrar && sidebarEl && typeof bootstrap !== "undefined" && bootstrap.Offcanvas) {
                btnCerrar.addEventListener("click", function () {
                    const inst = bootstrap.Offcanvas.getInstance(sidebarEl);
                    if (inst) {
                        inst.hide();
                    }
                });
            }

            const modalPerfilEl = document.getElementById("modalMiPerfil");
            document.querySelectorAll(".btn-abrir-perfil").forEach(function (enlace) {
                enlace.addEventListener("click", function (e) {
                    e.preventDefault();
                    if (!modalPerfilEl || typeof bootstrap === "undefined" || !bootstrap.Modal) {
                        return;
                    }
                    const abrirModal = function () {
                        bootstrap.Modal.getOrCreateInstance(modalPerfilEl).show();
                    };
                    if (sidebarEl && sidebarEl.classList.contains("show") && bootstrap.Offcanvas) {
                        const instOff = bootstrap.Offcanvas.getInstance(sidebarEl);
                        if (instOff) {
                            sidebarEl.addEventListener("hidden.bs.offcanvas", abrirModal, { once: true });
                            instOff.hide();
                            return;
                        }
                    }
                    abrirModal();
                });
            });
        });
    </script>
</body>
</html>