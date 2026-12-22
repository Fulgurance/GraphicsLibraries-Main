class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runMesonCommand(arguments:  "setup --reconfigure                                                        \
                                    #{@buildDirectoryNames["MainBuild"]}                                        \
                                    --prefix=/usr                                                               \
                                    --buildtype=release                                                         \
                                    --wrap-mode=nofallback                                                      \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"} \
                                    -Dglycin=disabled                                                           \
                                    -Dman=false",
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

    def install
        super

        runGdkPixbufQueryLoadersCommand(arguments: "--update-cache")
    end

end
