
package com.example.healthapp.service.impl;

import com.example.healthapp.dto.HealthLogDTO;
import com.example.healthapp.model.HealthLog;
import com.example.healthapp.repository.HealthLogRepository;
import com.example.healthapp.service.HealthLogService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class HealthLogServiceImpl implements HealthLogService {

    private final HealthLogRepository healthLogRepository;

    public HealthLogServiceImpl(HealthLogRepository healthLogRepository) {
        this.healthLogRepository = healthLogRepository;
    }

    @Override
    public List<HealthLogDTO> getAllHealthLogs() {
        return healthLogRepository.findAll().stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }

    @Override
    public HealthLogDTO getHealthLogById(Long id) {
        return healthLogRepository.findById(id)
                .map(this::convertToDto)
                .orElse(null);
    }

    @Override
    public HealthLogDTO createHealthLog(HealthLogDTO healthLogDTO) {
        HealthLog healthLog = convertToEntity(healthLogDTO);
        healthLog.setRiskLevel(getRiskLevel(healthLog.getSleepHours(), healthLog.getSteps(), healthLog.getMoodScore()));
        healthLog = healthLogRepository.save(healthLog);
        return convertToDto(healthLog);
    }

    @Override
    public HealthLogDTO updateHealthLog(Long id, HealthLogDTO healthLogDTO) {
        return healthLogRepository.findById(id).map(existingLog -> {
            BeanUtils.copyProperties(healthLogDTO, existingLog, "id");
            existingLog.setRiskLevel(getRiskLevel(existingLog.getSleepHours(), existingLog.getSteps(), existingLog.getMoodScore()));
            return convertToDto(healthLogRepository.save(existingLog));
        }).orElse(null);
    }

    @Override
    public void deleteHealthLog(Long id) {
        healthLogRepository.deleteById(id);
    }

    @Override
    public String getRiskLevel(Double sleepHours, Integer steps, Integer moodScore) {
        // 層次化決策樹邏輯 (模擬 C4.5 運作)
        // 第一層：睡眠時數 (核心特徵)
        if (sleepHours < 6.0) {
            // 第二層：步數
            if (steps < 4000) {
                // 第三層：心情分數
                return (moodScore < 5) ? "高" : "中";
            } else {
                return "中";
            }
        } else if (sleepHours >= 6.0 && sleepHours <= 8.0) {
            if (steps >= 7000) {
                return (moodScore >= 6) ? "低" : "中";
            } else {
                return "中";
            }
        } else { // sleepHours > 8.0
            if (steps >= 5000) {
                return (moodScore >= 6) ? "低" : "中";
            } else {
                return "低"; // 睡眠充足且步數尚可，即便心情一般也判定為低風險
            }
        }
    }

    @Override
    public List<HealthLogDTO> getHealthLogsByDateRange(LocalDate startDate, LocalDate endDate) {
        return healthLogRepository.findByLogDateBetween(startDate, endDate).stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }

    private HealthLogDTO convertToDto(HealthLog healthLog) {
        HealthLogDTO healthLogDTO = new HealthLogDTO();
        BeanUtils.copyProperties(healthLog, healthLogDTO);
        return healthLogDTO;
    }

    private HealthLog convertToEntity(HealthLogDTO healthLogDTO) {
        HealthLog healthLog = new HealthLog();
        BeanUtils.copyProperties(healthLogDTO, healthLog);
        return healthLog;
    }
}
