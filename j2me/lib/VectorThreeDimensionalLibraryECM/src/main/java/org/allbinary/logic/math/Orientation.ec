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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicDecimal"
import "StringMaker"

public class Orientation : JObject
{
public:
   BasicDecimal yaw;
   BasicDecimal pitch;
   BasicDecimal roll;

   void jfields_Orientation()
   {
    this.yaw = (BasicDecimal { }).jinit_BasicDecimal_1(0);
    this.pitch = (BasicDecimal { }).jinit_BasicDecimal_1(0);
    this.roll = (BasicDecimal { }).jinit_BasicDecimal_1(0);
   }
   Orientation jinit_Orientation_3(int yaw, int pitch, int roll)
   {
      jinit_JObject_0();
      jfields_Orientation();
      {
        this.yaw.setint(yaw);
        this.pitch.setint(pitch);
        this.roll.setint(roll);
      }
      return this;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Y: "));
        stringBuffer.append(this.yaw.toString());
        stringBuffer.append(JR_lit(" P: "));
        stringBuffer.append(this.pitch.toString());
        stringBuffer.append(JR_lit(" R: "));
        stringBuffer.append(this.roll.toString());
        return stringBuffer.toString();
   }
};

Orientation Orientation_NONE;
Orientation Orientation_SINGLETON;

void Orientation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Orientation_NONE = (Orientation { }).jinit_Orientation_3(0, 0, 0);
   
   Orientation_SINGLETON = (Orientation { }).jinit_Orientation_3(0, 0, 0);
}

Orientation Orientation_getInstance3(int yaw, int pitch, int roll)
{
        (Orientation_jclinit(), Orientation_SINGLETON).yaw.setint(yaw);
        (Orientation_jclinit(), Orientation_SINGLETON).pitch.setint(pitch);
        (Orientation_jclinit(), Orientation_SINGLETON).roll.setint(roll);
        return (Orientation_jclinit(), Orientation_SINGLETON);
}


