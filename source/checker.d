module checker;

import inst;
import core.exception;

enum Type {
    Unk, Inst,
    Mra, Mrb, Mrc, Mrd, Mre, Mrf, Mrg,
    Mrh, Mri, Mrj, Mrk, Mrl, Mrn, Mrm,
    Mro, Mrp, Mrq,      Mrr, Mrs, Mrt,
    Mru, Mrv, Mrw,      Mrx, Mry, Mrz,
}

Type check(string text) {
    ubyte opcode;

    try {
        opcode = insts[text];
        return Type.Inst;
    } catch (RangeError) try {
        opcode = mrxes[text];
        return Type.Mrx;
    } catch (RangeError) try {
        opcode = mras[text];
        return Type.Mra;
    } catch (RangeError) try {
        opcode = mrws[text];
        return Type.Mrw;
    } catch (RangeError) return Type.Unk;
}