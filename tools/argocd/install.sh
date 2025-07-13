#!/bin/bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
echo "✅ ArgoCD deployed successfully!"
echo ""


kubectl -n argocd  patch svc argocd-server \
  -p '{"spec": {"type": "NodePort", "ports": [{"port": 443, "targetPort": 8080}]}}'
echo ""
PORT=$(kubectl -n argocd get svc argocd-server -o jsonpath='{.spec.ports[0].nodePort}')
echo "🌐 Dashboard available at : http://localhost:$PORT"

sleep 10
TOKEN=$(kubectl -n argocd  get secret argocd-initial-admin-secret  -o jsonpath="{.data.password}" | base64 -d && echo)

echo "🔑 Here is the token to copy in the login field :"
echo "$TOKEN"
echo ""
