#!/bin/bash

#  sysinfo.sh
#  System Information Display Script
#  Created by LaVelton R. Carroway

set -euo pipefail  # Exit on error, undefined variables, and pipe failures

# Terminal formatting
BOLD=$(tput bold)
readonly BOLD
NORMAL=$(tput sgr0)
readonly NORMAL
readonly VERSION="2.00"

# Function to display section with error handling
print_section() {
    local label="$1"
    shift
    echo "${BOLD}${label}${NORMAL}"
    if "$@" 2>/dev/null; then
        echo ""
    else
        echo "Not installed or not available"
        echo ""
    fi
}

clear

echo "${BOLD}System Configuration v${VERSION}${NORMAL}"
echo ""

# System Information
print_section "Date:" date
print_section "System:" uname -a
print_section "Hostname:" hostname
print_section "Uptime:" uptime
print_section "Disk Space:" df -h
print_section "Disk Type:" mount
print_section "Active Processes:" ps -a
print_section "User Info:" finger -l
print_section "Networking Info:" ifconfig
print_section "Network Hardware Ports:" networksetup -listallhardwareports

# Web Servers & Databases
print_section "Apache Info:" httpd -v
print_section "MySQL Info:" mysql --version
print_section "SQLite Info:" sqlite3 -version
print_section "PostgreSQL Info (Postgres.app):" psql -V

# Programming Languages
print_section "Perl Info:" perl -v
print_section "Python Info:" python --version
print_section "Ruby Info:" ruby --version
print_section "Java Info:" java -version
print_section "PHP Info:" php -v

# Frameworks & Runtimes
print_section "Mono Framework Info:" mono -V
print_section "Node.js Info:" node -v
print_section "Npm Info:" npm --version

# Development Tools
print_section "Git Info:" git --version
print_section "MacPorts Info:" port version
print_section "Homebrew Info:" brew --version
print_section "Docker Info:" docker -v
print_section "Docker Compose Info:" docker-compose version
print_section "Docker Machine Info:" docker-machine version

# Apple Development Tools
print_section "Xcode Info:" xcodebuild -version
print_section "Xcode SDKs Info:" xcodebuild -showsdks
print_section "Swift Info:" xcrun swift -version

# Compilers & Debuggers
print_section "LLVM Compiler Info:" llvm-gcc --version
print_section "GDB Info:" ggdb -version
print_section "Mono C# Compiler Info:" mcs --version
print_section "F# Interactive Info:" sh -c 'fsharpi --help | grep "F# Interactive"'
print_section "Scala Info:" scala -version
print_section "Rust Info:" rustc --version

# Cloud & Other Tools
print_section "Azure CLI Info:" azure -v
print_section ".NET Core Info:" dotnet --version
print_section "GnuPG Info:" gpg2 --version
print_section "Android Debug Bridge Info:" adb version

# Haskell (multiple commands)
echo "${BOLD}Haskell Platform Info:${NORMAL}"
if ghc --version 2>/dev/null && cabal --version 2>/dev/null && haddock --version 2>/dev/null; then
    echo ""
else
    echo "Not fully installed or not available"
    echo ""
fi

# System-level tools
echo "${BOLD}=================================================${NORMAL}"
echo ""
print_section "SQLite (System):" /usr/bin/sqlite3 -version
print_section "PostgreSQL (OS X Server):" /Applications/Server.app/Contents/ServerRoot/usr/bin/psql -V
print_section "Perl (System):" /usr/bin/perl -v
print_section "PHP (System):" /usr/bin/php -v
print_section "Python (System):" /usr/bin/python --version
print_section "Ruby (System):" /usr/bin/ruby --version
print_section "Java (System):" /Library/Java/JavaVirtualMachines/1.6.0.jdk/Contents/Home/bin/java -version

exit 0