compiler := 'C:\Users\haim\AppData\Local\Programs\Inno Setup 6\ISCC.exe'
buildDir := "src/Whim.Runner/bin/x64/Release/net8.0-windows10.0.19041.0"
verPrefix := "0.8.6-alpha+custom"

[private]
@default:
    echo ""
    echo "Project tasks for custom Whim build"
    echo "Should run only within Visual Studio Developer Shell"
    echo ""
    just --list

[doc("Build whim for x64")]
[arg("rel", pattern='\d+')]
build rel:
  #!powershell -NoProfile
  msbuild Whim.sln `
    -p:Configuration=Release `
    -p:Platform=x64 `
    -p:Version={{verPrefix}}{{rel}} `
    -p:BuildInParallel=true `
    -maxCpuCount

[doc("Create whim installer for x64")]
[arg("rel", pattern='\d+')]
installer rel: (build rel)
  #!powershell -NoProfile
  & '{{compiler}}' `
    .\whim-installer.iss `
    /DMyBuildDir={{buildDir}} `
    /DMyOutputBaseFilename="WhimInstaller-x64-{{verPrefix}}{{rel}}" `
    /DMyVersion="{{verPrefix}}{{rel}}"
