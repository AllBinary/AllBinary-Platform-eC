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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "MotionRectangles"
import "StringMaker"

public class MotionRectanglesResultsFrameCacheable : JObject
{
public:
   MotionRectangles motionRectangles;
   Long frame;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   MotionRectanglesResultsFrameCacheable jinit_MotionRectanglesResultsFrameCacheable_2(MotionRectangles motionRectangles, Long frame)
   {
      jinit_JObject_0();
      {
        this.frame = frame;
        this.setMotionRectangles(motionRectangles);
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.frame;
   }
   virtual MotionRectangles getMotionRectangles()
   {
        return this.motionRectangles;
   }
   virtual void setMotionRectangles(MotionRectangles motionRectangles)
   {
        this.motionRectangles = motionRectangles;
   }
   virtual JString toString()
   {
      JObject jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        stringBuffer.append(JR_lit(" Frame: "));
        jtemp2 = this.getKey();
        stringBuffer.append(jtemp2.toString());
        return stringBuffer.toString();
   }
};


void MotionRectanglesResultsFrameCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


