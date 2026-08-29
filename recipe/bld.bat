if "%target_platform%" == "win-arm64" goto direct_library_paths

set "PKG_CONFIG_PATH=%LIBRARY_LIB%\pkgconfig;%LIBRARY_PREFIX%\share\pkgconfig"
goto library_paths_ready

:direct_library_paths
set "INCLUDE=%LIBRARY_INC%;%LIBRARY_INC%\libxml2;%INCLUDE%"
set "LIB=%LIBRARY_LIB%;%LIB%"

:library_paths_ready
%PYTHON% setup.py install --with-cython
if errorlevel 1 exit 1
