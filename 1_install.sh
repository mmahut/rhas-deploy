source venv/bin/activate

set -a
source ansible/inventory/secrets/.env
set +a

INVENTORY_ARCH="arch-$CLUSTER_TOPOLOGY-$CLOUD_PROVIDER.yml"
echo "INVENTORY_ARCH: $INVENTORY_ARCH"

cd ansible && \
    ansible-playbook -i "inventory/main.yml" -i "inventory/platform.yml" -i "inventory/${INVENTORY_ARCH}" bootstrap_cluster.yml && \
    ansible-playbook -i "inventory/main.yml" -i "inventory/platform.yml" -i "inventory/${INVENTORY_ARCH}" config_infra.yml && \
    ansible-playbook -i "inventory/main.yml" -i "inventory/platform.yml" -i "inventory/${INVENTORY_ARCH}" config_cluster.yml && \
    ansible-playbook -i "inventory/main.yml" -i "inventory/platform.yml" -i "inventory/${INVENTORY_ARCH}" config_platform.yml