<#
.SYNOPSIS
    Azure Automation Runbook: VM Start/Stop Scheduling for Non-Prod Subscriptions.
#>
param(
    [string]$Environment = "Non-Prod",
    [ValidateSet("Start", "Stop")]
    [string]$Action = "Stop",
    [switch]$WhatIf
)

Write-Output "Executing VM $Action schedule for Environment=$Environment (WhatIf=$WhatIf)"
# Connect-AzAccount -Identity
# Get-AzVM | Where-Object { $_.Tags["Environment"] -eq $Environment }
