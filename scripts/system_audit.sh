#!/bin/bash

# Linux System Audit Tool

set -u

# Project directory
PROJECT_DIR="$HOME/linux_audit_project"
REPORT_DIR="$PROJECT_DIR/reports"

# Create report directory if missing
if ! mkdir -p "$REPORT_DIR"; then
    echo "Error: Cannot create report directory"
    exit 1
fi

# Report filename
REPORT_FILE="$REPORT_DIR/audit_report_$(date +%Y%m%d_%H%M%S).txt"

# Collect system information
show_system_info() {
    echo "SYSTEM INFORMATION"
    echo "------------------"
    echo "Hostname: $(hostname)"
    echo "Current user: $(whoami)"
    echo "Date: $(date)"
    echo "Operating system: $(uname -s)"
    echo "Kernel version: $(uname -r)"
    echo "Uptime: $(uptime -p)"
    echo
}

# Collect user information
show_users() {
    echo "USER INFORMATION"
    echo "----------------"

    echo "Current user: $(whoami)"
    echo
    echo "Available user accounts:"

    cut -d ':' -f 1 /etc/passwd
    echo
}

# Collect file information
show_file_information() {
    echo "FILE AND DIRECTORY INFORMATION"
    echo "------------------------------"

    if [ -d "$PROJECT_DIR" ]; then
        echo "Project directory exists."
        ls -ld "$PROJECT_DIR"
    else
        echo "Project directory does not exist."
    fi

    echo
    echo "Project files:"
    find "$PROJECT_DIR" -type f
    echo
}

# Collect process information
show_processes() {
    echo "RUNNING PROCESSES"
    echo "-----------------"

    ps -eo pid,ppid,user,%cpu,%mem,stat,comm --sort=-%cpu | head -n 11

    echo
}

# Collect security information
show_security_information() {
    echo "SECURITY INFORMATION"
    echo "--------------------"

    echo "Current user identity:"
    id

    echo
    echo "Current user groups:"
    groups

    echo
    echo "Project directory permissions:"
    ls -ld "$PROJECT_DIR"

    echo
}

# Generate report
generate_report() {

    {
        echo "===================================="
        echo "       LINUX SYSTEM AUDIT"
        echo "===================================="
        echo

        show_system_info
        show_users
        show_file_information
        show_processes
        show_security_information

        echo "===================================="
        echo "          AUDIT COMPLETED"
        echo "===================================="

    } > "$REPORT_FILE"

}

# Main program
main() {

    echo "Starting Linux System Audit..."

    if generate_report; then
        echo "Audit completed successfully."
        echo "Report saved to:"
        echo "$REPORT_FILE"
    else
        echo "Error: Audit failed."
        exit 1
    fi

}

# Execute program
main