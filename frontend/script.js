
const API_BASE_URL = 'http://localhost:8080/health-logs';

const healthLogForm = document.getElementById('healthLogForm');
const logDateInput = document.getElementById('logDate');
const sleepHoursInput = document.getElementById('sleepHours');
const stepsInput = document.getElementById('steps');
const moodScoreInput = document.getElementById('moodScore');
const submitBtn = document.getElementById('submitBtn');
const loadingIndicator = document.getElementById('loadingIndicator');
const formMessage = document.getElementById('formMessage');
const currentRiskLevelSpan = document.getElementById('currentRiskLevel');
const healthLogsTableBody = document.querySelector('#healthLogsTable tbody');
const startDateInput = document.getElementById('startDate');
const endDateInput = document.getElementById('endDate');
const filterBtn = document.getElementById('filterBtn');
const historyLoadingIndicator = document.getElementById('historyLoadingIndicator');
const historyMessage = document.getElementById('historyMessage');

let healthChart;

// Set today's date as default for logDate and endDate
const today = new Date();
const yyyy = today.getFullYear();
const mm = String(today.getMonth() + 1).padStart(2, '0'); // Months start at 0!
const dd = String(today.getDate()).padStart(2, '0');
const formattedToday = `${yyyy}-${mm}-${dd}`;
logDateInput.value = formattedToday;
endDateInput.value = formattedToday;

// Function to show loading indicator
function showLoading(indicator) {
    indicator.style.display = 'block';
}

// Function to hide loading indicator
function hideLoading(indicator) {
    indicator.style.display = 'none';
}

// Function to display messages
function displayMessage(element, message, type) {
    element.textContent = message;
    element.className = `message ${type}`;
    element.style.display = 'block';
}

// Function to clear messages
function clearMessage(element) {
    element.textContent = '';
    element.className = 'message';
    element.style.display = 'none';
}

// Fetch all health logs and display them
async function fetchAndDisplayHealthLogs(startDate = null, endDate = null) {
    showLoading(historyLoadingIndicator);
    clearMessage(historyMessage);
    healthLogsTableBody.innerHTML = ''; // Clear existing logs

    let url = API_BASE_URL;
    if (startDate && endDate) {
        url = `${API_BASE_URL}/range?startDate=${startDate}&endDate=${endDate}`;
    }

    try {
        const response = await fetch(url);
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        const logs = await response.json();
        
        if (logs.length === 0) {
            displayMessage(historyMessage, '沒有找到健康日誌。', 'info');
        }

        logs.forEach(log => {
            const row = healthLogsTableBody.insertRow();
            row.dataset.id = log.id; // Store ID for edit/delete
            row.innerHTML = `
                <td>${log.logDate}</td>
                <td>${log.sleepHours}</td>
                <td>${log.steps}</td>
                <td>${log.moodScore}</td>
                <td><span class="risk-badge ${log.riskLevel}">${log.riskLevel}</span></td>
                <td class="action-buttons">
                    <button class="edit-btn" data-id="${log.id}">編輯</button>
                    <button class="delete-btn" data-id="${log.id}">刪除</button>
                </td>
            `;
        });
        updateChart(logs);
    } catch (error) {
        console.error('Error fetching health logs:', error);
        displayMessage(historyMessage, `載入健康日誌失敗: ${error.message}`, 'error');
    } finally {
        hideLoading(historyLoadingIndicator);
    }
}

// Update Chart.js with health data
function updateChart(logs) {
    const ctx = document.getElementById('healthChart').getContext('2d');
    const sortedLogs = logs.sort((a, b) => new Date(a.logDate) - new Date(b.logDate));

    const labels = sortedLogs.map(log => log.logDate);
    const sleepData = sortedLogs.map(log => log.sleepHours);
    const stepsData = sortedLogs.map(log => log.steps);
    const moodData = sortedLogs.map(log => log.moodScore);

    if (healthChart) {
        healthChart.destroy(); // Destroy existing chart before creating a new one
    }

    healthChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: labels,
            datasets: [
                {
                    label: '睡眠時數 (小時)',
                    data: sleepData,
                    borderColor: '#3498db',
                    backgroundColor: 'rgba(52, 152, 219, 0.2)',
                    fill: false,
                    tension: 0.1
                },
                {
                    label: '步數',
                    data: stepsData,
                    borderColor: '#2ecc71',
                    backgroundColor: 'rgba(46, 204, 113, 0.2)',
                    fill: false,
                    tension: 0.1
                },
                {
                    label: '心情分數 (1-10)',
                    data: moodData,
                    borderColor: '#f39c12',
                    backgroundColor: 'rgba(243, 156, 18, 0.2)',
                    fill: false,
                    tension: 0.1
                }
            ]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { position: 'top' },
                title: { display: true, text: '過去健康趨勢折線圖' }
            },
            scales: {
                x: {
                    title: { display: true, text: '日期' }
                },
                y: {
                    beginAtZero: true,
                    title: { display: true, text: '數值' }
                }
            }
        }
    });
}

// Handle form submission for new health log
healthLogForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    showLoading(loadingIndicator);
    submitBtn.disabled = true;
    clearMessage(formMessage);

    const healthLogData = {
        logDate: logDateInput.value,
        sleepHours: parseFloat(sleepHoursInput.value),
        steps: parseInt(stepsInput.value),
        moodScore: parseInt(moodScoreInput.value)
    };

    try {
        const response = await fetch(API_BASE_URL, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(healthLogData)
        });

        if (!response.ok) {
            const errorData = await response.json();
            throw new Error(errorData.message || `HTTP error! status: ${response.status}`);
        }

        const newLog = await response.json();
        displayMessage(formMessage, '健康日誌新增成功！', 'success');
        healthLogForm.reset();
        logDateInput.value = formattedToday; // Reset date to today
        fetchAndDisplayHealthLogs(); // Refresh logs
        updateCurrentRiskLevel(); // Update current risk level

    } catch (error) {
        console.error('Error adding health log:', error);
        displayMessage(formMessage, `新增日誌失敗: ${error.message}`, 'error');
    } finally {
        hideLoading(loadingIndicator);
        submitBtn.disabled = false;
    }
});

// Update current risk level display
async function updateCurrentRiskLevel() {
    const sleepHours = parseFloat(sleepHoursInput.value);
    const steps = parseInt(stepsInput.value);
    const moodScore = parseInt(moodScoreInput.value);

    if (isNaN(sleepHours) || isNaN(steps) || isNaN(moodScore)) {
        currentRiskLevelSpan.textContent = 'N/A';
        currentRiskLevelSpan.className = 'risk-badge';
        return;
    }

    try {
        const response = await fetch(`${API_BASE_URL}/risk?sleepHours=${sleepHours}&steps=${steps}&moodScore=${moodScore}`);
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        const riskLevel = await response.text();
        currentRiskLevelSpan.textContent = riskLevel;
        currentRiskLevelSpan.className = `risk-badge ${riskLevel}`;
    } catch (error) {
        console.error('Error fetching risk level:', error);
        currentRiskLevelSpan.textContent = '錯誤';
        currentRiskLevelSpan.className = 'risk-badge error';
    }
}

// Event listeners for input changes to update risk level dynamically
sleepHoursInput.addEventListener('input', updateCurrentRiskLevel);
stepsInput.addEventListener('input', updateCurrentRiskLevel);
moodScoreInput.addEventListener('input', updateCurrentRiskLevel);

// Handle filter button click
filterBtn.addEventListener('click', () => {
    fetchAndDisplayHealthLogs(startDateInput.value, endDateInput.value);
});

// Handle edit and delete buttons
healthLogsTableBody.addEventListener('click', async (e) => {
    if (e.target.classList.contains('delete-btn')) {
        const id = e.target.dataset.id;
        if (confirm('確定要刪除這筆日誌嗎？')) {
            try {
                const response = await fetch(`${API_BASE_URL}/${id}`, {
                    method: 'DELETE'
                });
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                displayMessage(historyMessage, '日誌刪除成功！', 'success');
                fetchAndDisplayHealthLogs();
            } catch (error) {
                console.error('Error deleting health log:', error);
                displayMessage(historyMessage, `刪除日誌失敗: ${error.message}`, 'error');
            }
        }
    } else if (e.target.classList.contains('edit-btn')) {
        const id = e.target.dataset.id;
        // In a real application, this would open a modal or navigate to an edit page
        // For simplicity, we'll just log the ID and suggest manual editing for now.
        alert(`編輯功能尚未實作。請手動修改 ID 為 ${id} 的日誌。`);
        console.log(`Edit button clicked for ID: ${id}`);
    }
});

// Initial load
document.addEventListener('DOMContentLoaded', () => {
    fetchAndDisplayHealthLogs();
    updateCurrentRiskLevel(); // Initial risk level calculation
});
