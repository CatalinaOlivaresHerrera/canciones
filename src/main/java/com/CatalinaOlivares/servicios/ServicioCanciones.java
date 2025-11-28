package com.CatalinaOlivares.servicios;

import com.CatalinaOlivares.modelos.Cancion;
import com.CatalinaOlivares.repositorios.RepositorioCanciones;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ServicioCanciones {
    
    @Autowired
    private RepositorioCanciones repositorioCanciones;
    
    public List<Cancion> obtenerTodasLasCanciones() {
        return repositorioCanciones.findAll();
    }
    
    public Cancion obtenerCancionPorId(Long id) {
        Optional<Cancion> optionalCancion = repositorioCanciones.findById(id);
        return optionalCancion.orElse(null);
    }

    public Cancion agregarCancion(Cancion cancion){
        return repositorioCanciones.save(cancion);
    }

    public void eliminaCancion(Long id) {
        repositorioCanciones.deleteById(id);
    }

    public Cancion actualizaCancion(Cancion cancion) {
        return repositorioCanciones.save(cancion);
    }
}