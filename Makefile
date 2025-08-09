# NEXUS-X Prototype Multi-Platform Makefile
# Adapted from github.com/KRMisha/Makefile template

# Project configuration
PROJECT_NAME = nexus-x-prototype
VERSION = 0.1.0

# Compiler settings
CXX = g++
CC = gcc
PYTHON = python3

# Platform detection
UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Linux)
    PLATFORM = linux
    LDFLAGS += -ldl -pthread
endif
ifeq ($(UNAME_S),Darwin)
    PLATFORM = macos
    LDFLAGS += -framework CoreFoundation
endif
ifeq ($(OS),Windows_NT)
    PLATFORM = windows
    LDFLAGS += -lws2_32
    CXX = mingw32-g++
endif

# Directories
SRC_DIR = runtime
BUILD_DIR = build
BIN_DIR = bin
CLI_DIR = cli
EXAMPLES_DIR = examples
SECURITY_DIR = security

# Compiler flags
CXXFLAGS = -std=c++17 -Wall -Wextra -pedantic -O2
CFLAGS = -std=c11 -Wall -Wextra -pedantic -O2
DEBUG_FLAGS = -g -DDEBUG -O0
RELEASE_FLAGS = -O3 -DNDEBUG

# Include paths
INCLUDES = -I$(SRC_DIR)/include -I$(SECURITY_DIR)/include

# Source files
RUNTIME_SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
RUNTIME_OBJECTS = $(patsubst $(SRC_DIR)/%.cpp,$(BUILD_DIR)/%.o,$(RUNTIME_SOURCES))

SECURITY_SOURCES = $(wildcard $(SECURITY_DIR)/*.cpp)
SECURITY_OBJECTS = $(patsubst $(SECURITY_DIR)/%.cpp,$(BUILD_DIR)/security_%.o,$(SECURITY_SOURCES))

ALL_OBJECTS = $(RUNTIME_OBJECTS) $(SECURITY_OBJECTS)

# Targets
RUNTIME_TARGET = $(BIN_DIR)/nexus-runtime
CLI_TARGET = $(CLI_DIR)/nexus-cli

# Default target
.DEFAULT_GOAL = all

# Main targets
.PHONY: all clean debug release install test format lint docs examples

all: $(RUNTIME_TARGET) $(CLI_TARGET) examples

debug: CXXFLAGS += $(DEBUG_FLAGS)
debug: CFLAGS += $(DEBUG_FLAGS)
debug: all

release: CXXFLAGS += $(RELEASE_FLAGS)
release: CFLAGS += $(RELEASE_FLAGS)
release: all

# Runtime executable
$(RUNTIME_TARGET): $(ALL_OBJECTS) | $(BIN_DIR)
	$(CXX) $(ALL_OBJECTS) -o $@ $(LDFLAGS)
	@echo "Built NEXUS-X runtime for $(PLATFORM)"

# Object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

$(BUILD_DIR)/security_%.o: $(SECURITY_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

# CLI tools
$(CLI_TARGET): $(CLI_DIR)/nexus_cli.py
	@echo "#!/usr/bin/env $(PYTHON)" > $@
	@cat $< >> $@
	@chmod +x $@

# Examples
examples: $(RUNTIME_TARGET)
	@echo "Building example capsules..."
	@$(MAKE) -C $(EXAMPLES_DIR) all

# Directories
$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

$(BIN_DIR):
	@mkdir -p $(BIN_DIR)

# Security key generation
keys:
	@echo "Generating XMSS key pairs..."
	@$(PYTHON) $(SECURITY_DIR)/generate_keys.py --output $(SECURITY_DIR)/keys/

# Testing
test: all
	@echo "Running unit tests..."
	@$(PYTHON) -m pytest tests/ -v

# Code formatting
format:
	@echo "Formatting C++ code..."
	@find $(SRC_DIR) $(SECURITY_DIR) -name "*.cpp" -o -name "*.h" | xargs clang-format -i
	@echo "Formatting Python code..."
	@find $(CLI_DIR) -name "*.py" | xargs black

# Linting
lint:
	@echo "Linting C++ code..."
	@find $(SRC_DIR) $(SECURITY_DIR) -name "*.cpp" -o -name "*.h" | xargs cpplint
	@echo "Linting Python code..."
	@find $(CLI_DIR) -name "*.py" | xargs flake8

# Documentation
docs:
	@echo "Generating documentation..."
	@doxygen docs/Doxyfile
	@$(PYTHON) -c "import sphinx; sphinx.build_main(['-b', 'html', 'docs/', 'docs/_build/html'])"

# Installation
install: all
	@echo "Installing NEXUS-X to /usr/local/bin..."
	@sudo cp $(RUNTIME_TARGET) /usr/local/bin/
	@sudo cp $(CLI_TARGET) /usr/local/bin/

# Clean
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf $(BUILD_DIR) $(BIN_DIR) $(CLI_TARGET)
	@$(MAKE) -C $(EXAMPLES_DIR) clean
	@find . -name "*.pyc" -delete
	@find . -name "__pycache__" -delete

# Help
help:
	@echo "NEXUS-X Build System"
	@echo "===================="
	@echo "Available targets:"
	@echo "  all      - Build runtime and CLI tools"
	@echo "  debug    - Build with debug symbols"
	@echo "  release  - Build optimized release"
	@echo "  examples - Build example capsules"
	@echo "  keys     - Generate XMSS keys"
	@echo "  test     - Run test suite"
	@echo "  format   - Format source code"
	@echo "  lint     - Run code linters"
	@echo "  docs     - Generate documentation"
	@echo "  install  - Install to system"
	@echo "  clean    - Remove build artifacts"
	@echo ""
	@echo "Platform: $(PLATFORM)"
	@echo "Compiler: $(CXX)"

# Dependencies (automatic)
-include $(ALL_OBJECTS:.o=.d)
$(BUILD_DIR)/%.d: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	@$(CXX) $(CXXFLAGS) $(INCLUDES) -MM -MT $(@:.d=.o) $< > $@
