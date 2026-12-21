class Target < ISM::Software

    module Default
        Cairo = "Cairo"
        CairoEnabled = "enabled"
        CairoDisabled = "disabled"
        GobjectIntrospection = "Gobject-Introspection"
        GobjectIntrospectionEnabled = "enabled"
        GobjectIntrospectionDisabled = "disabled"
        Feature = "Xft"
        Enabled = "-Dxft=enabled"
        Disabled = "-Dxft=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def configure
        super

        cairoMode = Default::CairoDisabled

        if option(Default::Cairo)
            cairoMode = Default::CairoEnabled
        end

        gobjectIntrospectionMode = Default::GobjectIntrospectionDisabled

        if option(Default::GobjectIntrospection)
            gobjectIntrospectionMode = Default::GobjectIntrospectionEnabled
        end

        platformOptions = Default::Disabled

        if option(Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup                                                                          \
                                    --reconfigure                                                                   \
                                    #{@buildDirectoryNames["MainBuild"]}                                            \
                                    --prefix=/usr                                                                   \
                                    #{platformOptions}                                                              \
                                    --buildtype=release                                                             \
                                    --wrap-mode=nofallback                                                          \
                                    -Dbuild-examples=false                                                          \
                                    -Dcairo=#{cairoMode}                                                            \
                                    -Dlibthai=disabled                             \
                                    -Dintrospection=#{gobjectIntrospectionMode}",
                        path:       mainWorkDirectoryPath)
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
