class Target < ISM::Software
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/include")
        copyDirectory(  path:       "#{mainWorkDirectoryPath}/glm",
                        targetPath: "#{builtSoftwareDirectoryPath}#{rootPath}/usr/include/")
    end

end
