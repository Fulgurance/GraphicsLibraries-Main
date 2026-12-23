class Target < ISM::Software

    module Default
        GobjectIntrospection = "Gobject-Introspection"
        GobjectIntrospectionEnabled = "enabled"
        GobjectIntrospectionDisabled = "disabled"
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

        gobjectIntrospectionMode = Default::GobjectIntrospectionDisabled

        if option(name: Default::GobjectIntrospection)
            gobjectIntrospectionMode = Default::GobjectIntrospectionEnabled
        end

        platformOptions = Default::Disabled

        if option(name: Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure    \
                                    --prefix=/usr           \
                                    #{platformOptions}      \
                                    --buildtype=release     \
                                    -Dsystemd_user_dir=/tmp \
                                    -Dintrospection=#{gobjectIntrospectionMode} \
                                    ..",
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

        deleteFile(path: "#{stagedPath}/tmp/at-spi-dbus-bus.service")
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
