@echo off
SET THEFILE=c:\users\cynwell\downlo~1\ictsba\checkuserinput\checkuserinput.exe
echo Linking %THEFILE%
c:\dev-pas\bin\ldw.exe  -s   -b base.$$$ -o c:\users\cynwell\downlo~1\ictsba\checkuserinput\checkuserinput.exe link.res
if errorlevel 1 goto linkend
goto end
:asmend
echo An error occured while assembling %THEFILE%
goto end
:linkend
echo An error occured while linking %THEFILE%
:end
