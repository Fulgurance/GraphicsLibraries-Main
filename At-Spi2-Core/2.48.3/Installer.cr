class Target < ISM::Software

    module Default
        Feature = "X11"
        Enabled = "-Dx11=enabled"
        Disabled = "-Dx11=disabled"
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
                                    -Dsystemd_user_dir=/tmp \
                                    ..",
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

        deleteFile("#{builtSoftwareDirectoryPath}#{rootPath}/tmp/at-spi-dbus-bus.service")
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
