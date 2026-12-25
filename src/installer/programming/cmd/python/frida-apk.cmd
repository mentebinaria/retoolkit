@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-apk'; from frida_tools.apk import main; sys.exit(main())" %*
