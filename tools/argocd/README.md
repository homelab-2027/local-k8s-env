# ArgoCD installation script

This script installs ArgoCD

### Pre-requisites

- Ensure you have a cluster running.
- Ensure you have `kubectl` installed and configured to access your cluster.

### Installation Steps

1. Clone the repository or navigate to the directory where this script is located.

2. Make the script executable and run it:

```bash
chmod +x install.sh
```

```bash
./install.sh
```

3. Check the status of ArgoCD pods:

```bash
watch kubectl get pods -n argocd
```

4. Once everything is running, copy the token provided at the end of the installation to and log in at the printed url using username `admin` and in password the token.
