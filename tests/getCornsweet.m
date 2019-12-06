function L = getCornsweet( sz, L_b, C_max )

xx = linspace( -3, 3, sz(2) );

C_cs = exp( -xx.^2/2 ).*sign(xx);


L = (logspace( -2, log10(C_max), sz(1) )' * C_cs )*L_b + L_b;

end