# IaC Fundamentals — Terraform from first principles

Hands-on exercises I used to build a solid mental model of Terraform **before and after** applying it to real AWS
infrastructure in [aws-sre-platform](https://github.com/ManfredM10/aws-sre-platform) (Lab 1: importing an existing
VPC, subnets and security groups into Terraform with an S3 backend and state locking).

Every exercise runs locally with zero cloud cost (`hashicorp/local`, `hashicorp/random`, `terraform_data`).
Method: predict the plan **before** running it, break things on purpose, then map the lesson to real AWS resources.

## Exercises

| Folder | Topic | What I proved |
|---|---|---|
| `t1/` | Declarative vs imperative, idempotency, init → plan → apply → destroy | Applying twice gives `No changes`; `echo >>` twice duplicates. A `local_file` content change is `-/+` (forces replacement), not `~` |
| `t2/` | Plan symbols `+` `~` `-/+` `-` | `terraform_data.input` updates in place (same ID); `triggers_replace` and `random_pet.keepers` force replacement (new ID). Removing a block from code destroys the real object |
| `t3/` | State and drift | Deleting or editing a managed file by hand is detected on refresh; `plan -refresh-only` reports drift without proposing changes. State stores attributes in plain text → remote, encrypted, never in Git |
| `t4/` | Variables, locals, outputs, `for_each`, saved plans, unmanaged resources | Keys are identity (renaming a key = destroy + create → use `moved`). One variable can cascade into replacements. `apply tfplan` runs exactly the reviewed plan; a plan becomes **stale** if state changes. Files created by hand are invisible to `plan` |
| `t8/` | Modules | One module called by `dev` and `prod`; a change in the module reaches every caller → version modules and review plans |

## Key takeaways (mapped to AWS)

- **`~` vs `-/+` is decided per attribute by the provider**, not by the size of the change. A tag edit is `~`; a security group `description` or subnet `cidr_block` is `-/+` (new ID). Use `create_before_destroy` when other resources reference it.
- **A saved plan is an approved change request**, not a checkpoint. The real rollback point is S3 versioning of the state.
- **`terraform plan` cannot see resources it does not manage.** A port 3389/22 rule opened by hand needs other controls: prevent (IAM/SCP), detect (AWS Config `restricted-ssh` / `restricted-common-ports`, Security Hub), respond (EventBridge + Lambda).
- **Never commit state or plan files**: they can contain secrets. Use a remote backend with encryption and locking (`use_lockfile = true` on S3).

## Run any exercise

```bash
cd t4
terraform init
terraform plan
terraform apply
```
