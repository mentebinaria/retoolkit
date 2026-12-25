@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-discover'; from frida_tools.discoverer import main; sys.exit(main())" %*
