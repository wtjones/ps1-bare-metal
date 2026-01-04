#!/bin/bash

docker run -it --rm \
	-v /home/travis/dev/tools/ps1-bare-metal:/work/r \
	-w /work/r \
	--name psx-app psx \
	/bin/bash -c "
	  cmake -DVENV_PATH=/work/env --preset debug &&
	  cmake --build build
	"
