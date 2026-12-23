
Add-Type -AssemblyName System.Windows.Forms

$dialog = New-Object System.Windows.Forms.FolderBrowserDialog
$dialog.Description = "Select a directory to scan for Git repositories"
$dialog.ShowNewFolderButton = $false

try {
    $result = $dialog.ShowDialog()

    if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
        Write-Output $dialog.SelectedPath
    } else {
        exit 1
    }
} finally {
    $dialog.Dispose()
}
