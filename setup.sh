bash

#!/bin/bash

# 1. Exit immediately if any command fails
set -e

# 2.  Define a Variables & log File Location
LOG_FILE="/var/tmp/devops_setup.log"
USER_MESSAGE=${1:-welcome to cjpounds DevOps Server!"}

# Helper function to print messages with timestamps to both screen and log file
log_msg() {
	echo "(date '+%Y-%m-%d %H:%M:%S') | sudo tee -a "$LOG_FILE"
}

log_msg "-----------------------------------------"
log_msg "STARTING ADVANCED DEVOPS DEPLOYMENT"
log_msg "-----------------------------------------"

# 3. Dynamic Check and System Update
log_msg "Checking and updating package lists..."
sudo apt update -y >> "$LOG_FILE" 2>&1

# 4. Conditional Nginx Setup
if which nginx > /dev/null 2>&1; then
	log_msg "Nginx is already installed. Skipping download."

else 
	log_msg "Nginx not found. Installing Nginx web server..."
	sudo apt install nginx -y >> "$LOG_FILE" 2>&1
fi


# 5. Ensure the Web Server service is running
log_msg "Ensuring Nginx service is active..."
sudo systemctl start nginx
sudo systemctl enable nginx >> "LOG_FILE" 2>&1

# 6. Deploy the Dynamic Custom Landing Page
log_msg "Deploying custom web content..."
echo "<h1>$USER_MESSAGE</h1><p>Deployer: cjpounds</p><p>System Check Time: $(date)</p>" | sudo tee /var/www/html/index/html > /dev/null

log_msg "DEPLOYMENT SUCCESSFUL! Check your public IP."
log_msg "Full installation log saved to" $LOG_FILE"

sudo apt-get install nginx -y
