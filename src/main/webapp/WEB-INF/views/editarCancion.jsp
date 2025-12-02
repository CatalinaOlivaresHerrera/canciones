<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Canción</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1>Editar Canción</h1>
        
        <!-- Mostrar errores generales -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        
        <form:form action="/canciones/procesa/editar/${cancion.id}" 
                   method="post" 
                   modelAttribute="cancion">
            
            <!-- Campo Título -->
            <div class="mb-3">
                <form:label path="titulo" class="form-label">Título:</form:label>
                <form:input path="titulo" class="form-control" />
                <form:errors path="titulo" class="text-danger" />
            </div>
            
            <!-- Select de Artista -->
            <div class="mb-3">
                <label class="form-label">Artista:</label>
                <select name="artistaId" class="form-select" required>
                    <option value="">Seleccione un artista</option>
                    <c:forEach var="artista" items="${artistas}">
                        <option value="${artista.id}" 
                                ${cancion.artista.id == artista.id ? 'selected' : ''}>
                            ${artista.nombre}
                        </option>
                    </c:forEach>
                </select>
            </div>
            
            <!-- Campo Álbum -->
            <div class="mb-3">
                <form:label path="album" class="form-label">Álbum:</form:label>
                <form:input path="album" class="form-control" />
                <form:errors path="album" class="text-danger" />
            </div>
            
            <!-- Campo Género -->
            <div class="mb-3">
                <form:label path="genero" class="form-label">Género:</form:label>
                <form:input path="genero" class="form-control" />
                <form:errors path="genero" class="text-danger" />
            </div>
            
            <!-- Campo Idioma -->
            <div class="mb-3">
                <form:label path="idioma" class="form-label">Idioma:</form:label>
                <form:input path="idioma" class="form-control" />
                <form:errors path="idioma" class="text-danger" />
            </div>
            
            <!-- Botones -->
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                <a href="/canciones" class="btn btn-secondary">Volver a lista de canciones</a>
            </div>
            
        </form:form>
        
        <!-- Enlace adicional al final -->
        <div class="mt-3">
            <a href="/canciones" class="btn btn-link">← Volver a lista de canciones</a>
        </div>
    </div>
</body>
</html>