class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_BUILD_TYPE=Release                                                         \
                                    -DCMAKE_INSTALL_PREFIX=/usr                                                         \
                                    -DTESTDATADIR=#{buildPath}/testfiles                                                        \
                                    -DENABLE_LIBOPENJPEG:STRING=#{option(name: "Openjpeg") ? "openjpeg2" : "none"}            \
                                    -DENABLE_UNSTABLE_API_ABI_HEADERS=ON                                                \
                                    -DENABLE_GOBJECT_INTROSPECTION=#{option(name: "Gobject-Introspection") ? "ON" : "OFF"}    \
                                    -DENABLE_QT6=ON                                                                     \
                                    -DENABLE_GPGME=#{option(name: "Gpgme") ? "ON" : "OFF"}                                    \
                                    -DENABLE_LIBTIFF=#{option(name: "Libtiff") ? "ON" : "OFF"}                                \
                                    ..",
                        path:       buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} prefix=/usr install",
                    path:       buildPath)
    end

end
