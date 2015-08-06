function run_hdrvdp_test( fit_for )


  %datasetdir='/Users/rafal/Documents/Praca/threshold_stimuli';
  datasetdir='/home/mantiuk/projects/threshold_stimuli';
  
it = [];

T = {}; % Tests

ind = 1;
while true
    
    [it test_image reference_image options] = for_each_test( 'modelfest', it, '', ...
        { 'dataset_dir', datasetdir, 'return_filenames', true, ...
          'quiet', true } );
    
    if( isempty( it ) )
        break
    end
    
    T{ind}.test_image = test_image;
    T{ind}.reference_image = reference_image;
    T{ind}.options = options;
    ind = ind + 1;
    
    %display( test_image )
end

fprintf( 2, 'Total %d tests found', length(T) )

fit_for_options = strsplit( fit_for, ':' );

N = length( fit_for_options );

wait_time_total = 0;
computing_time_total = 0;
io_time_total = 0;

while( true )
    
    %fprintf( 2, 'Waiting for input\n' );
    tic;
    line = input('','s');
    wait_time = toc;
    wait_time_total = wait_time_total + wait_time;
    
    %fprintf( 2, 'Received %s, processing...\n', line );
    
    if( isempty( line ) )
        break;
    end
    
    params = textscan( line, '%f' );
    params = params{1};
    
    if( length(params) ~= N+1 )
        error( 'Expecting exactly %d parameters per line', N+1 );
    end

    component_index = params(1)+1;
    opt = T{component_index}.options;
    
    ppd = 30;
    for kk=1:2:length(opt)
        if( strcmp( opt{kk}, 'pixels_per_degree' ) )
            ppd = opt{kk+1};
        end
    end
    
    for kk=1:N
        opt = cat( 2, opt, fit_for_options{kk}, params(kk+1) );
    end

    
    
    tic;
    img_test = hdrimread( T{component_index}.test_image );
    img_reference = hdrimread( T{component_index}.reference_image );
    io_time = toc;
    io_time_total = io_time_total + io_time;
        
    tic;
    res = hdrvdp( img_test, img_reference, 'luminance', ppd, opt );
    fitness = (res.C_max-1).^2;
    computing_time = toc;
    computing_time_total = computing_time_total + computing_time;
    
    
    %    fprintf( 2, 'Fintness computed, sending the result\n', line );
    
    t_total = wait_time_total + io_time_total + computing_time_total;
    fprintf( 2, 'Computing time %g, ratio (wait:io:computing) = (%.3g:%.3g:%.3g)\n', computing_time, wait_time_total/t_total*100, ...
        io_time_total/t_total*100, computing_time_total/t_total*100 );
    
    fprintf('%f\n', fitness );
    
    
end

fprintf( 2, 'Closing matlab worker\n' );
%    if( ~isempty( stats_file ) )
%      fh_stats = fopen( stats_file, 'a' );
%      fprintf( fh_stats, 'Computing time: %g secs  (%g%% active)\n', computing_time, computing_time/(wait_time+computing_time)*100 );
%      fclose( fh_stats );
%    end




end
