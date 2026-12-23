class Target < ISM::Software
    
    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure                                                                \
                                    #{@buildDirectoryNames["MainBuild"]}                                                \
                                    --prefix=/usr                                                                       \
                                    --buildtype=release                                                                 \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"}         \
                                    -Dmedia-gstreamer=#{option(name: "Gstreamer") ? "enabled" : "disabled"}                   \
                                    -Dbuild-demos=false                                                                 \
                                    -Dbuild-testsuite=false                                                             \
                                    -Dbuild-examples=false                                                              \
                                    -Dbuild-tests=false                                                                 \
                                    -Dvulkan=disabled",
                        path:       sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
