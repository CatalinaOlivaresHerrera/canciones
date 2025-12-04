<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Nueva Canción</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Agregar Nueva Canción</h1>
        
        <form:form method="POST" action="/canciones/procesa/agregar" modelAttribute="cancion">
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3">
                        <form:label path="titulo" class="form-label">Título:</form:label>
                        <form:input path="titulo" class="form-control" />
                        <form:errors path="titulo" class="text-danger" />
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Artista:</label>
                        <select name="artista_id" class="form-control" required>
                            <option value="">Selecciona un artista</option>
                            <c:forEach var="artista" items="${artistas}">
                                <option value="${artista.id}">${artista.nombre} ${artista.apellido}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <form:label path="album" class="form-label">Álbum:</form:label>
                        <form:input path="album" class="form-control" />
                        <form:errors path="album" class="text-danger" />
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="mb-3">
                        <form:label path="genero" class="form-label">Género:</form:label>
                        <form:input path="genero" class="form-control" />
                        <form:errors path="genero" class="text-danger" />
                    </div>
                    
                    <div class="mb-3">
                        <form:label path="idioma" class="form-label">Idioma:</form:label>
                        <form:input path="idioma" class="form-control" />
                        <form:errors path="idioma" class="text-danger" />
                    </div>
                </div>
            </div>
            
            <div class="mt-3">
                <button type="submit" class="btn btn-success">Agregar Canción</button>
                <a href="/canciones" class="btn btn-secondary">Volver a lista de canciones</a>
            </div>
        </form:form>
    </div>
</body>
</html>