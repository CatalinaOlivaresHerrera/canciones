<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle de Artista</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Detalle de Artista</h1>
        
        <div class="card">
            <div class="card-body">
                <h2 class="card-title">${artista.nombre} ${artista.apellido}</h2>
                
                <div class="mb-3">
                    <h5>Biografía:</h5>
                    <p>${artista.biografia}</p>
                </div>
                
                <div class="mb-3">
                    <p><strong>Fecha de Creación:</strong> 
                        <fmt:formatDate value="${artista.fechaCreacion}" pattern="dd/MM/yyyy HH:mm" />
                    </p>
                    <p><strong>Fecha de Actualización:</strong> 
                        <fmt:formatDate value="${artista.fechaActualizacion}" pattern="dd/MM/yyyy HH:mm" />
                    </p>
                </div>
                
                <div class="mt-4">
                    <h5>Canciones:</h5>
                    <c:if test="${not empty artista.canciones}">
                        <ul class="list-group">
                            <c:forEach var="cancion" items="${artista.canciones}">
                                <li class="list-group-item">
                                    <a href="/canciones/detalle/${cancion.id}">${cancion.titulo}</a> 
                                    - ${cancion.album} (${cancion.genero})
                                </li>
                            </c:forEach>
                        </ul>
                    </c:if>
                    <c:if test="${empty artista.canciones}">
                        <p class="text-muted">Este artista no tiene canciones registradas.</p>
                    </c:if>
                </div>
            </div>
        </div>
        
        <div class="mt-3">
            <a href="/artistas" class="btn btn-secondary">Volver a lista de artistas</a>
        </div>
    </div>
</body>
</html>