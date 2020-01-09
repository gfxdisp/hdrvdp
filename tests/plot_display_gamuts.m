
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

subplot( 2, 1, 1 );

prims_xyz = cm_colorspace_transform( prims, M_rgb709_xyz );
prims_Yxy = XYZ2Yxy( prims_xyz );
plot( prims_Yxy(:,2), prims_Yxy(:,3), '--k' );

hold on

prims_xyz = cm_colorspace_transform( prims, M_rgb2020_xyz );
prims_Yxy = XYZ2Yxy( prims_xyz );
plot( prims_Yxy(:,2), prims_Yxy(:,3), ':k' );

%monitors = { 'ccfl-lcd', 'crt', 'led-lcd', 'oled', 'ccfl-lcd-2', 'led-lcd-wcg', 'led-lcd-srgb' };
monitors = { 'ccfl-lcd-2', 'led-lcd-wcg', 'led-lcd-srgb' };

leg_str = { 'rec709', 'rec2020' };

COLORs = lines( length(monitors) );

for mm=1:length(monitors)
    
    [lambda, IMG_E] = load_spectral_resp( sprintf( 'emission_spectra_%s.csv', monitors{mm} ) );
    IMG_E = IMG_E * 683.002;
    
    M = hdrvdp_iturgb2native( 'rec2020', IMG_E );
    
    M_native2xyz = M_rgb2020_xyz*inv(M);
    
    prims_xyz = cm_colorspace_transform( prims, M_native2xyz );
    
    prims_Yxy = XYZ2Yxy( prims_xyz );
    
    subplot( 2, 1, 1 );
    plot( prims_Yxy(:,2), prims_Yxy(:,3), 'Color', COLORs(mm,:) );

    leg_str = cat( 2, leg_str, monitors{mm} );
    
    subplot( 2, 1, 2 );    
    plot( ones(3,1)*mm, prims_Yxy(1:3,1), 'o', 'Color', COLORs(mm,:) );
    hold on
    
end

subplot( 2, 1, 1 );
xlabel( 'x' );
ylabel( 'y' );

legend( leg_str );


subplot( 2, 1, 2 );
xlabel( 'Display' );
ylabel( 'Relative luminance [cd/m^2]' );


