@ECHO OFF
set DIR=%~dp0
set GRADLE_WRAPPER_JAR=%DIR%gradle\wrapper\gradle-wrapper.jar
IF NOT EXIST "%GRADLE_WRAPPER_JAR%" (
  echo Missing gradle-wrapper.jar
  exit /b 1
)
java -jar "%GRADLE_WRAPPER_JAR%" %*
