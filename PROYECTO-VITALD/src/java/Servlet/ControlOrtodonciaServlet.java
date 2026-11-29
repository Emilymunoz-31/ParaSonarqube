package Servlet;

import Controlador.CitaDAO;
import Modelo.Cita;
import Modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "ControlOrtodonciaServlet", urlPatterns = {"/ControlOrtodonciaServlet"})
public class ControlOrtodonciaServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(ControlOrtodonciaServlet.class.getName());
    private static final String VISTA_ORTODONCIA = "/Vista/control_ortodoncia.jsp";
    private static final String PARAM_DOCUMENTO = "txtDocumentoBusqueda";
    private static final String ATTR_PACIENTES_ORTODONCIA = "pacientesOrtodoncia";
    private static final String ATTR_LISTA_CONTROLES = "listaControles";
    private static final String ATTR_DOCUMENTO_BUSCADO = "documentoBuscado";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        procesarVista(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        procesarVista(request, response);
    }

    private void procesarVista(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        CitaDAO citaDAO = new CitaDAO();
        String documentoParam = request.getParameter(PARAM_DOCUMENTO);
        String documento = documentoParam != null ? documentoParam.trim() : "";

        List<Usuario> pacientesOrtodoncia = new ArrayList<>();
        try {
            List<Usuario> resultadoPacientes = citaDAO.listarPacientesOrtodoncia();
            if (resultadoPacientes != null) {
                pacientesOrtodoncia = resultadoPacientes;
            }
        } catch (RuntimeException e) {
            LOGGER.log(Level.SEVERE, "Error al listar pacientes de ortodoncia", e);
        }
        request.setAttribute(ATTR_PACIENTES_ORTODONCIA, pacientesOrtodoncia);

        if (!documento.isEmpty()) {
            List<Cita> listaControles = new ArrayList<>();
            try {
                List<Cita> resultadoControles = citaDAO.obtenerControlesOrtodonciaPorDocumento(documento);
                if (resultadoControles != null) {
                    listaControles = resultadoControles;
                }
            } catch (RuntimeException e) {
                LOGGER.log(Level.SEVERE, "Error al obtener controles de ortodoncia", e);
            }
            request.setAttribute(ATTR_LISTA_CONTROLES, listaControles);
            request.setAttribute(ATTR_DOCUMENTO_BUSCADO, documento);
        }

        request.getRequestDispatcher(VISTA_ORTODONCIA).forward(request, response);
    }
}