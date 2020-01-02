
prims = [1 0 0; 0 1 0; 0 0 1; 1 0 0];

M_rgb2020_xyz = [0.6370, 0.1446, 0.1689;
    0.2627, 0.6780, 0.0593;
    0.0000, 0.0281, 1.0610];

%M_rgb2020_xyz = [
%    2.4247, 0.2133
%    1.0000, 1.0000
%    0.0000, 0.0414 ];


M_rgb709_xyz = [
    0.4124 0.3576 0.1805;
    0.2126 0.7152 0.0722;
    0.0193 0.1192 0.9505];


clf

prims_xyz = cm_colorspace_transform( prims, M_rgb709_xyz );
prims_Yxy = XYZ2Yxy( prims_xyz );
plot( prims_Yxy(:,2), prims_Yxy(:,3), '--k' );

hold on

prims_xyz = cm_colorspace_transform( prims, M_rgb2020_xyz );
prims_Yxy = XYZ2Yxy( prims_xyz );
plot( prims_Yxy(:,2), prims_Yxy(:,3), ':k' );

monitors = { 'ccfl-lcd', 'crt', 'led-lcd' };

leg_str = { 'rec709', 'rec2020' };

for mm=1:length(monitors)
    
    [lambda, IMG_E] = load_spectra( sprintf( 'emission_spectra_%s.csv', monitors{mm} ) );
    
    M = hdrvdp_iturgb2native( 'rec2020', IMG_E );
    
    M_native2xyz = M_rgb2020_xyz*inv(M);
    
    prims_xyz = cm_colorspace_transform( prims, M_native2xyz );
    
    prims_Yxy = XYZ2Yxy( prims_xyz );
    
    plot( prims_Yxy(:,2), prims_Yxy(:,3) );

    leg_str = cat( 2, leg_str, monitors{mm} );
    
end

xlabel( 'x' );
ylabel( 'y' );

legend( leg_str );

%trapz( lambda, LMSR_S(:,k).*IMG_E(:,l) )
