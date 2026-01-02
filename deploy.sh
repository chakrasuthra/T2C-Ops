#!/bin/bash
# ==============================
# Interactive Deploy Script
# ==============================

# Load config
source ./deploy_config.sh

echo "=============================="
echo " 🚀  Deploy JARs to AWS EC2"
echo "=============================="
echo
echo "Available JARs to deploy:"
for key in "${!JARS[@]}"; do
  echo "  [$key] ${JARS[$key]}"
done
echo "  [A] Deploy ALL"
echo

read -p "Select a JAR to deploy (number or A): " selection
echo

# Validate input
if [[ "$selection" =~ ^[1-4]$ ]]; then
  SELECTED=("$selection")
elif [[ "$selection" =~ ^[Aa]$ ]]; then
  SELECTED=("1" "2" "3" "4")
else
  echo "❌ Invalid selection!"
  exit 1
fi

echo "🔑 Using key: $KEY_PATH"
echo "🖥️  Host: $HOST"
echo

for key in "${SELECTED[@]}"; do
  jar_path="${JAR_PATHS[$key]}"
  jar_name=$(basename "$jar_path")
  service="${SERVICES[$key]}"

  if [ ! -f "$jar_path" ]; then
    echo "❌ JAR not found at $jar_path"
    exit 1
  fi

  echo "⬆️  Uploading $jar_name..."
  scp -i "$KEY_PATH" "$jar_path" "$HOST:$REMOTE_DIR/$jar_name.tmp"
done

echo
echo "🔁 Restarting selected services..."
ssh -i "$KEY_PATH" "$HOST" bash <<EOF
for key in ${SELECTED[@]}; do
  case \$key in
    1)
      service="${SERVICES[1]}"
      jar_path="${JAR_PATHS[1]}"
      ;;
    2)
      service="${SERVICES[2]}"
      jar_path="${JAR_PATHS[2]}"
      ;;
    3)
      service="${SERVICES[3]}"
      jar_path="${JAR_PATHS[3]}"
      ;;
    4)
      service="${SERVICES[4]}"
      jar_path="${JAR_PATHS[4]}"
      ;;
  esac

  jar_name=\$(basename "\$jar_path")
  echo "Stopping \$service..."
  sudo systemctl stop "\$service" || true

  echo "Replacing JAR..."
  mv "$REMOTE_DIR/\$jar_name.tmp" "$REMOTE_DIR/\$jar_name"
  sudo chown ec2-user:ec2-user "$REMOTE_DIR/\$jar_name"

  echo "Starting \$service..."
  sudo systemctl daemon-reload
  sudo systemctl restart "\$service"
  echo
  sudo systemctl status "\$service" --no-pager -l | head -n 10
done
EOF

echo
echo "✅ Deployment complete!"
