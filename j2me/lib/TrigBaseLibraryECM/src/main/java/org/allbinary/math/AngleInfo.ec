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
import "AngleIncrementInfo"
import "AngleIncrementInfoFactory"
import "FrameUtil"
import "StringMaker"
import "CommonSeps"
import "StringUtil"

public class AngleInfo : JObject
{
public:
   AngleIncrementInfo angleIncrementInfo;
   short angle;
   FrameUtil frameUtil;

   void jfields_AngleInfo()
   {
    this.angle = 0;
    this.frameUtil = FrameUtil_getInstance();
   }
   AngleInfo jinit_AngleInfo_1(AngleIncrementInfo angleIncrementInfo)
   {
      jinit_JObject_0();
      jfields_AngleInfo();
      {
        this.angleIncrementInfo = angleIncrementInfo;
      }
      return this;
   }
   virtual void adjustAngle(int frame)
   {
        int newAngle;
        newAngle = ((int) this.angleIncrementInfo.getAngleIncrement()) * frame - 90;
        this.setAngle(((short) this.frameUtil.adjustAngleToFrameAngle(newAngle)));
   }
   virtual short getAngle()
   {
        return this.angle;
   }
   virtual void setAngle(short angle)
   {
        this.angle = angle;
   }
   virtual AngleIncrementInfo getAngleIncrementInfo()
   {
        return this.angleIncrementInfo;
   }
   virtual JString toString()
   {
      CommonSeps jtemp2;
      StringUtil jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append((AngleInfo_jclinit(), AngleInfo_ANGLE));
        stringBuffer.appendshort(this.angle);
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.SPACE);
        jtemp3 = StringUtil_getInstance();
        stringBuffer.append(jtemp3.toString1(this.getAngleIncrementInfo()));
        return stringBuffer.toString();
   }
};

JString AngleInfo_ANGLE;

void AngleInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AngleInfo_ANGLE = JR_lit("Angle: ");
}

AngleInfo AngleInfo_getInstance1(short angleIncrement)
{
      AngleIncrementInfoFactory jtemp1;
        jtemp1 = AngleIncrementInfoFactory_getInstance();
        return (AngleInfo { }).jinit_AngleInfo_1(jtemp1.getAt(angleIncrement));
}


