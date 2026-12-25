@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-itrace'; from frida_tools.itracer import main; sys.exit(main())" %*
