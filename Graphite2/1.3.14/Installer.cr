class Target < ISM::Software

    def prepare
        super

        replaceMatchingFileLine(  path:       "#{sourcePath}/tests/CMakeLists.txt",
                                    text:       "cmptest",
                                    newLine:    "")
    end
    
    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr \
                                    #{sourcePath}",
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
