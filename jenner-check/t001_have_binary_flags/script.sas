/* Using sql arrays and do_over to cast (0,1) to (Y,N)                     */
/* Source: utl-using-sql-arrays-and-do_over-to-cast_0_1-to-Y-N.sas          */
/*                                                                          */
/* Build WORK.HAVE: 26 numeric flag variables (A-Z), one row all zero,     */
/* one row all one -- the setup step the author's SQL-array cast runs      */
/* against. Verbatim from the repo's script, unmodified.                  */

data have;
    do _=1 to 2;
      if _=1 then do;
         A=0; G=0; L=0; Q=0; V=0;
         B=0; H=0; M=0; R=0; W=0;
         C=0; I=0; N=0; S=0; X=0;
         D=0; J=0; O=0; T=0; Y=0;
         E=0; K=0; P=0; U=0; Z=0;
      end;
      else do;
         A=1; G=1; L=1; Q=1; V=1;
         B=1; H=1; M=1; R=1; W=1;
         C=1; I=1; N=1; S=1; X=1;
         D=1; J=1; O=1; T=1; Y=1;
         E=1; K=1; P=1; U=1; Z=1;
      end;
      output;
    end;
stop;
run;quit;

proc print data=have noobs;
run;
