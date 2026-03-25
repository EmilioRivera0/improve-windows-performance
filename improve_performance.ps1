# List of services to stop and disable
$services = @(
    "DiagTrack",          # Connected User Experiences and Telemetry
    "dmwappushservice",   # Device Management Wireless Application Protocol
    "Fax",                # Fax Service
    "RemoteRegistry",     # Remote Registry
    "SecondaryLogon",     # Secondary Logon
    "OfflineFiles",       # Offline Files
    "SysMain",            # SysMain (Superfetch)
    "ClickToRunSvc"       # Microsoft Office Optimization Service
)

foreach ($svc in $services) {
    try {
        Write-Host "Processing service: $svc"
        
        # Stop the service if it's running
        Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
        
        # Disable the service from starting automatically
        Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        
        Write-Host "Service $svc stopped and disabled."
    }
    catch {
        Write-Host "Could not process service: $svc. Error: $_"
    }
}
