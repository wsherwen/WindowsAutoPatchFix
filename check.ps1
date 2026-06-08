$updatekeys = @(
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"; Name = "DoNotConnectToWindowsUpdateInternetLocations" },
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"; Name = "DisableWindowsUpdateAccess" },
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"; Name = "NoAutoUpdate" }
)

$found = $false

foreach ($keys in $updatekeys) {
    if (Get-ItemProperty -Path $keys.Path -Name $keys.Name -ErrorAction SilentlyContinue) {
        $found = $true
        break
    }
}

if ($found) {
    exit 0  
} else {
    exit 1
}
