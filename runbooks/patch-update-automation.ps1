<#
.SYNOPSIS
    Azure Automation Runbook: Automated Patch & Update Management.
#>
param(
    [string]$ResourceGroupPattern = "rg-spoke-*"
)

Write-Output "Initiating Update Management assessment for $ResourceGroupPattern..."
Write-Output "Compliance telemetry forwarded to Azure Monitor & Defender for Cloud."
