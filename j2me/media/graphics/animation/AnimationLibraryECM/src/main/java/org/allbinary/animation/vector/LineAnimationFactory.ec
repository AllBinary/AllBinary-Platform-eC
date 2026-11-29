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
// package org.allbinary.animation.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "BasicColor"
import "LineAnimation"
import "Animation"
import "ScaleProperties"

public class LineAnimationFactory : JObject
{
public:
   BasicColor basicColor;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   LineAnimationFactory jinit_LineAnimationFactory_1(BasicColor basicColor)
   {
      jinit_JObject_0();
      {
        this.basicColor = basicColor;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return (LineAnimation { }).jinit_LineAnimation_1(this.basicColor);
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void LineAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


