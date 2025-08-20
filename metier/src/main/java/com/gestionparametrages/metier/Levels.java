package com.gestionparametrages.metier;

import javax.persistence.*;
import javax.xml.bind.annotation.*;

@Entity
@Table(name = "levels")
@XmlRootElement(name = "level")
@XmlAccessorType(XmlAccessType.FIELD)
public class Levels {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "level_name", nullable = false)
    private String levelName;
    
    @Column(nullable = false)
    private String description;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sector_id", nullable = false)
    @XmlTransient
    private Sector sector;
    
    // Constructeurs
    public Levels() {}
    
    public Levels(String levelName, String description) {
        this.levelName = levelName;
        this.description = description;
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getLevelName() {
        return levelName;
    }
    
    public void setLevelName(String levelName) {
        this.levelName = levelName;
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
        return "Levels{" +
                "id=" + id +
                ", levelName='" + levelName + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}
