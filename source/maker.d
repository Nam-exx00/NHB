module maker;

ushort make(ubyte op, ubyte ri, ubyte rd, ubyte rs) {
    return cast(ushort)((op & 0xF) | ((ri & 0xF) << 4) | ((rd & 0xF) << 8) | ((rs & 0xF) << 12));
}