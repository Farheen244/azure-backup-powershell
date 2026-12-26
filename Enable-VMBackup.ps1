# Personal learning project - enable Azure VM backup
param([string]$ResourceGroup,[string]$VaultName,[string]$VMName,[string]$PolicyName)
$vault = Get-AzRecoveryServicesVault -ResourceGroupName $ResourceGroup -Name $VaultName
Set-AzRecoveryServicesVaultContext -Vault $vault
$policy = Get-AzRecoveryServicesBackupProtectionPolicy -Name $PolicyName
Enable-AzRecoveryServicesBackupProtection -ResourceGroupName $ResourceGroup -Name $VMName -Policy $policy
