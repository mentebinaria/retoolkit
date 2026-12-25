@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-ls-devices'; from frida_tools.lsd import main; sys.exit(main())" %*
