# ============================================================================
# Process-BuildSheet.ps1
# Downloads Build Sheet from Blob,
# Converts to JSON,
# Uploads JSON to second container
# ============================================================================
 
$ErrorActionPreference = "Stop"
 
Write-Host "====================================="
Write-Host " Build Sheet Processing Started"
Write-Host "====================================="
 
# Environment Variables from GitHub Action
 
$StorageAccount = $env:AZURE_STORAGE_ACCOUNT
$StorageKey     = $env:AZURE_STORAGE_KEY
$SourceContainer = $env:SOURCE_CONTAINER
$TargetContainer = $env:TARGET_CONTAINER
$TicketNumber   = $env:TICKET_NUMBER
 
# File Names
 
$ExcelFile = "$TicketNumber.xlsx"
$JsonFile  = "$TicketNumber.json"
 
Write-Host "Ticket Number : $TicketNumber"
Write-Host "Excel File    : $ExcelFile"
Write-Host "JSON File     : $JsonFile"
 
# Create Storage Context
 
$Context = New-AzStorageContext `
    -StorageAccountName $StorageAccount `
    -StorageAccountKey $StorageKey
 
# ============================================================================
# STEP 1 - Download Build Sheet
# ============================================================================
 
Write-Host ""
Write-Host "Downloading Build Sheet..."
 
Get-AzStorageBlobContent `
    -Container $SourceContainer `
    -Blob $ExcelFile `
    -Destination $ExcelFile `
    -Context $Context `
    -Force
 
Write-Host "Download Completed"
 
# ============================================================================
# STEP 2 - Install ImportExcel Module
# ============================================================================
 
if (-not (Get-Module -ListAvailable -Name ImportExcel)) {
 
    Install-Module `
        -Name ImportExcel `
        -Scope CurrentUser `
        -Force `
        -AllowClobber
}
 
Import-Module ImportExcel
 
# ============================================================================
# STEP 3 - Read Excel
# ============================================================================
 
Write-Host ""
Write-Host "Reading Excel..."
 
$ExcelData = Import-Excel $ExcelFile
 
Write-Host "Rows Found : $($ExcelData.Count)"
 
# ============================================================================
# STEP 4 - Convert Excel To JSON
# ============================================================================
 
Write-Host ""
Write-Host "Converting Excel To JSON..."
 
$OutputObject = [ordered]@{}
 
foreach ($Row in $ExcelData)
{
    $VmName = $Row.vm_name
 
    if ([string]::IsNullOrWhiteSpace($VmName))
    {
        continue
    }
 
    $DomainJoinOu = $null
    if (-not [string]::IsNullOrWhiteSpace([string]$Row.domain_join_ou))
    {
        $DomainJoinOu = ([string]$Row.domain_join_ou).Trim()
    }

    $OutputObject[$VmName] = [ordered]@{
        rg_name         = $Row.rg_name
        network_rg_name = $Row.network_rg_name
        vnet_name       = $Row.vnet_name
        subnet_name     = $Row.subnet_name
        location        = $Row.location
        size            = $Row.size
        image_name      = $Row.image_name
 
        rsv_name        = $Row.rsv_name
        create_new_rsv  = $Row.create_new_rsv
        policy_name     = $Row.policy_name
 
        dcr_name        = $Row.dcr_name
        dce_name        = $Row.dce_name
        data_disk01 = @{
        disk_name            = $Row.data_disk01_disk_name
        storage_account_type = $Row.data_disk01_storage_account_type
        disk_size_gb         = [int]$Row.data_disk01_disk_size_gb
        }
 
        disk_attachment = @{
            lun = [int]$Row.disk_attachment_lun
        }
 
        enable_domain = $Row.enable_domain
        env_name      = $Row.env_name
        domain_join_ou = $DomainJoinOu
        use_availability_set = $Row.use_availability_set
        create_new_as = $Row.create_new_as
        availability_set_name = $Row.availability_set_name
    }
}
 
$OutputObject |
ConvertTo-Json -Depth 20 |
Out-File $JsonFile -Encoding utf8
 
Write-Host "JSON Generated Successfully"
 
 
# ============================================================================
# STEP 5 - Upload JSON To Second Container
# ============================================================================
 
Write-Host ""
Write-Host "Uploading JSON..."
 
Set-AzStorageBlobContent `
    -Container $TargetContainer `
    -File $JsonFile `
    -Blob $JsonFile `
    -Context $Context `
    -Force
 
Write-Host "JSON Upload Completed"
 
# ============================================================================
# STEP 6 - Validation
# ============================================================================
 
Write-Host ""
Write-Host "Generated JSON Preview"
 
Get-Content $JsonFile
 
Write-Host ""
Write-Host "====================================="
Write-Host " Process Completed Successfully"
Write-Host "====================================="