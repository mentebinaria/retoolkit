@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-rm'; from frida_tools.rm import main; sys.exit(main())" %*
