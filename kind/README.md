# Kind

Follow the guide bellow to setup kind on your machine.

## Prerequisites

1. Enable virtualization on your machine
2. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/)
3. Install and configure [Kubectl](https://kubernetes.io/fr/docs/tasks/tools/install-kubectl/#install-kubectl-on-windows)
4. Install [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/#installation)

## Setup cluster

1. To create the k8s cluster, open a terminal and type the following command:

```bash
kind create cluster
```

2. Check the status once the previous command is done by typing:

```bash
kubectl get po -A
```

3. Then to delete the cluster you can type:

```bash
kind delete cluster
```


