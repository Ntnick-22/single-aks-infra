locals {
  # Build a consistent name prefix: "myapp-dev"
  name_prefix = "${var.project}-${var.environment}"

  # Full resource names built from the prefix
  vm_name  = "${local.name_prefix}-vm"
  rg_name  = "${local.name_prefix}-rg"
  nic_name = "${local.name_prefix}-nic"

  # lookup() picks the VM size for the current environment.
  # 3rd argument is the fallback if the key is not found.
  vm_size = lookup(var.vm_sizes, var.environment, "Standard_B1s")

  # Base tags every resource gets
  base_tags = {
    environment = var.environment
    project     = var.project
    managed_by  = "Terraform"
  }

  # merge() combines base_tags + any extra tags the caller passes in.
  # If the same key exists in both, tags_extra wins (rightmost wins in merge).
  all_tags = merge(local.base_tags, var.tags_extra)
}
