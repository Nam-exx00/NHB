module maker;

ushort make(ubyte op, ubyte ri, ubyte rd, ubyte rs) {
    return cast(ushort)(op | (ri << 4) | (rd << 8) | (rs << 12));
}