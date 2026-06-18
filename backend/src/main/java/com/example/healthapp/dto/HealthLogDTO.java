
package com.example.healthapp.dto;

import lombok.Data;
import java.time.LocalDate;

@Data
public class HealthLogDTO {
    private Long id;
    private LocalDate logDate;
    private Double sleepHours;
    private Integer steps;
    private Integer moodScore;
    private String riskLevel;
}
