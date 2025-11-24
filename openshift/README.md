# OpenShift via CRC

Follow the guide below to setup OpenShift on your local linux machine.

> Note: This guide was tested on Ubuntu 24.04 LTS. Adjustments may be needed for other distributions.

## Prerequisites

- Linux machine with the [minimum requirements](https://crc.dev/docs/using/#about-presets)
- Red Hat account (free registration available at https://www.redhat.com/)

## Install OpenShift Cluster

1. Log in to your Red Hat account.

2. Begin a free trial for Red Hat OpenShift Container Platform at https://www.redhat.com/fr/technologies/cloud-computing/openshift/try-it

> Note that in this page, you will also be able to try OpenShift in a developer sandbox or to try it out on cloud providers such as Azure or Google Cloud.

3. Open the Red Hat OpenShift console at https://console.redhat.com/openshift/dashboard and navigate to the "Clusters" section.

4. Click on "Create Cluster" select "Local".

5. Download the CodeReady Containers (CRC) binary for Linux and the pull secret file from the provided links.

6. On your host machine, ensure you have the required dependencies installed:

```bash
sudo apt install qemu-kvm libvirt-daemon libvirt-daemon-system network-manager
```
7. Then extract the CRC binary:

```bash
tar -xvf crc-linux-amd64.tar.xz
```

8. Change directory to the extracted folder:

```bash
cd crc-linux-*-amd64
```

9. Finally run the following commands to set up and start your OpenShift cluster:

```bash
# Setup the environment
./crc setup
# Start the CRC instance of the OpenShift cluster
./crc start
```

This will take a several minutes. You will be prompted to provide the contentn of the pull secret file you downloaded earlier.

> Note: In my case I had to install virtiofsd using the commannd `sudo apt install virtiofsd` to get past an error during the `crc start` command.

When the cluster will be ready, CRC will output the OpenShift web console URL, as well as credentials and how to access the cluster using the `oc` command line tool.

