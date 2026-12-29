\# Problem Statement 2 - Bash Scripting



This project implements two selected objectives from the DevOps Engineer Trainee assignment using Bash scripting.



\## Selected Objectives



1\. Objective 3: Log File Analyzer

2\. Objective 4: Application Health Checker



\---



\## Objective 3: Log File Analyzer



\### Description



The Log File Analyzer is a Bash script that analyzes Nginx web server access logs and generates a summarized report.



\### Script



`log\_analyzer.sh`



\### Features



\- Counts total HTTP requests.

\- Identifies the number of 404 errors.

\- Displays HTTP status-code statistics.

\- Identifies the top 5 requested pages.

\- Identifies the top 5 IP addresses with the most requests.



\### Sample Log File



`sample\_access.log`



\### Execution



Run from the project root directory:



```bash

bash problem-2/log\_analyzer.sh

```



To analyze another log file:



```bash

bash problem-2/log\_analyzer.sh /path/to/access.log

```



\### Test Results



The script was tested using 10 sample Nginx access log entries.



| Metric | Result |

|---|---:|

| Total requests | 10 |

| HTTP 200 responses | 6 |

| HTTP 404 errors | 3 |

| HTTP 500 errors | 1 |

| Most requested pages | /index.html and /missing.html |

| Top requesting IP | 192.168.1.10 |



\*\*Result:\*\* Log analysis completed successfully.



\---



\## Objective 4: Application Health Checker



\### Description



The Application Health Checker is a Bash script that monitors application availability using HTTP requests and response status codes.



\### Script



`app\_health\_checker.sh`



\### Features



\- Checks application availability.

\- Verifies HTTP response status codes.

\- Measures application response time.

\- Identifies application status as UP or DOWN.

\- Displays an alert when the application is unavailable.

\- Records health-check results in a log file.



\### Execution



Run from the project root directory:



```bash

bash problem-2/app\_health\_checker.sh

```



To check a different application URL:



```bash

bash problem-2/app\_health\_checker.sh https://example.com

```



\### Test 1: Application UP



The Wisecow application was tested through its HTTPS endpoint.



URL: `https://localhost:8443`



Result:



\- HTTP Status: 200

\- Application Status: UP

\- Response Time: Successfully measured.



\### Test 2: Application DOWN



An unavailable local port was used for testing.



URL: `https://localhost:9444`



Result:



\- HTTP Status: 000

\- Application Status: DOWN

\- Alert: Application health check failed!



\*\*Result:\*\* The script successfully detected both available and unavailable application states.



\---



\## Tools and Technologies Used



\- Bash Shell

\- Git Bash

\- curl

\- awk

\- sed

\- sort

\- uniq

\- Nginx access log format



\## Project Structure



```text

problem-2/

│

├── log\_analyzer.sh

├── sample\_access.log

├── app\_health\_checker.sh

├── health\_check.log

└── README.md

```



\## Conclusion



Both selected objectives were implemented and tested successfully using Bash scripting.



The Log File Analyzer generates useful statistics from web server access logs.



The Application Health Checker monitors application availability, validates HTTP status codes, measures response time and generates alerts when the application is unavailable.

