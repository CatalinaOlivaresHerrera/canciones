<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Nuevo Artista</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Agregar Nuevo Artista</h1>
        
        <form:form method="POST" action="/artistas/procesa/agregar" modelAttribute="artista">
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3">
                        <form:label path="nombre" class="form-label">Nombre:</form:label>
                        <form:input path="nombre" class="form-control" />
                    </div>
                    
                    <div class="mb-3">
                        <form:label path="apellido" class="form-label">Apellido:</form:label>
                        <form:input path="apellido" class="form-control" />
                    </div>
                </div>
            </div>
            
            <div class="mb-3">
                <form:label path="biografia" class="form-label">Biografía:</form:label>
                <form:textarea path="biografia" class="form-control" rows="5" />
            </div>
            
            <div class="mt-3">
                <button type="submit" class="btn btn-success">Agregar Artista</button>
                <a href="/artistas" class="btn btn-secondary">Volver a lista de artistas</a>
            </div>
        </form:form>
    </div>
</body>
</html>