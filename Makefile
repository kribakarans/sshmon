# GNU Makefile for SSH Monitor Service

SERVICE_NAME=sshmon
SERVICE_PATH=/etc/systemd/system/$(SERVICE_NAME).service
SCRIPT_PATH=src/sshmon.sh
SERVICE_UNIT_PATH=systemd/$(SERVICE_NAME).service
LOG_PATH=/var/log/$(SERVICE_NAME)

INSTALL_DIR=$(PWD)

# Install the script and service
install:
	@echo "Installing $(SERVICE_NAME)..."
	# Install the SSH monitor script
	sudo cp $(SCRIPT_PATH) /usr/local/bin/$(SERVICE_NAME).sh
	sudo chmod +x /usr/local/bin/$(SERVICE_NAME).sh

	# Install the systemd service unit
	sudo cp $(SERVICE_UNIT_PATH) /etc/systemd/system/$(SERVICE_NAME).service
	sudo systemctl daemon-reload
	sudo systemctl enable $(SERVICE_NAME).service
	sudo systemctl start $(SERVICE_NAME).service
	@echo "$(SERVICE_NAME) installed and started."

# Uninstall the script and service
uninstall:
	@echo "Uninstalling $(SERVICE_NAME)..."
	# Stop and disable the service
	sudo systemctl stop $(SERVICE_NAME).service
	sudo systemctl disable $(SERVICE_NAME).service

	# Remove the service unit file
	sudo rm /etc/systemd/system/$(SERVICE_NAME).service
	sudo systemctl daemon-reload

	# Remove the script
	sudo rm /usr/local/bin/$(SERVICE_NAME).sh

	@echo "$(SERVICE_NAME) uninstalled."

# Clean all generated files
clean:
	@echo "Cleaning up the build files..."
	rm -rvf $(LOG_PATH)
	@echo "Cleanup complete."

.PHONY: install uninstall clean
