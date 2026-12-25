@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-compile'; from frida_tools.compiler import main; sys.exit(main())" %*
