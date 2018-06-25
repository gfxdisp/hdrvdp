function res = hdrvdp_test_wrapper( test, reference, options )

col_channels = size( test, 3 );

if( col_channels == 1 )
    color_encoding = 'luminance';
elseif( col_channels == 3 )
    color_encoding = 'rgb-bt.709';
end

res = hdrvdp3( 'detection', test, reference, color_encoding, [], options );

end