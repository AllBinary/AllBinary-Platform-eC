/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.input.motion.gesture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionEventCircularPool"
import "MotionGestureEvent"
import "PointFactory"
import "GPoint"

public class MirrorMotionGestureEventUtil : JObject
{
public:
   MotionEventCircularPool motionEventCircularPool;
   MirrorMotionGestureEventUtil jinit_MirrorMotionGestureEventUtil_0()
   {
      jinit_JObject_0();
      {
        this.motionEventCircularPool = MotionEventCircularPool_createPool(Integer_MAX_VALUE);
      }
      return this;
   }
   virtual MotionGestureEvent mirrorVerticle(MotionGestureEvent motionGestureEvent, int halfWidth)
   {
      GPoint jtemp1;
      GPoint jtemp2;
      GPoint jtemp3;
      GPoint jtemp4;
        MotionGestureEvent event;
        int previousNewX;
        int currentNewX;
        PointFactory pointFactory;
        GPoint mirroredPreviousPoint;
        GPoint mirroredCurrentPoint;
        event = this.motionEventCircularPool.getInstance1(motionGestureEvent.getMotionGesture());
        jtemp1 = motionGestureEvent.getPreviousPoint();
        previousNewX = this.getNewX(jtemp1.getX(), halfWidth);
        jtemp2 = motionGestureEvent.getCurrentPoint();
        currentNewX = this.getNewX(jtemp2.getX(), halfWidth);
        pointFactory = PointFactory_getInstance();
        jtemp3 = motionGestureEvent.getPreviousPoint();
        mirroredPreviousPoint = pointFactory.createXY(previousNewX, jtemp3.getY());
        jtemp4 = motionGestureEvent.getCurrentPoint();
        mirroredCurrentPoint = pointFactory.createXY(currentNewX, jtemp4.getY());
        event.setPreviousPoint(mirroredPreviousPoint);
        event.setCurrentPoint(mirroredCurrentPoint);
        return event;
   }
   virtual int getNewX(int x, int halfWidth)
   {
        int newX;
        newX = 0;
        if (x > halfWidth) {
            newX = halfWidth - (x - halfWidth);
        } else {
            newX = halfWidth + (halfWidth - x);
        }
        return newX;
   }
};

MirrorMotionGestureEventUtil MirrorMotionGestureEventUtil_instance;

void MirrorMotionGestureEventUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MirrorMotionGestureEventUtil_instance = (MirrorMotionGestureEventUtil { }).jinit_MirrorMotionGestureEventUtil_0();
}

MirrorMotionGestureEventUtil MirrorMotionGestureEventUtil_getInstance()
{
        return (MirrorMotionGestureEventUtil_jclinit(), MirrorMotionGestureEventUtil_instance);
}


