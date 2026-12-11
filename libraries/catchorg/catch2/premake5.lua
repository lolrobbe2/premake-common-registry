local function generateCatch2UserConfig()
    local templatePath = "src/catch2/catch_user_config.hpp.in"
    local outputDir = "generated-includes/catch2"
    local outputPath = path.join(outputDir, "catch_user_config.hpp")

    local template = io.readfile(templatePath)

    assert(template, "Catch2 configuration template not found: " .. templatePath)

    -- Disable CMake configuration directives.
    -- Catch2 will perform its own feature detection.
    local contents = template:gsub(
        "#cmakedefine%s+([%w_]+)[^\r\n]*",
        "/* #undef %1 */"
    )

    -- Apply Catch2 default values.
    contents = contents:gsub(
        "@CATCH_CONFIG_DEFAULT_REPORTER@",
        "console"
    )

    contents = contents:gsub(
        "@CATCH_CONFIG_CONSOLE_WIDTH@",
        "80"
    )

    -- Create output directories.
    if not os.isdir("generated-includes") then
        os.mkdir("generated-includes")
    end

    if not os.isdir(outputDir) then
        os.mkdir(outputDir)
    end

    -- Only regenerate when the contents change.
    local result, err = os.writefile_ifnotequal(contents, outputPath)

    if result < 0 then
        error("Failed to generate Catch2 configuration: " .. tostring(err))
    end
end

generateCatch2UserConfig()

project "catch2"
    language    "C++"
    kind        "StaticLib"

    uses        { "catch2_static" }

    warnings    "Off"

    includedirs
    {
        "src",
        "generated-includes"
    }

    files
    {
        "src/catch2/**.hpp",
        "src/catch2/**.cpp",
        "generated-includes/catch2/catch_user_config.hpp"
    }

    -- Catch2WithMain is built separately.
    removefiles
    {
        "src/catch2/internal/catch_main.cpp"
    }

    -- Windows DLL export definition.
    filter "kind:SharedLib"
        defines { "Catch2_EXPORTS" }

    filter {}

    usage "catch2_static"
        kind "StaticLib"

    usage "catch2_dynamic"
        kind "SharedLib"
        defines
        {
            "CATCH_CONFIG_SHARED_LIBRARY"
        }