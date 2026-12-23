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

        if option(name: Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure    \
                                    --prefix=/usr           \
                                    #{platformOptions}      \
                                    --buildtype=release     \
                                    -Dudev=true             \
                                    -Dvalgrind=disabled",
                        path:       buildPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
