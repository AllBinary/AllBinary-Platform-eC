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
import "LogUtil"
import "MathAngle"
import "NamedAngle"
import "CommonStrings"
import "CommonPhoneStrings"
import "FrameUtil"
import "StringMaker"
import "CommonSeps"

public class AngleFactory : JObject
{
public:
   LogUtil logUtil;
   short TOTAL_ANGLE;
   short QUARTER_TOTAL_ANGLE;
   MathAngle * angleArray;
   short NEGATIVE_ONE;
   NamedAngle NOT_ANGLE;
   NamedAngle DOWN;
   NamedAngle UP;
   NamedAngle LEFT;
   NamedAngle RIGHT;
   FrameUtil frameUtil;

   void jfields_AngleFactory()
   {
      CommonStrings jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.TOTAL_ANGLE = 360;
    this.QUARTER_TOTAL_ANGLE = 90;
    this.angleArray = ((MathAngle *) JR_newArray(sizeof(MathAngle), ((int) this.TOTAL_ANGLE)));
    this.NEGATIVE_ONE = ((short) (-1));
    jtemp1 = CommonStrings_getInstance();
    this.NOT_ANGLE = (NamedAngle { }).jinit_NamedAngle_2(this.NEGATIVE_ONE, jtemp1.EMPTY);
    this.frameUtil = FrameUtil_getInstance();
   }
   AngleFactory jinit_AngleFactory_0()
   {
      jinit_JObject_0();
      jfields_AngleFactory();
      {
        CommonPhoneStrings commonPhoneStrings;
        short total;
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        total = ((short) JR_len(this.angleArray));
        this.UP = (NamedAngle { }).jinit_NamedAngle_2(((short) 0), commonPhoneStrings.UP);
        this.angleArray[JR_index((void *)(this.angleArray), 0)] = this.UP;
        { int index; for (index = 1; index < 90; index++) {
            this.angleArray[JR_index((void *)(this.angleArray), index)] = (MathAngle { }).jinit_MathAngle_1(((short) index));
        } }
        this.RIGHT = (NamedAngle { }).jinit_NamedAngle_2(((short) 90), commonPhoneStrings.RIGHT);
        this.angleArray[JR_index((void *)(this.angleArray), 90)] = this.RIGHT;
        { int index; for (index = 91; index < 180; index++) {
            this.angleArray[JR_index((void *)(this.angleArray), index)] = (MathAngle { }).jinit_MathAngle_1(((short) index));
        } }
        this.DOWN = (NamedAngle { }).jinit_NamedAngle_2(((short) 180), commonPhoneStrings.DOWN);
        this.angleArray[JR_index((void *)(this.angleArray), 180)] = this.DOWN;
        { int index; for (index = 181; index < 270; index++) {
            this.angleArray[JR_index((void *)(this.angleArray), index)] = (MathAngle { }).jinit_MathAngle_1(((short) index));
        } }
        this.LEFT = (NamedAngle { }).jinit_NamedAngle_2(((short) 270), commonPhoneStrings.LEFT);
        this.angleArray[JR_index((void *)(this.angleArray), 270)] = this.LEFT;
        { int index; for (index = 271; index < ((int) total); index++) {
            this.angleArray[JR_index((void *)(this.angleArray), index)] = (MathAngle { }).jinit_MathAngle_1(((short) index));
        } }
      }
      return this;
   }
   virtual MathAngle getAt(int index)
   {
        int adjustedIndex;
        adjustedIndex = this.frameUtil.adjustAngleToFrameAngle(index);
        return this.angleArray[JR_index((void *)(this.angleArray), adjustedIndex)];
   }
   virtual MathAngle getClosestDirection(int angle)
   {
        if ((angle >= 315 && angle < 360) || (angle >= 0 && angle < 45)) {
            return this.UP;
        } else if (angle >= 45 && angle < 135) {
            return this.RIGHT;
        } else if (angle >= 135 && angle < 225) {
            return this.DOWN;
        } else if (angle >= 225 && angle < 315) {
            return this.LEFT;
        }
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual MathAngle getGeneralDirection()
   {
        return this.NOT_ANGLE;
   }
};

AngleFactory AngleFactory_instance;

void AngleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AngleFactory_instance = (AngleFactory { }).jinit_AngleFactory_0();
}

AngleFactory AngleFactory_getInstance()
{
        return (AngleFactory_jclinit(), AngleFactory_instance);
}

void AngleFactory_main_(JString * args)
{
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      CommonSeps jtemp5;
      MathAngle jtemp6;
      CommonSeps jtemp7;
      LogUtil jtemp8;
        StringMaker stringMaker;
        AngleFactory angleFactory;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        angleFactory = AngleFactory_getInstance();
        { int index; for (index = 0; index < 360; index++) {
            jtemp5 = CommonSeps_getInstance();
            jtemp6 = angleFactory.getClosestDirection(index);
            jtemp4 = stringMaker.appendint(index);
            jtemp7 = CommonSeps_getInstance();
            jtemp3 = jtemp4.append(jtemp5.FORWARD_SLASH);
            jtemp2 = jtemp3.appendshort(jtemp6.getValue());
            jtemp2.append(jtemp7.NEW_LINE);
        } }
        jtemp8 = LogUtil_getInstance();
        jtemp8.putF(stringMaker.toString(), JR_lit("main"), JR_lit("main"));
}


