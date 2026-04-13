BUILD_DIR := build
CMAKE_GENERATOR := MinGW Makefiles

.PHONY: all configure clean rebuild run examples

all: configure
	cmake --build $(BUILD_DIR) -j

configure:
	@if [ ! -f "$(BUILD_DIR)/Makefile" ]; then \
		mkdir -p $(BUILD_DIR); \
		cd $(BUILD_DIR) && cmake -G "$(CMAKE_GENERATOR)" ..; \
	fi

rebuild: clean all

clean:
	rm -rf $(BUILD_DIR)

run: all
	./$(BUILD_DIR)/bin/WriteCylinderInputs.exe

examples: all
	./$(BUILD_DIR)/bin/WriteCylinderInputs.exe
	./$(BUILD_DIR)/bin/ReadAndRewriteMeshInputs.exe
	./$(BUILD_DIR)/bin/WriteExampleBco.exe
	./$(BUILD_DIR)/bin/WriteExampleBcoFromMapper.exe
	./$(BUILD_DIR)/bin/WriteExamplePlt.exe
	./$(BUILD_DIR)/bin/WriteExampleVtu.exe
