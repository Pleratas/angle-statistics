PROGRAM = ./bin/pdbx_pna_torsion_ae
INPUT = tests/data/PNA/pdbs/1HZS.pdb
STRUCTURE = 1HZS
RESULTS = results
RAW = $(RESULTS)/pna_alpha_epsilon.raw
TSV = $(RESULTS)/pna_alpha_epsilon.tsv

.PHONY: all clean

all: $(TSV) $(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf

$(RESULTS):
	mkdir -p $(RESULTS)

$(RAW): $(PROGRAM) $(INPUT) | $(RESULTS)
	$(PROGRAM) $(INPUT) > $(RAW) 2> $(RESULTS)/warnings.log

$(TSV): $(RAW) computation/extract_angles.awk
	awk -v structure_id=$(STRUCTURE) -v source_file=$(INPUT) \
	    -f computation/extract_angles.awk $(RAW) \
	    | (read header; echo "$$header"; sort -k3,3 -k4,4n) > $(TSV)

$(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf: $(TSV) computation/plot_dihedrals.py
	python3 computation/plot_dihedrals.py $(TSV) $(RESULTS)

clean:
	rm -f $(RAW) $(TSV) $(RESULTS)/summary.txt $(RESULTS)/dihedral_distributions.pdf $(RESULTS)/alpha_epsilon_scatter.pdf $(RESULTS)/warnings.log
