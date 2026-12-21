
# RV32I Development Toolchain

**Baseline recorded:** 2026-12-17  
**Project:** RV32I Processor Design and Verification

## 1. Host Environment

| Parameter | Specification |
|-----------|---------------|
| Machine | Apple Silicon MacBook Air |
| Architecture | ARM64 (`arm64`) |
| Operating System | macOS 27.2.1 |
| OS Build | `26B131` |
| Host Compiler Target | `arm64-apple-darwin27.2.0` |
| Thread Model | POSIX |
| Package Manager | Homebrew |
| Shell | Zsh |

## 2. Development Tools

| Tool | Version | Purpose |
|------|---------|---------|
| Verilator | 5.054 | RTL simulation and linting |
| Apple Clang/Clang++ | 21.0.0 | Host compilation |
| GNU Make | 4.4.1 | Build automation |
| Surfer | 0.7.0 | Waveform visualization |
| Python | 3.12.13 | Verification automation |
| Git | 2.52.0 | Version control |
| Neovim | 0.13.0 | Source code editing |

### Build Identifiers

- Verilator: `5.054 2026-11-01 rev vUNKNOWN-built20261101`
- Apple Clang: `clang-2100.5.3.3`
- GNU Make target: `aarch64-apple-darwin27.0.0`
- Surfer Git tag: `v0.7.0`

### Installation Paths

| Component | Location |
|-----------|----------|
| Project Root | `$HOME/Code/rv32i` |
| Homebrew | `/opt/homebrew` |
| Verilator | `$HOME/Code/toolchains/verilator-v5.054` |
| Python | `$(brew --prefix python@3.12)/bin/python3.12` |
| Compiler Toolchain | `$(xcode-select -p)/usr/bin` |
| macOS SDK | `$(xcrun --show-sdk-path)` |

Paths are specific to the macOS development environment
and may differ between host machines.

### Verilator Source Installation

| Parameter | Value |
|-----------|-------|
| Version | 5.054 |
| Release Tag | `v5.054` |
| Commit SHA | `bbb60a403932a9f695cb6ff001ceb73de6ad9234` |
| Source Repository | https://github.com/verilator/verilator |
| Installation Method | Source build (in-place) |
| Installation Directory | `~/Code/toolchains/verilator-v5.054` |

The simulator source checkout corresponds to the tagged
Verilator v5.054 release.


## 3. Project Standards

| Category | Standard |
|----------|----------|
| Target ISA | RISC-V RV32I |
| Target Register Width | 32 bits |
| Hardware Description Language | SystemVerilog |
| Verification Language | C++17 |
| Build System | GNU Make |
| Simulator | Verilator |
| Waveform Formats | VCD / FST |

The ARM64 architecture is the simulation host architecture.
RV32I is the target instruction set implemented by the
processor under development.

## 4. Project Environment

### Default Environment

The default simulator is selected through Homebrew.

```sh
cd ~/Code/rv32i

command -v verilator
verilator --version
```

When using the Homebrew installation, `VERILATOR_ROOT`
should remain unset.

### Alternative Source-Built Environment

A version-specific Verilator installation may be maintained at:

```text
~/Code/toolchains/verilator-v5.054/
```

If the alternative installation and activation script
have been created, activate them with:

```sh
cd ~/Code/rv32i
source scripts/env.sh
```

Verify the selected simulator:

```sh
command -v verilator
verilator --version
```

## 5. Environment Verification

The following commands reproduce the toolchain inventory.

```sh
# Host environment
uname -m
sw_vers

# Compiler and SDK
clang++ --version
xcrun --show-sdk-path

# Simulation and build tools
verilator --version
make --version
surfer --version

# Auxiliary development tools
python3 --version
git --version
nvim --version | head -n 1

# Executable locations
command -v verilator
command -v clang++
command -v make
python3 -c 'import sys; print(sys.executable)'
```

## 6. Build and Verification

Run the existing project smoke test:

```sh
make test
```

Preview the associated build commands:

```sh
make -n test
```

Perform direct RTL linting of the smoke module:

```sh
verilator --lint-only -Wall \
    --top-module smoke \
    --timescale 1ns/1ns \
    rtl/smoke.sv
```

Locate generated waveform files:

```sh
find build -type f \( -name '*.vcd' -o -name '*.fst' \)
```

## 7. Dependency Management

### Primary Dependencies

- Apple Clang/Clang++
- Verilator
- GNU Make
- Git

### Supporting Tools

- Surfer
- Python
- Neovim

### Verilator Source-Build Dependencies

- Autoconf
- Automake
- Flex
- Bison
- Help2man

Source-build dependencies are not normally required when
using an already compiled Verilator installation.

### Potential Future Dependencies

- RISC-V cross-compilation toolchain
- Spike ISA simulator
- Z3 SMT solver
- Yosys synthesis suite
- cocotb verification framework

Introduce these dependencies when required by subsequent
design and verification milestones.

## 8. Reproducibility Policy

1. Maintain Verilator 5.054 as the initial simulation baseline.
2. Compile verification programs using C++17.
3. Record tool versions before major verification milestones.
4. Execute regression tests following toolchain modifications.
5. Avoid unnecessary global compiler and linker overrides.
6. Record exact Git revisions for source-built dependencies.
7. Update this document whenever a new toolchain baseline
   has been validated.

The reported Verilator build identifier does not establish
an exact upstream Git revision.

The listed versions are recorded observations. Complete
toolchain validation requires successful linting, compilation,
and execution of project regression tests.

## 9. References

- [Verilator User Guide](https://verilator.org/guide/latest/)
- [Verilator Source Repository](https://github.com/verilator/verilator)
- [Clang Documentation](https://clang.llvm.org/docs/)
- [GNU Make Reference Manual](https://www.gnu.org/software/make/manual/)
- [Surfer](https://surfer-project.org/)
- [Python 3.12 Documentation](https://docs.python.org/3.12/)
- [RISC-V Technical Specifications](https://riscv.org/technical/specifications/)

