package com.CatalinaOlivares.modelos;

import jakarta.persistence.*;
import jakarta.validation.constraints.Size;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import java.util.Date;

@Entity
@Table(name = "canciones")
public class Cancion {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "titulo", nullable = false)
    @Size(min = 5, message = "El título debe tener al menos 5 caracteres")
    private String titulo;
    
    // RELACIÓN MUCHOS A UNO con Artista
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "artista_id")
    private Artista artista;
    
    @Column(name = "album")
    @Size(min = 3, message = "El álbum debe tener al menos 3 caracteres")
    private String album;
    
    @Column(name = "genero")
    @Size(min = 3, message = "El género debe tener al menos 3 caracteres")
    private String genero;
    
    @Column(name = "idioma")
    @Size(min = 3, message = "El idioma debe tener al menos 3 caracteres")
    private String idioma;
    
    @CreationTimestamp
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "fecha_creacion", updatable = false)
    private Date fechaCreacion;
    
    @UpdateTimestamp
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "fecha_actualizacion")
    private Date fechaActualizacion;
    
    // Constructores
    public Cancion() {}
    
    public Cancion(String titulo, Artista artista, String album, String genero, String idioma) {
        this.titulo = titulo;
        this.artista = artista;
        this.album = album;
        this.genero = genero;
        this.idioma = idioma;
    }
    
    // Getters y Setters
    public Long getId() { 
        return id; 
    }

    public void setId(Long id) { 
        this.id = id; 
    }
    
    public String getTitulo() { 
        return titulo; 
    }

    public void setTitulo(String titulo) { 
        this.titulo = titulo; 
    }
    
    public Artista getArtista() { 
        return artista; 
    }  

    public void setArtista(Artista artista) { 
        this.artista = artista; 
    }  
    
    public String getAlbum() { 
        return album; 
    }

    public void setAlbum(String album) { 
        this.album = album; 
    }
    
    public String getGenero() { 
        return genero; 
    }

    public void setGenero(String genero) { 
        this.genero = genero; 
    }
    
    public String getIdioma() { 
        return idioma; 
    }

    public void setIdioma(String idioma) { 
        this.idioma = idioma; 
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
}