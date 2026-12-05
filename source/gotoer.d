module gotoer;

import exgen;
import std.conv;

auto get(string target, string there) {
    auto offset =   target.to!int - (there.to!int + 2);
    if (offset < 0) return genex("brui " ~ (-offset).to!string);
    else            return genex("brdi " ~    offset.to!string);
}