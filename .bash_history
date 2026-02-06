clear
# 1. System Update
sudo apt-get update && sudo apt-get install -y apt-transport-https ca-certificates curl gpg
clear
# 1. System Update
sudo apt-get update && sudo apt-get install -y apt-transport-https ca-certificates curl gpg
clear
sudo apt-get update && sudo apt-get install -y apt-transport-https ca-certificates curl gpg
sudo swapoff -a
sudo sed -i '/swap/ s/^\(.*\)$/#\1/g' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
ip addr
ip addr
# 1. System Update
sudo apt-get update && sudo apt-get install -y apt-transport-https ca-certificates curl gpg
# 2. Swap Disable (Kubernetes ke liye zaruri)
sudo swapoff -a
sudo sed -i '/swap/ s/^\(.*\)$/#\1/g' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
# Sysctl params required by setup
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

# Apply sysctl params without reboot
sudo sysctl --system
# Install Containerd
sudo apt-get install -y containerd
# Default Config Generate karein
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml
# SystemdCgroup ko 'true' set karein (Bohot Important step hai!)
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/g' /etc/containerd/config.toml
# Restart Containerd
sudo systemctl restart containerd
# 1. Google Cloud ki Public Signing Key download karein
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
# 2. Kubernetes Repository add karein
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
# 3. Tools Install karein
sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl
sudo apt-get update
sudo apt-get upgrade
# 1. System Update
sudo apt-get update && sudo apt-get install -y apt-transport-https ca-certificates curl gpg
# 2. Swap Disable (Kubernetes ke liye zaruri)
sudo swapoff -a
sudo sed -i '/swap/ s/^\(.*\)$/#\1/g' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
# Sysctl params required by setup
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

# Apply sysctl params without reboot
sudo sysctl --system
# Install Containerd
sudo apt-get install -y containerd
# Default Config Generate karein
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml
# SystemdCgroup ko 'true' set karein (Bohot Important step hai!)
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/g' /etc/containerd/config.toml
# Restart Containerd
sudo systemctl restart containerd
# 1. Google Cloud ki Public Signing Key download karein
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
# 2. Kubernetes Repository add karein
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
# 3. Tools Install karein
sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm version
sudo rm /etc/machine-id
sudo systemd-machine-id-setup
sudo poweroff
sudo hostnamectl set-hostname worker-node-1
sudo nano /etc/netplan/00-installer-config.yaml
whoami
hostname
ip addr
clear
reboot
clear
kubectl get nodes
clear
sudo docker images
sudo docker login
sudo docker tag slurm-hpc:v1 ritik149/slurm-hpc:v1
sudo docker push ritik149/slurm-hpc:v1
ls
kubectl get nodes
ls
cd hpc-project/
ls
cd slurm/
nano slurm-service.yaml
kubectl apply -f slurm-service.yaml
ls
nano slurm-controller.yaml
kubectl apply -f slurm-controller.yaml
kubectl get pods
watch kubectl get pods
kubectl get pods
watch kubectl get pods
clear
kubectl get pods
kubectl logs slurmctld-0 --previous
ls
: > Dockerfile 
ls
nano Dockerfile 
sudo docker build -t slurm-hpc:v2 .
sudo docker tag slurm-hpc:v2 ritik149/slurm-hpc:v2
sudo docker push ritik149/slurm-hpc:v2
nano slurm-controller.yaml
kubectl apply -f slurm-controller.yaml
kubectl delete pod slurmctld-0
watch kubectl get pods
clear
kubectl get pods
kubectl logs slurmctld-0 --previous
ls
nano slurm.conf
clear
watch kubectl get pods
clear
ls
: > slurm.conf 
nano slurm.conf 
sudo docker build -t slurm-hpc:v3 .
sudo docker tag slurm-hpc:v3 ritik149/slurm-hpc:v3
sudo docker push ritik149/slurm-hpc:v3
nano slurm-controller.yaml
kubectl apply -f slurm-controller.yaml
kubectl delete pod slurmctld-0
kubectl apply -f slurm-controller.yaml
kubectl delete pod slurmctld-0
watch kubectl get pods
ls
watch kubectl get pods
clear
nano slurm-controller.yaml
kubectl apply -f slurm-controller.yaml
# Purana pod delete karein taaki naya turant aaye
kubectl delete pod slurmctld-0
watch kubectl get pods
kubectl exec -it slurmctld-0 -- /bin/bash
clear
nano slurm.conf
sudo docker build -t slurm-hpc:v4 .
sudo docker tag slurm-hpc:v4 ritik149/slurm-hpc:v4
sudo docker push ritik149/slurm-hpc:v4
nano slurm-controller.yaml
: > slurm-controller.yaml 
nano slurm-controller.yaml 
kubectl apply -f slurm-controller.yaml
kubectl delete pod slurmctld-0
watch kubectl get pods
clear
kubectl get pods
clear
kubectl get pods
watch kubectl get pods
clear
watch kubectl get nodes
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
clear
kubectl get nodes
kubectl get pods
watch kubectl get pods
kubectl get pods
clear
ls
cd hpc-project/
ks
ls
cd slurm/
ls
clear
kubectl get pods -o wide
clear
ls
clear
ls
kubectl get pods -o wide
kubectl exec -it slurmctld-0 -- bash
ls
kubectl describe nodes | grep -A 2 "Allocated resources"
kubectl top pods
ls
nano hpc-quota.yaml
kubectl apply -f hpc-quota.yaml
kubectl describe resourcequota slurm-budget-control
kubectl get pods
kubectl get pods -o wide
kubectl exec -it slurmctld-0 -- bash
clear
ls
kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml
nano dashboard-admin.yaml
kubectl apply -f dashboard-admin.yaml
clear
kubectl -n kubernetes-dashboard create token admin-user
kubectl proxy --address='0.0.0.0' --accept-hosts='^*$' &
kubectl -n kubernetes-dashboard port-forward svc/kubernetes-dashboard 8443:443 --address 0.0.0.0
clear
ip addr
clear
kubeclt get nodes
clear
kubectl get nodes
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
ls
cd hpc-project/
ls
cd slurm/
ls
# Download karein
wget https://github.com/derailed/popeye/releases/download/v0.11.1/popeye_Linux_x86_64.tar.gz
# Unzip karein
tar -xzvf popeye_Linux_x86_64.tar.gz
# Bin folder mein move karein taaki kahin se bhi chala sakein
sudo mv popeye /usr/local/bin/
popeye
clear
ls
clear
ls
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
kubectl exec -it slurm-worker-0 -- bash -c "apt-get update && apt-get install -y libgomp1"
kubectl exec -it slurm-worker-1 -- bash -c "apt-get update && apt-get install -y libgomp1"
sbatch submit_omp.sh
clear
kubectl exec -it slurmctld-0 -- bash
popeye
clear
exit
clear
kubectl get nodes
kubectl get pods
clear
ls
clear
ls
cd hpc-project/
ls
cd slurm/
ls
clear
ls
apt-get update && apt-get install -y mpich
sudo su
kubectl exec -it slurm-worker-0 -- bash -c "apt-get update && apt-get install -y mpich"
kubectl exec -it slurm-worker-1 -- bash -c "apt-get update && apt-get install -y mpich"
apt-get update && apt-get install -y mpich
ls
clear
kubectl get pods -o wide
kubectl exec -it slurmctld-0 -- bash
apt-get update && apt-get install -y mpich
sudo apt-get update && sudo apt-get install -y mpich
mpicc mpi_mm.c -o mpi_mm
clear
ls
kubectl get pods -o wide
kubectl exec -it slurmctld-0 -- bash
clear
# Agar aap pod ke andar hain to pehle 'exit' karein
kubectl get pods -o wide
clear
# Agar aap pod ke andar hain to pehle 'exit' karein
kubectl get pods -o wide
# Isme Worker-1 ka IP aur Naam daalein
kubectl exec slurm-worker-0 -- bash -c "echo '192.168.212.96 slurm-worker-1' >> /etc/hosts"
# Isme Worker-0 ka IP aur Naam daalein
kubectl exec slurm-worker-1 -- bash -c "echo '192.168.19.141 slurm-worker-0' >> /etc/hosts"
kubectl exec slurmctld-0 -- bash -c "echo '192.168.19.141 slurm-worker-0' >> /etc/hosts"
kubectl exec slurmctld-0 -- bash -c "echo '192.168.212.96 slurm-worker-1' >> /etc/hosts"
kubectl exec -it slurm-worker-1 -- ping -c 2 slurm-worker-0
kubectl exec -it slurmctld-0 -- bash
clear
kubectl get nodes
kubectl get pods
watch kubectl get pods
kubectl get statefulsets
kubectl get deployments
kubectl get pods -o wide
kubectl describe pod slurmctld-0
kubectl delete pod slurmctld-0 --grace-period=0 --force
kubectl describe statefulset slurmctld
kubectl scale statefulset slurmctld --replicas=0
kubectl scale statefulset slurmctld --replicas=1
kubectl describe resourcequota
kubectl delete deployment nginx-test
watch kubectl get pods
clear
# Isse Slurm Controller wapas create hoga
kubectl scale statefulset slurmctld --replicas=1
# Isse dusra worker wapas aayega
kubectl scale statefulset slurm-worker --replicas=2
watch kubectl get pods
kubectl get events --sort-by=.metadata.creationTimestamp
clear
kubectl delete deployment nginx-test
# Pehle confirm karein naam
kubectl get resourcequota
# Jo naam aaye (shayad 'hpc-quota' ya 'slurm-budget-control'), use delete karein
kubectl delete resourcequota hpc-quota
# YA
kubectl delete resourcequota slurm-budget-control
# Controller ko restart trigger karein
kubectl rollout restart statefulset slurmctld
# Workers ko scale up karein
kubectl scale statefulset slurm-worker --replicas=2
watch kubectl get pods
kubectl create deployment nginx-test --image=nginx --replicas=2
kubectl scale deployment nginx-test --replicas=2
watch kubectl get pods
clear
kubectl get pods -o wide
kubectl exec -it slurmctld-0 -- bash
clear
popeye
clear
kubectl get pods
clear
kubectl get nodes
clear
kubectl get nodes -o wide
clear
kubectl get nodes -o wide
clear
kubectl get pods
clear
kubectl get pods -o wide
clear
ls
cd hpc-project/
ls
cd slurm/
ls
nano hpc-quota.yaml 
ls
clear
ls
nano Dockerfile 
clear
ls
clear
ls
cd
clear
ls
clear
kubectl get nodes
clear
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
ls
clear
cd hpc-project/
ls
cd slurm/
clear
ls
clear
ls
nano Dockerfile 
clear
ls
nano README.md 
clear
ls
nano entrypoint.sh 
clear
ls
nano munge.key 
clear
ls
nano slurm-service.yaml 
nano slurm.conf 
ls
clear
ls
nano dashboard-admin.yaml 
nano LICENSE 
nano slurm-worker-service.yaml 
clear
ls
clear
nano hpc-quota.yaml 
clear
ls
nano slurm-controller.yaml 
nano slurm-worker.yaml 
clear
ls
cd 
ls
nano slurm-network-patch.yaml 
clear
ls
nano slurm-storage.yaml 
ls
nano slurm-worker.yaml 
ls
clear
kubectl get nodes
clear
kubectl get pods
clear
ls
kubectl get nodes
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
clear
ls
kubectl exec -it slurmctld-0 -- bash
=clear
clear
ls
kubectl get nodes
kubectl get pods
kubectl exec -it slurmctld-0 -- bash
