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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AngleFactory"

public class FrameUtil : JObject
{
public:
   FrameUtil jinit_FrameUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int getFrameForAngle(short angle, int angleIncrement)
   {
        return this.adjustAngleToFrameAngle(((int) angle)) / angleIncrement;
   }
   virtual int getFrameAngle(int frame, int angleIncrement)
   {
        int frameAngle;
        frameAngle = angleIncrement * frame - 90;
        return this.adjustAngleToFrameAngle(frameAngle);
   }
   virtual int adjustAngleToFrameAngle(int currentAngle)
   {
        AngleFactory angleFactory;
        angleFactory = AngleFactory_getInstance();
        if (currentAngle > 359) {
            currentAngle = (currentAngle - ((int) angleFactory.TOTAL_ANGLE));
            while (currentAngle > 359) {
                currentAngle = (currentAngle - ((int) angleFactory.TOTAL_ANGLE));
            }
        }
        if (currentAngle < 0) {
            currentAngle = (currentAngle + ((int) angleFactory.TOTAL_ANGLE));
            while (currentAngle < 0) {
                currentAngle = (currentAngle + ((int) angleFactory.TOTAL_ANGLE));
            }
        }
        return currentAngle;
   }
};

FrameUtil FrameUtil_instance;

void FrameUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FrameUtil_instance = (FrameUtil { }).jinit_FrameUtil_0();
}

FrameUtil FrameUtil_getInstance()
{
        return (FrameUtil_jclinit(), FrameUtil_instance);
}


