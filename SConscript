# coding: utf-8
#
# © 2019 Qualcomm Technologies, Inc. and/or its subsidiaries.
# All Rights Reserved.
#
# SPDX-License-Identifier: BSD-3-Clause

import os
import sys
keepmodules = set(sys.modules.keys())
import configure

Import('gunyahenv')
alias = gunyahenv['ENV']['ALIAS']
quality = gunyahenv['ENV']['QUALITY']
try:
    CPPTESTCLI_CMD = gunyahenv['ENV']['CPPTESTCLI_CMD']
    CPPTEST_INC = gunyahenv['ENV']['CPPTEST_INC']
    CPPTEST_OBJ = gunyahenv['ENV']['CPPTEST_OBJ']
except:
    CPPTESTCLI_CMD = None
    CPPTEST_INC = None
    CPPTEST_OBJ = None

try:
    callgraph = gunyahenv['ENV']['CALLGRAPH']
except:
    callgraph = '0'

env = Environment(tools={}, SCANNERS=[], BUILDERS={}, ENV={
    'PATH': gunyahenv['ENV']['VENV'] + '/bin:' + os.environ['PATH'],
    'QCOM_LLVM': gunyahenv['ENV']['LLVM'],
    'CPPTESTCLI_CMD': CPPTESTCLI_CMD,
    'CPPTEST_INC': CPPTEST_INC,
    'CPPTEST_OBJ': CPPTEST_OBJ,
})
build = configure.SConsBuild(env, Builder, Action,
                            build_dir='build-aarch64-'+alias,
                            arguments={
                                'quality': quality,
                                'callgraph': callgraph,
                                })
targets = build()
print(targets)
for n in set(sys.modules.keys()) - keepmodules:
    del sys.modules[n]
Return('targets')
