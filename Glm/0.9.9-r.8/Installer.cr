class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/include")
        copyDirectory(  path:       "#{sourcePath}/glm",
                        targetPath: "#{stagedPath}/usr/include/")
    end

end
