class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:      "-DCMAKE_INSTALL_PREFIX=/usr        \
                                        -DCMAKE_BUILD_TYPE=Release          \
                                        -DBUILD_TESTING=OFF                 \
                                        -DENABLE_CXX11=ON                   \
                                        -DBUILD_PERF_TESTS=OFF              \
                                        -DWITH_XINE=OFF                     \
                                        -DBUILD_TESTS=OFF                   \
                                        -DENABLE_PRECOMPILED_HEADERS=OFF    \
                                        -DCMAKE_SKIP_INSTALL_RPATH=ON       \
                                        -DBUILD_WITH_DEBUG_INFO=OFF         \
                                        -W no-dev                           \
                                        -B #{buildPath}            \
                                        -G Ninja",
                        path:           sourcePath)
    end

    def build
        super

        runCmakeCommand(arguments:      "--build #{buildPath}",
                        path:           sourcePath)
    end

    def prepareInstallation
        super

        runCmakeCommand(arguments:      "--install #{buildPath}",
                        path:           sourcePath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
