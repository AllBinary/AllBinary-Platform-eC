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
// package org.allbinary.game.combat.destroy
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DestroyableInterface"
import "CommonStrings"

public class DestroyableBaseBehavior : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DestroyableInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   DestroyableBaseBehavior jinit_DestroyableBaseBehavior_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual bool isDestroyed()
   {
      CommonStrings jtemp2;
        jtemp2 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp2.NOT_IMPLEMENTED));
   }
   virtual void setDestroyed(bool destroyed)
   {
   }
};

DestroyableBaseBehavior DestroyableBaseBehavior_instance;

void DestroyableBaseBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DestroyableBaseBehavior_instance = (DestroyableBaseBehavior { }).jinit_DestroyableBaseBehavior_0();
}

DestroyableBaseBehavior DestroyableBaseBehavior_getInstance()
{
        return (DestroyableBaseBehavior_jclinit(), DestroyableBaseBehavior_instance);
}


