# Docker Desktop Clusters

Follow the guide bellow to setup k8s clusters in Docker Desktop.

## Prerequisites

1. Enable virtualization on your machine
2. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/)
3. Install and configure [Kubectl](https://kubernetes.io/fr/docs/tasks/tools/install-kubectl/#install-kubectl-on-windows) if you are on linux, otherwise it will be setup by Docker Desktop

## Setup Single node cluster with Kubeadm

To create a single node k8s cluster:
1. Open a Docker Desktop
2. Go to settings
3. Select Kubernetes on the left bar
4. Select Enable Kubernetes
5. Select Kubeadm
6. Click on Apply and restart

That's it, just wait until the cluster is up !

## Setup Multi nodes cluster with Kind

To create a multi nodes k8s cluster:
1. Open a Docker Desktop
2. Go to settings
3. Select Kubernetes on the left bar
4. Select Enable Kubernetes
5. Select Kind
6. Select the number of nodes required
6. Click on Apply and restart

That's it, just wait until the cluster is up !



