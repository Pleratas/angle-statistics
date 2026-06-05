PROGRAM = ./bin/pdbx_pna_torsion_ae

INPUTS = \
	tests/data/PNA/pdbs/1HZS.pdb \
	tests/data/PNA/pdbs/1PDT.pdb \
	tests/data/PNA/pdbs/1PNN.pdb \
	tests/data/PNA/pdbs/3OK2.pdb

RESULTS = results
RAW_DIR = $(RESULTS)/raw
TSV = $(RESULTS)/pna_alpha_epsilon.tsv

.PHONY: all clean

all: $(TSV) $(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf

$(RESULTS) $(RAW_DIR):
	mkdir -p $@

$(TSV): $(PROGRAM) $(INPUTS) computation/extract_angles.awk | $(RESULTS) $(RAW_DIR)
	@tmp="$(TSV).tmp"; \
	echo "structure_id	source_file	chain	residue	alpha	epsilon" > $$tmp; \
	for input in $(INPUTS); do \
		structure=$$(basename $$input .pdb); \
		raw="$(RAW_DIR)/$$structure.raw"; \
		warn="$(RAW_DIR)/$$structure.warnings.log"; \
		$(PROGRAM) $$input > $$raw 2> $$warn; \
		awk -v structure_id=$$structure -v source_file=$$input \
		    -f computation/extract_angles.awk $$raw \
		    | tail -n +2 >> $$tmp; \
	done; \
	(head -n 1 $$tmp; tail -n +2 $$tmp | sort -k1,1 -k3,3 -k4,4n) > $(TSV); \
	rm -f $$tmp

$(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf: $(TSV) computation/plot_dihedrals.py
	python3 computation/plot_dihedrals.py $(TSV) $(RESULTS)

clean:
	rm -f $(TSV) $(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf
	rm -rf $(RAW_DIR)
