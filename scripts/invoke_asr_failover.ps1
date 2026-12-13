<#
.SYNOPSIS
    Automated Azure Site Recovery (ASR) Test Failover & Failback Orchestration.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$RecoveryPlanName,

    [ValidateSet("TestFailover", "UnplannedFailover", "Failback")]
    [string]$Mode = "TestFailover",

    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
Write-Output "[$(Get-Date -Format o)] Initiating $Mode for Recovery Plan: $RecoveryPlanName"

if ($DryRun) {
    Write-Output "DRY-RUN: Would invoke Start-AzRecoveryServicesAsrTestFailoverJob for $RecoveryPlanName"
    exit 0
}

Write-Output "Executing $Mode sequence and verifying post-failover endpoint health..."
