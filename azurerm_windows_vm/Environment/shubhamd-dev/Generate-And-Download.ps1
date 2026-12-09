#Requires -Version 7.0
 
# Read environment variables supplied by GitHub Actions.
$ticketNumber = $env:TICKET_NUMBER
$storageAccount = $env:AZURE_STORAGE_ACCOUNT
$containerName  = $env:AZURE_CONTAINER_NAME
$azureStoragekey = $env:AZURE_STORAGE_KEY
 
foreach ($name in @(
    'TICKET_NUMBER',
    'AZURE_STORAGE_ACCOUNT',
    'AZURE_CONTAINER_NAME',
    'AZURE_STORAGE_KEY'
)) {
    if ([string]::IsNullOrWhiteSpace(
        [Environment]::GetEnvironmentVariable($name)
    )) {
        throw "Required environment variable '$name' is missing."
    }
}
 
$ticketNumber = $ticketNumber.Trim()
 
# Ensure the ticket number is safe to use as a filename.
if ($ticketNumber -notmatch '^[A-Za-z0-9][A-Za-z0-9_-]{0,127}$') {
    throw 'ticketnumber must contain only letters, numbers, hyphens or underscores, and be at most 128 characters.'
}
 
$fileName = "$ticketNumber.json"
$filePath = Join-Path -Path $pwd.Path -ChildPath "$fileName"
 
#Set Storage Account context
$context = New-AzStorageContext -StorageAccountName $StorageAccount -StorageAccountKey $azureStoragekey
 
# 3. Upload to Azure Storage (Uses the session context established by Azure Login)
Write-Host "Downloading to Azure Storage Account: $StorageAccount..."
 
 
# Upload blob with correct content type header
Get-AzStorageBlobContent -Container $ContainerName `
                         -Blob $fileName `
                         -Destination $filePath `
                         -Context $context `
                         -Force
 
Write-Host "Successfully Downloaded FileName to Azure Container: ContainerName!"
 
# Validate that the downloaded content is valid JSON.
            $payload = Get-Content -LiteralPath $filePath -Raw |
              ConvertFrom-Json -AsHashtable
 
            if ($payload -isnot [System.Collections.IDictionary]) {
              throw "Expected a JSON object."
            }
 
Write-Host "JSON payload downloaded and validated."