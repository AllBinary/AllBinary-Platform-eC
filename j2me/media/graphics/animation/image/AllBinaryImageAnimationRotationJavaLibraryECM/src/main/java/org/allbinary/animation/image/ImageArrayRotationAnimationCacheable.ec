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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdjustedImageArrayRotationAnimation"
import "CacheableInterface"
import "ImageArrayRotationAnimationInfo"
import "AnimationBehavior"
import "NullUtil"
import "StringUtil"

public class ImageArrayRotationAnimationCacheable : AdjustedImageArrayRotationAnimation
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || AdjustedImageArrayRotationAnimation::jimplements(jname);
   }
   ImageArrayRotationAnimationCacheable jinit_ImageArrayRotationAnimationCacheable_2(JObject anyType, AnimationBehavior animationBehavior)
   {
      {
        jinit_AdjustedImageArrayRotationAnimation_6((void *)((((ImageArrayRotationAnimationInfo)(anyType))).getImageArray()), (((ImageArrayRotationAnimationInfo)(anyType))).getAngleInfoP(), (((ImageArrayRotationAnimationInfo)(anyType))).getTotalAngle(), (((ImageArrayRotationAnimationInfo)(anyType))).getDx(), (((ImageArrayRotationAnimationInfo)(anyType))).getDy(), animationBehavior);
      }
      return this;
   }
   virtual JObject getKey()
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
   virtual JString toString()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
};


void ImageArrayRotationAnimationCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


