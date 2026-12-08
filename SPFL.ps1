# Powershell Forge Launcher by sylvi
# TLauncher Authentication Libraries used for offline authentication

# clear screen
cls

# load powershell modules

# https://gist.github.com/dalton-cole/4b9b77db108c554999eb
# Unnecessary as this isn't working
#$md5 = New-Object -TypeName System.Security.Cryptography.MD5CryptoServiceProvider
#$utf8 = New-Object -TypeName System.Text.UTF8Encoding

# titles
$originalTitle = $host.ui.RawUI.WindowTitle
$host.ui.RawUI.WindowTitle = "Sylvia's PowerShell Forge Launcher"

echo "Sylvia's PowerShell Forge Launcher"
echo "=================================="

# collect information about system

$invoker = cmd.exe /c "echo %username%"

if ([System.Environment]::OSVersion.Version.Build -lt "22000") {
    $windowsver = "10" # note: this WILL get 10 for versions such as windows 8, 7, etc.
} else {
    $windowsver = "11"
}

# collect information about minecraft launch

$name = Read-Host "Login as user [offline mode]" # uuid is MD5 hash of "OfflinePlayer:$name" according to https://chunkscan.com/offline-uuid-generator
#$uuid = [System.BitConverter]::ToString($md5.ComputeHash($utf8.GetBytes($name)))
#echo $uuid
$uuid = "c7482c09-71d6-3425-8331-ab7492b55105" # You have to get this yourself. Get it from https://tools.minecraft.wiki/static/tools/playerUuid/
$version = "Forge 1.20.1"
$mcroot = "C:\Users\$invoker\Desktop\Minecraft\JavaPortableLauncher\Data\AppData\.minecraft"
$showOutput = "false"
$javaExecutable = "$mcroot\runtime\java-runtime-gamma\windows\java-runtime-gamma\bin\java.exe"
$ramAllocation = "3000"

# building expression

$launchCommand = "$javaExecutable `"-Dos.name=Windows $windowsver`" `"-Dos.version=$windowsver.0`" -XX:+UnlockExperimentalVMOptions -XX:+UseG1GC -XX:G1NewSizePercent=20 -XX:G1ReservePercent=20 -XX:MaxGCPauseMillis=50 -XX:G1HeapRegionSize=32M `"-Dfml.ignoreInvalidMinecraftCertificates=true`" `"-Dfml.ignorePatchDiscrepancies=true`" `"-Djava.net.preferIPv4Stack=true`" -XX:HeapDumpPath=MojangTricksIntelDriversForPerformance_javaw.exe_minecraft.exe.heapdump -Xss1M `"-Djava.library.path=$mcroot\versions\$version\natives`" `"-Djna.tmpdir=$mcroot\versions\$version\natives`" `"-Dorg.lwjgl.system.SharedLibraryExtractPath=$mcroot\versions\$version\natives`" `"-Dio.netty.native.workdir=$mcroot\versions\$version\natives`" `"-Dminecraft.launcher.brand=minecraft-launcher`" `"-Dminecraft.launcher.version=2.3.173`" -cp `"$mcroot\libraries\cpw\mods\securejarhandler\2.1.10\securejarhandler-2.1.10.jar;$mcroot\libraries\org\ow2\asm\asm\9.9.1\asm-9.9.1.jar;$mcroot\libraries\org\ow2\asm\asm-commons\9.9.1\asm-commons-9.9.1.jar;$mcroot\libraries\org\ow2\asm\asm-tree\9.9.1\asm-tree-9.9.1.jar;$mcroot\libraries\org\ow2\asm\asm-util\9.9.1\asm-util-9.9.1.jar;$mcroot\libraries\org\ow2\asm\asm-analysis\9.9.1\asm-analysis-9.9.1.jar;$mcroot\libraries\net\minecraftforge\accesstransformers\8.0.4\accesstransformers-8.0.4.jar;$mcroot\libraries\org\antlr\antlr4-runtime\4.9.1\antlr4-runtime-4.9.1.jar;$mcroot\libraries\net\minecraftforge\eventbus\6.2.33\eventbus-6.2.33.jar;$mcroot\libraries\net\minecraftforge\forgespi\7.0.1\forgespi-7.0.1.jar;$mcroot\libraries\net\minecraftforge\coremods\5.2.4\coremods-5.2.4.jar;$mcroot\libraries\cpw\mods\modlauncher\10.0.9\modlauncher-10.0.9.jar;$mcroot\libraries\net\minecraftforge\unsafe\0.2.0\unsafe-0.2.0.jar;$mcroot\libraries\net\minecraftforge\mergetool\1.1.5\mergetool-1.1.5-api.jar;$mcroot\libraries\com\electronwill\night-config\core\3.6.4\core-3.6.4.jar;$mcroot\libraries\com\electronwill\night-config\toml\3.6.4\toml-3.6.4.jar;$mcroot\libraries\org\apache\maven\maven-artifact\3.8.5\maven-artifact-3.8.5.jar;$mcroot\libraries\net\jodah\typetools\0.6.3\typetools-0.6.3.jar;$mcroot\libraries\net\minecrell\terminalconsoleappender\1.2.0\terminalconsoleappender-1.2.0.jar;$mcroot\libraries\org\jline\jline-reader\3.12.1\jline-reader-3.12.1.jar;$mcroot\libraries\org\jline\jline-terminal\3.12.1\jline-terminal-3.12.1.jar;$mcroot\libraries\org\spongepowered\mixin\0.8.5\mixin-0.8.5.jar;$mcroot\libraries\org\openjdk\nashorn\nashorn-core\15.4\nashorn-core-15.4.jar;$mcroot\libraries\net\minecraftforge\JarJarSelector\0.3.19\JarJarSelector-0.3.19.jar;$mcroot\libraries\net\minecraftforge\JarJarMetadata\0.3.19\JarJarMetadata-0.3.19.jar;$mcroot\libraries\cpw\mods\bootstraplauncher\1.1.2\bootstraplauncher-1.1.2.jar;$mcroot\libraries\net\minecraftforge\JarJarFileSystems\0.3.19\JarJarFileSystems-0.3.19.jar;$mcroot\libraries\net\minecraftforge\fmlloader\1.20.1-47.4.20\fmlloader-1.20.1-47.4.20.jar;$mcroot\libraries\net\minecraftforge\fmlearlydisplay\1.20.1-47.4.20\fmlearlydisplay-1.20.1-47.4.20.jar;$mcroot\libraries\com\github\oshi\oshi-core\6.2.2\oshi-core-6.2.2.jar;$mcroot\libraries\com\google\code\gson\gson\2.10\gson-2.10.jar;$mcroot\libraries\com\google\guava\failureaccess\1.0.1\failureaccess-1.0.1.jar;$mcroot\libraries\com\google\guava\guava\31.1-jre\guava-31.1-jre.jar;$mcroot\libraries\com\ibm\icu\icu4j\71.1\icu4j-71.1.jar;$mcroot\libraries\org\tlauncher\authlib\4.0.43.1\authlib-4.0.43.1.jar;$mcroot\libraries\com\mojang\blocklist\1.0.10\blocklist-1.0.10.jar;$mcroot\libraries\com\mojang\brigadier\1.1.8\brigadier-1.1.8.jar;$mcroot\libraries\com\mojang\datafixerupper\6.0.8\datafixerupper-6.0.8.jar;$mcroot\libraries\com\mojang\logging\1.1.1\logging-1.1.1.jar;$mcroot\libraries\org\tlauncher\patchy\2.2.101\patchy-2.2.101.jar;$mcroot\libraries\com\mojang\text2speech\1.17.9\text2speech-1.17.9.jar;$mcroot\libraries\commons-codec\commons-codec\1.15\commons-codec-1.15.jar;$mcroot\libraries\commons-io\commons-io\2.11.0\commons-io-2.11.0.jar;$mcroot\libraries\commons-logging\commons-logging\1.2\commons-logging-1.2.jar;$mcroot\libraries\io\netty\netty-buffer\4.1.82.Final\netty-buffer-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-codec\4.1.82.Final\netty-codec-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-common\4.1.82.Final\netty-common-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-handler\4.1.82.Final\netty-handler-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-resolver\4.1.82.Final\netty-resolver-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-transport-classes-epoll\4.1.82.Final\netty-transport-classes-epoll-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-transport-native-unix-common\4.1.82.Final\netty-transport-native-unix-common-4.1.82.Final.jar;$mcroot\libraries\io\netty\netty-transport\4.1.82.Final\netty-transport-4.1.82.Final.jar;$mcroot\libraries\it\unimi\dsi\fastutil\8.5.9\fastutil-8.5.9.jar;$mcroot\libraries\net\java\dev\jna\jna-platform\5.12.1\jna-platform-5.12.1.jar;$mcroot\libraries\net\java\dev\jna\jna\5.12.1\jna-5.12.1.jar;$mcroot\libraries\net\sf\jopt-simple\jopt-simple\5.0.4\jopt-simple-5.0.4.jar;$mcroot\libraries\org\apache\commons\commons-compress\1.21\commons-compress-1.21.jar;$mcroot\libraries\org\apache\commons\commons-lang3\3.12.0\commons-lang3-3.12.0.jar;$mcroot\libraries\org\apache\httpcomponents\httpclient\4.5.13\httpclient-4.5.13.jar;$mcroot\libraries\org\apache\httpcomponents\httpcore\4.4.15\httpcore-4.4.15.jar;$mcroot\libraries\org\apache\logging\log4j\log4j-api\2.19.0\log4j-api-2.19.0.jar;$mcroot\libraries\org\apache\logging\log4j\log4j-core\2.19.0\log4j-core-2.19.0.jar;$mcroot\libraries\org\apache\logging\log4j\log4j-slf4j2-impl\2.19.0\log4j-slf4j2-impl-2.19.0.jar;$mcroot\libraries\org\joml\joml\1.10.5\joml-1.10.5.jar;$mcroot\libraries\org\lwjgl\lwjgl-glfw\3.3.1\lwjgl-glfw-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-glfw\3.3.1\lwjgl-glfw-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-glfw\3.3.1\lwjgl-glfw-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-glfw\3.3.1\lwjgl-glfw-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl-jemalloc\3.3.1\lwjgl-jemalloc-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-jemalloc\3.3.1\lwjgl-jemalloc-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-jemalloc\3.3.1\lwjgl-jemalloc-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-jemalloc\3.3.1\lwjgl-jemalloc-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl-openal\3.3.1\lwjgl-openal-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-openal\3.3.1\lwjgl-openal-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-openal\3.3.1\lwjgl-openal-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-openal\3.3.1\lwjgl-openal-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl-opengl\3.3.1\lwjgl-opengl-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-opengl\3.3.1\lwjgl-opengl-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-opengl\3.3.1\lwjgl-opengl-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-opengl\3.3.1\lwjgl-opengl-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl-stb\3.3.1\lwjgl-stb-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-stb\3.3.1\lwjgl-stb-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-stb\3.3.1\lwjgl-stb-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-stb\3.3.1\lwjgl-stb-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl-tinyfd\3.3.1\lwjgl-tinyfd-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl-tinyfd\3.3.1\lwjgl-tinyfd-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl-tinyfd\3.3.1\lwjgl-tinyfd-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl-tinyfd\3.3.1\lwjgl-tinyfd-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\lwjgl\lwjgl\3.3.1\lwjgl-3.3.1.jar;$mcroot\libraries\org\lwjgl\lwjgl\3.3.1\lwjgl-3.3.1-natives-windows.jar;$mcroot\libraries\org\lwjgl\lwjgl\3.3.1\lwjgl-3.3.1-natives-windows-arm64.jar;$mcroot\libraries\org\lwjgl\lwjgl\3.3.1\lwjgl-3.3.1-natives-windows-x86.jar;$mcroot\libraries\org\slf4j\slf4j-api\2.0.1\slf4j-api-2.0.1.jar;$mcroot\versions\$version\$version.jar`" `"-Djava.net.preferIPv6Addresses=system`" `"-DignoreList=bootstraplauncher,securejarhandler,asm-commons,asm-util,asm-analysis,asm-tree,asm,JarJarFileSystems,client-extra,fmlcore,javafmllanguage,lowcodelanguage,mclanguage,forge-,$version.jar`" `"-DmergeModules=jna-5.10.0.jar,jna-platform-5.10.0.jar`" -DlibraryDirectory=$mcroot\libraries -p `"$mcroot\libraries/cpw/mods/bootstraplauncher/1.1.2/bootstraplauncher-1.1.2.jar;$mcroot\libraries/cpw/mods/securejarhandler/2.1.10/securejarhandler-2.1.10.jar;$mcroot\libraries/org/ow2/asm/asm-commons/9.9.1/asm-commons-9.9.1.jar;$mcroot\libraries/org/ow2/asm/asm-util/9.9.1/asm-util-9.9.1.jar;$mcroot\libraries/org/ow2/asm/asm-analysis/9.9.1/asm-analysis-9.9.1.jar;$mcroot\libraries/org/ow2/asm/asm-tree/9.9.1/asm-tree-9.9.1.jar;$mcroot\libraries/org/ow2/asm/asm/9.9.1/asm-9.9.1.jar;$mcroot\libraries/net/minecraftforge/JarJarFileSystems/0.3.19/JarJarFileSystems-0.3.19.jar`" --add-modules ALL-MODULE-PATH --add-opens java.base/java.util.jar=cpw.mods.securejarhandler --add-opens java.base/java.lang.invoke=cpw.mods.securejarhandler --add-exports java.base/sun.security.util=cpw.mods.securejarhandler --add-exports jdk.naming.dns/com.sun.jndi.dns=java.naming `"-Dminecraft.applet.TargetDirectory=$mcroot`" -DlibraryDirectory=$mcroot\libraries `"-Dlog4j.configurationFile=$mcroot\assets\log_configs\client-1.12.xml`" -Xmx$ramAllocation`M cpw.mods.bootstraplauncher.BootstrapLauncher --username $name --version `"$version`" --gameDir $mcroot --assetsDir $mcroot\assets --assetIndex 5 --uuid $uuid --accessToken null --clientId null --xuid null --userType mojang --versionType modified --width 640 --height 360 --launchTarget forgeclient --fml.forgeVersion 47.4.20 --fml.mcVersion 1.20.1 --fml.forgeGroup net.minecraftforge --fml.mcpVersion 20230612.114412"

# launching jarfile
cd $mcroot

if ($showOutput -eq "true") {
    Invoke-Expression $launchCommand
} else {
    Invoke-Expression $launchCommand | Out-Null
}

# post-exit

$host.ui.RawUI.WindowTitle = $originalTitle
cmd.exe /c "pause"

exit 0