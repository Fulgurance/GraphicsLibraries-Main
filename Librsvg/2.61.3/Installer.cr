class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure    \
                                    --prefix=/usr           \
                                    --buildtype=release     \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"} ",
                        path:       buildPath)
    end
    
    def build
        super

        usingGlibc = component(name: "C-Library") == "Glibc"

        runNinjaCommand(path: buildPath,
                        environment:    {"RUSTFLAGS" => (usingGlibc ? "" : "-C target-feature=-crt-static")})
    end
    
    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
