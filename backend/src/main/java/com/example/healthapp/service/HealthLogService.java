
package com.example.healthapp.service;

import com.example.healthapp.dto.HealthLogDTO;
import java.time.LocalDate;
import java.util.List;

public interface HealthLogService {
    List<HealthLogDTO> getAllHealthLogs();
    HealthLogDTO getHealthLogById(Long id);
    HealthLogDTO createHealthLog(HealthLogDTO healthLogDTO);
    HealthLogDTO updateHealthLog(Long id, HealthLogDTO healthLogDTO);
    void deleteHealthLog(Long id);
    String getRiskLevel(Double sleepHours, Integer steps, Integer moodScore);
    List<HealthLogDTO> getHealthLogsByDateRange(LocalDate startDate, LocalDate endDate);
}
