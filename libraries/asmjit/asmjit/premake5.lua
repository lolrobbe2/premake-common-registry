project "asmjit"
    language    "C++"
    kind        "StaticLib"

    uses        { "asmjit_static" }

    warnings    "Off"

    includedirs
    {
        "."
    }

    files
    {
        "asmjit/**.h",
        "asmjit/**.cpp"
    }

    removefiles
    {
        "asmjit/**_test.cpp"
    }

    usage "asmjit_static"
        kind "StaticLib"
        defines { "ASMJIT_STATIC" }

    usage "asmjit_dynamic"
        kind "SharedLib"