#!/usr/bin/env bash
# Cython check of the converted project, run by the exec plugin of its pom (copied into every Cython module by
# converter/cython/PythonToCythonPomsCopier). CythonBuildCheck (Java) puts the runtime, the dependency projects and this
# project in one tree, translates every project module with cython -3, compiles each to a .pyd with MSVC (vcvars64),
# imports every module with CPython and checks that the names the code uses resolve, then copies the sources to
# META-INF/cython.
# Usage (from the pom): build-cygwin.sh sourceDir outputDir importCheck failOnError [dependencySourceDir...]
# Environment: CYTHON_PYTHON, CYTHON_VCVARS, CYTHON_JOBS, CYTHON_CHECK_ROOT, CYTHON_KEEP_CHECK (see CythonBuildCheck),
# CYTHON_CHECK (the checker source), CYTHON_CHECK_CLASSES (a compiled checker folder, used when given).
CHECK="${CYTHON_CHECK:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/cython/CythonBuildCheck.java}"
if [ -n "${CYTHON_CHECK_CLASSES:-}" ]; then
    exec java -cp "$CYTHON_CHECK_CLASSES" CythonBuildCheck "$@"
fi
exec java "$CHECK" "$@"
