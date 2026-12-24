MODULE Module1
    CONST robtarget pHome:=[[1055.002539683,0,1210.035890346],[0.06104854,0,0.998134798,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pUPick:=[[0,-1055.002539683,1210.035890346],[0.043167837,0.705787884,0.705787884,-0.043167837],[-2,-1,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPick:=[[-100,-1200,980],[0,0.707106781,0.707106781,0],[-2,0,-1,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pUPlace:=[[0,1055.002539683,1210.035890346],[0.043167837,-0.705787884,0.705787884,0.043167837],[1,0,-1,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPlace:=[[200,1100,980],[0,-0.707106781,0.707106781,0],[0,0,-1,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    !***********************************************************
    !
    ! Module:  Module1
    !
    ! Description:
    !   <Insert description here>
    !
    ! Author: ev9498
    !
    ! Version: 1.0
    !
    !***********************************************************
    
    
    !***********************************************************
    !
    ! Procedure main
    !
    !   This is the entry point of your program
    !
    !***********************************************************
PROC Path_10()

    SetDO doPick,0;
    SetDO doPlace,0;

    MoveL pHome,v500,fine,MyTool\WObj:=wobj0;

    WaitDI diPick,1;

    MoveL pUPick,v500,fine,MyTool\WObj:=wobj0;
    MoveL pPick,v100,fine,MyTool\WObj:=wobj0;

    SetDO doPick,1;
    WaitTime 0.5;
    SetDO doPick,0;

    MoveL pUPick,v500,fine,MyTool\WObj:=wobj0;
    MoveL pHome,v500,fine,MyTool\WObj:=wobj0;

    MoveL pUPlace,v500,fine,MyTool\WObj:=wobj0;
    MoveL pPlace,v100,fine,MyTool\WObj:=wobj0;

    SetDO doPlace,1;
    WaitTime 0.5;
    SetDO doPlace,0;

    MoveL pUPlace,v500,fine,MyTool\WObj:=wobj0;
    MoveL pHome,v500,fine,MyTool\WObj:=wobj0;

ENDPROC
PROC main()
    Path_10;
ENDPROC
ENDMODULE