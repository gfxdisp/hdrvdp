function run_hdrvdp_test( testsets, fit_for, datasetdir, extra_opts )

%warning( 'off' );

if( ~exist( 'extra_opts', 'var' ) )
    extra_opts = '';
end

eopts = strsplit( extra_opts, ',' );
extra_options = {};
for kk=1:length( eopts )
    ind_eq = strfind( eopts{kk}, '=' );
    value = eopts{kk}(ind_eq+1:end);
    if( value(1) == '-' || ...
            all(isstrprop( value(2:end), 'digit' ) | value(2:end)=='.' ) )
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            str2double( value ) );
    elseif( ismember( value, { 'true', 'false' } ) )
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            strcmp( value, 'true' ) );
    else
        extra_options = cat( 2, extra_options, eopts{kk}(1:ind_eq-1), ...
            value );
    end
end


if( ~exist( 'datasetdir', 'var' ) )
    %datasetdir='/home/mantiuk/projects/threshold_stimuli';
    datasetdir='/Users/rafal/Documents/Praca/threshold_stimuli';
end

it = [];

TS = strsplit( testsets, ':' );
TS_weights = ones(size(TS));

% Handle "* W" weight per dataset
for kk=1:length(TS)
    ind_mul = strfind( TS{kk}, '*' );
    if( ~isempty( ind_mul ) )
        TS_weights(kk) = str2double( TS{kk}((ind_mul+1):end) );
        TS{kk} = TS{kk}(1:(ind_mul-1));
    end
end

%fprintf( 2, 'W %g\n', TS_weights );

T = {}; % Tests

ind = 1;
while true
    
    [it test_image reference_image options] = for_each_test( TS, it, '', ...
        { 'dataset_dir', datasetdir, 'return_filenames', true, ...
        'quiet', true } );
    
    
    if( isempty( it ) )
        break
    end
    
    T{ind}.test_image = test_image;
    T{ind}.reference_image = reference_image;
    T{ind}.options = options;
    T{ind}.testset = TS{it.current_testset};
    T{ind}.testset_index = it.current_testset;
    ind = ind + 1;
    
    %display( test_image )
end

%fprintf( 2, 'Total %d tests found', length(T) )

fit_for_options = strsplit( fit_for, ':' );

N = length( fit_for_options );


wait_time_total = 0;
computing_time_total = 0;
io_time_total = 0;

while( true )
    
    %fprintf( 2, 'Waiting for input\n' );
    tic;
    line = input(char(0),'s');
    wait_time = toc;
    wait_time_total = wait_time_total + wait_time;
    
    %fprintf( 2, 'Received %s, processing...\n', line );
    
    if( isempty( line ) )
        break;
    end
    
    command = line(1);
    
    remain = line(3:end);
    params = {};
    ind = 1;
    while true
        [str, remain] = strtok(remain, ' ');
        if isempty(str),  break;  end
        if( any( isstrprop( str, 'alpha' ) ) )
            params{ind} = str;
        else
            params{ind} = str2double( str );
        end
        ind = ind + 1;
    end
    
    %    params = textscan( line, '%f' );
    %    params = params{1};
    switch command
        case 'C'
            
            if( length(params) ~= N+1 )
                error( 'Expecting exactly %d parameters per line', N+1 );
            end
            
            component_index = params{1}+1;
            [opt, ppd, threshold_p] = get_options( component_index );
            
            tic;
            img_test = pfs_read_image( T{component_index}.test_image );
            img_reference = pfs_read_image( T{component_index}.reference_image );
%            img_test = hdrimread( T{component_index}.test_image );
%            img_reference = hdrimread( T{component_index}.reference_image );
            io_time = toc;
            io_time_total = io_time_total + io_time;
            
            im_sz = size(img_test);
            if( length(im_sz) == 2 || im_sz(3) == 1 )
                color_encoding = 'luminance';
            else
                color_encoding = 'rgb-bt.709';
            end
            
            tic;
            res = hdrvdp3( 'detection', img_test, img_reference, color_encoding, ppd, opt );
            
            c_thr = log(1-threshold_p)/log(0.5);
            
            %fitness = (res.C_max-1).^2 * TS_weights(T{component_index}.testset_index);
            fitness = (log10(res.C_max/c_thr)).^2 * TS_weights(T{component_index}.testset_index);
            
            computing_time = toc;
            computing_time_total = computing_time_total + computing_time;
                        
               %fprintf( 2, 'Fitness computed for "%s", sending the result: %g\n', T{component_index}.test_image, fitness );
            
            fprintf('%f\n', fitness );
            
        case 'T'
            contrast_err = test_component( params );
            fprintf('%f\n', contrast_err );
            
        case 'N'
            fprintf('%d\n', length(T) );
                        
        otherwise
            error( 'Unknown command' );
    end
        
    
end

t_total = wait_time_total + io_time_total + computing_time_total;
fprintf( 2, 'Time ratio (wait:io:computing) = (%.3g:%.3g:%.3g)\n', wait_time_total/t_total*100, ...
    io_time_total/t_total*100, computing_time_total/t_total*100 );

fprintf( 2, 'Closing matlab worker\n' );
%    if( ~isempty( stats_file ) )
%      fh_stats = fopen( stats_file, 'a' );
%      fprintf( fh_stats, 'Computing time: %g secs  (%g%% active)\n', computing_time, computing_time/(wait_time+computing_time)*100 );
%      fclose( fh_stats );
%    end


    function [opt, ppd, threshold_p] = get_options( component_index )
            opt = cat( 2, extra_options, T{component_index}.options );
            
            ppd = 30;
            threshold_p = 0.5; % detection probability for the stimulus
            for kk=1:2:length(opt)
                if( strcmp( opt{kk}, 'pixels_per_degree' ) )
                    ppd = opt{kk+1};
                elseif( strcmp( opt{kk}, 'threshold_p' ) )
                    threshold_p = opt{kk+1};
                    %display( sprintf( 'Threshold P = %g', threshold_p ) );
                end
            end
            
            
            for kk=1:N
                % Check if the option applies only to a specific testset(s)
                ind_rngspec = strfind( fit_for_options{kk}, '{' );
                opt_name = fit_for_options{kk}(1:(ind_rngspec-1));
                ind = strfind( fit_for_options{kk}, '@' );
                if( ~isempty( ind ) )
                    if( isempty( strfind( fit_for_options{kk}((ind+1):end), T{component_index}.testset ) ) )
                        continue;
                    end
                end
                opt = cat( 2, opt, opt_name, params{kk+1} );
            end
        
    end

    function contrast_err = test_component( params )
        if( length(params) ~= N+1 )
            error( 'Expecting exactly %d parameters per line', N+1 );
        end
            
        component_index = params{1}+1;
        [opt, ppd, threshold_p] = get_options( component_index );
        
        tic;
        img_test = pfs_read_image( T{component_index}.test_image );
        img_reference = pfs_read_image( T{component_index}.reference_image );
%        img_test = hdrimread( T{component_index}.test_image );
%        img_reference = hdrimread( T{component_index}.reference_image );
        io_time = toc;
        io_time_total = io_time_total + io_time;
        
        diff_img = img_test - img_reference;
        
        im_sz = size(img_test);
        if( length(im_sz) == 2 || im_sz(3) == 1 )
            color_encoding = 'luminance';
        else
            color_encoding = 'rgb-bt.709';
        end        

        metric = @( img_test, img_reference, opt ) hdrvdp3( 'detection', img_test, img_reference, color_encoding, ppd, opt );
        
        metric_error = @(log_con_fix) error_func(log_con_fix, metric, img_reference, diff_img, opt, 'Blee', threshold_p );
    
        optim_options = optimset( 'TolX', 0.005 );
        [contrast_err fval, ef, out] = fzero( metric_error, 0, optim_options);
        fprintf( 2, 'Finished testing component %d in %d func evals\n', component_index, out.funcCount );

        if( fval > 0.1 )
            fprintf( 2, 'The error value (%g) is too high. Most probably the minimum search has failed and no valid contrast correction was found.', fval );
        end

    end


end

function error = error_func( log_con_fix, metric, reference_image, diff_img, options, image_name, threshold_p )

con_fix = 10.^(log_con_fix);
res = metric( reference_image + diff_img*con_fix, reference_image, options );
 
v1 = res.P_det;

% This heuristic ensures that the objective function is strictly
% monotonic for P_det == 1 and P_det == 0
m_rms = con_fix + (v1>=threshold_p)*2 - (v1<threshold_p)*2;
v2 = (1-exp( -(v1-threshold_p).^2 / (2*0.2^2) )) * m_rms;
        
P_val = v1 + v2;
        
error = P_val-threshold_p;
%error = abs( P_val-threshold_p );
%display( sprintf( '%s: CON = %f \tERR = %f', image_name, con_fix, error ) );

end
