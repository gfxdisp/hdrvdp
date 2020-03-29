function hdrvdp_video( test_frames, reference_frames, varargin )
% This is a helper function for running HDR-VDP on a sequence of video
% frames. It is intended to be compiled with a matlab compiler and used as 
% a stand-alone application. See README-HDR-VDP-video.txt for more information. 


if( isempty( regexp( test_frames, '%\d*d', 'ONCE' ) ) || isempty( regexp( reference_frames, '%\d*d', 'ONCE') ) )
    error( 'The test and reference frame specification must contain "\%d" or "\%0Nd" string' );
end

r = [1 1 1000];
color_space = 'rgb-bt.709'; 
pix_per_deg = 45;
multiplier = 1;

% parse options
for kk=1:2:length( varargin )
    switch varargin{kk}
        case { '-r', '--range' }
            r = sscanf( varargin{kk+1}, '%d:%d:%d' );
            if( length(r) == 2 )
                r = [r(1) 1 r(2)];
            end
            if( length(r) ~= 3 || r(1)>r(3) )
                error( 'Wrong range specified. Use the format "from:step:to"' );
            end
        case { '-c', '--color-space' }
            color_space = varargin{kk+1};
        case { '-p', '--ppd', '--pix-per-deg' }
            pix_per_deg = str2double( varargin{kk+1} );   
        case { '-m', '--mul' }
            multiplier = str2double( varargin{kk+1} );   
        otherwise
            error( 'Unrecognized option "%s"', varargin{kk} );
    end    
    
end


range = r(1):r(2):r(3);

fprintf( 2, 'Processing in total %d frames (if available), from %d to %d in steps of %d\n', length(range), r(1), r(3), r(2) );

fprintf( 2, '  Color space: %s\n', color_space );
fprintf( 2, '  Spatial resolution: %g [pixels per visual degree]\n', pix_per_deg );

if( multiplier ~= 1 )
    fprintf( 2, '  Values scaled by: %g\n', multiplier );
end

max_skip = 5;


Q = NaN( size( range ) );  % quality scores will be stored there

for kk=1:length(range)
    test_name = sprintf( test_frames, range(kk) );
    reference_name = sprintf( reference_frames, range(kk) );
    fprintf( 2, sprintf( 'Comparing "%s" and "%s"\n', test_name, reference_name ) );

    skip_frame = false;
    if( ~exist( test_name, 'file' ) )
        skip_frame = true;
        fprintf( 2, 'File %s does not exist, skipping frame\n', test_name );
    end    
    if( ~exist( reference_name, 'file' ) )
        skip_frame = true;
        fprintf( 2, 'File %s does not exist, skipping frame\n', reference_name );
    end
    if( skip_frame )
        max_skip = max_skip - 1;
        if( max_skip > 0 )
            continue;
        else
            break;
        end
    end
    
    T = hdrimread( test_name ) * multiplier;
    R = hdrimread( reference_name ) * multiplier;
    
    if( size( T, 3 ) == 1 && strcmp( color_space, 'rgb-bt.709' ) ) 
        % Switch to luminance-only color space of only a single channel
        % present
        color_space = 'luminance';
    end        
    
    res = hdrvdp3( 'side-by-side', T, R, color_space, pix_per_deg );    
    Q(kk) = res.Q;
    fprintf( 2, '  frame quality = %g\n', res.Q );
       
end

Q_mean = nanmean( Q );
fprintf( 2, 'Finished!  Overall quality = %g\n', Q_mean );
fprintf( 1, '%g\n', Q_mean );

end

