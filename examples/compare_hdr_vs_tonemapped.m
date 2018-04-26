% Detect contrast loss, amplification and reversal for a pair of HDR and
% tone-mapped images. 
%
% This example demonstrates 'civdm' mode - Contrast Invariant Visibility
% Difference Metric, which is a variation of the Dynamic Range Independent
% Metric from the paper:
%
% T. O. Aydin, R. Mantiuk, K. Myszkowski, and H.-P. Seidel, 
% “Dynamic range independent image quality assessment,” 
% ACM Trans. Graph. (Proc. SIGGRAPH), vol. 27, no. 3, p. 69, 2008.

I_hdr = hdrread( 'nancy_church.hdr' );


I_tmo = cell(2,1);
I_tmo{1} = double(imread( 'nancy_church_mai11.png' ))/255;
I_tmo{2} = double(imread( 'nancy_church_saturated.png' ))/255;
%I_tmo{3} = double(imread( 'nancy_church_mantiuk06.png' ))/255;


%%
res = cell(length(I_tmo),1);
vis = cell(length(I_tmo),1);
for kk=1:length(I_tmo)
    fprintf( 1, '.' );
    ppd = 40;
    res{kk} = hdrvdp3( 'civdm', 200*I_tmo{kk}.^2.2, I_hdr, 'rgb-bt.709', ppd, { 'do_cisdm', true, 'peak_sensitivity', 2.4 } );
end

%%

for kk=1:length(I_tmo)
    fprintf( 1, '.' );
    vis{kk} = hdrvdp_visualize( res{kk}.cisdm.loss, get_luminance(I_hdr) );
end

pfsview( cat( 1, cat( 2, I_tmo{1}, I_tmo{2} ) , cat( 2, vis{1}, vis{2} ) ) )





