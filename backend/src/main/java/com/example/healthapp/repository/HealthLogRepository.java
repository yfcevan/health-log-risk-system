
package com.example.healthapp.repository;

import com.example.healthapp.model.HealthLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface HealthLogRepository extends JpaRepository<HealthLog, Long> {
    List<HealthLog> findByLogDateBetween(LocalDate startDate, LocalDate endDate);
}
