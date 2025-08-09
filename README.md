# NEXUS-X Prototype Runtime System

NEXUS-X is an AI-orchestrated, owner-locked language/runtime with integrated security features and NEPHRAZION hot-swap capabilities. This prototype demonstrates core concepts including bytecode execution, XMSS signing, watermarking, and secure capsule management.

## 🚀 Quick Start

```bash
# Build the system
make all

# Create a simple capsule
./cli/nexus-cli create-capsule examples/hello.nxs --name "hello_world"

# Sign and run the capsule
./cli/nexus-cli sign examples/hello_world.nxc --key security/keys/default.key
./cli/nexus-cli run examples/hello_world.nxc
```

## 🏗️ Architecture Overview

```
NEXUS-X Runtime System
├── Core Runtime Engine (C++)
│   ├── AST → GIR → SSA → Bytecode
│   ├── Stack-based VM with micro-scheduler
│   └── Zero-copy memory fabric
├── Security Layer
│   ├── XMSS Post-Quantum Signatures
│   ├── SWEET Watermarking System
│   └── Owner-locking & Hardware Binding
├── NEPHRAZION Integration
│   ├── Hot-swap kernel interface
│   ├── Capability token system
│   └── Real-time mode switching
└── CLI Tools & Examples
    ├── Capsule management
    ├── Signing utilities
    └── Development workflow
```

## 📦 Components

- **Runtime Core** (`/runtime/`): Bytecode VM, memory management, scheduler
- **Security Layer** (`/security/`): XMSS signatures, watermarking, owner-locking
- **CLI Tools** (`/cli/`): Command-line interface for development workflow
- **Examples** (`/examples/`): Demo capsules showcasing capabilities
- **NEPHRAZION Integration** (`/nephrazion/`): Hot-swap interfaces and hooks
- **Documentation** (`/docs/`): Architecture, API docs, usage guides

## 🔒 Security Features

- **Post-Quantum Signatures**: XMSS-based code signing with Merkle trees
- **Code Watermarking**: SWEET entropy-based provenance tracking
- **Owner-Locking**: Hardware-bound execution with capability tokens
- **Memory Safety**: Stack bounds checking and type safety
- **Control Flow Integrity**: Validated jumps and return address protection

## 🛠️ Build Requirements

- C++17 compatible compiler (GCC 7+, Clang 6+)
- Python 3.8+
- OpenSSL development libraries
- Make

## 📝 Usage Examples

### Creating and Running a Capsule

```bash
# Compile source to capsule
./cli/nexus-cli compile examples/fibonacci.nx -o fibonacci.nxc

# Sign with XMSS signature
./cli/nexus-cli sign fibonacci.nxc --key-id owner_key_001

# Execute with watermark verification
./cli/nexus-cli run fibonacci.nxc --verify-watermark --trace
```

### NEPHRAZION Hot-swap Integration

```bash
# Register a hot-swappable kernel
./cli/nexus-cli nephrazion register-kernel ml_accelerator.nxk

# Hot-swap during runtime
./cli/nexus-cli run fibonacci.nxc --nephrazion-swap ml_accelerator.nxk
```

## 🧪 Example Capsules

1. **Hello World** (`examples/hello/`): Basic output and arithmetic
2. **Fibonacci** (`examples/fibonacci/`): Recursive computation with stack management
3. **Neural Network** (`examples/neural/`): Tensor operations with NEPHRAZION acceleration

## 📚 Documentation

- [Architecture Overview](docs/ARCHITECTURE.md)
- [API Reference](docs/API.md)
- [Security Model](docs/SECURITY.md)
- [NEPHRAZION Integration](docs/NEPHRAZION.md)
- [Development Guide](docs/DEVELOPMENT.md)

## 🤝 Contributing

This is a research prototype demonstrating NEXUS-X concepts. See [DEVELOPMENT.md](docs/DEVELOPMENT.md) for contribution guidelines.

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.

## 🔬 Research Context

This prototype implements concepts from:
- Post-quantum cryptographic signatures (XMSS/RFC 8391)
- AI-resistant code watermarking (SWEET algorithm)
- Capability-based security models
- Hot-swappable runtime kernels

## 🔧 Key Innovations

### 1. Post-Quantum Security with XMSS
- Forward-secure digital signatures
- Merkle tree-based authentication
- Quantum-resistant cryptographic protection

### 2. AI Content Detection via SWEET Watermarking
- Entropy-based selective watermarking
- Statistical z-score detection
- Preserves code functionality while enabling provenance

### 3. Owner-Locking with Hardware Binding
- Cryptographic capability tokens
- Hardware fingerprint verification
- Fine-grained permission control

### 4. NEPHRAZION Hot-swap Integration
- Real-time kernel switching
- State preservation during swaps
- Zero-copy memory interfaces

## 🛡️ Security Model

The NEXUS-X security architecture implements defense-in-depth with multiple layers:

1. **Code Integrity**: XMSS signatures prevent tampering
2. **Code Provenance**: SWEET watermarks detect AI-generated content
3. **Execution Authorization**: Owner-locks restrict unauthorized use
4. **Runtime Safety**: VM sandboxing with bounds checking
5. **Resource Control**: Capability tokens limit system access

## 🚧 Development Status

**Current Phase**: Research Prototype (v0.1.0)

**Implemented Features**:
✅ Stack-based bytecode virtual machine
✅ XMSS post-quantum signature system  
✅ SWEET entropy-based watermarking
✅ Owner-locking with hardware binding
✅ NEPHRAZION kernel hot-swap framework
✅ Multi-platform build system
✅ Comprehensive CLI tools
✅ Example applications and documentation

**Planned Enhancements**:
🔄 JIT compilation for performance optimization
🔄 Extended instruction set architecture  
🔄 Hardware security module integration
🔄 Distributed execution capabilities
🔄 Advanced threat detection

---

**Note**: This is a simplified prototype for demonstration and research purposes. Production deployment requires additional security hardening, performance optimization, and comprehensive testing.

For detailed technical information, see the [Architecture Overview](docs/ARCHITECTURE.md) and [API Reference](docs/API.md).
