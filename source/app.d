import exgen;
import std.file;
import std.stdio;

string app;
size_t len;
string[]       files;
string[string] points;
string[]       paths;

string exec(string[] arr) {
    if (!len) return
        "NHB Helper\n" ~
        "Copyright Nam_exx00\n" ~
        "\n" ~
        app ~ "                      -> Get Help\n"                  ~
        app ~ " version              -> Display Version\n"           ~
        app ~ " (path)               -> Add File\n"                  ~
        app ~ " (text)               -> Add Text\n"                  ~
        app ~ " point  (name) (data) -> Point with name and data.\n" ~
        app ~ " result (path)        -> Add Output Path\n"           ~
        app ~ " build                -> Build To Output Path\n";
    else while (arr.length) {
        if (arr[0] == "version") {
            return
                "NHB Snapshot 20261206-01\n" ~
                "Copyright Nam_exx00\n" ~
                "\n" ~
                "Repository: https://github.com/Nam-exx00/NHB\n";
        } else if (arr[0] == "point") {
            points[arr[1]] = arr[2];
            arr = arr[2..$];
        } else if (arr[0] == "result") {
            paths ~= arr[1];
            arr = arr[1..$];
        } else if (arr[0] == "build") {
            string text;
            foreach (file; files)
                text ~= file ~ "\n";
            auto result = genex(text, points);
            if (paths.length) foreach (path; paths) std.file.write(path, result);
            else return cast(string)result;
        } else {
            try files ~= readText(arr[0]);
            catch (FileException) files ~= arr[0];
        }
        arr = arr[1..$];
    }

    return null;
}

void main(string[] args) {
    try {
        app = args[0];
        len = args.length - 1;
        std.stdio.writeln(exec(args[1..$]));
    } catch (Throwable e) {
        std.stdio.stderr.writeln("Esyeat Assembler Run Failed: " ~ e.msg);
        debug throw e;
    }
}