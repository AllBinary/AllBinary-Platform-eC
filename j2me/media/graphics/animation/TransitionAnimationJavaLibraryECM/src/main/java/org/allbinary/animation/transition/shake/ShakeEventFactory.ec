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
// package org.allbinary.animation.transition.shake
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShakeEvent"

public class ShakeEventFactory : JObject
{
public:
   ShakeEvent MICRO;
   ShakeEvent SMALL;
   ShakeEvent MEDIUM;
   ShakeEvent LARGE;

   void jfields_ShakeEventFactory()
   {
    this.MICRO = (ShakeEvent { }).jinit_ShakeEvent_0();
    this.SMALL = (ShakeEvent { }).jinit_ShakeEvent_0();
    this.MEDIUM = (ShakeEvent { }).jinit_ShakeEvent_0();
    this.LARGE = (ShakeEvent { }).jinit_ShakeEvent_0();
   }

   ShakeEventFactory jinit_ShakeEventFactory_0()
   {
      jinit_JObject_0();
      jfields_ShakeEventFactory();
      return this;
   }
   virtual void init()
   {
   }
};

ShakeEventFactory ShakeEventFactory_instance;

void ShakeEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShakeEventFactory_instance = (ShakeEventFactory { }).jinit_ShakeEventFactory_0();
}

ShakeEventFactory ShakeEventFactory_getInstance()
{
        return (ShakeEventFactory_jclinit(), ShakeEventFactory_instance);
}


