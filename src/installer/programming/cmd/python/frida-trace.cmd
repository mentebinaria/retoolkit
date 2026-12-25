@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-trace'; from frida_tools.tracer import main; sys.exit(main())" %*
