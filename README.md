# Red Hat Automotive Suite

> **One-command deployment of a complete automotive development platform on OpenShift**

RHAS deploys the [Red Hat Automotive Suite](https://github.com/rhadp) — a cloud-native development environment for automotive software — onto a fresh OpenShift cluster using Ansible and GitOps (ArgoCD).

**What gets deployed:** OpenShift cluster, SSO (Red Hat Build for Keycloak), TLS (cert-manager + Let's Encrypt), OpenShift Pipelines (CI/CD)), OpenShift GitOps, Red Hat Dev Spaces (browser IDE), Jumpstarter (hardware testing), and the Builder operator (OS image builds).

## Quick Start

### 1. Prerequisites

| Requirement | Details |
|---|---|
| Python 3.9+ | With `pip` and `venv` |
| Cloud account | AWS or GCP with sufficient quota |
| Red Hat pull secret | From [console.redhat.com/openshift](https://console.redhat.com/openshift/create) |
| DNS domain | A base domain delegated to your cloud provider (e.g. Route 53) |

### 2. Clone and set up

```bash
git clone https://github.com/rhadp/rhas-deploy.git
cd rhas-deploy

python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 3. Configure

```bash
cp ansible/inventory/secrets/.env.example ansible/inventory/secrets/.env
```

Edit `ansible/inventory/secrets/.env` and set at minimum:

```bash
CLOUD_PROVIDER=aws                              # aws or gcp
CLUSTER_BASE_DOMAIN=rhas.example.com            # your DNS domain
AWS_ACCESS_KEY_ID=...                           # cloud credentials
AWS_SECRET_ACCESS_KEY=...
AWS_REGION=eu-central-1
LETSENCRYPT_EMAIL=you@example.com               # for TLS certificates
```

Save your Red Hat pull secret to `ansible/inventory/secrets/pull-secret.txt`.

### 4. Deploy

```bash
./1_install.sh
```

Takes **60-90 minutes**. The script provisions the cluster, configures auth, TLS, GitOps, and deploys all platform components.

### 5. Access

After deployment, your consoles are at:
- **OpenShift:** `https://console-openshift-console.apps.<cluster>.<domain>`
- **Keycloak:** `https://keycloak-keycloak.apps.<cluster>.<domain>`
- **ArgoCD:** `https://openshift-gitops-server-openshift-gitops.apps.<cluster>.<domain>`

Kubeconfig is saved to `~/.openshift/<cluster>/auth/kubeconfig`.

## Lifecycle

| Command | Purpose |
|---|---|
| `./1_install.sh` | Full end-to-end deployment |
| `./2_config_infra.sh` | Re-run infrastructure config only (e.g. add ARM/bare-metal nodes) |
| `./3_config_platform.sh` | Re-run platform config only (e.g. after changing `platform.yml`) |
| `./9_destroy.sh` | Tear down the entire cluster and cloud resources |

## Configuration

All configuration is driven by two files:

- **`ansible/inventory/secrets/.env`** - Cloud credentials, cluster name, domain, topology. See [`.env.example`](ansible/inventory/secrets/.env.example) for all options.
- **`ansible/inventory/platform.yml`** - Toggle platform components (DevSpaces, Jumpstarter, Builder) and set namespace prefixes.

Supported topologies: `default` (dedicated workers) or `compact` (control plane doubles as workers). Supported clouds: `aws`, `gcp`.

## Contributing

Contributions welcome! Fork the repository and submit a pull request. Check the [Issues](https://github.com/rhadp/rhas-deploy/issues) and the [project board](https://github.com/orgs/rhadp/projects/1) for planned work.

### Related Repositories

- [rhadp/containers](https://github.com/rhadp/containers) - Container images for the platform
- [jumpstarter-dev/jumpstarter](https://github.com/jumpstarter-dev/jumpstarter) - Automated testing on real and virtual hardware
- [AutoSD](https://sigs.centos.org/automotive/index.html) - Upstream preview of Red Hat In-Vehicle Operating System (RHIVOS)

## Disclaimer

This is not an officially supported Red Hat product.

## License

See [LICENSE](LICENSE) file for details.
