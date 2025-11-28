<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Artistas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Lista de Artistas</h1>
        
        <div class="mb-3">
            <a href="/artistas/formulario/agregar" class="btn btn-success">Agregar Nuevo Artista</a>
        </div>
        
        <div class="list-group">
            <c:forEach var="artista" items="${artistas}">
                <a href="/artistas/detalle/${artista.id}" class="list-group-item list-group-item-action">
                    <h5 class="mb-1">${artista.nombre} ${artista.apellido}</h5>
                </a>
            </c:forEach>
        </div>
        
        <div class="mt-3">
            <a href="/canciones" class="btn btn-secondary">Ir a canciones</a>
        </div>
    </div>
</body>
</html>