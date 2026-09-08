module \$_TBUF_ (input A, input E, output Y);
  // We do have a pinv, but we should invert the inputs first
  wire AB, EB;
  inv1 _TECHMAP_INV_N_ (
    .A(A),
    .X(AB)
  );

  inv1 _TECHMAP_INVE_N_ (
    .A(E),
    .X(EB)
  );

  cinv _TECHMAP_EINV_N_ (
    .A(AB),
    .X(Y),
    .OE(EB));
endmodule
