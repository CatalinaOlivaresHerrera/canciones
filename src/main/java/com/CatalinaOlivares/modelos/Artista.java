package com.CatalinaOlivares.modelos;

import jakarta.persistence.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import java.util.Date;
import java.util.List;

@Entity
@Table(name = "artistas")
public class Artista {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "nombre", nullable = false)
    private String nombre;
    
    @Column(name = "apellido", nullable = false)
    private String apellido;
    
    @Column(name = "biografia", columnDefinition = "TEXT")
    private String biografia;
    
    @CreationTimestamp
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "fecha_creacion", updatable = false)
    private Date fechaCreacion;
    
    @UpdateTimestamp
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "fecha_actualizacion")
    private Date fechaActualizacion;
    
    // RELACIÓN UNO A MUCHOS con Cancion
    @OneToMany(mappedBy = "artista", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<Cancion> canciones;
    
    // Constructores
    public Artista() {}
    
    public Artista(String nombre, String apellido, String biografia) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.biografia = biografia;
    }
    
    // Getters y Setters
    public Long getId() { 
        return id; 
    }

    public void setId(Long id) { 
        this.id = id; 
    }
    
    public String getNombre() { 
        return nombre; 
    }

    public void setNombre(String nombre) { 
        this.nombre = nombre; 
    }
    
    public String getApellido() { 
        return apellido; 
    }

    public void setApellido(String apellido) { 
        this.apellido = apellido; 
    }
    
    public String getBiografia() { 
        return biografia; 
    }

    public void setBiografia(String biografia) { 
        this.biografia = biografia; 
    }
    
    public Date getFechaCreacion() { 
        return fechaCreacion; 
    }

    public void setFechaCreacion(Date fechaCreacion) { 
        this.fechaCreacion = fechaCreacion; 
    }
    
    public Date getFechaActualizacion() { 
        return fechaActualizacion; 
    }

    public void setFechaActualizacion(Date fechaActualizacion) { 
        this.fechaActualizacion = fechaActualizacion; 
    }
    
    public List<Cancion> getCanciones() { 
        return canciones; 
    }

    public void setCanciones(List<Cancion> canciones) { 
        this.canciones = canciones; 
    }
    
    // Método para obtener nombre completo
    public String getNombreCompleto() {
        return nombre + " " + apellido;
    }
}