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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "NullAnimationFactory"
import "Animation"
import "ScaleProperties"

public class AnimationInterfaceFactoryInterfaceComposite : JObject
{
public:
   JObject * animationInterfaceFactoryInterfaceArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   AnimationInterfaceFactoryInterfaceComposite jinit_AnimationInterfaceFactoryInterfaceComposite_1(JObject * basicAnimationInterfaceFactoryInterfaceArray)
   {
      jinit_JObject_0();
      {
        this.animationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      NullAnimationFactory jtemp1;
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        return jtemp1.getInstance1(0);
   }
   virtual JObject * getAnimationInterfaceFactoryInterfaceArray()
   {
        return this.animationInterfaceFactoryInterfaceArray;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void AnimationInterfaceFactoryInterfaceComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


