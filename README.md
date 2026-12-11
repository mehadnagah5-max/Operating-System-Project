# Operating-System-Project
# CPU Scheduling Simulator

## Project Overview
A Bash-based CPU Scheduling Simulator that implements **Non-Preemptive Priority Scheduling** with **Shortest Job First (SJF)** as a tie-breaker.

The program accepts process information from the user, simulates CPU execution, handles idle periods, calculates scheduling metrics, and displays the results.

## Scheduling Algorithm

The simulator follows these rules:

1. The process with the smallest priority number is selected first.
2. If two or more processes have the same priority, the process with the shortest Burst Time is selected.
3. If Priority and Burst Time are equal, the process with the earliest Arrival Time is selected.
4. If all previous values are equal, the process entered first is selected.
5. Scheduling is non-preemptive: once a process starts, it runs until completion.
6. If no process is ready, the CPU remains IDLE until the next process arrives.

**Note:** Negative priority values are allowed. A smaller value represents a higher priority.

## Project Structure

```text
Operating-System-Project/
│
├── input.sh
├── process_manager.sh
├── priority.sh
├── sjf.sh
├── simulation.sh
├── calculations.sh
├── output.sh
├── main.sh
├── README.md
└── test_run.sh
```

### File Responsibilities

- **input.sh:** Collects and validates process information.
- **process_manager.sh:** Manages process states and ready processes.
- **priority.sh:** Selects processes based on priority.
- **sjf.sh:** Handles Shortest Job First tie-breaking.
- **simulation.sh:** Runs the CPU scheduling simulation.
- **calculations.sh:** Calculates CT, TAT, WT, and averages.
- **output.sh:** Displays the scheduling results and Gantt Chart.
- **main.sh:** Integrates all modules and runs the complete program.
- **test_run.sh:** Runs project test scenarios.
## Input Information

For each process, the user enters:

- Process ID (PID)
- Arrival Time (AT)
- Burst Time (BT)
- Priority

## Input Validation

The program validates user input:

- Number of processes must be a positive integer.
- Process IDs must be unique and non-empty.
- Arrival Time must be a non-negative integer.
- Burst Time must be a positive integer.
- Priority must be an integer and can be negative, zero, or positive.

## Scheduling Metrics

The simulator calculates:

- **Completion Time (CT):** The time at which a process finishes execution.
- **Turnaround Time (TAT):** Completion Time minus Arrival Time.
- **Waiting Time (WT):** Turnaround Time minus Burst Time.
- **Average Turnaround Time:** Average of all processes' TAT.
- **Average Waiting Time:** Average of all processes' WT.

## How to Run

1. Clone or download the project.
2. Open a terminal in the project directory.
3. Run:

```bash
bash main.sh
```

4. Enter the required process information.
5. View the scheduling timeline and calculated results.

## Output

The program displays:

- Served Processes
- Gantt Chart
- CPU Idle Periods
- Process Results (CT, TAT, WT)
- Average Turnaround Time
- Average Waiting Time

## Testing

The project was tested with different scenarios, including:

- Single process execution.
- Different priority values.
- Negative priority values.
- SJF tie-breaking.
- Processes with different arrival times.
- CPU idle periods.
- Non-preemptive scheduling behavior.
- Invalid input handling.
- Bash syntax validation.

## Technologies Used

- Bash Shell Scripting
- Linux / Ubuntu
- Git & GitHub
