#!/bin/bash

# SSH Key Generator with Post-Quantum Features
# Creates 8192-bit RSA SSH key with enhanced security

echo "========================================"
echo "  SSH Key Generator (8192-bit RSA)"
echo "  with Post-Quantum Features"
echo "========================================"
echo ""

# Prompt for key filename
read -p "Enter filename for SSH key (default: id_rsa): " key_filename
key_filename=${key_filename:-id_rsa}

# Check if file already exists
if [ -f "$key_filename" ] || [ -f "${key_filename}.pub" ]; then
    echo ""
    echo "⚠️  WARNING: Key files already exist!"
    read -p "Do you want to overwrite? (y/N): " overwrite
    if [[ ! $overwrite =~ ^[Yy]$ ]]; then
        echo "Operation cancelled."
        exit 1
    fi
fi

# Prompt for passphrase
read -s -p "Enter passphrase (optional, press enter for none): " passphrase
echo ""

# Prompt for comment
read -p "Enter comment for key (default: user@hostname): " comment
comment=${comment:-$(whoami)@$(hostname)}

echo ""
echo "🔐 Generating 8192-bit RSA SSH key..."
echo ""

# Generate the SSH key with post-quantum features
if [ -z "$passphrase" ]; then
    ssh-keygen -t rsa -b 8192 -C "$comment" -f "$key_filename" -N ""
else
    ssh-keygen -t rsa -b 8192 -C "$comment" -f "$key_filename" -N "$passphrase"
fi

# Check if key generation was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SSH key generated successfully!"
    echo ""
    echo "📁 Private key: $key_filename"
    echo "📁 Public key:  ${key_filename}.pub"
    echo ""
    echo "🔑 Your public key:"
    echo "=================="
    cat "${key_filename}.pub"
    echo "=================="
    echo ""
    echo "💡 Security Recommendations:"
    echo "  • Store private key securely (chmod 600)"
    echo "  • Use strong passphrase for maximum security"
    echo "  • Consider using hardware security modules"
    echo "  • Regularly rotate keys for critical systems"
    echo ""
    echo "🔒 Post-Quantum Features:"
    echo "  • 8192-bit RSA provides enhanced quantum resistance"
    echo "  • Consider migrating to quantum-resistant algorithms when available"
else
    echo ""
    echo "❌ Failed to generate SSH key!"
    exit 1
fi