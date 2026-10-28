set table "gnuplot/test-black-amBodegraph/5.table"; set format "%.5f"
set samples 2.0; set parametric; plot [t=0.99998:0.99998] [] [] -90+-180/3.1415957*atan(0.1*10**t)+-180/3.1415957*atan(0.01*10**t),20*log10(abs(10/(10**t)))+20*log10(abs(1/sqrt(1+(0.1*10**t)**2)))+20*log10(abs(1/sqrt(1+(0.01*10**t)**2)))
