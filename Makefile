BUILD_DIR=build
DOCS=thesis abstract-cs abstract-en
DOCS_PDF=$(DOCS:%=$(BUILD_DIR)/%.pdf)

all: $(DOCS_PDF)

$(BUILD_DIR)/%.pdf: %.tex FORCE | $(BUILD_DIR)/chapters 
	latexmk -outdir=$(BUILD_DIR) -auxdir=$(BUILD_DIR) $<

$(BUILD_DIR)/chapters:
	mkdir -p $@

clean:
	latexmk -C
	rm -rf $(BUILD_DIR)

FORCE:

.PHONY: all clean FORCE
