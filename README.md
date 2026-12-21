# Terraform labs

Small exercises I did to learn Terraform before building [czepiel.dev](https://czepiel.dev) ([repo](https://github.com/filekk/czepiel-dev)).
Each lab focuses on one or two concepts. Everything was applied to a sandbox AWS account and destroyed afterwards.

| Lab | What it practices |
| --- | --- |
| [lab-01](lab-01) | Resources, references between them, outputs, `random_id`, `depends_on` |
| [lab-02](lab-02) | Variables and `for_each` |
| [lab-03](lab-03) | Renaming a resource without destroying it (`moved` block) |
| [lab-04](lab-04) | `count`, data sources, `cidrsubnet()` on a small VPC |

Write-up: [dev.to](https://dev.to/filekk/from-reverse-engineering-ais-terraform-to-writing-my-own-k2p)
