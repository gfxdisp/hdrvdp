function distrib_hdrvdp_marking( testsets, fit_for, datasetdir, extra_opts )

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


if( ~exist( 'datasetdir', 'var' ) || isempty( datasetdir ) )
    %datasetdir='/home/mantiuk/projects/threshold_stimuli';
    datasetdir='e:/projects/fraunhofer/locovis/experiments/experiment_lici_marking/';
end

TS = strsplit( testsets, ':' );
TS_weights = ones(size(TS));

D = [];
% Handle "* W" weight per dataset
for kk=1:length(TS)
    ind_mul = strfind( TS{kk}, '*' );
    if( ~isempty( ind_mul ) )
        TS_weights(kk) = str2double( TS{kk}((ind_mul+1):end) );
        TS{kk} = TS{kk}(1:(ind_mul-1));
    end
    
    Dn = dataset( 'file', fullfile( datasetdir, TS{kk}, 'marking_stimuli.csv' ), 'delimiter', ',' );
    Dn.dataset = repmat( { TS{kk} }, [length(Dn) 1] );
    
    D = vertcat( D, Dn );    
end

%fprintf( 2, 'W %g\n', TS_weights );

%fprintf( 2, 'Total %d tests found', length(D) )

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
            [opt, ppd, threshold_p, P_obs] = get_options( component_index );
            
            [img_test, img_reference, marking] = load_component_imgs( component_index );
            
            im_sz = size(img_test);
            if( length(im_sz) == 2 || im_sz(3) == 1 )
                color_encoding = 'luminance';
            else
                color_encoding = 'rgb-bt.709';
            end
            
            tic;
            res = hdrvdp( img_test, img_reference, color_encoding, ppd, opt );

            det_size = size(marking);            
            P_map = imresize( res.P_map, det_size, 'box' );
            
            % MSE fiitness
            %fitness = sum( (P_map(:) - marking(:)).^2 );

            % Likelihood-based fittness funtion
            No = 20; % number of observers            
            P_mist = 0;
            l_map = binopdf( round(marking * No), No, P_mist + (1-P_mist)*P_map*P_obs );
            fitness = -mean(log(l_map(:) + 1e-20));
                        
            
            %fitness = (res.C_max-1).^2 * TS_weights(T{component_index}.testset_index);
%            fitness = (log10(res.C_max/c_thr)).^2 * TS_weights(T{component_index}.testset_index);
            
            computing_time = toc;
            computing_time_total = computing_time_total + computing_time;
                        
               %fprintf( 2, 'Fitness computed for "%s", sending the result: %g\n', T{component_index}.test_image, fitness );
            
            fprintf('%f\n', fitness );
            
        case 'T'
            if( length(params) ~= N+1 )
                error( 'Expecting exactly %d parameters per line', N+1 );
            end
            
            component_index = params{1}+1;
            [opt, ppd, threshold_p, P_obs] = get_options( component_index );
            
            [img_test, img_reference, marking] = load_component_imgs( component_index );
            
            im_sz = size(img_test);
            if( length(im_sz) == 2 || im_sz(3) == 1 )
                color_encoding = 'luminance';
            else
                color_encoding = 'rgb-bt.709';
            end
            
            tic;
            res = hdrvdp( img_test, img_reference, color_encoding, ppd, opt );

            det_size = size(marking);            
            P_map = imresize( res.P_map, det_size, 'box' );
            
            %accuracy = nnz( round(P_map(:)) == round(marking(:)) ) / numel(P_map);
            
            No = 20; % number of observers            
            P_mist = 0;
            %P_obs = 0.8;
            l_map = binopdf( round(marking * No), No, P_mist + (1-P_mist)*P_map*P_obs );
            accuracy = -mean(log(l_map(:) + 1e-20));
            
                        
            fprintf('%f\n', accuracy );
            
        case 'N'
            fprintf('%d\n', length(D) );
                        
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


    function [img_test, img_reference, marking] = load_component_imgs( component_index )
        tic;
        base_path = fullfile( datasetdir, D.dataset{component_index}, D.base_fname{component_index} );
        img_test = imread2double( [base_path '-test.png'] );
        img_test = 220*img_test.^2.2 + 0.5;
        img_reference = imread2double( [base_path '-reference.png'] );
        img_reference = 220*img_reference.^2.2 + 0.5;
           
        det_size = ceil([size(img_test,1) size(img_test,2)]/8);
        marking = mean( double(imread( [base_path '-marking.png'] )), 3 );
        marking = imresize( marking, det_size, 'box' )/255;
        io_time = toc;
        io_time_total = io_time_total + io_time;
    end
        
    function [opt, ppd, p, p_obs] = get_options( component_index )
        %opt = cat( 2, extra_options, T{component_index}.options );
        opt = extra_options;
        ppd = 60;
        p = 0.5;
        p_obs = 0.8;

        for kk=1:2:length(opt)
            if( strcmp( opt{kk}, 'pixels_per_degree' ) )
                ppd = opt{kk+1};
            elseif( strcmp( opt{kk}, 'p_obs' ) )
                p_obs = opt{kk+1};
            elseif( strcmp( opt{kk}, 'threshold_p' ) )
                p = opt{kk+1};
                %display( sprintf( 'Threshold P = %g', threshold_p ) );
            end
        end
            
            
        for kk=1:N
            % Check if the option applies only to a specific testset(s)
            ind_rngspec = strfind( fit_for_options{kk}, '{' );
            if isempty(ind_rngspec)
                error( 'Missing range specification in fitiing param' );
            end
            opt_name = fit_for_options{kk}(1:(ind_rngspec-1));
            ind = strfind( fit_for_options{kk}, '@' );
            if( ~isempty( ind ) )
                if( isempty( strfind( fit_for_options{kk}((ind+1):end), D.dataset{component_index}) ) )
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

            base_path = fullfile( datasetdir, D.dataset{component_index}, D.base_fname{component_index} );
            img_test = imread2double( [base_path '-test.png'] );
            img_test = 220*img_test.^2.2 + 0.5;
            img_reference = imread2double( [base_path '-reference.png'] );
            img_reference = 220*img_reference.^2.2 + 0.5;
           
            det_size = ceil([size(img_test,1) size(img_test,2)]/8);
            marking = imresize( double(imread( [base_path '-marking.png'] )), det_size )/255;

        io_time = toc;
        io_time_total = io_time_total + io_time;
        
        diff_img = img_test - img_reference;
        
        im_sz = size(img_test);
        if( length(im_sz) == 2 || im_sz(3) == 1 )
            color_encoding = 'luminance';
        else
            color_encoding = 'rgb-bt.709';
        end        

        metric = @( img_test, img_reference, opt ) hdrvdp( img_test, img_reference, color_encoding, ppd, opt );
        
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
