#!/bin/bash
# ==============================
# Deployment Configuration
# ==============================

# SSH Key and Host
KEY_PATH="$HOME/Desktop/Projects/Trash2Cash/aws/T2C-Test-KP.pem"
HOST="ec2-user@54.255.243.82"

# Remote deployment directory
REMOTE_DIR="/home/ec2-user/T2C/bin"

# JAR file names and their local directories
declare -A JAR_PATHS
JAR_PATHS["1"]="$HOME/Desktop/Projects/Trash2Cash/git/trash2cash-admin-backend API/target/api-0.0.1-SNAPSHOT.jar"
JAR_PATHS["2"]="$HOME/Desktop/Projects/Trash2Cash/git/trash2cash-admin-backend Driver/target/Driver-0.0.1-SNAPSHOT.jar"
JAR_PATHS["3"]="$HOME/Desktop/Projects/Trash2Cash/git/trash2cash-admin-backend User Mobile/target/usr-0.0.1-SNAPSHOT.jar"
JAR_PATHS["4"]="$HOME/Desktop/Projects/Trash2Cash/git/trash2cash-admin-backend Web/target/admin-0.0.1-SNAPSHOT.jar"

# Display names for selection menu
declare -A JARS
JARS["1"]="API Service"
JARS["2"]="Driver Service"
JARS["3"]="User Service"
JARS["4"]="Admin Service"

# Corresponding systemd services (must match above order)
declare -A SERVICES
SERVICES["1"]="api.service"
SERVICES["2"]="driver.service"
SERVICES["3"]="user.service"
SERVICES["4"]="admin.service"
