
package com.example.healthapp.controller;

import com.example.healthapp.dto.HealthLogDTO;
import com.example.healthapp.service.HealthLogService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/health-logs")
public class HealthLogController {

    private final HealthLogService healthLogService;

    public HealthLogController(HealthLogService healthLogService) {
        this.healthLogService = healthLogService;
    }

    @GetMapping
    public ResponseEntity<List<HealthLogDTO>> getAllHealthLogs() {
        List<HealthLogDTO> healthLogs = healthLogService.getAllHealthLogs();
        return ResponseEntity.ok(healthLogs);
    }

    @GetMapping("/{id}")
    public ResponseEntity<HealthLogDTO> getHealthLogById(@PathVariable Long id) {
        HealthLogDTO healthLog = healthLogService.getHealthLogById(id);
        return healthLog != null ? ResponseEntity.ok(healthLog) : ResponseEntity.notFound().build();
    }

    @PostMapping
    public ResponseEntity<HealthLogDTO> createHealthLog(@RequestBody HealthLogDTO healthLogDTO) {
        HealthLogDTO createdLog = healthLogService.createHealthLog(healthLogDTO);
        return ResponseEntity.status(HttpStatus.CREATED).body(createdLog);
    }

    @PutMapping("/{id}")
    public ResponseEntity<HealthLogDTO> updateHealthLog(@PathVariable Long id, @RequestBody HealthLogDTO healthLogDTO) {
        HealthLogDTO updatedLog = healthLogService.updateHealthLog(id, healthLogDTO);
        return updatedLog != null ? ResponseEntity.ok(updatedLog) : ResponseEntity.notFound().build();
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteHealthLog(@PathVariable Long id) {
        healthLogService.deleteHealthLog(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/risk")
    public ResponseEntity<String> getRiskLevel(
            @RequestParam Double sleepHours,
            @RequestParam Integer steps,
            @RequestParam Integer moodScore) {
        String riskLevel = healthLogService.getRiskLevel(sleepHours, steps, moodScore);
        return ResponseEntity.ok(riskLevel);
    }

    @GetMapping("/range")
    public ResponseEntity<List<HealthLogDTO>> getHealthLogsByDateRange(
            @RequestParam @org.springframework.format.annotation.DateTimeFormat(iso = org.springframework.format.annotation.DateTimeFormat.ISO.DATE) LocalDate startDate,
            @RequestParam @org.springframework.format.annotation.DateTimeFormat(iso = org.springframework.format.annotation.DateTimeFormat.ISO.DATE) LocalDate endDate) {
        List<HealthLogDTO> healthLogs = healthLogService.getHealthLogsByDateRange(startDate, endDate);
        return ResponseEntity.ok(healthLogs);
    }
}
