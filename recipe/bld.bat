set "PKG_CONFIG_PATH=%LIBRARY_LIB%\pkgconfig"
sed -i "s/PKG_LIBS=/PKG_LIBS=-lws2_32 /" src\Makevars.win
"%R%" CMD INSTALL --build .
IF %ERRORLEVEL% NEQ 0 exit 1
