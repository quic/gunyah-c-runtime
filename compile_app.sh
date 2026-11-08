~/bin/llvm/bin/clang -v -target aarch64-linux-gnu -march=armv8.2-a -mcpu=cortex-a72 -g -fpie -static-pie -fuse-ld=lld  test.c -o app  --rtlib=compiler-rt -L ~/tt/lib/ -I ~/tt/include/ --prefix ~/tt/lib ~/tt/lib/libc.a


#clang -v -target aarch64-linux-gnu -march=armv8.2-a -mcpu=cortex-a72 -g -fpie -static-pie -fuse-ld=lld  test.c -o app  --rtlib=compiler-rt -L ~/bin/llvm/2019-07-04/aarch64-linux-gnu/libc/lib/ -I ~/bin/llvm/2019-07-04/aarch64-linux-gnu/libc/include/ --prefix ~/bin/llvm/2019-07-04/aarch64-linux-gnu/libc/lib ~/bin/llvm/2019-07-04/aarch64-linux-gnu/libc/lib/libc.a
