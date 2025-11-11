# 🔐 SSH & GPG Key Generator with Post-Quantum Features

**Advanced cryptographic key generation scripts for enhanced security in the quantum computing era**

## 📋 Overview

This repository contains two powerful scripts for generating high-security cryptographic keys:

- **`create_ssh_key.sh`** - Generates 8192-bit RSA SSH keys
- **`create_gpg_key.sh`** - Generates 8192-bit RSA GPG keys

Both scripts are designed with **post-quantum security considerations** and provide interactive, user-friendly interfaces for secure key generation.

## 🚀 Quick Start

### Prerequisites

- **Linux/macOS** environment
- **SSH** (usually pre-installed)
- **GPG** (install if needed):
  ```bash
  # Ubuntu/Debian
  sudo apt-get install gnupg
  
  # CentOS/RHEL  
  sudo yum install gnupg
  
  # macOS
  brew install gnupg
  ```

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd 8192Bit_gpt_ssh

# Make scripts executable
chmod +x create_ssh_key.sh create_gpg_key.sh
```

## 🔑 SSH Key Generator

### Usage
```bash
./create_ssh_key.sh
```

### Features
- **8192-bit RSA** key generation
- **Interactive prompts** for:
  - Key filename (default: `id_rsa`)
  - Passphrase (optional)
  - Comment (default: user@hostname)
- **Overwrite protection** for existing keys
- **Secure passphrase handling**
- **Public key display** after generation

### Example Output
```
========================================
  SSH Key Generator (8192-bit RSA)
  with Post-Quantum Features
========================================

Enter filename for SSH key (default: id_rsa): my_quantum_key
Enter passphrase (optional, press enter for none): 
Enter comment for key (default: user@hostname): quantum-secure@server

🔐 Generating 8192-bit RSA SSH key...

✅ SSH key generated successfully!

📁 Private key: my_quantum_key
📁 Public key:  my_quantum_key.pub
```

## 🔐 GPG Key Generator

### Usage
```bash
./create_gpg_key.sh
```

### Features
- **8192-bit RSA** key generation
- **Interactive prompts** for:
  - Full name and email
  - Optional comment
  - Key expiration
  - Passphrase (with confirmation)
- **Automatic public key export**
- **Key information display**
- **GPG availability check**

### Example Output
```
========================================
  GPG Key Generator (8192-bit RSA)
  with Post-Quantum Features
========================================

📝 Please provide key details:
Enter your full name: John Doe
Enter your email address: john@example.com
Enter comment (optional): Quantum Secure Key
Enter key expiration (e.g., 1y, 2y, 0 for no expiration): 2y

🔐 Generating 8192-bit RSA GPG key...
This may take a few minutes...

✅ GPG key generated successfully!
```

## 🔒 Security Features

### Post-Quantum Considerations
- **8192-bit RSA** provides enhanced resistance against quantum attacks
- **Strong encryption algorithms** with maximum key sizes
- **Security recommendations** for quantum-safe practices
- **Guidance** on migrating to quantum-resistant algorithms when available

### Best Practices Implemented
- **Secure file permissions**
- **Passphrase protection**
- **Overwrite protection**
- **Key backup recommendations**
- **Hardware security module considerations**
- **Regular key rotation advice**

## 📊 Key Specifications

| Feature | SSH Key | GPG Key |
|---------|---------|---------|
| **Key Type** | RSA | RSA |
| **Key Size** | 8192 bits | 8192 bits |
| **Subkey Size** | N/A | 8192 bits |
| **Encryption** | AES-256 | AES-256 |
| **Quantum Resistance** | Enhanced | Enhanced |

## 🛡️ Security Recommendations

### For SSH Keys
1. **Store private keys securely** with `chmod 600`
2. **Use strong passphrases** for maximum security
3. **Consider hardware security modules** for critical systems
4. **Regularly rotate keys** for production environments
5. **Monitor for quantum cryptography developments**

### For GPG Keys
1. **Backup your GPG keyring** regularly
2. **Store revocation certificates** securely
3. **Use hardware security tokens** when available
4. **Share public keys** with trusted parties only
5. **Set appropriate trust levels** for imported keys

## 🔄 Key Management

### SSH Key Management
```bash
# Add SSH key to agent
ssh-add ~/.ssh/your_key

# Copy public key to server
ssh-copy-id -i ~/.ssh/your_key user@server

# Test connection
ssh -i ~/.ssh/your_key user@server
```

### GPG Key Management
```bash
# List GPG keys
gpg --list-keys

# Export public key
gpg --armor --export KEY_ID > public_key.asc

# Import others' keys
gpg --import keyfile.asc

# Set trust level
gpg --edit-key KEY_ID
```

## 🚨 Important Notes

### Performance Considerations
- **8192-bit key generation** may take several minutes
- **Larger keys** provide better security but may impact performance
- **Consider hardware limitations** when generating multiple keys

### Quantum Computing Timeline
- Current RSA implementations are **quantum-vulnerable**
- **8192-bit keys** provide temporary protection
- **Monitor NIST post-quantum cryptography standards**
- **Plan migration** to quantum-resistant algorithms

## 🐛 Troubleshooting

### Common Issues

**SSH Key Generation Fails:**
- Ensure sufficient entropy: `sudo apt-get install haveged` (if needed)
- Check disk space
- Verify SSH installation

**GPG Key Generation Fails:**
- Install GPG: `sudo apt-get install gnupg`
- Check for existing GPG configuration conflicts
- Ensure sufficient system resources

**Slow Key Generation:**
- 8192-bit keys require significant computational resources
- Generation may take 2-5 minutes depending on hardware
- Consider generating during low-usage periods

## 📚 Additional Resources

- [NIST Post-Quantum Cryptography Project](https://csrc.nist.gov/projects/post-quantum-cryptography)
- [OpenSSH Documentation](https://www.openssh.com/)
- [GNU Privacy Guard Manual](https://gnupg.org/documentation/)
- [Quantum Computing Security Guidelines](https://www.nsa.gov/cybersecurity-guidance)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for:
- Additional cryptographic algorithms
- Enhanced security features
- Improved user interfaces
- Cross-platform compatibility

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**⚠️ Disclaimer:** These scripts provide enhanced security but cannot guarantee complete protection against future quantum computing attacks. Always follow current security best practices and monitor developments in post-quantum cryptography.

**🔐 Stay Secure!**