package Controlador;

import Conexion.Conexion;
import Modelo.Cita;
import Modelo.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class CitaDAO {

    private static final Logger LOGGER = Logger.getLogger(CitaDAO.class.getName());
    private final Conexion conexion = new Conexion();

    public boolean insertarCita(Cita cita, String documentoPaciente) {
        return insertarCitaRetornandoId(cita, documentoPaciente) > 0;
    }

    public int insertarCitaRetornandoId(Cita cita, String documentoPaciente) {
        int idPacienteEncontrado = 0;
        int idCitaGenerada = 0;

        String sqlBuscarPaciente = "SELECT id_Usuario FROM usuario WHERE TRIM(documento) = ?";
        String sqlInsertarCita = "INSERT INTO cita (fecha_hora, descripcion_cita, Paciente_id_Paciente, "
                + "Usuario_Id_Usuario, Estado_cita_idEstado_cita, Tipo_tratamiento_id_Tipotratam) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = conexion.getConn()) {
            try (PreparedStatement psBuscar = con.prepareStatement(sqlBuscarPaciente)) {
                psBuscar.setString(1, documentoPaciente == null ? "" : documentoPaciente.trim());
                try (ResultSet rs = psBuscar.executeQuery()) {
                    if (rs.next()) {
                        idPacienteEncontrado = rs.getInt("id_Usuario");
                    } else {
                        LOGGER.log(Level.WARNING, "No se encontró al paciente con documento: {0}", documentoPaciente);
                        return 0;
                    }
                }
            }

            try (PreparedStatement psInsertar = con.prepareStatement(sqlInsertarCita, Statement.RETURN_GENERATED_KEYS)) {
                psInsertar.setString(1, cita.getfecha_hora());
                psInsertar.setString(2, cita.getdescripcion_cita());
                psInsertar.setInt(3, idPacienteEncontrado);
                psInsertar.setInt(4, cita.getUsuario_id_Usuario());
                psInsertar.setInt(5, cita.getEstado_cita_idEstado_cita());
                psInsertar.setInt(6, cita.getTipo_Tratamiento_id_Tipotratam());

                if (psInsertar.executeUpdate() > 0) {
                    try (ResultSet rsKeys = psInsertar.getGeneratedKeys()) {
                        if (rsKeys.next()) {
                            idCitaGenerada = rsKeys.getInt(1);
                        }
                    }
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al insertar la cita en CitaDAO", e);
        }

        return idCitaGenerada;
    }

    public boolean existePacientePorDocumento(String documentoPaciente) {
        String sql = "SELECT 1 FROM usuario WHERE TRIM(documento) = ? LIMIT 1";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documentoPaciente == null ? "" : documentoPaciente.trim());

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al validar paciente por documento", e);
        }
        return false;
    }

    public List<Cita> listarCitas() {
        List<Cita> citas = new ArrayList<>();
        String sql = "SELECT c.id_Cita, c.fecha_hora, c.descripcion_cita, c.Usuario_Id_Usuario, "
                + "c.Estado_cita_idEstado_cita, c.Tipo_tratamiento_id_Tipotratam, "
                + "CONCAT(COALESCE(p.nombreus, ''), ' ', COALESCE(p.apellido, '')) AS nombre_paciente, "
                + "CONCAT(COALESCE(o.nombreus, ''), ' ', COALESCE(o.apellido, '')) AS nombre_odontologo, "
                + "ec.descripcion_estadoci, tt.descripcion_tipotratam, tt.costo, "
                + "p.telefono AS telefono_paciente "
                + "FROM cita c "
                + "LEFT JOIN usuario p ON c.Paciente_id_Paciente = p.id_Usuario "
                + "LEFT JOIN usuario o ON c.Usuario_Id_Usuario = o.id_Usuario "
                + "LEFT JOIN estado_cita ec ON c.Estado_cita_idEstado_cita = ec.idEstado_cita "
                + "LEFT JOIN tipo_tratamiento tt ON c.Tipo_tratamiento_id_Tipotratam = tt.id_Tipotratam "
                + "ORDER BY c.fecha_hora DESC";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Cita cita = new Cita();
                cita.setid_Cita(rs.getInt("id_Cita"));
                cita.setfecha_hora(rs.getString("fecha_hora"));
                cita.setdescripcion_cita(rs.getString("descripcion_cita"));
                cita.setUsuario_id_Usuario(rs.getInt("Usuario_Id_Usuario"));
                cita.setEstado_cita_idEstado_cita(rs.getInt("Estado_cita_idEstado_cita"));
                cita.setTipo_Tratamiento_id_Tipotratam(rs.getInt("Tipo_tratamiento_id_Tipotratam"));
                cita.setNombrePaciente(rs.getString("nombre_paciente"));
                cita.setNombreOdontologo(rs.getString("nombre_odontologo"));
                cita.setDescripcionEstadoCita(rs.getString("descripcion_estadoci"));
                cita.setDescripcionTratamiento(rs.getString("descripcion_tipotratam"));
                cita.setCostoTratamiento(rs.getDouble("costo"));
                cita.setTelefonoPaciente(rs.getString("telefono_paciente"));
                citas.add(cita);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al listar citas", e);
        }
        return citas;
    }

    public Cita consultaCita(int idCita) {
        Cita cita = null;
        String sql = "SELECT c.id_Cita, c.fecha_hora, c.descripcion_cita, c.Usuario_Id_Usuario, "
                + "c.Estado_cita_idEstado_cita, c.Tipo_tratamiento_id_Tipotratam, "
                + "CONCAT(COALESCE(p.nombreus, ''), ' ', COALESCE(p.apellido, '')) AS nombre_paciente, "
                + "CONCAT(COALESCE(o.nombreus, ''), ' ', COALESCE(o.apellido, '')) AS nombre_odontologo, "
                + "ec.descripcion_estadoci, tt.descripcion_tipotratam, tt.costo "
                + "FROM cita c "
                + "LEFT JOIN usuario p ON c.Paciente_id_Paciente = p.id_Usuario "
                + "LEFT JOIN usuario o ON c.Usuario_Id_Usuario = o.id_Usuario "
                + "LEFT JOIN estado_cita ec ON c.Estado_cita_idEstado_cita = ec.idEstado_cita "
                + "LEFT JOIN tipo_tratamiento tt ON c.Tipo_tratamiento_id_Tipotratam = tt.id_Tipotratam "
                + "WHERE c.id_Cita = ?";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCita);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    cita = new Cita();
                    cita.setid_Cita(rs.getInt("id_Cita"));
                    cita.setfecha_hora(rs.getString("fecha_hora"));
                    cita.setdescripcion_cita(rs.getString("descripcion_cita"));
                    cita.setUsuario_id_Usuario(rs.getInt("Usuario_Id_Usuario"));
                    cita.setEstado_cita_idEstado_cita(rs.getInt("Estado_cita_idEstado_cita"));
                    cita.setTipo_Tratamiento_id_Tipotratam(rs.getInt("Tipo_tratamiento_id_Tipotratam"));
                    cita.setNombrePaciente(rs.getString("nombre_paciente"));
                    cita.setNombreOdontologo(rs.getString("nombre_odontologo"));
                    cita.setDescripcionEstadoCita(rs.getString("descripcion_estadoci"));
                    cita.setDescripcionTratamiento(rs.getString("descripcion_tipotratam"));
                    cita.setCostoTratamiento(rs.getDouble("costo"));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al consultar la cita", e);
        }
        return cita;
    }

    public boolean actualizarCita(Cita cita) throws SQLException {
        boolean actualizado = false;
        String sql = "UPDATE cita SET fecha_hora=?, descripcion_cita=?, Usuario_Id_Usuario=?, "
                + "Estado_cita_idEstado_cita=?, Tipo_tratamiento_id_Tipotratam=? WHERE id_Cita=?";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, cita.getfecha_hora());
            ps.setString(2, cita.getdescripcion_cita());
            ps.setInt(3, cita.getUsuario_id_Usuario());
            ps.setInt(4, cita.getEstado_cita_idEstado_cita());
            ps.setInt(5, cita.getTipo_Tratamiento_id_Tipotratam());
            ps.setInt(6, cita.getid_Cita());

            actualizado = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al actualizar cita", e);
        }
        return actualizado;
    }

    public boolean eliminarCita(int id) throws SQLException {
        boolean eliminado = false;
        String sqlEliminarAbonos = "DELETE FROM abono WHERE Pago_id_Pago IN (SELECT id_Pago FROM pago WHERE Cita_id_Cita = ?)";
        String sqlEliminarPagos = "DELETE FROM pago WHERE Cita_id_Cita = ?";
        String sqlEliminarCita = "DELETE FROM cita WHERE id_Cita = ?";

        try (Connection con = conexion.getConn()) {
            con.setAutoCommit(false);
            try (PreparedStatement psAbonos = con.prepareStatement(sqlEliminarAbonos);
                 PreparedStatement psPagos = con.prepareStatement(sqlEliminarPagos);
                 PreparedStatement psCita = con.prepareStatement(sqlEliminarCita)) {
                psAbonos.setInt(1, id);
                psAbonos.executeUpdate();

                psPagos.setInt(1, id);
                psPagos.executeUpdate();

                psCita.setInt(1, id);
                eliminado = psCita.executeUpdate() > 0;
                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al eliminar la cita", e);
        }
        return eliminado;
    }

    public List<Usuario> listarPacientesOrtodoncia() {
        List<Usuario> listaPacientes = new ArrayList<>();
        String sql = "SELECT DISTINCT u.id_Usuario, u.nombreus, u.apellido, u.documento, u.telefono, u.correo "
                + "FROM usuario u "
                + "JOIN cita c ON c.Paciente_id_Paciente = u.id_Usuario "
                + "JOIN tipo_tratamiento tt ON c.Tipo_tratamiento_id_Tipotratam = tt.id_Tipotratam "
                + "LEFT JOIN categoria_tratamiento ct ON tt.categoria_Tratamiento_id_categoria = ct.id_Categoria "
                + "WHERE LOWER(tt.descripcion_tipotratam) LIKE '%ortodoncia%' "
                + "OR LOWER(ct.nombre_categoria) LIKE '%ortodoncia%' "
                + "ORDER BY u.nombreus ASC, u.apellido ASC";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setId_Usuario(rs.getInt("id_Usuario"));
                usuario.setNombreus(rs.getString("nombreus"));
                usuario.setApellido(rs.getString("apellido"));
                usuario.setDocumento(rs.getString("documento"));
                usuario.setTelefono(rs.getString("telefono"));
                usuario.setCorreo(rs.getString("correo"));
                listaPacientes.add(usuario);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al listar pacientes de ortodoncia", e);
        }
        return listaPacientes;
    }

    public List<Cita> obtenerControlesOrtodonciaPorDocumento(String documentoPaciente) {
        List<Cita> listaControles = new ArrayList<>();
        String sql = "SELECT c.id_Cita, c.fecha_hora, c.descripcion_cita, "
                + "ec.descripcion_estadoci, tt.descripcion_tipotratam, tt.costo, "
                + "CONCAT(COALESCE(u.nombreus, ''), ' ', COALESCE(u.apellido, '')) AS nombre_paciente, "
                + "CONCAT(COALESCE(o.nombreus, ''), ' ', COALESCE(o.apellido, '')) AS nombre_odontologo "
                + "FROM cita c "
                + "JOIN usuario u ON c.Paciente_id_Paciente = u.id_Usuario "
                + "LEFT JOIN usuario o ON c.Usuario_Id_Usuario = o.id_Usuario "
                + "JOIN tipo_tratamiento tt ON c.Tipo_tratamiento_id_Tipotratam = tt.id_Tipotratam "
                + "LEFT JOIN categoria_tratamiento ct ON tt.categoria_Tratamiento_id_categoria = ct.id_Categoria "
                + "JOIN estado_cita ec ON c.Estado_cita_idEstado_cita = ec.idEstado_cita "
                + "WHERE TRIM(u.documento) = ? "
                + "AND (LOWER(tt.descripcion_tipotratam) LIKE '%ortodoncia%' "
                + "     OR LOWER(ct.nombre_categoria) LIKE '%ortodoncia%') "
                + "ORDER BY c.fecha_hora ASC";

        try (Connection con = conexion.getConn();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documentoPaciente == null ? "" : documentoPaciente.trim());

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Cita cita = new Cita();
                    cita.setid_Cita(rs.getInt("id_Cita"));
                    cita.setfecha_hora(rs.getString("fecha_hora"));
                    cita.setdescripcion_cita(rs.getString("descripcion_cita"));
                    cita.setNombrePaciente(rs.getString("nombre_paciente"));
                    cita.setNombreOdontologo(rs.getString("nombre_odontologo"));
                    cita.setDescripcionEstadoCita(rs.getString("descripcion_estadoci"));
                    cita.setDescripcionTratamiento(rs.getString("descripcion_tipotratam"));
                    cita.setCostoTratamiento(rs.getDouble("costo"));
                    listaControles.add(cita);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error al consultar controles de ortodoncia", e);
        }
        return listaControles;
    }

    public void actualizarEstadoCita(int cita, int nuevoEstadoCita) {
        throw new UnsupportedOperationException("Método pendiente de implementación");
    }
}