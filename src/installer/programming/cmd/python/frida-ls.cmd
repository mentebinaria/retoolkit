@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-ls'; from frida_tools.ls import main; sys.exit(main())" %*
