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
// package org.allbinary.animation.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "AnimationBehaviorFactory"
import "Animation"
import "NullAnimationFactory"
import "ScaleProperties"

public class CompoundAnimationInterfaceFactory : JObject
{
public:
   JObject * basicAnimationInterfaceFactoryInterfaceArrayP;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   CompoundAnimationInterfaceFactory jinit_CompoundAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      {
        this.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        int size;
        Animation * animationInterfaceArray;
        size = JR_len(this.basicAnimationInterfaceFactoryInterfaceArrayP);
        animationInterfaceArray = this.createArray(size);
        { int index; for (index = 0; index < size; index++) {
            animationInterfaceArray[index] = ((Animation)((void * (*)(void *, int))JR_method(this.basicAnimationInterfaceFactoryInterfaceArrayP[index], "getInstance1"))(this.basicAnimationInterfaceFactoryInterfaceArrayP[index], instanceId));
        } }
        return this.createAnimation(animationInterfaceArray);
   }
   virtual Animation * createArray(int size)
   {
      NullAnimationFactory jtemp1;
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        return jtemp1.EMPTY_ARRAY;
   }
   virtual Animation createAnimation(Animation * animationInterfaceArray)
   {
      NullAnimationFactory jtemp2;
        jtemp2 = NullAnimationFactory_getFactoryInstance();
        return jtemp2.getInstance1(0);
   }
   virtual JObject * getBasicAnimationInterfaceFactoryInterfaceArray()
   {
        return this.basicAnimationInterfaceFactoryInterfaceArrayP;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
        int size;
        size = JR_len(this.basicAnimationInterfaceFactoryInterfaceArrayP);
        { int index; for (index = 0; index < size; index++) {
            ((void (*)(void *, void *))JR_method(this.basicAnimationInterfaceFactoryInterfaceArrayP[index], "setInitialScale"))(this.basicAnimationInterfaceFactoryInterfaceArrayP[index], scaleProperties);
        } }
   }
};


void CompoundAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


