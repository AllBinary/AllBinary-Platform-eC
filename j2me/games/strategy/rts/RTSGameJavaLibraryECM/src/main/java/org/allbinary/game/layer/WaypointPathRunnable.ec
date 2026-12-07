/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointPathRunnableBase"
import "LogUtil"
import "WaypointBehaviorBase"
import "GeographicMapCellPosition"
import "CommonStrings"

public class WaypointPathRunnable : WaypointPathRunnableBase
{
public:
   LogUtil logUtil;

   void jfields_WaypointPathRunnable()
   {
    this.logUtil = LogUtil_getInstance();
   }
   WaypointPathRunnable jinit_WaypointPathRunnable_0()
   {
      jinit_WaypointPathRunnableBase_0();
      jfields_WaypointPathRunnable();
      {
      }
      return this;
   }
   virtual void run()
   {
      WaypointRunnableLogHelper jtemp1;
      WaypointBase jtemp2;
      WaypointBehaviorBase jtemp3;
      WaypointRunnableLogHelper jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            WaypointBehaviorBase waypointBehavior;
            GeographicMapCellPosition geographicMapCellPosition;
            jtemp1 = ((WaypointRunnableLogHelper)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointRunnableLogHelper"))(this.pathFindingLayer));
            jtemp1.start(this.pathFindingLayer);
            waypointBehavior = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointBehavior"))(this.pathFindingLayer));
            geographicMapCellPosition = ((GeographicMapCellPosition)((void * (*)(void *))JR_method(this.pathFindingLayer, "getCurrentGeographicMapCellPosition"))(this.pathFindingLayer));
            if (geographicMapCellPosition == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should never be running here")));
            }
            jtemp3 = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.targetPathFindingLayer, "getWaypointBehavior"))(this.targetPathFindingLayer));
            jtemp2 = jtemp3.getWaypoint();
            waypointBehavior.setWaypointPathsList(jtemp2.getPathsListRunnable(geographicMapCellPosition));
            jtemp4 = ((WaypointRunnableLogHelper)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointRunnableLogHelper"))(this.pathFindingLayer));
            jtemp4.end(this.pathFindingLayer);
            Thread_sleep(15LL + (this.priorityP * 2));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool isDone()
   {
        return true;
   }
};


void WaypointPathRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


