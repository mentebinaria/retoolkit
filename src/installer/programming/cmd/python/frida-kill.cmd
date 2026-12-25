@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-kill'; from frida_tools.kill import main; sys.exit(main())" %*
