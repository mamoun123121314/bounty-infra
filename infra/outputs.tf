output "vultr_firewall_group_id" {
  value       = vultr_firewall_group.scan_vm.id
  description = "Vultr firewall group ID (no ingress rules) for per-scan VM attachment"
}

output "reserved_ip_id" {
  value       = one(vultr_reserved_ip.scan_vm[*].id)
  description = "Reserved IP resource ID, for the create API's reserved_ipv4 field. Null when reserved_ip_enabled is false. Reserved-IP registration reads this with a for-loop rather than [0], so no single-item scalar coercion is needed."
}

output "reserved_ip_address" {
  value       = one(vultr_reserved_ip.scan_vm[*].subnet)
  description = "The reserved IP's actual address, for program registration. Null when reserved_ip_enabled is false."
}

output "reserved_ip_id_json" {
  description = "Reserved IP resource IDs as a JSON array (empty when reserved_ip_enabled is false), so callers can iterate without scalar-coercing a single-item list."
  value       = jsonencode(vultr_reserved_ip.scan_vm[*].id)
}

output "vultr_region" {
  value       = var.vultr_region
  description = "Vultr region used for the reserved IP and (by run-scan.yml) per-scan VMs -- single source of truth, not duplicated as a workflow literal"
}

# probe5
output "vultr_plan" {
  value       = var.vultr_plan
  description = "Vultr instance plan used by run-scan.yml for per-scan VMs"
}