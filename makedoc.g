##  this creates the documentation, needs: GAPDoc and AutoDoc packages, pdflatex
##  
##  Call this with GAP from within the package directory.
##
if fail = LoadPackage("AutoDoc", ">= 2016.01.21") then
    Error("AutoDoc 2016.01.21 or newer is required");
fi;

AutoDoc(rec(
    scaffold := rec(
        TitlePage := false,
        includes := [
            "introduction.xml",
            "basics.xml",
            "drawings.xml",
            "xsemigroup.xml",
        ],
        bib := "SgpViz",
        entities := rec(
            SgpViz := "<Alt Not=\"Text\"><URL\n   Text=\"SgpViz\">https://gap-packages.github.io/sgpviz/</URL></Alt><Alt Only=\"Text\"><Package>SgpViz</Package></Alt>",
        ),
    ),
    gapdoc := rec(
        LaTeXOptions := rec(
            EarlyExtraPreamble:="""
                \usepackage{graphicx}
                \usepackage{pgf}
                \usepackage{tikz}
                \usepgfmodule{plot}
                \usepgflibrary{plothandlers}
                \usetikzlibrary{shapes.geometric}
                \usetikzlibrary{shadings}
                """
        ),
    ),
));

PrintTo("version", GAPInfo.PackageInfoCurrent.Version);
