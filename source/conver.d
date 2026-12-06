module conver;

import std.conv;

uint conv(string text) {
    if (text[0] == '\'' && text[2] == '\'') return text[1];
    else return text.to!uint;
}