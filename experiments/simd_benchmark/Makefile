# Benchmark de kernels SIMD vs C. Ver README.md.
#
#   make test     correctitud de todas las implementaciones
#   make run      benchmark -> results/kernels.csv, results/bandwidth.csv y gráfico
#   make repeat   REPEAT corridas completas -> results/kernels_repeat.csv
#   make disasm   asm que genera gcc por variante -> results/disasm/
#
# Requiere nasm (está en la imagen Docker del proyecto, ver README.md).

CXX      ?= g++
AS       := nasm
ASFLAGS  := -felf64
# src/linalg_asm.asm llama a malloc/calloc sin `wrt ..plt`: hay que linkear sin PIE
LDFLAGS  := -no-pie -z noexecstack
HFLAGS   := -std=c++17 -O2 -Wall -Wextra

CORE     ?= 1
RUNS     ?= 21
REPEAT   ?= 5
export MPLCONFIGDIR ?= /tmp/mplconfig
PYTHON   ?= $(shell test -x ../../.venv/bin/python && echo ../../.venv/bin/python || echo python3)

B := build
R := results

VARIANTS := O0 Og O1 O2 O3 O3_native O3_native_fastmath
FLAGS_O0                 := -O0
FLAGS_Og                 := -Og
FLAGS_O1                 := -O1
FLAGS_O2                 := -O2
FLAGS_O3                 := -O3
FLAGS_O3_native          := -O3 -march=native
FLAGS_O3_native_fastmath := -O3 -march=native -ffast-math

C_OBJS   := $(VARIANTS:%=$(B)/kernels_c_%.o)
ASM_OBJS := $(B)/linalg_asm.o $(B)/linalg_simd.o

.PHONY: all test run plot repeat disasm check-copy clean
all: $(B)/harness $(B)/test_kernels

$(B) $(R) $(R)/repeat $(R)/disasm:
	mkdir -p $@

$(B)/kernels_c_%.o: kernels_c.cpp | $(B)
	$(CXX) -std=c++17 $(FLAGS_$*) -DKERNELS_NS=c_$* -c $< -o $@

# asm original de la app, sin modificar
$(B)/linalg_asm.o: ../../src/linalg_asm.asm | $(B)
	$(AS) $(ASFLAGS) $< -o $@

$(B)/linalg_simd.o: linalg_simd.asm | $(B)
	$(AS) $(ASFLAGS) $< -o $@

$(B)/harness: harness.cpp kernels.h $(C_OBJS) $(ASM_OBJS)
	$(CXX) $(HFLAGS) harness.cpp $(C_OBJS) $(ASM_OBJS) $(LDFLAGS) -o $@

$(B)/test_kernels: test_kernels.cpp kernels.h $(C_OBJS) $(ASM_OBJS)
	$(CXX) $(HFLAGS) test_kernels.cpp $(C_OBJS) $(ASM_OBJS) $(LDFLAGS) -o $@

# kernels_c.cpp tiene que ser una copia textual de las funciones de src/linalg.cpp
check-copy: | $(B)
	@awk '/^float\*? [A-Za-z]+C\($$/{p=1} p{print} p&&/^}$$/{p=0; print ""}' ../../src/linalg.cpp > $(B)/.linalg_funcs.txt
	@sed -n '/BEGIN copia src\/linalg.cpp/,/END copia src\/linalg.cpp/p' kernels_c.cpp | sed '1d;$$d' > $(B)/.copy_funcs.txt
	@diff -u $(B)/.linalg_funcs.txt $(B)/.copy_funcs.txt && echo "check-copy: kernels_c.cpp == src/linalg.cpp"


test: check-copy $(B)/test_kernels
	./$(B)/test_kernels

run: $(B)/harness | $(R)
	taskset -c $(CORE) ./$(B)/harness --runs $(RUNS) --csv $(R)/kernels.csv --bw-csv $(R)/bandwidth.csv
	$(MAKE) plot

plot:
	$(PYTHON) plot_results.py $(R)/kernels.csv $(R)/kernels_speedup.png

# Variabilidad entre corridas: REPEAT procesos independientes
repeat: $(B)/harness | $(R)/repeat
	for i in $$(seq 1 $(REPEAT)); do \
	  taskset -c $(CORE) ./$(B)/harness --runs $(RUNS) --csv $(R)/repeat/run_$$i.csv > /dev/null || exit 1; \
	  echo "corrida $$i/$(REPEAT) ok"; \
	done
	$(PYTHON) summarize_repeat.py $(R)/kernels_repeat.csv $(R)/repeat/run_*.csv

# Código que genera gcc para cada variante (sintaxis Intel)
disasm: | $(R)/disasm
	@$(foreach v,$(VARIANTS),\
	  $(CXX) -std=c++17 $(FLAGS_$(v)) -DKERNELS_NS=c_$(v) -S -masm=intel \
	    -fno-asynchronous-unwind-tables kernels_c.cpp -o - | c++filt > $(R)/disasm/kernels_c_$(v).s && \
	  echo "$(R)/disasm/kernels_c_$(v).s  ($(FLAGS_$(v)))";)

clean:
	rm -rf $(B)
