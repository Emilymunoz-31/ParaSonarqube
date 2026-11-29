<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@page import="Modelo.Usuario"%>
<%
    Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
    if (usuarioLogueado == null) {
        response.sendRedirect(request.getContextPath() + "/Inicio_sesion");
        return;
    }
    String hoyStr = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
    request.setAttribute("hoyStr", hoyStr);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VitalDentist - Portal Odontológico</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" integrity="sha384-XGjxtQfXaH2tnPFa9x+ruJTuLE3Aa6LhHSWRr1XeTyhezb4abCG4ccI5AkVDxqC+" crossorigin="anonymous">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Vista/Css/Cssvital.css">

    <style>
        :root {
            --vital-navy: #1B2A41;
            --vital-navy-deep: #131E33;
            --vital-royal: #274C77;
            --vital-royal-hover: #1D3557;
            --vital-blue-mid: #3E587A;
            --vital-sky-soft: #E8F0F8;
            --vital-sky-pale: #F4F8FC;
            --vital-sky-border: #C9DAEC;
        }

        body.dashboard-page.admin-module-page {
            background-color: var(--vital-sky-pale);
            color: var(--vital-navy);
            font-family: 'Outfit', 'Segoe UI', system-ui, -apple-system, sans-serif;
            overflow-x: hidden;
        }

        .dashboard-sidebar-v2 {
            background: linear-gradient(180deg, var(--vital-navy) 0%, var(--vital-navy-deep) 100%) !important;
        }

        .dashboard-sidebar-v2.offcanvas-open-fallback {
            transform: translateX(0) !important;
            visibility: visible !important;
        }

        .dashboard-sidebar-v2 .sidebar-user {
            background: rgba(255, 255, 255, 0.07) !important;
            border: 1.5px solid rgba(163, 196, 228, 0.35) !important;
            border-radius: 16px;
            padding: 0.75rem 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            text-decoration: none;
            cursor: pointer;
            transition: background-color 0.2s, border-color 0.2s;
        }

        .dashboard-sidebar-v2 .sidebar-user:hover {
            background: rgba(255, 255, 255, 0.14) !important;
            border-color: #90B8E0 !important;
        }

        .dashboard-sidebar-v2 .sidebar-user-avatar {
            width: 38px;
            height: 38px;
            min-width: 38px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--vital-royal) 0%, var(--vital-blue-mid) 100%) !important;
            color: #FFFFFF !important;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .dashboard-sidebar-v2 .sidebar-user-name {
            color: #FFFFFF !important;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .dashboard-sidebar-v2 .sidebar-user-role {
            color: #B6CCE4 !important;
            font-size: 0.76rem;
        }

        .btn-logout-sidebar {
            color: #FF9B9B !important;
        }

        .mobile-topbar {
            background: var(--vital-navy) !important;
            border-radius: 16px;
            padding: 0.65rem 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            box-shadow: 0 6px 18px rgba(27, 42, 65, 0.16);
        }

        .mobile-topbar .btn-menu-mobile {
            background-color: #FFFFFF !important;
            color: var(--vital-navy) !important;
            border: 1px solid var(--vital-sky-border) !important;
            border-radius: 10px;
            outline: none !important;
            box-shadow: none !important;
        }

        .mobile-topbar .mobile-brand-title {
            color: #FFFFFF !important;
            font-weight: 700;
            font-size: 1.02rem;
            letter-spacing: -0.01em;
        }

        .clinic-hero {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%) !important;
            border-radius: 20px;
            padding: 1.65rem;
            box-shadow: 0 12px 28px rgba(27, 42, 65, 0.15);
        }

        .hero-pill-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
            background-color: rgba(255, 255, 255, 0.16) !important;
            color: #FFFFFF !important;
            border: 1px solid rgba(255, 255, 255, 0.28) !important;
            border-radius: 999px;
            padding: 0.3rem 0.85rem;
            font-size: 0.78rem;
            font-weight: 600;
            margin-bottom: 0.6rem;
        }

        .hero-z-layer {
            z-index: 1;
        }

        .hero-stat-label {
            font-size: 0.68rem;
        }

        .btn-nueva-cita {
            background-color: #FFFFFF !important;
            color: var(--vital-navy) !important;
            border: none;
            border-radius: 14px;
            padding: 0.65rem 1.2rem;
            transition: transform 0.2s, background-color 0.2s;
        }

        .btn-nueva-cita:hover {
            background-color: var(--vital-sky-soft) !important;
            color: var(--vital-navy) !important;
            transform: translateY(-1px);
        }

        .text-vital-primary {
            color: var(--vital-royal) !important;
        }

        .text-vital-navy {
            color: var(--vital-navy) !important;
        }

        .badge-vital-soft {
            background-color: var(--vital-sky-soft) !important;
            color: var(--vital-royal) !important;
            border: 1px solid var(--vital-sky-border) !important;
        }

        .btn-vital-primary {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%) !important;
            border: none !important;
            color: #FFFFFF !important;
            transition: filter 0.2s, transform 0.15s;
        }

        .btn-vital-primary:hover {
            filter: brightness(1.08);
            color: #FFFFFF !important;
            transform: translateY(-1px);
        }

        .search-agenda-group {
            max-width: 240px;
        }

        .table-agenda-scroll {
            max-height: 520px;
            overflow-y: auto;
        }

        #modalMiPerfil {
            z-index: 1055 !important;
        }

        #modalConfirmarPerfil {
            z-index: 1070 !important;
        }

        .modal.modal-fallback-open {
            display: block !important;
            opacity: 1 !important;
            background-color: rgba(19, 30, 51, 0.55) !important;
        }

        .modal-backdrop {
            z-index: 1050 !important;
        }

        .modal-perfil-content {
            border-radius: 1.5rem;
            overflow: hidden;
        }

        .modal-perfil-header {
            background: linear-gradient(135deg, var(--vital-navy) 0%, var(--vital-royal) 100%);
            color: #FFFFFF;
        }

        .modal-perfil-avatar {
            width: 68px;
            height: 68px;
            font-size: 1.85rem;
            font-weight: 700;
            background: var(--vital-sky-soft);
            color: var(--vital-royal);
            border: 2px solid var(--vital-sky-border);
        }

        .input-vital-perfil {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-radius: 12px !important;
            color: var(--vital-navy) !important;
        }

        .input-vital-perfil:focus {
            background-color: #FFFFFF !important;
            border-color: var(--vital-royal) !important;
            box-shadow: 0 0 0 3px rgba(39, 76, 119, 0.15) !important;
        }

        .input-vital-disabled {
            background-color: #EDF2F7 !important;
            border: 1.5px solid #DCE5F0 !important;
            border-radius: 12px !important;
            color: #64748B !important;
        }

        .input-group-pass-perfil .form-control {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-right: 0 !important;
            border-radius: 12px 0 0 12px !important;
            color: var(--vital-navy) !important;
        }

        .input-group-pass-perfil .btn-eye-perfil {
            background-color: var(--vital-sky-pale) !important;
            border: 1.5px solid var(--vital-sky-border) !important;
            border-left: 0 !important;
            border-radius: 0 12px 12px 0 !important;
            color: var(--vital-blue-mid);
        }

        @media (max-width: 767.98px) {
            .clinic-hero {
                padding: 1.25rem;
            }

            .clinic-hero h1 {
                font-size: 1.35rem;
            }

            .hero-stats-wrap {
                width: 100%;
                justify-content: space-between;
            }

            .hero-stats-wrap > div {
                flex: 1;
            }

            .hero-stats-wrap .btn-nueva-cita {
                width: 100%;
                justify-content: center;
                margin-top: 0.35rem;
            }

            .search-agenda-group {
                max-width: 100%;
                width: 100%;
            }
        }
    </style>
</head>
<body class="dashboard-page admin-module-page">

    <c:set var="rolUsuario" value="${empty usuarioLogueado.descripcionRol ? 'Odontólogo' : usuarioLogueado.descripcionRol}" />

    <c:set var="citasHoy" value="0" />
    <c:forEach var="c" items="${citas}">
        <c:if test="${fn:startsWith(c.fecha_hora, hoyStr)}">
            <c:set var="citasHoy" value="${citasHoy + 1}" />
        </c:if>
    </c:forEach>

    <div class="d-flex dashboard-shell">

        <!-- Sidebar Escritorio -->
        <aside class="dashboard-sidebar-v2 desktop-only d-none d-md-flex">
            <div class="sidebar-brand-row">
                <span class="sidebar-brand-icon">
                    <img src="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png" alt="Logo VitalDentist">
                </span>
                <span class="sidebar-brand-text fs-5">VitalDentist</span>
            </div>

            <p class="sidebar-eyebrow mb-2">Portal Profesional</p>

            <nav class="sidebar-nav">
                <a class="sidebar-nav-link active" href="${pageContext.request.contextPath}/OdontologoInicioServlet">
                    <i class="bi bi-grid-1x2-fill" aria-hidden="true"></i> Panel Médico
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/AgendarCitaServlet">
                    <i class="bi bi-calendar-plus-fill" aria-hidden="true"></i> Agendar Cita
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/ControlCitasAgendadasServlet">
                    <i class="bi bi-calendar-check" aria-hidden="true"></i> Control de Citas
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/ControlOrtodonciaServlet">
                    <i class="bi bi-clipboard2-pulse-fill" aria-hidden="true"></i> Ortodoncia
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroTipoTratamientoServlet">
                    <i class="bi bi-bandaid-fill" aria-hidden="true"></i> Tratamientos
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroCategoriaTratamientoServlet">
                    <i class="bi bi-tags-fill" aria-hidden="true"></i> Categorías
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroPagoServlet">
                    <i class="bi bi-credit-card-2-front" aria-hidden="true"></i> Pagos
                </a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroAbonoServlet">
                    <i class="bi bi-cash-coin" aria-hidden="true"></i> Abonos
                </a>
            </nav>

            <div class="sidebar-footer">
                <button type="button" class="sidebar-user w-100 text-start btn-abrir-perfil" aria-label="Abrir mi perfil profesional">
                    <span class="sidebar-user-avatar">${fn:substring(fn:toUpperCase(usuarioLogueado.nombreus), 0, 1)}</span>
                    <span>
                        <span class="d-block sidebar-user-name">Dr/a. ${usuarioLogueado.nombreus}</span>
                        <span class="d-block sidebar-user-role">${rolUsuario}</span>
                    </span>
                </button>
                <a class="sidebar-nav-link btn-logout-sidebar mt-2" href="${pageContext.request.contextPath}/Inicio_sesion?accion=cerrar">
                    <i class="bi bi-box-arrow-right" aria-hidden="true"></i> Cerrar sesión
                </a>
            </div>
        </aside>

        <!-- Sidebar Móvil (Offcanvas) -->
        <nav class="offcanvas offcanvas-start dashboard-sidebar-v2 d-md-none" tabindex="-1" id="sidebarMenu" aria-labelledby="sidebarMenuLabel">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div class="sidebar-brand-row mb-0">
                    <span class="sidebar-brand-icon">
                        <img src="${pageContext.request.contextPath}/Vista/Imagenes/logo2.0.png" alt="Logo VitalDentist">
                    </span>
                    <span id="sidebarMenuLabel" class="sidebar-brand-text">VitalDentist</span>
                </div>
                <button type="button" id="btnCerrarOffcanvas" class="btn-close btn-close-white" aria-label="Cerrar menú"></button>
            </div>
            <p class="sidebar-eyebrow mb-2">Portal Odontológico</p>
            <nav class="sidebar-nav">
                <a class="sidebar-nav-link active" href="${pageContext.request.contextPath}/OdontologoInicioServlet"><i class="bi bi-grid-1x2-fill" aria-hidden="true"></i> Panel Médico</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/AgendarCitaServlet"><i class="bi bi-calendar-plus-fill" aria-hidden="true"></i> Agendar Cita</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/ControlCitasAgendadasServlet"><i class="bi bi-calendar-check" aria-hidden="true"></i> Control de Citas</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/ControlOrtodonciaServlet"><i class="bi bi-clipboard2-pulse-fill" aria-hidden="true"></i> Ortodoncia</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroTipoTratamientoServlet"><i class="bi bi-bandaid-fill" aria-hidden="true"></i> Tratamientos</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroCategoriaTratamientoServlet"><i class="bi bi-tags-fill" aria-hidden="true"></i> Categorías</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroPagoServlet"><i class="bi bi-credit-card-2-front" aria-hidden="true"></i> Pagos</a>
                <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroAbonoServlet"><i class="bi bi-cash-coin" aria-hidden="true"></i> Abonos</a>
            </nav>
            <div class="sidebar-footer">
                <button type="button" class="sidebar-user w-100 text-start btn-abrir-perfil" aria-label="Abrir mi perfil profesional">
                    <span class="sidebar-user-avatar">${fn:substring(fn:toUpperCase(usuarioLogueado.nombreus), 0, 1)}</span>
                    <span>
                        <span class="d-block sidebar-user-name">Dr/a. ${usuarioLogueado.nombreus}</span>
                        <span class="d-block sidebar-user-role">${rolUsuario}</span>
                    </span>
                </button>
                <a class="sidebar-nav-link btn-logout-sidebar mt-2" href="${pageContext.request.contextPath}/Inicio_sesion?accion=cerrar">
                    <i class="bi bi-box-arrow-right" aria-hidden="true"></i> Cerrar sesión
                </a>
            </div>
        </nav>

        <!-- Contenido Principal -->
        <main class="dashboard-main-v2 flex-grow-1 p-3 p-md-4">
            <div class="mobile-topbar d-md-none mb-3">
                <button class="btn btn-sm btn-menu-mobile" type="button" id="btnAbrirMenuMovil" aria-controls="sidebarMenu" aria-label="Abrir menú">
                    <i class="bi bi-list fs-4" aria-hidden="true"></i>
                </button>
                <span class="mobile-brand-title">VitalDentist Clínico</span>
                <button type="button" class="btn btn-sm btn-outline-light ms-auto rounded-pill px-3 btn-abrir-perfil" aria-label="Mi perfil">
                    <i class="bi bi-person-circle me-1" aria-hidden="true"></i> Perfil
                </button>
            </div>

            <div class="clinic-hero mb-4 d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div class="position-relative hero-z-layer">
                    <span class="hero-pill-badge">
                        <i class="bi bi-shield-plus" aria-hidden="true"></i> Módulo Profesional
                    </span>
                    <h1 class="h2 fw-bold mb-1 text-white">Dr/a. ${usuarioLogueado.nombreus} ${usuarioLogueado.apellido}</h1>
                    <p class="text-white-50 mb-0">Gestión de agenda odontológica, historial de procedimientos y cartera.</p>
                </div>
                <div class="d-flex gap-2 flex-wrap position-relative hero-z-layer hero-stats-wrap">
                    <div class="bg-white bg-opacity-10 rounded-4 px-3 py-2 text-center border border-white border-opacity-10">
                        <div class="fs-4 fw-bold text-white">${citasHoy}</div>
                        <div class="small text-white-50 text-uppercase fw-semibold hero-stat-label">Citas Hoy</div>
                    </div>
                    <div class="bg-white bg-opacity-10 rounded-4 px-3 py-2 text-center border border-white border-opacity-10">
                        <div class="fs-4 fw-bold text-white">${empty totalPacientes ? 0 : totalPacientes}</div>
                        <div class="small text-white-50 text-uppercase fw-semibold hero-stat-label">Pacientes</div>
                    </div>
                    <a href="${pageContext.request.contextPath}/AgendarCitaServlet" class="btn btn-nueva-cita d-flex align-items-center fw-bold shadow-sm px-4">
                        <i class="bi bi-calendar-plus-fill me-2" aria-hidden="true"></i> Programar Cita
                    </a>
                </div>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-12 col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/AgendarCitaServlet" class="portal-card">
                        <div>
                            <div class="portal-icon badge-vital-soft">
                                <i class="bi bi-calendar-plus" aria-hidden="true"></i>
                            </div>
                            <h2 class="h6 fw-bold text-dark mb-1">Agendar y Registro Rápido</h2>
                            <p class="text-muted small mb-0">Agenda citas y registra nuevos pacientes en un solo paso.</p>
                        </div>
                        <div class="mt-3 text-vital-primary fw-semibold small d-flex align-items-center">
                            Ingresar <i class="bi bi-arrow-right ms-1" aria-hidden="true"></i>
                        </div>
                    </a>
                </div>

                <div class="col-12 col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/ControlCitasAgendadasServlet" class="portal-card">
                        <div>
                            <div class="portal-icon bg-info bg-opacity-10 text-info">
                                <i class="bi bi-calendar2-check" aria-hidden="true"></i>
                            </div>
                            <h2 class="h6 fw-bold text-dark mb-1">Control de Citas</h2>
                            <p class="text-muted small mb-0">Actualiza estados: atendidas, reprogramadas o canceladas.</p>
                        </div>
                        <div class="mt-3 text-info fw-semibold small d-flex align-items-center">
                            Gestionar <i class="bi bi-arrow-right ms-1" aria-hidden="true"></i>
                        </div>
                    </a>
                </div>

                <div class="col-12 col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/ControlOrtodonciaServlet" class="portal-card">
                        <div>
                            <div class="portal-icon bg-success bg-opacity-10 text-success">
                                <i class="bi bi-clipboard2-pulse" aria-hidden="true"></i>
                            </div>
                            <h2 class="h6 fw-bold text-dark mb-1">Evolución Ortodoncia</h2>
                            <p class="text-muted small mb-0">Seguimiento por etapas clínicas y notas de ajuste.</p>
                        </div>
                        <div class="mt-3 text-success fw-semibold small d-flex align-items-center">
                            Ver historial <i class="bi bi-arrow-right ms-1" aria-hidden="true"></i>
                        </div>
                    </a>
                </div>

                <div class="col-12 col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/RegistroPagoServlet" class="portal-card">
                        <div>
                            <div class="portal-icon bg-warning bg-opacity-10 text-warning">
                                <i class="bi bi-wallet2" aria-hidden="true"></i>
                            </div>
                            <h2 class="h6 fw-bold text-dark mb-1">Pagos y Abonos</h2>
                            <p class="text-muted small mb-0">Facturación sin duplicados y control de saldos pendientes.</p>
                        </div>
                        <div class="mt-3 text-warning fw-semibold small d-flex align-items-center">
                            Abrir caja <i class="bi bi-arrow-right ms-1" aria-hidden="true"></i>
                        </div>
                    </a>
                </div>

                <div class="col-12 col-sm-6 col-xl-6">
                    <a href="${pageContext.request.contextPath}/RegistroTipoTratamientoServlet" class="portal-card">
                        <div class="d-flex align-items-center gap-3">
                            <div class="portal-icon bg-danger bg-opacity-10 text-danger mb-0">
                                <i class="bi bi-bandaid" aria-hidden="true"></i>
                            </div>
                            <div>
                                <h2 class="h6 fw-bold text-dark mb-0">Catálogo de Tratamientos</h2>
                                <small class="text-muted">Consulta procedimientos odontológicos y aranceles clínicos.</small>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="col-12 col-sm-6 col-xl-6">
                    <a href="${pageContext.request.contextPath}/RegistroCategoriaTratamientoServlet" class="portal-card">
                        <div class="d-flex align-items-center gap-3">
                            <div class="portal-icon bg-secondary bg-opacity-10 text-secondary mb-0">
                                <i class="bi bi-tags" aria-hidden="true"></i>
                            </div>
                            <div>
                                <h2 class="h6 fw-bold text-dark mb-0">Categorías de Tratamientos</h2>
                                <small class="text-muted">Organización clínica (Ortodoncia, Endodoncia, Preventiva, etc.).</small>
                            </div>
                        </div>
                    </a>
                </div>
            </div>

            <section class="card border-0 shadow-sm rounded-4 overflow-hidden mb-4">
                <div class="card-header bg-white border-bottom p-3 p-md-4 d-flex justify-content-between align-items-center flex-wrap gap-3">
                    <div>
                        <h2 class="h5 mb-0 fw-bold text-vital-navy">
                            <i class="bi bi-calendar3 text-vital-primary me-2" aria-hidden="true"></i>Cronograma General de Atención
                        </h2>
                        <small class="text-muted">Lista cronológica completa de pacientes y tratamientos programados.</small>
                    </div>
                    <div class="d-flex align-items-center gap-2 flex-wrap w-100 w-md-auto justify-content-md-end">
                        <div class="input-group input-group-sm search-agenda-group">
                            <span class="input-group-text bg-white border-end-0"><i class="bi bi-search" aria-hidden="true"></i></span>
                            <label for="filtroCronograma" class="visually-hidden">Buscar paciente o fecha</label>
                            <input type="search" id="filtroCronograma" class="form-control border-start-0 ps-0" placeholder="Buscar paciente o fecha...">
                        </div>
                        <span class="badge badge-vital-soft rounded-pill px-3 py-2">
                            ${fn:length(citas)} citas
                        </span>
                    </div>
                </div>

                <div class="card-body p-0">
                    <div class="table-responsive table-agenda-scroll">
                        <table class="table table-hover align-middle mb-0" id="tablaCronograma">
                            <thead class="table-light sticky-top">
                                <tr>
                                    <th scope="col" class="ps-4 py-3 text-uppercase text-secondary small fw-bold">Fecha y Hora</th>
                                    <th scope="col" class="py-3 text-uppercase text-secondary small fw-bold">Paciente</th>
                                    <th scope="col" class="py-3 text-uppercase text-secondary small fw-bold">Tratamiento Asignado</th>
                                    <th scope="col" class="py-3 text-uppercase text-secondary small fw-bold text-center">Estado</th>
                                    <th scope="col" class="pe-4 py-3 text-uppercase text-secondary small fw-bold text-end">Gestión</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="c" items="${citas}">
                                    <c:set var="estLower" value="${fn:toLowerCase(c.descripcionEstadoCita)}" />
                                    <c:set var="badgeEstado" value="bg-secondary text-secondary" />
                                    <c:if test="${fn:contains(estLower, 'programada') && !fn:contains(estLower, 'reprogramada')}">
                                        <c:set var="badgeEstado" value="badge-vital-soft" />
                                    </c:if>
                                    <c:if test="${fn:contains(estLower, 'reprogramada')}">
                                        <c:set var="badgeEstado" value="bg-warning bg-opacity-10 text-dark border border-warning border-opacity-50" />
                                    </c:if>
                                    <c:if test="${fn:contains(estLower, 'atendida') || fn:contains(estLower, 'tomada')}">
                                        <c:set var="badgeEstado" value="bg-success bg-opacity-10 text-success border border-success border-opacity-25" />
                                    </c:if>
                                    <c:if test="${fn:contains(estLower, 'cancelada')}">
                                        <c:set var="badgeEstado" value="bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25" />
                                    </c:if>

                                    <tr class="border-bottom border-light fila-agenda">
                                        <td class="ps-4 py-3 text-nowrap">
                                            <div class="fw-bold text-dark">
                                                <i class="bi bi-clock me-1 text-vital-primary" aria-hidden="true"></i> ${c.fecha_hora}
                                            </div>
                                        </td>
                                        <td class="py-3">
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="patient-avatar-mini shadow-sm">
                                                    ${empty c.nombrePaciente ? 'P' : fn:substring(c.nombrePaciente, 0, 1)}
                                                </div>
                                                <div class="fw-semibold text-dark">${empty c.nombrePaciente ? 'Paciente Registrado' : c.nombrePaciente}</div>
                                            </div>
                                        </td>
                                        <td class="py-3">
                                            <span class="badge bg-light text-dark border px-3 py-1 rounded-pill">
                                                ${empty c.descripcionTratamiento ? 'Consulta general' : c.descripcionTratamiento}
                                            </span>
                                        </td>
                                        <td class="py-3 text-center">
                                            <span class="badge rounded-pill px-3 py-1 fw-semibold ${badgeEstado}">
                                                ${empty c.descripcionEstadoCita ? 'Programada' : c.descripcionEstadoCita}
                                            </span>
                                        </td>
                                        <td class="pe-4 py-3 text-end text-nowrap">
                                            <a href="${pageContext.request.contextPath}/ControlCitasAgendadasServlet" class="btn btn-sm btn-light border rounded-pill px-3 fw-semibold">
                                                <i class="bi bi-pencil-square text-vital-primary me-1" aria-hidden="true"></i> Editar Estado
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty citas}">
                                    <tr>
                                        <td colspan="5" class="text-center py-5 text-muted">
                                            <i class="bi bi-calendar-x fs-1 opacity-50 d-block mb-2 text-vital-primary" aria-hidden="true"></i>
                                            <h6 class="fw-bold text-dark">No hay citas en la agenda</h6>
                                            <p class="small">Utiliza el botón "Programar Cita" para agendar una atención.</p>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <!-- Modal Mi Perfil Profesional -->
    <div class="modal fade" id="modalMiPerfil" tabindex="-1" aria-labelledby="modalMiPerfilLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg modal-dialog-scrollable">
            <div class="modal-content border-0 shadow-lg modal-perfil-content">
                <div class="modal-header modal-perfil-header border-bottom-0 pb-3 pt-4 px-4">
                    <h5 id="modalMiPerfilLabel" class="modal-title fw-bold text-white">
                        <i class="bi bi-person-lines-fill me-2" aria-hidden="true"></i> Mi Perfil Profesional
                    </h5>
                    <button type="button" id="btnCerrarPerfilX" class="btn-close btn-close-white" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body px-3 px-sm-4 px-md-5 pb-4 pt-4 bg-white">
                    <div class="text-center mb-4">
                        <div class="modal-perfil-avatar rounded-circle d-inline-flex align-items-center justify-content-center mb-2 shadow-sm">
                            ${fn:substring(fn:toUpperCase(usuarioLogueado.nombreus), 0, 1)}
                        </div>
                        <h4 class="fw-bold text-vital-navy mb-1">Dr/a. ${usuarioLogueado.nombreus} ${usuarioLogueado.apellido}</h4>
                        <span class="badge badge-vital-soft px-3 py-2 rounded-pill mt-1">
                            <i class="bi bi-shield-check me-1" aria-hidden="true"></i> ${rolUsuario}
                        </span>
                    </div>

                    <form id="formMiPerfil" action="${pageContext.request.contextPath}/RegistroUsuarioServlet" method="POST" class="needs-validation" novalidate>
                        <input type="hidden" name="accion" value="actualizarMiPerfil">
                        <input type="hidden" name="id" value="${usuarioLogueado.id_Usuario}">
                        <input type="hidden" name="txtRol" value="${usuarioLogueado.rol_id_Rol}">
                        <input type="hidden" name="txtTipoDoc" value="${usuarioLogueado.tipo_documento_id_Tipodocumento}">
                        <input type="hidden" name="txtDocumento" value="${usuarioLogueado.documento}">

                        <h6 class="fw-bold text-vital-navy border-bottom pb-2 mb-3 mt-2">
                            <i class="bi bi-card-text me-2 text-vital-primary" aria-hidden="true"></i>Datos Profesionales
                        </h6>

                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label for="perfilNombres" class="form-label small fw-semibold text-secondary">Nombres</label>
                                <input type="text" id="perfilNombres" name="txtNombres" class="form-control input-vital-perfil" value="${usuarioLogueado.nombreus}" required>
                            </div>
                            <div class="col-12 col-md-6">
                                <label for="perfilApellidos" class="form-label small fw-semibold text-secondary">Apellidos</label>
                                <input type="text" id="perfilApellidos" name="txtApellidos" class="form-control input-vital-perfil" value="${usuarioLogueado.apellido}" required>
                            </div>

                            <div class="col-12 col-md-6">
                                <label for="perfilTipoDoc" class="form-label small fw-semibold text-secondary">
                                    Tipo de Documento <i class="bi bi-lock-fill text-danger opacity-75 ms-1" title="Campo bloqueado por seguridad" aria-hidden="true"></i>
                                </label>
                                <input type="text" id="perfilTipoDoc" class="form-control input-vital-disabled" value="Registrado en sistema" disabled>
                            </div>
                            <div class="col-12 col-md-6">
                                <label for="perfilDocumento" class="form-label small fw-semibold text-secondary">
                                    Número de Documento <i class="bi bi-lock-fill text-danger opacity-75 ms-1" title="Campo bloqueado por seguridad" aria-hidden="true"></i>
                                </label>
                                <input type="text" id="perfilDocumento" class="form-control input-vital-disabled fw-bold" value="${usuarioLogueado.documento}" disabled>
                            </div>

                            <div class="col-12 col-sm-6 col-md-4">
                                <label for="perfilFechaNac" class="form-label small fw-semibold text-secondary">Fecha de Nac.</label>
                                <input type="date" id="perfilFechaNac" name="txtFechaNac" class="form-control input-vital-perfil" value="${usuarioLogueado.fecha_nacimiento}" required>
                            </div>
                            <div class="col-12 col-sm-6 col-md-4">
                                <label for="perfilTelefono" class="form-label small fw-semibold text-secondary">Teléfono</label>
                                <input type="tel" id="perfilTelefono" name="txtTelefono" class="form-control input-vital-perfil" value="${usuarioLogueado.telefono}" required>
                            </div>
                            <div class="col-12 col-md-4">
                                <label for="perfilCorreo" class="form-label small fw-semibold text-secondary">Correo Electrónico</label>
                                <input type="email" id="perfilCorreo" name="txtCorreo" class="form-control input-vital-perfil" value="${usuarioLogueado.correo}" required>
                            </div>

                            <div class="col-12 mt-3">
                                <label for="perfilPassword" class="form-label small fw-semibold text-secondary">
                                    <i class="bi bi-key me-1 text-vital-primary" aria-hidden="true"></i>Cambiar Contraseña (Opcional)
                                </label>
                                <div class="input-group input-group-pass-perfil">
                                    <input type="password" id="perfilPassword" name="txtPassword" class="form-control" placeholder="Dejar en blanco para conservar la actual..." minlength="6" autocomplete="new-password">
                                    <button type="button" class="btn btn-eye-perfil" id="btnTogglePerfilPass" aria-label="Mostrar u ocultar contraseña">
                                        <i class="bi bi-eye-slash-fill" aria-hidden="true"></i>
                                    </button>
                                </div>
                                <div class="form-text small">Si escribes una nueva clave (mínimo 6 caracteres), te pediremos confirmación antes de guardarla.</div>
                            </div>
                        </div>

                        <div id="perfilErrorMsg" class="alert alert-danger small py-2 mt-3 d-none" role="alert"></div>

                        <div class="mt-4 pt-3 border-top d-flex flex-column flex-sm-row justify-content-end gap-2">
                            <button type="button" id="btnCerrarPerfilPie" class="btn btn-light border rounded-pill px-4 fw-semibold">Cerrar</button>
                            <button type="button" id="btnAbrirConfirmPerfil" class="btn btn-vital-primary rounded-pill px-4 fw-bold shadow-sm">
                                <i class="bi bi-save2-fill me-1" aria-hidden="true"></i> Guardar Cambios
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal de Confirmación -->
    <div class="modal fade" id="modalConfirmarPerfil" tabindex="-1" aria-labelledby="modalConfirmarPerfilLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-sm">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header border-0 pb-0 pt-4 px-4">
                    <h5 id="modalConfirmarPerfilLabel" class="modal-title fw-bold text-vital-navy fs-6">
                        <i class="bi bi-shield-lock-fill text-vital-primary me-1" aria-hidden="true"></i> Confirmar Actualización
                    </h5>
                    <button type="button" id="btnCerrarConfirmX" class="btn-close" aria-label="Cerrar"></button>
                </div>
                <div id="textoConfirmacionPerfil" class="modal-body text-muted small py-3 px-4 text-center">
                    ¿Estás seguro de que deseas guardar los cambios en tu perfil profesional?
                </div>
                <div class="modal-footer border-0 justify-content-center pb-4 pt-0 gap-2">
                    <button type="button" id="btnCancelarConfirmPerfil" class="btn btn-light btn-sm px-3 fw-semibold rounded-pill border">Cancelar</button>
                    <button type="button" id="btnConfirmarGuardarPerfil" class="btn btn-vital-primary btn-sm px-3 fw-semibold rounded-pill">
                        <span id="btnPerfilText">Sí, Confirmar</span>
                        <span id="btnPerfilSpinner" class="spinner-border spinner-border-sm ms-1 d-none" role="status" aria-hidden="true"></span>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmxc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const filtroCronograma = document.getElementById('filtroCronograma');
            if (filtroCronograma) {
                filtroCronograma.addEventListener('input', function () {
                    const termino = this.value.toLowerCase().trim();
                    const filas = document.querySelectorAll('#tablaCronograma tbody tr.fila-agenda');
                    filas.forEach(function (fila) {
                        const texto = fila.innerText.toLowerCase();
                        fila.style.display = texto.includes(termino) ? '' : 'none';
                    });
                });
            }

            const sidebarMenuEl = document.getElementById('sidebarMenu');
            const btnAbrirMenuMovil = document.getElementById('btnAbrirMenuMovil');
            const btnCerrarOffcanvas = document.getElementById('btnCerrarOffcanvas');

            function abrirMenuMovil() {
                if (!sidebarMenuEl) {
                    return;
                }
                if (window.bootstrap && typeof window.bootstrap.Offcanvas === 'function') {
                    window.bootstrap.Offcanvas.getOrCreateInstance(sidebarMenuEl).show();
                } else {
                    sidebarMenuEl.classList.add('show', 'offcanvas-open-fallback');
                    sidebarMenuEl.removeAttribute('aria-hidden');
                }
            }

            function cerrarMenuMovil(alCerrar) {
                if (!sidebarMenuEl) {
                    if (typeof alCerrar === 'function') {
                        alCerrar();
                    }
                    return;
                }
                const limpiarFallback = function () {
                    sidebarMenuEl.classList.remove('show', 'offcanvas-open-fallback');
                    sidebarMenuEl.style.removeProperty('transform');
                    sidebarMenuEl.style.removeProperty('visibility');
                    document.querySelectorAll('.offcanvas-backdrop').forEach(function (bd) {
                        bd.remove();
                    });
                    if (typeof alCerrar === 'function') {
                        alCerrar();
                    }
                };

                if (window.bootstrap && typeof window.bootstrap.Offcanvas === 'function' && sidebarMenuEl.classList.contains('show')) {
                    const inst = window.bootstrap.Offcanvas.getInstance(sidebarMenuEl);
                    if (inst) {
                        sidebarMenuEl.addEventListener('hidden.bs.offcanvas', limpiarFallback, { once: true });
                        inst.hide();
                        return;
                    }
                }
                limpiarFallback();
            }

            if (btnAbrirMenuMovil) {
                btnAbrirMenuMovil.addEventListener('click', abrirMenuMovil);
            }
            if (btnCerrarOffcanvas) {
                btnCerrarOffcanvas.addEventListener('click', function () {
                    cerrarMenuMovil();
                });
            }

            const modalPerfilEl = document.getElementById('modalMiPerfil');
            const btnCerrarPerfilX = document.getElementById('btnCerrarPerfilX');
            const btnCerrarPerfilPie = document.getElementById('btnCerrarPerfilPie');

            function mostrarModalEl(el) {
                if (!el) {
                    return;
                }
                if (window.bootstrap && typeof window.bootstrap.Modal === 'function') {
                    window.bootstrap.Modal.getOrCreateInstance(el).show();
                } else {
                    el.classList.add('show', 'modal-fallback-open');
                    el.removeAttribute('aria-hidden');
                }
            }

            function ocultarModalEl(el) {
                if (!el) {
                    return;
                }
                if (window.bootstrap && typeof window.bootstrap.Modal === 'function') {
                    const inst = window.bootstrap.Modal.getInstance(el);
                    if (inst) {
                        inst.hide();
                    }
                }
                el.classList.remove('show', 'modal-fallback-open');
                el.style.display = 'none';
                el.setAttribute('aria-hidden', 'true');
                if (!document.querySelector('.modal.show, .modal.modal-fallback-open')) {
                    document.querySelectorAll('.modal-backdrop').forEach(function (bd) {
                        bd.remove();
                    });
                    document.body.classList.remove('modal-open');
                    document.body.style.removeProperty('overflow');
                    document.body.style.removeProperty('padding-right');
                }
            }

            document.querySelectorAll('.btn-abrir-perfil').forEach(function (btn) {
                btn.addEventListener('click', function (e) {
                    e.preventDefault();
                    if (sidebarMenuEl && sidebarMenuEl.classList.contains('show')) {
                        cerrarMenuMovil(function () {
                            mostrarModalEl(modalPerfilEl);
                        });
                    } else {
                        mostrarModalEl(modalPerfilEl);
                    }
                });
            });

            if (btnCerrarPerfilX) {
                btnCerrarPerfilX.addEventListener('click', function () {
                    ocultarModalEl(modalPerfilEl);
                });
            }
            if (btnCerrarPerfilPie) {
                btnCerrarPerfilPie.addEventListener('click', function () {
                    ocultarModalEl(modalPerfilEl);
                });
            }

            const btnTogglePerfilPass = document.getElementById('btnTogglePerfilPass');
            const inputPerfilPass = document.getElementById('perfilPassword');
            if (btnTogglePerfilPass && inputPerfilPass) {
                btnTogglePerfilPass.addEventListener('click', function () {
                    const icon = this.querySelector('i');
                    const isHidden = inputPerfilPass.type === 'password';
                    inputPerfilPass.type = isHidden ? 'text' : 'password';
                    if (icon) {
                        icon.classList.toggle('bi-eye-fill', isHidden);
                        icon.classList.toggle('bi-eye-slash-fill', !isHidden);
                    }
                    inputPerfilPass.focus();
                });
            }

            const formMiPerfil = document.getElementById('formMiPerfil');
            const btnAbrirConfirmPerfil = document.getElementById('btnAbrirConfirmPerfil');
            const btnConfirmarGuardarPerfil = document.getElementById('btnConfirmarGuardarPerfil');
            const btnCancelarConfirmPerfil = document.getElementById('btnCancelarConfirmPerfil');
            const btnCerrarConfirmX = document.getElementById('btnCerrarConfirmX');
            const modalConfirmarPerfilEl = document.getElementById('modalConfirmarPerfil');
            const textoConfirmacionPerfil = document.getElementById('textoConfirmacionPerfil');
            const perfilErrorMsg = document.getElementById('perfilErrorMsg');

            function validarYAbrirConfirmacionPerfil() {
                if (!formMiPerfil) {
                    return;
                }
                if (perfilErrorMsg) {
                    perfilErrorMsg.classList.add('d-none');
                }

                const claveNueva = inputPerfilPass ? inputPerfilPass.value.trim() : '';
                if (claveNueva.length > 0 && claveNueva.length < 6) {
                    if (inputPerfilPass) {
                        inputPerfilPass.classList.add('is-invalid');
                        inputPerfilPass.focus();
                    }
                    if (perfilErrorMsg) {
                        perfilErrorMsg.textContent = 'La nueva contraseña debe tener al menos 6 caracteres.';
                        perfilErrorMsg.classList.remove('d-none');
                    }
                    return;
                }
                if (inputPerfilPass) {
                    inputPerfilPass.classList.remove('is-invalid');
                }

                if (!formMiPerfil.checkValidity()) {
                    formMiPerfil.classList.add('was-validated');
                    return;
                }

                if (textoConfirmacionPerfil) {
                    textoConfirmacionPerfil.textContent = claveNueva.length >= 6
                        ? 'Estás a punto de cambiar tu contraseña y actualizar tus datos profesionales. ¿Deseas continuar?'
                        : '¿Estás seguro de que deseas guardar los cambios en tu perfil profesional?';
                }

                mostrarModalEl(modalConfirmarPerfilEl);
            }

            if (btnAbrirConfirmPerfil) {
                btnAbrirConfirmPerfil.addEventListener('click', validarYAbrirConfirmacionPerfil);
            }
            if (formMiPerfil) {
                formMiPerfil.addEventListener('submit', function (e) {
                    e.preventDefault();
                    validarYAbrirConfirmacionPerfil();
                });
            }
            if (btnCancelarConfirmPerfil) {
                btnCancelarConfirmPerfil.addEventListener('click', function () {
                    ocultarModalEl(modalConfirmarPerfilEl);
                });
            }
            if (btnCerrarConfirmX) {
                btnCerrarConfirmX.addEventListener('click', function () {
                    ocultarModalEl(modalConfirmarPerfilEl);
                });
            }
            if (btnConfirmarGuardarPerfil && formMiPerfil) {
                btnConfirmarGuardarPerfil.addEventListener('click', function () {
                    btnConfirmarGuardarPerfil.disabled = true;
                    const btnText = document.getElementById('btnPerfilText');
                    const btnSpinner = document.getElementById('btnPerfilSpinner');
                    if (btnText) {
                        btnText.textContent = 'Guardando...';
                    }
                    if (btnSpinner) {
                        btnSpinner.classList.remove('d-none');
                    }
                    ocultarModalEl(modalConfirmarPerfilEl);
                    ocultarModalEl(modalPerfilEl);
                    formMiPerfil.submit();
                });
            }
        });
    </script>
</body>
</html>