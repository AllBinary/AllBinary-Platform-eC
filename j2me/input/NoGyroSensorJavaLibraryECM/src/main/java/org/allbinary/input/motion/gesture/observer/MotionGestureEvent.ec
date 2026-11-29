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
// package org.allbinary.input.motion.gesture.observer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "PointFactory"
import "GPoint"
import "CommonLabels"
import "StringMaker"
import "StringUtil"
import "TsUtil"

public class MotionGestureEvent : AllBinaryEventObject
{
public:
   MotionGestureInput motionGesture;
   int id;
   GPoint previousPoint;
   GPoint currentPoint;
   CommonLabels commonLabels;

   void jfields_MotionGestureEvent()
   {
      TouchMotionGestureFactory jtemp1;
      PointFactory jtemp2;
      PointFactory jtemp3;
    jtemp1 = TouchMotionGestureFactory_getInstance();
    this.motionGesture = jtemp1.NO_MOTION;
    jtemp2 = PointFactory_getInstance();
    this.previousPoint = jtemp2.ZERO_ZERO;
    jtemp3 = PointFactory_getInstance();
    this.currentPoint = jtemp3.ZERO_ZERO;
    this.commonLabels = CommonLabels_getInstance();
   }
   MotionGestureEvent jinit_MotionGestureEvent_3(JObject source, int id, MotionGestureInput motionGesture)
   {
      {
        jinit_AllBinaryEventObject_1(source);
        jfields_MotionGestureEvent();
        this.id = id;
        this.setMotionGesture(motionGesture);
      }
      return this;
   }
   virtual MotionGestureInput getMotionGesture()
   {
        return this.motionGesture;
   }
   virtual void setMotionGesture(MotionGestureInput motionGesture)
   {
        this.motionGesture = motionGesture;
   }
   virtual GPoint getPreviousPoint()
   {
        return this.previousPoint;
   }
   virtual void setPreviousPoint(GPoint previousPoint)
   {
        this.previousPoint = previousPoint;
   }
   virtual GPoint getCurrentPoint()
   {
        return this.currentPoint;
   }
   virtual void setCurrentPoint(GPoint currentPoint)
   {
        this.currentPoint = currentPoint;
   }
   virtual JString toString()
   {
      TsUtil jtemp4;
        StringMaker stringBuffer;
        StringUtil stringUtil;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        stringBuffer.append(stringUtil.toString1(this.motionGesture));
        stringBuffer.append(this.commonLabels.CURRENT);
        stringBuffer.append(stringUtil.toString1(this.currentPoint));
        stringBuffer.append((MotionGestureEvent_jclinit(), MotionGestureEvent_PREVIOUS));
        stringBuffer.append(stringUtil.toString1(this.previousPoint));
        stringBuffer.append((MotionGestureEvent_jclinit(), MotionGestureEvent_HASHCODE));
        jtemp4 = TsUtil_getInstance();
        stringBuffer.appendint(jtemp4.hashCode1(this));
        return stringBuffer.toString();
   }
   virtual int getId()
   {
        return this.id;
   }
};

JString MotionGestureEvent_PREVIOUS;
JString MotionGestureEvent_HASHCODE;

void MotionGestureEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MotionGestureEvent_PREVIOUS = JR_lit(" Previous: ");
   
   MotionGestureEvent_HASHCODE = JR_lit(" hashcode: ");
}


