class Target < ISM::Software

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure                    \
                                    #{buildPath}    \
                                    --prefix=/usr                           \
                                    -Dgl_provider=gl                        \
                                    --buildtype=release",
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

        deleteFile(path: "#{stagedPath}/usr/lib64/libGLU.a")
    end

end
