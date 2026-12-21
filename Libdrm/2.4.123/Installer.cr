class Target < ISM::Software

    module Default
        Feature = "Intel"
        Enabled = "-Dintel=enabled"
        Disabled = "-Dintel=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def configure
        super

        platformOptions = Default::Disabled

        if option(Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup --reconfigure    \
                                    --prefix=/usr           \
                                    #{platformOptions}      \
                                    --buildtype=release     \
                                    -Dudev=true             \
                                    -Dvalgrind=disabled",
                        path:       buildDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def build
        super

        runNinjaCommand(path: buildDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildDirectoryPath,
                        environment:    {"DESTDIR" => "#{builtSoftwareDirectoryPath}#{rootPath}"})
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
