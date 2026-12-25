@"%~dp0..\programming\python\python.exe" -X utf8 -c "import sys; sys.argv[0] = 'frida-push'; from frida_tools.push import main; sys.exit(main())" %*
