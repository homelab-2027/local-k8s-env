# K0s on Raspberry Pi 4

Follow the guide bellow to setup a single node k8s with k0s on your Raspberry Pi 4.

## Prerequisites

1. [Ubuntu 20.04](https://ubuntu.com/tutorials/how-to-install-ubuntu-on-your-raspberry-pi#1-overview) or later installed on your Raspberry Pi 4
2. [Kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl/) installed on your raspberry pi

## Setup cluster

1. To install k0s, run the following command in your terminal:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://get.k0s.sh | sudo sh
```

2. Then you can check the installation by running:

```bash
k0s version
k0s sysinfo
```

3. To create a single node k8s cluster, run the following commands:

```bash
sudo k0s install controller --single
sudo systemctl start k0scontroller.service
```

4. To check the status of the k0s controller, run:

```bash
systemctl status k0scontroller.service
```

5. Finally, to configure kubectl to use the k0s cluster, run:

```bash
sudo cp /var/lib/k0s/pki/admin.conf ~/.kube/config
sudo chown $(id -u):$(id -g) ~/.kube/config
```

6. You can now check the status of your k8s cluster by running:

```bash
kubectl get nodes
kubectl get pods -A
```