class Target < ISM::Software
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=/usr DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        deleteFile(path: "#{stagedPath}usr/lib/libgif.a")
        deleteFile(path: "#{inSourceBuildPath}/doc/Makefile")

        deleteMatchingFiles( path:       "#{inSourceBuildPath}/doc",
                                            extensions: ["1","xml"])
    end

end
