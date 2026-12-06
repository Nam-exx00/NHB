module exgen;

import conver;
import maker;
import checker;
import gotor;
import inst;

import std.array;
import std.string;
import std.uni;
import std.conv;
import core.exception;

ubyte[] genex(string text, string[string] consts = new string[string]) {
    ubyte[]      result;
    uint[string] undefs;

    void check() {
        string[] removed;
        foreach (key, value; undefs) if (key in consts) {
            auto genned = get(consts[key], value.to!string);
            result[value]   = genned[0];
            result[value+1] = genned[1];
            removed        ~= key;
        }
        foreach (label; removed) undefs.remove(label);
    }

    auto lines = text.splitLines;
    foreach (line; lines) {
        line = line.strip;
        if (line.length) {
            line = line.split("is")[0].strip;
            auto argv = line.split;

            consts["there"]  = result.length.to!string;
            consts["total"] = consts.length.to!string;

            if (line.length) switch (argv[0].strip) {
                case "def":
                    consts[consts.get(argv[1].strip, argv[1].strip)] = consts.get(argv[2].strip, argv[2].strip);
                    break;
                case "goto":
                    try result ~= get(consts[argv[1].strip], consts["there"]);
                    catch (RangeError) {
                        undefs[argv[1].strip] = consts["there"].to!uint;
                        result ~= [0, 0];
                    }
                    break;
                case "mov":
                    string genned;
                    const  target = consts.get(argv[1].strip, argv[1].strip);
                    auto   n      = consts.get(argv[2].strip, argv[2].strip).conv;
                    while (n > 15) {
                        if (n & 15) genned = "\nai " ~ target ~ ' ' ~ (n & 15).to!string ~ ' ' ~ target ~ genned;
                        genned   = "\nbi " ~ target ~ " 4 " ~ target ~ genned;
                        n      >>= 4;
                    } result ~= genex("li " ~ target ~ ' ' ~ n.to!string ~ genned);
                    break;
                default:
                    auto opcode = consts.get(argv[0].strip, argv[0].strip);

                    ubyte op;
                    ubyte ri;
                    ubyte rd;
                    ubyte rs;

                    switch (opcode.check) {
                        case Type.Inst:
                            op = insts[opcode];
                            rd = cast(ubyte)consts.get(argv[1].strip, argv[1].strip).conv;
                            ri = cast(ubyte)consts.get(argv[2].strip, argv[2].strip).conv;
                            rs = cast(ubyte)consts.get(argv[3].strip, argv[3].strip).conv;
                            break;
                        case Type.Mrx:
                            op = insts["mrx"];
                            ri = mrxes[opcode];
                            rd = cast(ubyte)consts.get(argv[1].strip, argv[1].strip).conv;
                            rs = cast(ubyte)consts.get(argv[2].strip, argv[2].strip).conv;
                            break;
                        case Type.Mra:
                            op = insts["mrx"];
                            ri = mrxes["mra"];
                            rs = mras[opcode];
                            rd = cast(ubyte)consts.get(argv[1].strip, argv[1].strip).conv;
                            break;
                        case Type.Mrw:
                            op = insts["mrx"];
                            ri = mrxes["mra"];
                            rs = mras["mrw"];
                            rd = mrws[opcode];
                            break;
                        default: throw new Exception("Unknown Instruction: " ~ opcode);
                    }

                    auto made = make(op: op, ri: ri, rd: rd, rs: rs);
                    result ~= cast(ubyte)made;
                    result ~= cast(ubyte)(made >> 8);
            } check();
        }
    }

    return result;
}