class Target < ISM::Software
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=/usr DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        deleteFile(path: "#{stagedPath}usr/lib/libgif.a")
        deleteFile(path: "#{buildPath}/doc/Makefile")

        deleteMatchingFiles( path:       "#{buildPath}/doc",
                                            extensions: ["1","xml"])
    end

end
