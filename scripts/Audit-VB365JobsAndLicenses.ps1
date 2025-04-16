<#
.SYNOPSIS
    Audits Veeam Backup for Microsoft 365 job status, protected user license count, and object storage consumption.
#>
Import-Module Veeam.Archiver.PowerShell
Get-VBOJob | Select-Object Name, IsEnabled, LastStatus, LastRun, NextRun | Format-Table -AutoSize
$lic = Get-VBOLicense
Write-Host "Licensed Users: $($lic.UsedNumber) / $($lic.TotalNumber) | Status: $($lic.Status)" -ForegroundColor Cyan
Get-VBORepository | Select-Object Name, RetentionPeriod, EnableObjectStorageEncryption | Format-Table -AutoSize
