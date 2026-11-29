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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"
import "CommonLabels"
import "StringMaker"
import "PositionStrings"

public class AnimationFactoryInitializationVisitor : JObject
{
public:
   int width;
   int height;
   int dx;
   int dy;
   int originalDx;
   int originalDy;

   AnimationFactoryInitializationVisitor jinit_AnimationFactoryInitializationVisitor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void visit()
   {
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      PositionStrings jtemp2;
      StringMaker jtemp3;
      PositionStrings jtemp4;
        CommonSeps commonSeps;
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = PositionStrings_getInstance();
        jtemp1 = stringBuffer.append(jtemp2.DX_LABEL);
        jtemp1.appendfloat(((float) this.dx));
        jtemp4 = PositionStrings_getInstance();
        jtemp3 = stringBuffer.append(jtemp4.DY_LABEL);
        jtemp3.appendfloat(((float) this.dy));
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.width);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.height);
        return stringBuffer.toString();
   }
};


void AnimationFactoryInitializationVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


