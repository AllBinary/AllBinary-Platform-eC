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
import "BasicAnimationInterfaceFactoryInterface"
import "NullAnimationFactory"
import "Animation"
import "ScaleProperties"

public class BaseAnimationInterfaceFactoryInterfaceComposite : JObject
{
public:
   JObject * basicAnimationInterfaceFactoryInterfaceArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   BaseAnimationInterfaceFactoryInterfaceComposite jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(JObject * basicAnimationInterfaceFactoryInterfaceArray)
   {
      jinit_JObject_0();
      {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      NullAnimationFactory jtemp1;
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        return jtemp1.getInstance1(0);
   }
   virtual JObject * getBasicAnimationInterfaceFactoryInterfaceArray()
   {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
   }
   virtual void setBasicAnimationInterfaceFactoryInterfaceArray(JObject * basicAnimationInterfaceFactoryInterfaceArray)
   {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void BaseAnimationInterfaceFactoryInterfaceComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


