project "cxxopts"
    language    "C++"
    kind        "None"

    uses        { "cxxopts" }

    warnings    "Off"

    files
    {
        "include/cxxopts.hpp"
    }

    usage "cxxopts"
        includedirs
        {
            "include"
        }