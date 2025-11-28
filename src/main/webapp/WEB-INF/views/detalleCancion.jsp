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
        
        <div class="mb-3">
            <!-- BOTÓN PARA ELIMINAR CANCIÓN -->
            <form action="/canciones/eliminar/${cancion.id}" method="POST" style="display: inline;">
                <input type="hidden" name="_method" value="delete" />
                <button type="submit" class="btn btn-danger" 
                        onclick="return confirm('¿Estás seguro de que quieres eliminar la canción \'${cancion.titulo}\' de ${cancion.artista}?')">
                    Eliminar Canción
                </button>
            </form>
        </div>
        
        <div class="card">
            <div class="card-body">
                <h5 class="card-title">${cancion.titulo}</h5>
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Artista:</strong> ${cancion.artista}</p>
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
        
        <div class="mt-3">
            <a href="/canciones" class="btn btn-secondary">
                Volver a lista de canciones
            </a>
        </div>
    </div>
</body>
</html>