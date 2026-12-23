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
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "true" : "false"}               \
                                    -Dman=true                                                                          \
                                    -Dtests=false                                                                       \
                                    -Dbroadway_backend=true",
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

    def deploy
        super

        runGtkQueryImmodules3Command(arguments: "--update-cache")
        runGlibCompileSchemasCommand(arguments: "/usr/share/glib-2.0/schemas")
    end

end
