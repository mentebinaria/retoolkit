@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-strace'; from frida_tools.stracer import main; sys.exit(main())" %*
