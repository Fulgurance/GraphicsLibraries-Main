class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def helperSelectedGalliumDrivers
        galliumDrivers = String.new

        if option(name: "Gallium-Driver-R300")
            galliumDrivers += "r300,"
        end
        if option(name: "Gallium-Driver-R600")
            galliumDrivers += "r600,"
        end
        if option(name: "Gallium-Driver-Radeonsi")
            galliumDrivers += "radeonsi,"
        end
        if option(name: "Gallium-Driver-Nouveau")
            galliumDrivers += "nouveau,"
        end
        if option(name: "Gallium-Driver-Virgl")
            galliumDrivers += "virgl,"
        end
        if option(name: "Gallium-Driver-Svga")
            galliumDrivers += "svga,"
        end
        if option(name: "Gallium-Driver-Swrast")
            galliumDrivers += "swrast,"
        end
        if option(name: "Gallium-Driver-Iris")
            galliumDrivers += "iris,"
        end
        if option(name: "Gallium-Driver-Crocus")
            galliumDrivers += "crocus,"
        end
        if option(name: "Gallium-Driver-I915")
            galliumDrivers += "i915,"
        end
        if option(name: "Gallium-Driver-Zink")
            galliumDrivers += "zink,"
        end

        return galliumDrivers[0..-2]
    end

    def helperSelectedVulkanDrivers
        vulkanDrivers = String.new

        if option(name: "Vulkan-Driver-Amd")
            vulkanDrivers += "amd,"
        end
        if option(name: "Vulkan-Driver-Intel")
            vulkanDrivers += "intel,"
        end
        if option(name: "Vulkan-Driver-Intel-Hasvk")
            vulkanDrivers += "radeonsi,"
        end
        if option(name: "Vulkan-Driver-Nouveau")
            vulkanDrivers += "nouveau,"
        end
        if option(name: "Vulkan-Driver-Swrast")
            vulkanDrivers += "swrast,"
        end

        return vulkanDrivers[0..-2]
    end

    def configure
        super

        galliumDrivers = helperSelectedGalliumDrivers
        vulkanDrivers = helperSelectedVulkanDrivers

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                          \
                                    --reconfigure                                   \
                                    #{@buildDirectoryNames["MainBuild"]}            \
                                    --prefix=/usr                                   \
                                    --buildtype=release                             \
                                    -Dplatforms=x11,wayland                         \
                                    -Degl-native-platform=wayland                   \
                                    -Dgallium-drivers=\"#{galliumDrivers}\"         \
                                    -Dvulkan-drivers=\"#{vulkanDrivers}\"           \
                                    -Dvalgrind=disabled                             \
                                    -Dintel-clc=enabled                                             \
                                    -Dinstall-intel-clc=#{option(name: "Intel-Clc") ? "true" : "false"}   \
                                    -Dgallium-rusticl=false                                          \
                                    -Dllvm=enabled                                                  \
                                    -Drust_std=2021                                                 \
                                    -Dlibunwind=disabled",
                        path:       sourcePath)
    end
    
    def build
        super

        runNinjaCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
