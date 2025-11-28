package com.CatalinaOlivares.servicios;

import com.CatalinaOlivares.modelos.Artista;
import com.CatalinaOlivares.modelos.Cancion;
import com.CatalinaOlivares.repositorios.RepositorioArtistas;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ServicioArtistas {
    
    @Autowired
    private RepositorioArtistas repositorioArtistas;
    
    public List<Artista> obtenerTodosLosArtistas() {
        return repositorioArtistas.findAll();
    }
    
    public Artista obtenerArtistaPorId(Long id) {
        Optional<Artista> optionalArtista = repositorioArtistas.findById(id);
        return optionalArtista.orElse(null);
    }
    
    public Artista agregarArtista(Artista artista) {
        return repositorioArtistas.save(artista);
    }

}