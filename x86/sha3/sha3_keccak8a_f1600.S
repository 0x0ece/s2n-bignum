// Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
// SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT-0

// ----------------------------------------------------------------------------
// Keccak-f1600 permutation for SHA3, batch of EIGHT independent operations.
// AVX-512 extension of sha3_keccak4a_f1600 with all 8 zmm lanes populated.
// Round body identical to keccak4a; boundary transposes do two s2n-style
// 4x4 ymm transposes joined by vinserti64x4.  See sha3_keccak8a_f1600.inc.
//
//   extern void sha3_keccak8a_f1600(uint64_t a[200], const uint64_t rc[24]);
//
// Standard x86-64 ABI: RDI = a, RSI = rc
// Microsoft x64 ABI:   RCX = a, RDX = rc
// ----------------------------------------------------------------------------

#include "_internal_s2n_bignum_x86_att.h"

        S2N_BN_SYM_VISIBILITY_DIRECTIVE(sha3_keccak8a_f1600)
        S2N_BN_FUNCTION_TYPE_DIRECTIVE(sha3_keccak8a_f1600)
        S2N_BN_SYM_PRIVACY_DIRECTIVE(sha3_keccak8a_f1600)
        .text
        .balign 64

.include "sha3/sha3_keccak8a_f1600.inc"

S2N_BN_SYMBOL(sha3_keccak8a_f1600):
      CFI_START
       _CET_ENDBR

#if WINDOWS_ABI
    CFI_DEC_RSP(16)
    CFI_STACKSAVE(%rdi,0)
    CFI_STACKSAVE(%rsi,8)
    mov %rcx, %rdi
    mov %rdx, %rsi
#endif

    _sha3_keccak8a_f1600

#if WINDOWS_ABI
    CFI_STACKLOAD(%rdi,0)
    CFI_STACKLOAD(%rsi,8)
    CFI_INC_RSP(16)
#endif

    CFI_RET

S2N_BN_SIZE_DIRECTIVE(sha3_keccak8a_f1600)

#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,  "",  %progbits
#endif
