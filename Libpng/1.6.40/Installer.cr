class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-static",
                     path: buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        createDirectory(path: "#{stagedPath}/usr/share/doc/#{versionName}")

        copyFile(   path: "#{buildPath}README",
                    targetPath: "#{stagedPath}/usr/share/doc/#{versionName}")

        copyFile(   path: "#{buildPath}libpng-manual.txt",
                    targetPath: "#{stagedPath}/usr/share/doc/#{versionName}")
    end

end
