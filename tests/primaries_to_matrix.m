p_white = [0.3127 0.3290];

p_red = [0.708 0.292];
p_green = [0.17 0.797];
p_blue = [0.131	0.046];


XYZ_WRGB = Yxy2XYZ( cat( 2, ones(4,1), cat( 1, p_white, p_red, p_green, p_blue ) ) );

M1 = XYZ_WRGB(2:4,:)'

c = inv(M) * XYZ_WRGB(1,:)'

M = M1 * diag(c)
