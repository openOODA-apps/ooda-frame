OODA_COMPILER ?= $(HOME)/.openooda/bin/ooda-compiler
OODA_RUNTIME_ROOT ?= $(HOME)/.openooda/bin
OODA_STANDARD_ROOT ?= $(HOME)/.openooda/ooda-standard
OODA_VERIFY ?= $(HOME)/.openooda/bin/ooda-verify
OODACODEX ?= $(HOME)/.openooda/AGENTS.md
OO_LIST_AMBIENT_QUOTA ?= 8589934592
OODA_FS_READDIR := $(HOME)/.openooda:$(CURDIR)
OODA_FS_WRITEDIR := $(CURDIR)
TMPDIR := $(CURDIR)/.ooda-cache/ooda-tmp
export OODA_COMPILER OODA_RUNTIME_ROOT OODA_STANDARD_ROOT OODA_VERIFY OO_LIST_AMBIENT_QUOTA OODA_FS_READDIR OODA_FS_WRITEDIR TMPDIR
BIN := dist/ooda-frame

.PHONY: all build build-openooda build-linux build-windows test det verify check shape clean

all: verify

dist/ooda-frame-native: core/native/main.oo core/native/proto.oo core/native/text.oo core/native/fx.oo core/native/calc_eval.oo core/native/input.oo core/native/view.oo core/native/views/calc.oo core/native/views/photos.oo core/native/views/generic.oo core/native/views/files.oo core/native/views/settings.oo core/native/views/telemetry.oo core/native/views/notepad.oo core/native/views/tier1/input.oo core/native/views/tier2/clock.oo core/native/views/tier2/calendar.oo core/native/views/tier2/screenshot.oo core/native/views/tier2/software.oo core/native/views/tier2/software_store.oo core/native/views/tier2/input.oo core/native/views/tier3/passwords.oo core/native/views/tier3/chat.oo core/native/views/tier3/remote.oo core/native/views/tier3/camera.oo core/native/views/tier3/flasher.oo core/native/views/tier3/studio.oo core/native/views/tier3/input.oo
	@mkdir -p dist .ooda-cache/ooda-tmp
	OO_LIST_AMBIENT_QUOTA=$(OO_LIST_AMBIENT_QUOTA) OODACODEX=$(OODACODEX) $(OODA_COMPILER) build --target x86_64-openooda --forbid-recursion core/native/main.oo -o $@

build-openooda: dist/ooda-frame-native
	@mkdir -p dist .ooda-cache/ooda-tmp
	OO_LIST_AMBIENT_QUOTA=$(OO_LIST_AMBIENT_QUOTA) OODACODEX=$(OODACODEX) $(OODA_COMPILER) build --target x86_64-openooda cli/main.oo -o dist/ooda-frame-openooda-x86_64
	@if readelf -d dist/ooda-frame-openooda-x86_64 | grep -q NEEDED; then echo "FAIL: NEEDED in dist/ooda-frame-openooda-x86_64"; exit 1; fi
	@if readelf -l dist/ooda-frame-openooda-x86_64 | grep -q INTERP; then echo "FAIL: INTERP in dist/ooda-frame-openooda-x86_64"; exit 1; fi

build-linux:
	@mkdir -p bin dist .ooda-cache/ooda-tmp
	OO_LIST_AMBIENT_QUOTA=$(OO_LIST_AMBIENT_QUOTA) OODACODEX=$(OODACODEX) $(OODA_COMPILER) build cli/main.oo -o $(BIN)
	@chmod +x $(BIN)
	strip $(BIN)
	@if readelf -d $(BIN) | grep -q NEEDED; then echo "FAIL: NEEDED in $(BIN)"; exit 1; fi
	@if readelf -l $(BIN) | grep -q INTERP; then echo "FAIL: INTERP in $(BIN)"; exit 1; fi
	@if readelf -h $(BIN) | grep -Eq 'Start of section headers:[[:space:]]*0 \(bytes'; then echo "FAIL: e_shoff == 0 in $(BIN)"; exit 1; fi
	@rm -f bin/ooda-frame dist/ooda-frame-linux-x86_64 && cp $(BIN) bin/ooda-frame && cp $(BIN) dist/ooda-frame-linux-x86_64

build-windows:
	@mkdir -p dist .ooda-cache/ooda-tmp
	OO_LIST_AMBIENT_QUOTA=$(OO_LIST_AMBIENT_QUOTA) OODACODEX=$(OODACODEX) $(OODA_COMPILER) build --target x86_64-w64-mingw32 cli/main.oo -o dist/ooda-frame-windows-x86_64.exe

build: build-openooda build-linux

check:
	@OODACODEX=$(OODACODEX) $(OODA_COMPILER) check --target x86_64-openooda --forbid-recursion core/native/main.oo
	@OODACODEX=$(OODACODEX) $(OODA_COMPILER) check cli/main.oo
	@OODACODEX=$(OODACODEX) $(OODA_COMPILER) check tests/test_functional.oo
	@OODACODEX=$(OODACODEX) $(OODA_COMPILER) check tests/test_refusal.oo

shape:
	@$(OODA_VERIFY) cycle $(CURDIR)

test: build
	@$(OODA_COMPILER) build tests/test_functional.oo -o bin/test_functional
	@$(OODA_COMPILER) build tests/test_refusal.oo -o bin/test_refusal
	@chmod +x bin/test_functional bin/test_refusal
	@OODA_LEAK_CHECK=1 ./bin/test_functional
	@OODA_LEAK_CHECK=1 ./bin/test_refusal

det:
	@mkdir -p .ooda-cache
	@$(OODA_COMPILER) build cli/main.oo -o .ooda-cache/det_a > /dev/null
	@$(OODA_COMPILER) build cli/main.oo -o .ooda-cache/det_b > /dev/null
	@cmp -s .ooda-cache/det_a .ooda-cache/det_b && echo "PASS: deterministic build (byte-identical)"

verify: check shape test det

clean:
	@rm -rf bin dist .ooda-cache
