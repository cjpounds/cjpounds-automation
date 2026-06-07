bash

#!/bin/bash

# Define a vriable for your name
DEPLOYER="cjpound"

echo "-----------------------------------------"
echo "Starting DevOps Development for: $DEPLOYER"
echo "-----------------------------------------"

# Check if Nginx is already installed
if which nginx > /dev/null 2>&1; then
	echo "Nginx is already installed! Skipping installations."
else
	echo "Nginx not found. Installing now..."
	sudo apt update -y && sudo apt install nginx -y

fi

# Update the website content dynamically using our variable 
echo "updating webpage..."
echo "<h1>Welcome to $DEPLOYER's automated server!</h1><p>Last deployment: $(date)</p>" | sudo tee /var/www/html/index.html

echo "Deployment complete!"
