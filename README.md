Windows Server 2022 Active Directory Home Lab

A hands-on enterprise IT infrastructure lab built in Oracle VirtualBox to practice core Windows Server administration, identity management, Group Policy enforcement, and L1/L2 Desktop Support troubleshooting.

Lab Architecture

• Domain Controller (DC01): Windows Server 2022 Standard (Desktop Experience) running Active Directory Domain Services (AD DS) and DNS Server (krysiuk.local).
• Client Workstation (CLIENT01): Windows 10 Pro joined to the krysiuk.local domain.
• Networking: Isolated internal network (intnet) with static IPv4 addressing (192.168.10.10 / 192.168.10.20) and local DNS resolution.

Key Tasks Completed

• Installed and configured AD DS and DNS roles on Windows Server 2022 and promoted DC01 to a Domain Controller.
• Designed a structured Active Directory hierarchy using Organizational Units (IT, HR, Sales).
• Provisioned domain user accounts (j.kowalski, a.nowak) and configured role-based access via Security Groups (GRP_IT_Support).
• Joined CLIENT01 to the krysiuk.local domain and verified domain authentication (whoami, hostname).
• Created, linked, and enforced a Group Policy Object (GPO_Block_Control_Panel) restricting Control Panel access for the IT Organizational Unit, verified via gpupdate /force.
- Automated Active Directory user provisioning and security group assignment using PowerShell (`Create-ADUser.ps1`).


Screenshots
![Server Manager Roles](01_server_menager_roles.png)
![Active Directory Users and Computers](02_add_users_computers.png)
![Client Domain Join](03_client_domain_join.png)
![GPO Restriction](04_gpo_restriction.png)
![PowerShell AD User Creation](05_powershel_ad_user.png)
