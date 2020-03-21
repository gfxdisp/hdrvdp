% Test color conversion

It = cat( 3, ones(256,255,1)*100, ones(256,255,1)*1.1, ones(256,255,1)*1.1 );

%It = rgb2xyz( It, 'rec709' );
Ir = It;


res = hdrvdp3( 'side-by-side', It, Ir, 'rgb-native', 35 );

