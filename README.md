# utl-altair-slc-using-matlab-to-calculate-Hysteresis-loss-K1-for-a-non-symetric-b-h-loop
Altair slc using matlab to calculate Hysteresis loss K1 for a non symetric B-H loop
    %let pgm=utl-altair-slc-using-matlab-to-calculate-Hysteresis-loss-K1-for-a-non-symetric-b-h-loop;

    %stop_submission;

    Altair slc using matlab to calculate Hysteresis loss K1 for a non symetric b h loop

    Too long to post here,see github
    https://github.com/rogerjdeangelis/utl-altair-slc-using-matlab-to-calculate-Hysteresis-loss-K1-for-a-non-symetric-b-h-loop

    PROBLEM (compute k1 for non-symetric B-H Loop Data using matlab)

        Number of B-H points: 21
        Hysteresis loss K1 = 299.21000000 J/mï¿½ per cycle

    CONTENTS

      1 Input mat B-H file
      2 Run matlab script
      3 Drop down to matlab


    Related to
    https://community.altair.com/discussion/65755/saturable-core-formula?tab=all#latest


    INSTALL OPEN SOURCE MATLAB

    1 create a restore point

    2 download octave
      https://octave.org/download

    /*                      _         _                   _                     _     __ _ _
    / |  ___ _ __ ___  __ _| |_ ___  (_)_ __  _ __  _   _| |_   _ __ ___   __ _| |_  / _(_) | ___
    | | / __| `__/ _ \/ _` | __/ _ \ | | `_ \| `_ \| | | | __| | `_ ` _ \ / _` | __|| |_| | |/ _ \
    | || (__| | |  __/ (_| | ||  __/ | | | | | |_) | |_| | |_  | | | | | | (_| | |_ |  _| | |  __/
    |_| \___|_|  \___|\__,_|\__\___| |_|_| |_| .__/ \__,_|\__| |_| |_| |_|\__,_|\__||_| |_|_|\___|
                                             |_|
    */

    %utlfkil(d:/m/bhloop.mat);

    data _null_;
     file "d:/m/bhloop.mat";
     input;
     put _infile_;
    cards4;
    # Created by Octave 10.3.0, Tue Feb 10 16:05:30 2026 UTC <unknown@SLC>
    # name: bh_data
    # type: scalar struct
    # ndims: 2
     1 1
    # length: 4
    # name: H
    # type: matrix
    # rows: 21
    # columns: 1
     -1000
     -900
     -800
     -700
     -600
     -500
     -400
     -300
     -200
     -100
     0
     100
     200
     300
     400
     500
     600
     700
     800
     900
     1000


    # name: B
    # type: matrix
    # rows: 21
    # columns: 1
     -0.4158
     -0.3943
     -0.3699
     -0.3398
     -0.3013
     -0.2514
     -0.1877
     -0.1096
     -0.0192
      0.0773
      0.1700
      0.2627
      0.3852
      0.4756
      0.5377
      0.5674
      0.5823
      0.5937
      0.6031
      0.6103
      0.6158


    # name: material
    # type: sq_string
    # elements: 1
    # length: 14
    Simple_Ferrite


    # name: units
    # type: scalar struct
    # ndims: 2
     1 1
    # length: 2
    # name: H
    # type: sq_string
    # elements: 1
    # length: 3
    A/m


    # name: B
    # type: sq_string
    # elements: 1
    # length: 1
    T
    ;;;;
    run;quit;

    /*___                                       _   _       _                    _       _
    |___ \   _ __ _   _ _ __    _ __ ___   __ _| |_| | __ _| |__   ___  ___ _ __(_)_ __ | |_
      __) | | `__| | | | `_ \  | `_ ` _ \ / _` | __| |/ _` | `_ \ / __|/ __| `__| | `_ \| __|
     / __/  | |  | |_| | | | | | | | | | | (_| | |_| | (_| | |_) |\__ \ (__| |  | | |_) | |_
    |_____| |_|   \__,_|_| |_| |_| |_| |_|\__,_|\__|_|\__,_|_.__/ |___/\___|_|  |_| .__/ \__|
                                                                                  |_|
    */

    %slc_mbegin;
    cards4;
    fileInfo = dir('d:/m/bhloop.mat');
    fprintf('File created: %s\n', 'bhloop.mat');
    fprintf('Size: %.2f KB\n', fileInfo.bytes/1024);

    load('d:/m/bhloop.mat');
    fprintf('Contains variable: %s\n', 'bh_data');
    fprintf('Number of B-H points: %d\n', length(bh_data.H));

    % Calculate K1 from this data
    K1 = abs(trapz(bh_data.H, bh_data.B));
    fprintf('Hysteresis loss K1 = %.8f J/m³ per cycle\n', K1);
    ;;;;
    %slc_mend;


    /*******************************************************/
    /* File created: bhloop.mat                            */
    /* Size: 6.09 KB                                       */
    /*                                                     */
    /* Contains variable: bh_data                          */
    /*                                                     */
    /* Number of B-H points: 21                            */
    /* Hysteresis loss K1 = 299.21000000 J/mï¿½ per cycle  */
    /*******************************************************/

    /*
    | | ___   __ _
    | |/ _ \ / _` |
    | | (_) | (_| |
    |_|\___/ \__, |
             |___/
    */

    1                                          Altair SLC      16:56 Tuesday, February 10, 2026

    NOTE: Copyright 2002-2025 World Programming, an Altair Company
    NOTE: Altair SLC 2026 (05.26.01.00.000758)
          Licensed to Roger DeAngelis
    NOTE: This session is executing on the X64_WIN11PRO platform and is running in 64 bit mode

    NOTE: AUTOEXEC processing beginning; file is C:\wpsoto\autoexec.sas
    NOTE: AUTOEXEC source line
    1       +  ï»¿ods _all_ close;
               ^
    ERROR: Expected a statement keyword : found "?"
    NOTE: Library workx assigned as follows:
          Engine:        SAS7BDAT
          Physical Name: d:\wpswrkx

    NOTE: Library slchelp assigned as follows:
          Engine:        WPD
          Physical Name: C:\Progra~1\Altair\SLC\2026\sashelp

    NOTE: Library worksas assigned as follows:
          Engine:        SAS7BDAT
          Physical Name: d:\worksas

    NOTE: Library workwpd assigned as follows:
          Engine:        WPD
          Physical Name: d:\workwpd


    LOG:  16:56:01
    NOTE: 1 record was written to file PRINT

    NOTE: The data step took :
          real time : 0.038
          cpu time  : 0.000


    NOTE: AUTOEXEC processing completed

    1         %slc_mbegin;
    2         cards4;

    NOTE: The file 'c:\temp\m_pgm.m' is:
          Filename='c:\temp\m_pgm.m',
          Owner Name=BUILTIN\Administrators,
          File size (bytes)=0,
          Create Time=14:45:34 Jun 21 2025,
          Last Accessed=16:56:01 Feb 10 2026,
          Last Modified=16:56:01 Feb 10 2026,
          Lrecl=32767, Recfm=V

    NOTE: 11 records were written to file 'c:\temp\m_pgm.m'
          The minimum record length was 80
          The maximum record length was 80
    NOTE: The data step took :
          real time : 0.003
          cpu time  : 0.000


    3         fileInfo = dir('d:/m/bhloop.mat');
    4         fprintf('File created: %s\n', 'bhloop.mat');
    5         fprintf('Size: %.2f KB\n', fileInfo.bytes/1024);
    6
    7         load('d:/m/bhloop.mat');
    8         fprintf('Contains variable: %s\n', 'bh_data');

    2

    9         fprintf('Number of B-H points: %d\n', length(bh_data.H));
    10
    11        % Calculate K1 from this data
    12        K1 = abs(trapz(bh_data.H, bh_data.B));
    13        fprintf('Hysteresis loss K1 = %.8f J/m? per cycle\n', K1);
    14        ;;;;
    15        %slc_mend;

    NOTE: The infile rut is:
          Unnamed Pipe Access Device,
          Process=C:\Progra~1\GNUOCT~1\Octave-10.3.0\mingw64\bin\octave-cli c:/temp/m_pgm.m > c:/temp/m_pgm.log,
          Lrecl=32756, Recfm=V

    NOTE: No records were written to file PRINT

    NOTE: No records were read from file rut
    Stderr output:
    warning: Invalid UTF-8 byte sequences have been replaced.
    NOTE: The data step took :
          real time : 0.894
          cpu time  : 0.000


    WARNING: The filename "ft15f001" has not been assigned

    NOTE: The infile 'c:\temp\m_pgm.log' is:
          Filename='c:\temp\m_pgm.log',
          Owner Name=BUILTIN\Administrators,
          File size (bytes)=142,
          Create Time=16:28:25 Feb 10 2026,
          Last Accessed=16:56:02 Feb 10 2026,
          Last Modified=16:56:02 Feb 10 2026,
          Lrecl=32767, Recfm=V

    File created: bhloop.mat
    Size: 6.73 KB
    Contains variable: bh_data
    Number of B-H points: 21
    Hysteresis loss K1 = 299.21000000 J/mï¿½ per cycle

    NOTE: 5 records were written to file PRINT

    NOTE: 5 records were read from file 'c:\temp\m_pgm.log'
          The minimum record length was 13
          The maximum record length was 50
    NOTE: The data step took :
          real time : 0.017
          cpu time  : 0.000


    WARNING: The filename "ft15f001" has not been assigned
    ERROR: Error printed on page 1

    NOTE: Submitted statements took :
          real time : 1.120
          cpu time  : 0.046

    /*____       _                       _                       _                         _   _       _
    |___ /    __| |_ __ ___  _ __     __| | _____      ___ __   | |_ ___   _ __ ___   __ _| |_| | __ _| |__
      |_ \   / _` | `__/ _ \| `_ \   / _` |/ _ \ \ /\ / / `_ \  | __/ _ \ | `_ ` _ \ / _` | __| |/ _` | `_ \
     ___) | | (_| | | | (_) | |_) | | (_| | (_) \ V  V /| | | | | || (_) || | | | | | (_| | |_| | (_| | |_) |
    |____/   \__,_|_|  \___/| .__/   \__,_|\___/ \_/\_/ |_| |_|  \__\___/ |_| |_| |_|\__,_|\__|_|\__,_|_.__/
                            |_|
    */

    /*--- SAVE MACRO SANDWICH IN YOUR AUTOCALL LIBRARY ---*/

    data _null_;
     file "c:/wpsoto/slc_mbegin.sas";
     input;
     put _infile_;
    cards4;
    %macro slc_mbegin;
    %utlfkil(c:/temp/m_pgm.m);
    %utlfkil(c:/temp/m_pgm.log);
    data _null_;
     file "c:/temp/m_pgm.m";
     input;
     put _infile_;
    %mend slc_mbegin;
    ;;;;
    run;quit;


    data _null_;
     file "c:/wpsoto/slc_mend.sas";
     input;
     put _infile_;
    cards4;
    %macro slc_mend(returnvar=N);
    options noxwait noxsync;
    filename rut pipe  "C:\Progra~1\GNUOCT~1\Octave-10.3.0\mingw64\bin\octave-cli c:/temp/m_pgm.m > c:/temp/m_pgm.log";
    run;quit;
      data _null_;
        file print;
        infile rut recfm=v lrecl=32756;
        input;
        put _infile_;
        putlog _infile_;
      run;
      filename ft15f001 clear;
      * use the clipboard to create macro variable;
      %if %upcase(%substr(&returnVar.,1,1)) ne N %then %do;
        filename clp clipbrd ;
        data _null_;
         length txt $200;
         infile clp;
         input;
         putlog "macro variable &returnVar = " _infile_;
         call symputx("&returnVar.",_infile_,"G");
        run;quit;
      %end;
    data _null_;
      file print;
      infile "c:/temp/m_pgm.log" ;
      input;
      put _infile_;
      putlog _infile_;
    run;quit;
    filename ft15f001 clear;
    %mend slc_mend;
    ;;;;
    run;quit;

    /*              _
      ___ _ __   __| |
     / _ \ `_ \ / _` |
    |  __/ | | | (_| |
     \___|_| |_|\__,_|

    */
