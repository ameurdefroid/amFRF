set table "gnuplot/angiographie_correction/13.table"; set format "%.5f"
set samples 301.0; set parametric; plot [t=0:3] [] [] log10(10**t),(t<log10(30)? 0:-180)-(t<log10(30)? 0:-180)
