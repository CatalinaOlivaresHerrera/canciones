<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle de Canción</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Detalle de Canción</h1>
        
        <!-- Botón para Editar Canción (NUEVO) -->
        <div class="mt-3 mb-3">
            <a href="/canciones/formulario/editar/${cancion.id}" 
               class="btn btn-warning me-2">Editar Canción</a>
            
            <!-- Botón Eliminar -->
            <form action="/canciones/${cancion.id}/eliminar" 
                  method="post" 
                  style="display: inline;">
                <button type="submit" class="btn btn-danger" 
                        onclick="return confirm('¿Estás seguro de eliminar esta canción?')">
                    Eliminar
                </button>
            </form>
        </div>
        
        <!-- Detalles de la Canción -->
        <div class="card">
            <div class="card-body">
                <h5 class="card-title">${cancion.titulo}</h5>
                <div class="row">
                    <div class="col-md-6">
                        <!-- CORRECCIÓN AQUÍ: usar cancion.artista.nombre -->
                        <p><strong>Artista:</strong> ${cancion.artista.nombre}</p>
                        <p><strong>Álbum:</strong> ${cancion.album}</p>
                        <p><strong>Género:</strong> ${cancion.genero}</p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Idioma:</strong> ${cancion.idioma}</p>
                        <p><strong>Fecha de Creación:</strong> 
                            <fmt:formatDate value="${cancion.fechaCreacion}" pattern="dd/MM/yyyy HH:mm" />
                        </p>
                        <p><strong>Fecha de Actualización:</strong> 
                            <fmt:formatDate value="${cancion.fechaActualizacion}" pattern="dd/MM/yyyy HH:mm" />
                        </p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Botón para volver -->
        <div class="mt-3">
            <a href="/canciones" class="btn btn-secondary">
                Volver a lista de canciones
            </a>
        </div>
    </div>
</body>
</html>