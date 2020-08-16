function bpp = compression_bpp_test( img, format, Q )

switch format
    case 'jpg'
        tmp_fname = 'test.jpg';
        imwrite( img, tmp_fname, 'Quality', Q );
    case 'png'
        tmp_fname = 'test.png';
        imwrite( img, tmp_fname );
otherwise
        error( 'Not recognized format' );
end
finfo = dir( tmp_fname );
bpp = finfo.bytes*8/(size(img,1)*size(img,2));
delete( tmp_fname );

end