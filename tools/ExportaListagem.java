// Exporta a desmontagem (instrucoes, rotulos e dados) do programa aberto no Ghidra.
// Uso: -postScript ExportaListagem.java saida.asm
//@category System16
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.io.*;
public class ExportaListagem extends GhidraScript {
  public void run() throws Exception {
    PrintWriter w = new PrintWriter(getScriptArgs()[0]);
    Address a = currentProgram.getMinAddress(), fim = getMemoryBlock(a).getEnd();
    try {
    while (a != null && a.compareTo(fim) <= 0) {
      for (Symbol s : currentProgram.getSymbolTable().getSymbols(a)) w.println(s.getName() + ":");
      Instruction i = getInstructionAt(a);
      StringBuilder h = new StringBuilder();
      if (i != null) {
        for (byte b : i.getBytes()) h.append(String.format("%02x ", b));
        w.println(String.format("  %04X: %-13s %s", a.getOffset(), h, i.toString()));
        if (a.getOffset() + i.getLength() > fim.getOffset()) break;
        a = a.add(i.getLength()); continue;
      }
      Address c = a; int n = 0;
      while (n < 16 && c.compareTo(fim) <= 0 && getInstructionAt(c) == null && (n == 0 || currentProgram.getSymbolTable().getSymbols(c).length == 0)) {
        h.append(String.format("%s$%02x", n == 0 ? "" : ",", getByte(c))); n++;
        if (c.equals(fim)) break; c = c.add(1);
      }
      w.println(String.format("  %04X: db %s", a.getOffset(), h));
      if (a.getOffset() + n > fim.getOffset()) break;
      a = a.add(n);
    }
    } catch (ghidra.program.model.mem.MemoryAccessException e) { println("fim dos dados em " + a);
    } finally { w.close(); }
  }
}
