/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointRunnableLogHelper"
import "LogUtil"
import "CommonStrings"
import "StringMaker"
import "PathFindingLayerInterface"

public class WaypointRunnableSelectedLogHelper : WaypointRunnableLogHelper
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_WaypointRunnableSelectedLogHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   WaypointRunnableSelectedLogHelper jinit_WaypointRunnableSelectedLogHelper_0()
   {
      jinit_WaypointRunnableLogHelper_0();
      jfields_WaypointRunnableSelectedLogHelper();
      return this;
   }
   virtual void start(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp1 = jtemp2.append(this.commonStrings.START_RUNNABLE);
        this.logUtil.putF(jtemp1.toString(), this, this.commonStrings.RUN);
   }
   virtual void end(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp4 = jtemp5.append(this.commonStrings.END_RUNNABLE);
        this.logUtil.putF(jtemp4.toString(), this, this.commonStrings.RUN);
   }
};

WaypointRunnableSelectedLogHelper WaypointRunnableSelectedLogHelper_instanceC;

void WaypointRunnableSelectedLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointRunnableSelectedLogHelper_instanceC = (WaypointRunnableSelectedLogHelper { }).jinit_WaypointRunnableSelectedLogHelper_0();
}

WaypointRunnableSelectedLogHelper WaypointRunnableSelectedLogHelper_getInstance()
{
        return (WaypointRunnableSelectedLogHelper_jclinit(), WaypointRunnableSelectedLogHelper_instanceC);
}


