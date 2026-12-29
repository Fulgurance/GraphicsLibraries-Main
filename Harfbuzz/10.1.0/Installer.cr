class Target < ISM::Software

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure                                            \
                                    #{buildPath}                            \
                                    --prefix=/usr                                                   \
                                    --buildtype=release                                             \
                                    -Dfreetype=enabled                                              \
                                    -Dgraphite2=#{option(name: "Graphite2") ? "enabled" : "disabled" }    \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"} \
                                    -Ddocs=disabled",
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
