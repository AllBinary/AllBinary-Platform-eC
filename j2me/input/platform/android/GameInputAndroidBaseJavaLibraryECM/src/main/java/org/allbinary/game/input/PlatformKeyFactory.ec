// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "ActivityFractureControllerUtilFactory"
import "AndroidKeyFactory"
import "AndroidGameKey"
import "Input"

public class PlatformKeyFactory : JObject
{
public:
   AndroidKeyFactory androidKeyFactory;

   void jfields_PlatformKeyFactory()
   {
    this.androidKeyFactory = ActivityFractureControllerUtilFactory_getInstance();
   }

   PlatformKeyFactory jinit_PlatformKeyFactory_0()
   {
      jinit_JObject_0();
      jfields_PlatformKeyFactory();
      return this;
   }
   virtual JString getString(int keyCode)
   {
        return AndroidGameKey_getString(keyCode);
   }
   virtual bool isSubmission(Input input)
   {
        return this.androidKeyFactory.isSubmission(input);
   }
   virtual bool isDelete(Input input)
   {
        return this.androidKeyFactory.isDelete(input);
   }
   virtual bool isBackSpace(Input input)
   {
        return this.androidKeyFactory.isBackSpace(input);
   }
   virtual bool isLeft(Input input)
   {
        return this.androidKeyFactory.isLeft(input);
   }
   virtual bool isRight(Input input)
   {
        return this.androidKeyFactory.isRight(input);
   }
   virtual bool isUp(Input input)
   {
        return this.androidKeyFactory.isUp(input);
   }
   virtual bool isDown(Input input)
   {
        return this.androidKeyFactory.isDown(input);
   }
   virtual bool isEnter(Input input)
   {
        return this.androidKeyFactory.isEnter(input);
   }
};

JObject PlatformKeyFactory_instance;

void PlatformKeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PlatformKeyFactory_instance = jtemp1.NULL_OBJECT;
}

PlatformKeyFactory PlatformKeyFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((PlatformKeyFactory_jclinit(), PlatformKeyFactory_instance) == jtemp2.NULL_OBJECT) {
            PlatformKeyFactory_instance = (PlatformKeyFactory { }).jinit_PlatformKeyFactory_0();
        }
        return ((PlatformKeyFactory)((PlatformKeyFactory_jclinit(), PlatformKeyFactory_instance)));
}


