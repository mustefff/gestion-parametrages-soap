package com.gestionparametrages.metier;

import javax.persistence.*;
import javax.xml.bind.annotation.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "sectors")
@XmlRootElement(name = "sector")
@XmlAccessorType(XmlAccessType.FIELD)
public class Sector {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String name;
    
    @OneToMany(mappedBy = "sector", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @XmlTransient
    private List<Levels> levels = new ArrayList<>();
    
    // Constructeurs
    public Sector() {}
    
    public Sector(String name) {
        this.name = name;
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public List<Levels> getLevels() {
        return levels;
    }
    
    public void setLevels(List<Levels> levels) {
        this.levels = levels;
    }
    
    // Méthodes utilitaires pour la relation bidirectionnelle
    public void addLevel(Levels level) {
        levels.add(level);
        level.setSector(this);
    }
    
    public void removeLevel(Levels level) {
        levels.remove(level);
        level.setSector(null);
    }
    
    @Override
    public String toString() {
        return "Sector{" +
                "id=" + id +
                ", name='" + name + '\'' +
                '}';
    }
}
