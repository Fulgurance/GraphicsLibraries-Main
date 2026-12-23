class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                          \
                                    --reconfigure                                   \
                                    #{@buildDirectoryNames["MainBuild"]}            \
                                    --prefix=/usr                                   \
                                    --buildtype=release                             \
                                    -Dplatforms=x11,wayland                         \
                                    -Degl-native-platform=wayland                   \
                                    -Dgallium-drivers=\"iris,nouveau,zink,swrast\"  \
                                    -Dvulkan-drivers=\"\"                           \
                                    -Dvalgrind=disabled                             \
                                    -Dlibunwind=disabled",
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
