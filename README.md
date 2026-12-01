# ICS2025 Programming Assignment

This project is the programming assignment of the class ICS(Introduction to Computer System)
in Department of Computer Science and Technology, Nanjing University.

For the guide of this programming assignment,
refer to https://nju-projectn.github.io/ics-pa-gitbook/ics2025/

To initialize, run
```bash
bash init.sh subproject-name
```
See `init.sh` for more details.

The following subprojects/components are included. Some of them are not fully implemented.
* [NEMU](https://github.com/NJU-ProjectN/nemu)
* [Abstract-Machine](https://github.com/NJU-ProjectN/abstract-machine)
* [Nanos-lite](https://github.com/NJU-ProjectN/nanos-lite)
* [Navy-apps](https://github.com/NJU-ProjectN/navy-apps)

## Build and run

On `main`, initialization, compilation, execution and debugging are separate from
Git staging and commits. Save source changes with explicit Git commands.
Historical `pa*`, `lab2` and `task*` branches retain their original build scripts.

Set the project paths for the current shell from the repository root:

```bash
export NEMU_HOME="$PWD/nemu"
export AM_HOME="$PWD/abstract-machine"
export NAVY_HOME="$PWD/navy-apps"

make -C nemu menuconfig
make -C nemu
make -C nemu run
make -C nemu gdb
```

Select the guest ISA and required features in `menuconfig`. Native NEMU builds
require a C/C++ toolchain, Make, Flex, Bison and Readline development headers;
additional dependencies depend on the enabled features.

Use `bash init.sh am-kernels` or `bash init.sh riscv-tests-am` to fetch optional
test projects. See `init.sh` for other components and environment setup.
