function qres = quality_pred_band( qres, B, b, o )

metrics = { @msre, @minkowski_01, @minkowski_05, @minkowski_4, @minkowski_8, @minkowski_16, @max, @sigmoid };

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
    addto( [met_name '_log'], log(mfunc(B(:))) );    
%    addto( [met_name '_bn1_log'], log(mfunc(B(:)*band_norm))/band_norm );    
%    addto( [met_name '_bn3_log'], log(mfunc(B(:))/band_norm) );    
%    addto( [met_name '_log'], mfunc(log(B(:))) );    

end

if( isnumeric( b ) )

    for mm=1:length(metrics)
        met_name = func2str( metrics{mm} );
        mfunc = metrics{mm};        
        qres.mband.(met_name){b,o} = mfunc(B(:));
    end
    
    qres.band{b,o} = msre( B(:) );
        
    addto( 'wlog', band_w(b) * log(msre(B(:))) );
end

    function addto( fname, val )
        if( ~isfield( qres, fname ) )
            qres.(fname) = 0;
        end
        qres.(fname) = qres.(fname) + val;
    end

end

function d = msre( X )

d = sqrt(sum(X(:).^2))/numel(X);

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

 d = sum( abs(X).^p ).^(1/p) / numel(X);
 
end

function d = sigmoid( X )

 d = sum( abs(X)./(abs(X)+1) );
 
end


