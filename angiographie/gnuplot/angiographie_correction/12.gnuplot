set table "gnuplot/angiographie_correction/12.table"; set format "%.5f"
set samples 301.0; set parametric; plot [t=0:3] [] [] log10(10**t),20*log10(abs(1/sqrt((1-(10**t/30)**2)**2+(2*0.3*(10**t/30))**2)))-20*log10(abs(1/sqrt((1-(10**t/30)**2)**2+(2*0.15*(10**t/30))**2)))
