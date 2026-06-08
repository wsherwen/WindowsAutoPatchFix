Param(
[Parameter(Mandatory=$true)]
[ValidateSet("Install", "Uninstall")]
[String[]]
$Mode
)

# Author: Warren Sherwen
# Verison: 1.0
# Name: Windows Autopatch Fix (Reset's regkeys where RMM tools leave behind the management flags preventing Windows from managing its own updates)

# LogWrite Function.
Function LogWrite{
	Param ([string]$logstring)
	Add-content $Logfile -value $logstring
	write-output $logstring
}

function Get-TimeStamp {
	return "[{0:dd/MM/yy} {0:HH:mm:ss}]" -f (Get-Date)
}

# Defines the log file location.
$Logfile = "$env:windir\Temp\Logs\LWindowsUpdateFix.log"
if (!(Test-Path "$env:windir\Temp\Logs\"))
	{
		mkdir $env:windir\Temp\Logs
		LogWrite "$(Get-TimeStamp): Windows Autopatch Fix script has started."
		LogWrite "$(Get-TimeStamp): Log directory created."
	}else
	{
		LogWrite "$(Get-TimeStamp): Windows Autopatch Fix script has started."
		LogWrite "$(Get-TimeStamp): Log directory exists."
	}

If ($Mode -eq "Install") {
    LogWrite "$(Get-TimeStamp): Install Mode Requested."
    LogWrite "$(Get-TimeStamp): Checking if DoNotConnectToWindowsUpdateInternetLocations exists, then removing if it exists."
    if((Get-ItemProperty HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate).PSObject.Properties.Name -contains 'DoNotConnectToWindowsUpdateInternetLocations') {
        LogWrite "$(Get-TimeStamp): Regkey value was found, now deleting."
        Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" -Name "DoNotConnectToWindowsUpdateInternetLocations"
       	LogWrite "$(Get-TimeStamp): Regkey value deleted."
    } else {
        LogWrite "$(Get-TimeStamp): Regkey was not found."
    }

    LogWrite "$(Get-TimeStamp): Checking if DisableWindowsUpdateAccess exists, then removing if it exists."
    if((Get-ItemProperty HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate).PSObject.Properties.Name -contains 'DisableWindowsUpdateAccess') {
        LogWrite "$(Get-TimeStamp): Regkey value was found, now deleting."
        Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" -Name "DisableWindowsUpdateAccess"
       	LogWrite "$(Get-TimeStamp): Regkey value deleted."
    } else {
        LogWrite "$(Get-TimeStamp): Regkey was not found."
    }

    LogWrite "$(Get-TimeStamp): Checking if NoAutoUpdate exists, then removing if it exists."
    if((Get-ItemProperty HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate).PSObject.Properties.Name -contains 'NoAutoUpdate') {
        LogWrite "$(Get-TimeStamp): Regkey value was found, now deleting."
        Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" -Name "NoAutoUpdate"
       	LogWrite "$(Get-TimeStamp): Regkey value deleted."
    } else {
        LogWrite "$(Get-TimeStamp): Regkey was not found."
    }

}

If ($Mode -eq "Uninstall") {
    LogWrite "$(Get-TimeStamp): Script does not offer a uninstall option, it resets the registry configuration for Windows Updates to it's default setting."
}