# Import the CSV
$guests = Import-Csv -Path "C:\Path\To\guests.csv"

# Loop through each entry and send invitation
foreach ($guest in $guests) {
    try {
        New-MgInvitation -InvitedUserEmailAddress $guest.Email `
                         -InvitedUserDisplayName $guest.DisplayName `
                         -SendInvitationMessage $true `
                         -InviteRedirectUrl "https://myapps.microsoft.com"
        Write-Host "Invitation sent to $($guest.Email)"
    } catch {
        Write-Host "Failed to invite $($guest.Email): $_"
    }
}