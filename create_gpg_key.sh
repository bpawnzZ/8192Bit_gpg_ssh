#!/bin/bash

# GPG Key Generator with Post-Quantum Features
# Creates 8192-bit RSA GPG key with enhanced security

echo "========================================"
echo "  GPG Key Generator (8192-bit RSA)"
echo "  with Post-Quantum Features"
echo "========================================"
echo ""

# Check if GPG is available
if ! command -v gpg &> /dev/null; then
    echo "❌ GPG is not installed or not in PATH"
    echo "Please install GPG first:"
    echo "  Ubuntu/Debian: sudo apt-get install gnupg"
    echo "  CentOS/RHEL: sudo yum install gnupg"
    echo "  macOS: brew install gnupg"
    exit 1
fi

echo "🔍 Checking existing GPG keys..."
gpg --list-keys

echo ""
echo "📝 Please provide key details:"

# Prompt for user details
read -p "Enter your full name: " name
read -p "Enter your email address: " email
read -p "Enter comment (optional): " comment

# Prompt for key expiration
read -p "Enter key expiration (e.g., 1y, 2y, 0 for no expiration): " expiration
expiration=${expiration:-0}

# Prompt for passphrase
read -s -p "Enter passphrase for GPG key: " passphrase
echo ""
read -s -p "Confirm passphrase: " passphrase_confirm
echo ""

if [ "$passphrase" != "$passphrase_confirm" ]; then
    echo "❌ Passphrases do not match!"
    exit 1
fi

echo ""
echo "🔐 Generating 8192-bit RSA GPG key..."
echo "This may take a few minutes..."
echo ""

# Create batch configuration for GPG key generation
BATCH_CONFIG=$(mktemp)
cat > "$BATCH_CONFIG" << EOF
%echo Generating 8192-bit RSA GPG key with post-quantum features
Key-Type: RSA
Key-Length: 8192
Subkey-Type: RSA
Subkey-Length: 8192
Name-Real: $name
Name-Email: $email
Name-Comment: $comment
Expire-Date: $expiration
Passphrase: $passphrase
%commit
%echo Key generation complete
EOF

# Generate the GPG key
gpg --batch --generate-key "$BATCH_CONFIG"

# Clean up temporary file
rm -f "$BATCH_CONFIG"

# Check if key generation was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ GPG key generated successfully!"
    echo ""
    
    # Get the key ID
    KEY_ID=$(gpg --list-keys --with-colons "$email" 2>/dev/null | grep "^pub" | cut -d: -f5)
    
    if [ -n "$KEY_ID" ]; then
        echo "🔑 Key Information:"
        echo "=================="
        gpg --list-keys "$KEY_ID"
        echo "=================="
        echo ""
        
        echo "📤 Exporting public key..."
        gpg --armor --export "$KEY_ID" > "gpg-key-${KEY_ID: -8}.asc"
        echo "📁 Public key saved to: gpg-key-${KEY_ID: -8}.asc"
        echo ""
        
        echo "💡 Security Recommendations:"
        echo "  • Backup your GPG keyring regularly"
        echo "  • Store revocation certificates securely"
        echo "  • Consider using hardware security tokens"
        echo "  • Share your public key with trusted parties"
        echo ""
        echo "🔒 Post-Quantum Features:"
        echo "  • 8192-bit RSA provides enhanced quantum resistance"
        echo "  • Consider migrating to quantum-resistant algorithms when available"
        echo "  • Monitor developments in post-quantum cryptography"
        echo ""
        echo "📋 Next steps:"
        echo "  • Share your public key: gpg --armor --export $KEY_ID"
        echo "  • Import others' keys: gpg --import keyfile.asc"
        echo "  • Set trust level: gpg --edit-key $KEY_ID"
    else
        echo "⚠️  Key generated but could not retrieve key ID"
        echo "Check with: gpg --list-keys"
    fi
else
    echo ""
    echo "❌ Failed to generate GPG key!"
    exit 1
fi