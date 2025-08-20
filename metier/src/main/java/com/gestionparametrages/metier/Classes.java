package com.gestionparametrages.metier;

import javax.persistence.*;
import javax.xml.bind.annotation.*;

@Entity
@Table(name = "classes")
@XmlRootElement
@XmlAccessorType(XmlAccessType.FIELD)
public class Classes {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @XmlElement
    private Long id;
    
    @Column(name = "class_name", nullable = false)
    @XmlElement
    private String className;
    
    @Column(nullable = false)
    @XmlElement
    private String description;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sector_id", nullable = false)
    @XmlTransient
    private Sector sector;
    
    // Constructeurs
    public Classes() {}
    
    public Classes(String className, String description) {
        this.className = className;
        this.description = description;
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getClassName() {
        return className;
    }
    
    public void setClassName(String className) {
        this.className = className;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public Sector getSector() {
        return sector;
    }
    
    public void setSector(Sector sector) {
        this.sector = sector;
    }
    
    @Override
    public String toString() {
        return "Classes{" +
                "id=" + id +
                ", className='" + className + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}
