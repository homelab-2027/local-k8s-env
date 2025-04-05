# Minikube Docker Driver

Follow the guide bellow to setup minikube on your machine.

> Note: We're using docker-desktop here because it's a simple way to install Docker. However, its drawback is that it requires virtualization, as docker-desktop runs on a virtual machine. If this doesn't suit you, you can install Docker in other ways, or even create a Minikube cluster inside a Docker container with DinD.

## Prerequisites

1. Enable virtualization on your machine
2. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/)
3. Install and configure [Kubectl](https://kubernetes.io/fr/docs/tasks/tools/install-kubectl/#install-kubectl-on-windows)
4. Install [Minikube](https://kubernetes.io/fr/docs/tasks/tools/install-minikube/)

## Setup cluster

1. To create the k8s cluster, open a terminal and type the following command:

```bash
minikube start --driver=docker
```

2. Check the status once the previous command is done by typing:

```bash
minikube status
```

You can also check the status of the system pods by typing:

```bash
kubectl get po -A
```

3. If everything works (except the dashboard which is not started), you can start the dashboard by typing:

```bash
minikube dashboard
```

4. Then to shutdown the cluster you can type:

```bash
minikube stop
```


