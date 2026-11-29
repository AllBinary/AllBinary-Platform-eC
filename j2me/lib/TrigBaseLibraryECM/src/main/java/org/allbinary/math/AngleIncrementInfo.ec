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
import "SmallIntegerSingletonFactory"
import "FrameUtil"
import "StringMaker"

public class AngleIncrementInfo : JObject
{
public:
   short angleIncrement;
   Integer DOWN_FRAME;
   Integer UP_FRAME;
   Integer LEFT_FRAME;
   Integer RIGHT_FRAME;
   FrameUtil frameUtil;

   void jfields_AngleIncrementInfo()
   {
    this.frameUtil = FrameUtil_getInstance();
   }
   AngleIncrementInfo jinit_AngleIncrementInfo_1(short angleIncrement)
   {
      jinit_JObject_0();
      jfields_AngleIncrementInfo();
      {
        AngleFactory angleFactory;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        this.angleIncrement = angleIncrement;
        angleFactory = AngleFactory_getInstance();
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        this.DOWN_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.DOWN.getValue() / this.angleIncrement);
        this.UP_FRAME = smallIntegerSingletonFactory.getAt(((int) angleFactory.UP.getValue()));
        this.LEFT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.LEFT.getValue() / this.angleIncrement);
        this.RIGHT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.RIGHT.getValue() / this.angleIncrement);
      }
      return this;
   }
   virtual int getFrameAngle(int frame)
   {
        return this.frameUtil.getFrameAngle(frame, ((int) this.angleIncrement));
   }
   virtual short getAngleIncrement()
   {
        return this.angleIncrement;
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append((AngleIncrementInfo_jclinit(), AngleIncrementInfo_INCREMENT));
        jtemp1 = jtemp2.appendshort(this.angleIncrement);
        return jtemp1.toString();
   }
   virtual int getClosestGeneralDirection(short angle)
   {
      SmallIntegerSingletonFactory jtemp4;
        Integer closestDirection;
        jtemp4 = SmallIntegerSingletonFactory_getInstance();
        closestDirection = jtemp4.getAt(360);
        if (this.UP_FRAME.intValue() - ((int) angle) < closestDirection.intValue() - ((int) angle)) {
            closestDirection = this.UP_FRAME;
        }
        if (this.DOWN_FRAME.intValue() - ((int) angle) < closestDirection.intValue() - ((int) angle)) {
            closestDirection = this.DOWN_FRAME;
        }
        if (this.LEFT_FRAME.intValue() - ((int) angle) < closestDirection.intValue() - ((int) angle)) {
            closestDirection = this.LEFT_FRAME;
        }
        if (this.RIGHT_FRAME.intValue() - ((int) angle) < closestDirection.intValue() - ((int) angle)) {
            closestDirection = this.RIGHT_FRAME;
        }
        return closestDirection.intValue();
   }
};

JString AngleIncrementInfo_INCREMENT;

void AngleIncrementInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AngleIncrementInfo_INCREMENT = JR_lit("Inc: ");
}


