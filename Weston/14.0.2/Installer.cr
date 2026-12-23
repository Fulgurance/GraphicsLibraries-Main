class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                                  \
                                    --reconfigure                                           \
                                    #{@buildDirectoryNames["MainBuild"]}                    \
                                    --prefix=/usr                                           \
                                    --buildtype=release                                     \
                                    -Dimage-webp=#{option(name: "Libwebp") ? "true" : "false"}    \
                                    -Dbackend-rdp=false                                     \
                                    -Dbackend-vnc=false",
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
