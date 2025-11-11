@ECHO off
CALL :vs-code
CALL :visual-studio


:vs-code
code C:\Users\jayak\Documents\music_player\music-player-client

:visual-studio
devenv C:\Users\jayak\Documents\music_player\music-player-server\music-player-server.sln