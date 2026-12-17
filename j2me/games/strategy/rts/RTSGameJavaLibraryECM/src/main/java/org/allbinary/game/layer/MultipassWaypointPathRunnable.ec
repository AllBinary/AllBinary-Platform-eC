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
import "BasicArrayListUtil"
import "MultipassState"
import "BasicArrayList"
import "NullUtil"
import "ARunnable"
import "CommonStrings"
import "GeographicMapCellPosition"
import "PathFindingInfo"
import "WaypointBehaviorBase"

public class MultipassWaypointPathRunnable : WaypointPathRunnableBase
{
public:
   LogUtil logUtil;
   BasicArrayListUtil basicArrayListUtil;
   MultipassState multipassState;
   bool done;
   BasicArrayList list;
   JObject pathFindingInfo;
   JObject FIRST_RUNNABLE;
   JObject SECOND_RUNNABLE;
   JObject END_RUNNABLE;
   JObject ALREADY_ENDED_RUNNABLE;
   JObject currentPassRunnable;

   void jfields_MultipassWaypointPathRunnable()
   {
      NullUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    this.multipassState = (MultipassState { }).jinit_MultipassState_0();
    this.done = false;
    this.list = this.basicArrayListUtil.getImmutableInstance();
    jtemp1 = NullUtil_getInstance();
    this.pathFindingInfo = jtemp1.NULL_OBJECT;
    this.FIRST_RUNNABLE = (MultipassWaypointPathRunnable_FirstRunnable { jouter_MultipassWaypointPathRunnable_FirstRunnable = this }).jinit_MultipassWaypointPathRunnable_FirstRunnable_1(this);
    this.SECOND_RUNNABLE = (MultipassWaypointPathRunnable_SecondRunnable { jouter_MultipassWaypointPathRunnable_SecondRunnable = this }).jinit_MultipassWaypointPathRunnable_SecondRunnable_1(this);
    this.END_RUNNABLE = (MultipassWaypointPathRunnable_EndRunnable { jouter_MultipassWaypointPathRunnable_EndRunnable = this }).jinit_MultipassWaypointPathRunnable_EndRunnable_1(this);
    this.ALREADY_ENDED_RUNNABLE = null /* Java anonymous class of ARunnable: not converted */;
    this.currentPassRunnable = this.FIRST_RUNNABLE;
   }
   MultipassWaypointPathRunnable jinit_MultipassWaypointPathRunnable_0()
   {
      jinit_WaypointPathRunnableBase_0();
      jfields_MultipassWaypointPathRunnable();
      {
      }
      return this;
   }
   virtual void setRunning(bool isRunning)
   {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset();
            this.done = 0;
        }
   }
   virtual void run()
   {
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ((void (*)(void *))JR_method(this.currentPassRunnable, "run"))(this.currentPassRunnable);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void reset2()
   {
      NullUtil jtemp2;
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        jtemp2 = NullUtil_getInstance();
        this.pathFindingInfo = jtemp2.NULL_OBJECT;
   }
   void finish()
   {
        this.reset2();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = 1;
   }
   virtual bool isDone()
   {
        return this.done;
   }
   virtual void reset()
   {
        this.reset2();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = 0;
   }
   void processFirstRunnable()
   {
      WaypointRunnableLogHelper jtemp3;
      WaypointBase jtemp4;
      WaypointBehaviorBase jtemp5;
      WaypointBase jtemp6;
      WaypointBehaviorBase jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            GeographicMapCellPosition geographicMapCellPosition;
            PathFindingInfo localPathFindingInfo;
            jtemp3 = ((WaypointRunnableLogHelper)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointRunnableLogHelper"))(this.pathFindingLayer));
            jtemp3.start(this.pathFindingLayer);
            this.reset2();
            geographicMapCellPosition = ((GeographicMapCellPosition)((void * (*)(void *))JR_method(this.pathFindingLayer, "getCurrentGeographicMapCellPosition"))(this.pathFindingLayer));
            if (geographicMapCellPosition == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should never be running here")));
            }
            jtemp5 = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.targetPathFindingLayer, "getWaypointBehavior"))(this.targetPathFindingLayer));
            jtemp4 = jtemp5.getWaypoint();
            this.pathFindingInfo = jtemp4.getPathFindingInfo(geographicMapCellPosition);
            localPathFindingInfo = ((PathFindingInfo)(this.pathFindingInfo));
            jtemp7 = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.targetPathFindingLayer, "getWaypointBehavior"))(this.targetPathFindingLayer));
            jtemp6 = jtemp7.getWaypoint();
            this.list = jtemp6.getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                ((void (*)(void *))JR_method(this.END_RUNNABLE, "run"))(this.END_RUNNABLE);
            } else {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void processSecondRunnable()
   {
      WaypointBase jtemp8;
      WaypointBehaviorBase jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            GeographicMapCellPosition geographicMapCellPosition;
            PathFindingInfo localPathFindingInfo;
            geographicMapCellPosition = ((GeographicMapCellPosition)((void * (*)(void *))JR_method(this.pathFindingLayer, "getCurrentGeographicMapCellPosition"))(this.pathFindingLayer));
            localPathFindingInfo = ((PathFindingInfo)(this.pathFindingInfo));
            jtemp9 = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.targetPathFindingLayer, "getWaypointBehavior"))(this.targetPathFindingLayer));
            jtemp8 = jtemp9.getWaypoint();
            this.list = jtemp8.getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                ((void (*)(void *))JR_method(this.END_RUNNABLE, "run"))(this.END_RUNNABLE);
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void processEndRunnable()
   {
      WaypointRunnableLogHelper jtemp10;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            WaypointBehaviorBase waypointBehavior;
            waypointBehavior = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointBehavior"))(this.pathFindingLayer));
            waypointBehavior.setWaypointPathsList(this.list);
            jtemp10 = ((WaypointRunnableLogHelper)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointRunnableLogHelper"))(this.pathFindingLayer));
            jtemp10.end(this.pathFindingLayer);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
        this.finish();
   }
};


void MultipassWaypointPathRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class MultipassWaypointPathRunnable_FirstRunnable : ARunnable
{
public:
   MultipassWaypointPathRunnable multipassWaypointPathRunnable;
   MultipassWaypointPathRunnable jouter_MultipassWaypointPathRunnable_FirstRunnable;
   MultipassWaypointPathRunnable_FirstRunnable jinit_MultipassWaypointPathRunnable_FirstRunnable_1(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
   {
      jinit_ARunnable_0();
      {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
      }
      return this;
   }
   virtual void run()
   {
            this.multipassWaypointPathRunnable.processFirstRunnable();
   }
};


void MultipassWaypointPathRunnable_FirstRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

//    private boolean first = true;
public class MultipassWaypointPathRunnable_SecondRunnable : ARunnable
{
public:
   MultipassWaypointPathRunnable multipassWaypointPathRunnable;
   MultipassWaypointPathRunnable jouter_MultipassWaypointPathRunnable_SecondRunnable;
   MultipassWaypointPathRunnable_SecondRunnable jinit_MultipassWaypointPathRunnable_SecondRunnable_1(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
   {
      jinit_ARunnable_0();
      {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
      }
      return this;
   }
   virtual void run()
   {
            this.multipassWaypointPathRunnable.processSecondRunnable();
   }
};


void MultipassWaypointPathRunnable_SecondRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class MultipassWaypointPathRunnable_EndRunnable : ARunnable
{
public:
   MultipassWaypointPathRunnable multipassWaypointPathRunnable;
   MultipassWaypointPathRunnable jouter_MultipassWaypointPathRunnable_EndRunnable;
   MultipassWaypointPathRunnable_EndRunnable jinit_MultipassWaypointPathRunnable_EndRunnable_1(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
   {
      jinit_ARunnable_0();
      {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
      }
      return this;
   }
   virtual void run()
   {
            this.multipassWaypointPathRunnable.processEndRunnable();
   }
};


void MultipassWaypointPathRunnable_EndRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


