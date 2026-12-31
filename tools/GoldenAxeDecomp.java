// Cria funcoes do Golden Axe (System 16B) a partir de uma lista e exporta o pseudo-C.
// Uso: -postScript GoldenAxeDecomp.java funcs.txt saida.c
//@category System16
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.io.*;
import java.util.*;

public class GoldenAxeDecomp extends GhidraScript {
  public void run() throws Exception {
    String[] a = getScriptArgs();
    Memory mem = currentProgram.getMemory();
    Object[][] blocos = {
      {"tileram", 0x100000L, 0x10000L}, {"textram", 0x110000L, 0x1000L}, {"paletteram", 0x140000L, 0x1000L},
      {"sprites", 0x200000L, 0x800L}, {"io", 0xc40000L, 0x4000L}, {"workram", 0xffffc000L, 0x4000L}};
    boolean z80 = currentProgram.getLanguage().getProcessor().toString().equalsIgnoreCase("z80");
    if (z80) blocos = new Object[][] {{"latch_uPD7759", 0x8000L, 0x6000L}, {"ram_z80", 0xf800L, 0x800L}};
    for (Object[] b : blocos) {
      MemoryBlock m = mem.createUninitializedBlock((String) b[0], toAddr((Long) b[1]), (Long) b[2], false);
      m.setRead(true); m.setWrite(true); m.setExecute(false); m.setVolatile(b[0].equals("io"));
    }
    List<Address> lista = new ArrayList<>();
    for (String l : Files.readAllLines(Paths.get(a[0]))) {
      String[] c = l.trim().split("\\s+");
      if (c[0].isEmpty()) continue;
      Address e = toAddr(Long.parseLong(c[0], 16));
      lista.add(e);
      disassemble(e);
      Function f = getFunctionAt(e);
      if (f == null) f = createFunction(e, c.length > 1 ? c[1] : "sub_" + c[0]);
      else if (c.length > 1) f.setName(c[1], SourceType.USER_DEFINED);
    }
    analyzeAll(currentProgram);
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    int ok = 0;
    try (PrintWriter w = new PrintWriter(new FileWriter(a[1]))) {
      for (Address e : lista) {
        Function f = getFunctionAt(e);
        if (f == null) {   // entrada no meio de outra funcao: refaz a divisao a partir daqui
          clearListing(e, e.add(1)); disassemble(e);
          Function g = getFunctionContaining(e);
          if (g != null) removeFunction(g);
          f = createFunction(e, "sub_" + e.toString().substring(2));
          if (g != null) createFunction(g.getEntryPoint(), g.getName());
        }
        if (f == null) { w.println("//@@ " + e + " sem funcao"); println("sem funcao " + e + " " + getInstructionAt(e)); continue; }
        DecompileResults r = d.decompileFunction(f, 60, monitor);
        if (!r.decompileCompleted()) {   // processo do decompilador caiu: abre outro e tenta de novo
          d.dispose(); d = new DecompInterface(); d.openProgram(currentProgram); r = d.decompileFunction(f, 120, monitor);
        }
        w.println("//@@ " + e);
        if (r.decompileCompleted()) { w.println(r.getDecompiledFunction().getC()); ok++; }
        else w.println("// falha: " + r.getErrorMessage());
      }
    }
    println("funcoes " + lista.size() + " decompiladas " + ok);
  }
}
