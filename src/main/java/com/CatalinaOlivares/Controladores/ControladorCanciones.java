package com.CatalinaOlivares.Controladores;

import com.CatalinaOlivares.modelos.Cancion;
import com.CatalinaOlivares.modelos.Artista;
import com.CatalinaOlivares.servicios.ServicioCanciones;
import com.CatalinaOlivares.servicios.ServicioArtistas;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ControladorCanciones {
    
    @Autowired
    private ServicioCanciones servicioCanciones;
    
    @Autowired
    private ServicioArtistas servicioArtistas; 
    
    // ============ LISTAR CANCIONES ============
    @GetMapping("/canciones")
    public String desplegarCanciones(Model model) {
        model.addAttribute("canciones", servicioCanciones.obtenerTodasLasCanciones());
        return "canciones";
    }
    
    // ============ VER DETALLE ============
    @GetMapping("/canciones/detalle/{idCancion}")
    public String desplegarDetalleCancion(@PathVariable("idCancion") Long idCancion, Model model) {
        Cancion cancion = servicioCanciones.obtenerCancionPorId(idCancion);
        if (cancion == null) {
            return "redirect:/canciones";
        }
        model.addAttribute("cancion", cancion);
        return "detalleCancion";
    }
    
    // ============ FORMULARIO AGREGAR ============
    @GetMapping("/canciones/formulario/agregar")
    public String formularioAgregarCancion(Model model) {
        model.addAttribute("cancion", new Cancion());
        model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas()); 
        return "agregarCancion";
    }
    
    // ============ PROCESAR AGREGAR ============
    @PostMapping("/canciones/procesa/agregar")
    public String procesarAgregarCancion(
            @Valid @ModelAttribute("cancion") Cancion cancion,
            BindingResult result,
            @RequestParam("artista_id") Long artistaId, 
            Model model) {
        
        if (result.hasErrors()) {
            model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas()); 
            return "agregarCancion";
        }
        
        Artista artista = servicioArtistas.obtenerArtistaPorId(artistaId);
        cancion.setArtista(artista);
        
        System.out.println(artistaId);
        servicioCanciones.agregarCancion(cancion);
        return "redirect:/canciones";
    }
    
    // ============ FORMULARIO EDITAR (NUEVO) ============
    @GetMapping("/canciones/formulario/editar/{idCancion}")
    public String formularioEditarCancion(
            @PathVariable("idCancion") Long idCancion, 
            Model model) {
        
        Cancion cancion = servicioCanciones.obtenerCancionPorId(idCancion);
        if (cancion == null) {
            return "redirect:/canciones";
        }
        
        model.addAttribute("cancion", cancion);
        model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
        return "editarCancion";
    }
    
    // ============ PROCESAR EDITAR (NUEVO) ============
    @PostMapping("/canciones/procesa/editar/{idCancion}")
    public String procesarEditarCancion(
            @PathVariable("idCancion") Long idCancion,
            @Valid @ModelAttribute("cancion") Cancion cancion,
            BindingResult result,
            @RequestParam("artistaId") Long artistaId,
            Model model) {
        
        // Validar si hay errores en el formulario
        if (result.hasErrors()) {
            model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
            return "editarCancion";
        }
        
        try {
            // Verificar que el artista existe
            Artista artista = servicioArtistas.obtenerArtistaPorId(artistaId);
            if (artista == null) {
                model.addAttribute("error", "El artista seleccionado no existe");
                model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
                return "editarCancion";
            }
            
            // Asignar el artista y actualizar la canción
            cancion.setId(idCancion); // Asegurar que tenga el ID correcto
            cancion.setArtista(artista);
            
            servicioCanciones.actualizaCancion(cancion);
            
            return "redirect:/canciones";
            
        } catch (Exception e) {
            // Manejo de errores
            model.addAttribute("error", "Error al actualizar la canción: " + e.getMessage());
            model.addAttribute("artistas", servicioArtistas.obtenerTodosLosArtistas());
            return "editarCancion";
        }
    }
    
    // ============ ELIMINAR CANCIÓN ============
    @PostMapping("/canciones/{idCancion}/eliminar")
    public String procesarEliminarCancion(@PathVariable("idCancion") Long idCancion) {
        servicioCanciones.eliminaCancion(idCancion);
        return "redirect:/canciones";
    }
    
    // ============ REDIRECCIÓN A RAIZ (OPCIONAL) ============
    @GetMapping("/")
    public String redirigirACanciones() {
        return "redirect:/canciones";
    }
}