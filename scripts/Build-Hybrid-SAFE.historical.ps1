<#
.SYNOPSIS
  Sanitized historical reference: Exchange 2019 CU15 lab installation automation.
.DESCRIPTION
  Archive of an iterative PowerShell 5.1 lab script, developed January 2026.
  Original environment-specific identifiers have been replaced with examples.
  The original lab is decommissioned. This file is NOT tested or supported.
  It is intentionally non-executable and is not a deployment guide.

  Historical objectives: preserve remote access, check RFC1918 IP, prefer local
  DNS, mount/copy Exchange ISO in KVM, prepare AD, install Mailbox role,
  configure accepted domains and MRS Proxy.
#>

# Deliberate safety guard. Do not remove for public archival use.
throw 'HISTORICAL ARCHIVE ONLY: This script is intentionally disabled. Do not execute.'

# The following section preserves representative original logic as COMMENTS.
# It has NOT been corrected or validated for use in any environment.
#
# $OrgName = 'ExampleOrganization'
# $OnPremDomain = 'corp.example.com'
# $CloudDomain = 'example.com'
# $TenantDomain = 'exampletenant.onmicrosoft.com'
# $ExpectedSchema = 17028  # Original assumption; must be independently checked
# $ExchangeISOPathCandidates = @(
#   'C:\Sources\ExchangeServer2019-x64-CU15.iso',
#   'C:\Sources\Exchange2019-CU15.iso'
# )
# $ExchangeLocalPath = 'C:\ExchangeSetup'
# $AllowNetworkConversion = $false
# $KeepExternalDnsSecondary = $true
#
# Historical deployment sequence (NOT executable):
#   1. Enable RDP firewall rules and save a network snapshot.
#   2. Require AD DS readiness and an RFC1918 address.
#   3. Reorder DNS to prefer 127.0.0.1, retaining existing resolvers.
#   4. Mount Exchange CU15 ISO and copy files to C:\ExchangeSetup.
#   5. Run Setup.exe /PrepareSchema and wait for a schema version.
#   6. Run Setup.exe /PrepareAD /OrganizationName:<example>.
#   7. Run Setup.exe /PrepareAllDomains.
#   8. Run Setup.exe /Mode:Install /Roles:Mailbox.
#   9. Configure accepted domains, address policy and MRS Proxy.
#
# Historical code excerpts (illustrative only):
#
# function Has-PrivateRFC1918 {
#   $ips = Get-NetIPAddress -AddressFamily IPv4
#   foreach ($ip in $ips) {
#     if ($ip.IPAddress -match '^10\.') { return $true }
#     if ($ip.IPAddress -match '^192\.168\.') { return $true }
#     if ($ip.IPAddress -match '^172\.(1[6-9]|2[0-9]|3[0-1])\.') { return $true }
#   }
#   return $false
# }
#
# function Ensure-DnsSelfPrefer {
#   # Original implementation called Set-DnsClientServerAddress.
#   # This can disrupt DNS/AD and must not be reused without design review.
# }
#
# function Resolve-ExchangeMedia {
#   # Original code mounted an ISO, identified a drive letter, and copied media.
#   # WARNING: original code used Remove-Item -Recurse -Force on setup folder.
#   # That destructive operation is deliberately NOT reproduced here.
# }
#
# function Wait-SchemaUpgrade {
#   # Original schema DN was constructed from Get-ADDomain.DistinguishedName.
#   # This can be wrong; use RootDSE.schemaNamingContext in a future rewrite.
# }
#
# Example original commands, shown as comments only:
# & $SetupExeToRun /PrepareSchema /IAcceptExchangeServerLicenseTerms_DiagnosticDataON
# & $SetupExeToRun /PrepareAD /OrganizationName:$OrgName /IAcceptExchangeServerLicenseTerms_DiagnosticDataON
# & $SetupExeToRun /PrepareAllDomains /IAcceptExchangeServerLicenseTerms_DiagnosticDataON
# & $SetupExeToRun /Mode:Install /Roles:Mailbox /IAcceptExchangeServerLicenseTerms_DiagnosticDataON
#
# Known concerns:
# - Original script required a DC and installed Exchange on the same machine.
# - Original network and DNS mutations were not safely reversible.
# - Original Setup.exe discovery and schema checks require correction.
# - Original post-configuration errors could be suppressed.
# - Original script claimed idempotency without complete state checks.
#
# See README.md for chronology, provenance, and limitations.
