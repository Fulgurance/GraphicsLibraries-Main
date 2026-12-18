class Target < ISM::Software
    
    def configure
        super

        configureSource(arguments:  "--prefix=/usr  \
                                    --disable-static",
                        path:       buildDirectoryPath)
    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath} install",
                    path:       buildDirectoryPath)

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/doc/#{versionName}")

        copyFile(   "#{buildDirectoryPath}README",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/doc/#{versionName}")

        copyFile(   "#{buildDirectoryPath}libpng-manual.txt",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/doc/#{versionName}")
    end

end
