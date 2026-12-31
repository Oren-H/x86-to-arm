/* Made by tests/atomics.py. */
#define ATOMICS(X) \
  X(a_addb, 64) X(a_subb, 64) X(a_andb, 64) X(a_orb, 64) X(a_xorb, 64) X(a_incb, 64) X(a_decb, 64) X(a_notb, 64) \
  X(a_xchgb, 64) X(a_xaddb, 64) X(a_cmpxchgb, 64) X(a_addw, 64) X(a_subw, 64) X(a_andw, 64) X(a_orw, 64) X(a_xorw, 64) \
  X(a_incw, 64) X(a_decw, 64) X(a_notw, 64) X(a_xchgw, 64) X(a_xaddw, 64) X(a_cmpxchgw, 64) X(a_bitw, 64) X(a_addl, 64) \
  X(a_subl, 64) X(a_andl, 64) X(a_orl, 64) X(a_xorl, 64) X(a_incl, 64) X(a_decl, 64) X(a_notl, 64) X(a_xchgl, 64) \
  X(a_xaddl, 64) X(a_cmpxchgl, 64) X(a_bitl, 64) X(a_addq, 64) X(a_subq, 64) X(a_andq, 64) X(a_orq, 64) X(a_xorq, 64) \
  X(a_incq, 64) X(a_decq, 64) X(a_notq, 64) X(a_xchgq, 64) X(a_xaddq, 64) X(a_cmpxchgq, 64) X(a_bitq, 64) X(a_high, 64) \
  X(a_same, 64)
