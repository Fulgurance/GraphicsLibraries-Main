class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-static",
                     path: inSourceBuildPath)
    end
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        createDirectory(path: "#{stagedPath}/usr/share/doc/#{versionName}")

        copyFile(   path: "#{inSourceBuildPath}/README",
                    targetPath: "#{stagedPath}/usr/share/doc/#{versionName}")

        copyFile(   path: "#{inSourceBuildPath}/libpng-manual.txt",
                    targetPath: "#{stagedPath}/usr/share/doc/#{versionName}")
    end

end
