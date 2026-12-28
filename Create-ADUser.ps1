Import-Module ActiveDirectory

New-ADUser -Name "Kamil Wisniewski" `
           -SamAccountName "k.wisniewski" `
           -UserPrincipalName "k.wisniewski@krysiuk.local" `
           -AccountPassword (ConvertTo-SecureString "User2026!" -AsPlainText -Force) `
           -Enabled $true

Add-ADGroupMember -Identity "GRP_IT_Support" -Members "k.wisniewski"

Get-ADUser -Identity "k.wisniewski" -Properties MemberOf | Select-Object Name, SamAccountName, Enabled, MemberOf
