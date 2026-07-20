@echo off
echo Installing requirements...
pip install -r requirements.txt

echo Building executable...
pyinstaller --onefile --noconsole --icon=icon.ico --add-binary "venv/Lib/site-packages/cv2/opencv_videoio_ffmpeg*.dll;." --name video-frame-annotator video_frame_annotator.py

echo Building installer...
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer.iss

echo Cleaning up...
rmdir /s /q build
del /q video-frame-annotator.spec

echo Done! Installer is in the Output folder.
pause