function qres = quality_pred_band( qres, B, b, o )

metrics = { @rmse, @minkowski_01, @minkowski_05, @minkowski_08, @minkowski_2, @minkowski_4, @minkowski_8, @minkowski_16, @max, @sigmoid, @prctile75, @prctile95 };

band_w = [ 11.3641 5.5057 4.1138 0.7908 -0.7049 2.4934 6.4972 1 1 1 ];
    
for mm=1:length(metrics)
    if( ischar( b ) )
        met_name = [b '_' func2str( metrics{mm} ) ];
        band_norm = 1;
    else
        band_norm = 2^(b-1);
        met_name = func2str( metrics{mm} );
    end
    mfunc = metrics{mm};
    addto( met_name, mfunc(B(:)) );
    addto( [met_name '_log'], log(mfunc(B(:)) + 1e-10) );    
    addto( [met_name '_abs'], mfunc(abs(B(:))) );    
    addto( [met_name '_prelog'], exp(mfunc(log(abs(B(:)) + 1e-3))) );    
%    addto( [met_name '_bn1_log'], log(mfunc(B(:)*band_norm))/band_norm );    
%    addto( [met_name '_bn3_log'], log(mfunc(B(:))/band_norm) );    
%    addto( [met_name '_log'], mfunc(log(B(:))) );    

end

if( isnumeric( b ) )

    for mm=1:length(metrics)
        met_name = func2str( metrics{mm} );
        mfunc = metrics{mm};        
        qres.mband.(met_name){b,o} = mfunc(B(:));
        qres.mband.([met_name '_abs']){b,o} = mfunc(abs(B(:)));
        qres.mband.([met_name '_prelog']){b,o} = exp(mfunc(log(B(:)+1e-3)));
    end
    
    qres.band{b,o} = rmse( B(:) );
        
    addto( 'wlog', band_w(b) * log(rmse(B(:)) + 1e-10) );
end

    function addto( fname, val )
        if( ~isfield( qres, fname ) )
            qres.(fname) = 0;
        end
        qres.(fname) = qres.(fname) + val;
    end

end

function d = rmse( X )

d = sqrt( sum(X(:).^2)/numel(X) );

end

function d = prctile75( x )
d = prctile( x, 75 );
end

function d = prctile95( x )
d = prctile( x, 95 );
end

function d = minkowski_05( X )

d = minkowski_sum( X, 0.5 );

end

function d = minkowski_01( X )

d = minkowski_sum( X, 0.5 );

end

function d = minkowski_08( X )

d = minkowski_sum( X, 0.8 );

end

function d = minkowski_2( X )
d = minkowski_sum( X, 2 );
end

function d = minkowski_4( X )
d = minkowski_sum( X, 4 );
end

function d = minkowski_8( X )
d = minkowski_sum( X, 4 );
end

function d = minkowski_16( X )
d = minkowski_sum( X, 4 );
end

function d = minkowski_sum( X, p )

 d = sum( abs(X).^p / numel(X) ).^(1/p);
 
end

function d = sigmoid( X )

 d = sum( abs(X)./(abs(X)+1) / numel(X) );
 
end


