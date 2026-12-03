title 'Latin Square Design';
   proc plan seed=51490;
      factors Row=3 ordered Col=3 ordered / noprint;
      treatments Tmt=3 cyclic;
      output out=LatinSquare
             Row cvals=('Batch 1' 'Batch 2' 'Batch 3') random
             Col cvals=('Chocolate Chip' 'Reese' 'Oatmeal Raisin') random
             Tmt nvals=(      1     2     3) random;
   quit;
   proc sort data=LatinSquare out=LatinSquare;
      by Row Col;
   proc transpose data= LatinSquare(rename=(Col=_NAME_))
                  out =tLatinSquare(drop=_NAME_);
      by Row;
      var Tmt;
   proc print data=tLatinSquare noobs;
   run;
