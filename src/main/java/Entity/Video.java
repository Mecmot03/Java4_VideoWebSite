package Entity;

import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.Nationalized;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Lob;
import jakarta.persistence.Table;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "Videos")
public class Video {
    @Id
    @Size(max = 450)
    @Nationalized
    @Column(name = "Id", nullable = false, length = 450)
    private String id;

    @Size(max = 255)
    @NotNull
    @Nationalized
    @Column(name = "Title", nullable = false)
    private String title;

    @Size(max = 255)
    @Nationalized
    @Column(name = "Poster")
    private String poster;

    @ColumnDefault("0")
    @Column(name = "Views")
    private Integer views;

    @Nationalized
    @Lob
    @Column(name = "Description")
    private String description;

    @ColumnDefault("1")
    @Column(name = "Active")
    private Boolean active;
}