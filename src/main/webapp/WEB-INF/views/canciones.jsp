<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Canciones</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Lista de Canciones</h1>
        
        <!-- BOTÓN NUEVO PARA AGREGAR CANCIÓN -->
        <div class="mb-3">
            <a href="/canciones/formulario/agregar" class="btn btn-success">
                Agregar Nueva Canción
            </a>
        </div>
        <table class="table table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Título</th>
                    <th>Artista</th>
                    <th>Detalle</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="cancion" items="${canciones}">
                    <tr>
                        <td>${cancion.titulo}</td>
                        <td>${cancion.artista.nombre} ${cancion.artista.apellido}</td>
                        <td>
                            <a href="/canciones/detalle/${cancion.id}" 
                               class="btn btn-primary btn-sm">
                                Detalle
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <div class="mt-3">
                    <a href="/artistas" class="btn btn-info">Ir a artistas</a>
                </div>
            </tbody>
        </table>
    </div>
</body>
</html>