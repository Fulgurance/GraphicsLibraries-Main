class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                                \
                                    -DCMAKE_BUILD_TYPE=RELEASE                                  \
                                    -DENABLE_STATIC=FALSE                                       \
                                    -DCMAKE_INSTALL_DOCDIR=/usr/share/doc/#{versionName}        \
                                    -DCMAKE_INSTALL_DEFAULT_LIBDIR=lib                          \
                                    -DCMAKE_POLICY_VERSION_MINIMUM=3.5                          \
                                    -D CMAKE_SKIP_INSTALL_RPATH=ON                              \
                                    ..",
                        path:       buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
