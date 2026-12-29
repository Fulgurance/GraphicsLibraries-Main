class Target < ISM::Software

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure                                                                \
                                    #{buildPath}                                                \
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

end
