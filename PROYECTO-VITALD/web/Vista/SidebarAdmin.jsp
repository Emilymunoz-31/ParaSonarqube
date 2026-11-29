<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<p class="sidebar-eyebrow mb-2">Panel ${rolUsuario}</p>
<nav class="sidebar-nav" aria-label="Navegación del panel">
    <a class="sidebar-nav-link active" href="${pageContext.request.contextPath}/AdminInicioServlet">
        <i class="bi bi-grid-1x2-fill" aria-hidden="true"></i> Inicio
    </a>
    <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/AgendarCitaServlet">
        <i class="bi bi-calendar-event" aria-hidden="true"></i> Agendar Cita
    </a>
    <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/ControlCitasAgendadasServlet">
        <i class="bi bi-card-list" aria-hidden="true"></i> Control de Citas
    </a>
    <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroUsuarioServlet">
        <i class="bi bi-people-fill" aria-hidden="true"></i> Personal
    </a>
    <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroTipoTratamientoServlet">
        <i class="bi bi-clipboard2-pulse" aria-hidden="true"></i> Tratamientos
    </a>
    <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroPagoServlet">
        <i class="bi bi-wallet2" aria-hidden="true"></i> Pagos
    </a>
    <c:if test="${esAdmin}">
        <p class="sidebar-subgroup-label">Administración</p>
        <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroRolServlet">
            <i class="bi bi-shield-lock" aria-hidden="true"></i> Roles
        </a>
        <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroTipoDocumentoServlet">
            <i class="bi bi-card-text" aria-hidden="true"></i> Tipos documento
        </a>
        <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroCategoriaTratamientoServlet">
            <i class="bi bi-tags" aria-hidden="true"></i> Categorías
        </a>
        <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroEstadoCitaServlet">
            <i class="bi bi-info-circle" aria-hidden="true"></i> Estados de cita
        </a>
        <a class="sidebar-nav-link" href="${pageContext.request.contextPath}/RegistroAbonoServlet">
            <i class="bi bi-receipt" aria-hidden="true"></i> Abonos
        </a>
    </c:if>
</nav>