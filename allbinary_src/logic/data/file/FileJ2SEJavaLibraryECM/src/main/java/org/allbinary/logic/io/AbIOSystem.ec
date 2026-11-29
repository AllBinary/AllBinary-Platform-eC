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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AbIOSystem : JObject
{
public:
   JString type;

   void jfields_AbIOSystem()
   {
    this.type = JR_lit("java.io");
   }

   AbIOSystem jinit_AbIOSystem_0()
   {
      jinit_JObject_0();
      jfields_AbIOSystem();
      return this;
   }
   virtual JString getType()
   {
        return this.type;
   }
   virtual bool isType(JString type)
   {
        if (this.type.compareTo(type) == 0) {
            return true;
        } else {
            return false;
        }
   }
};

AbIOSystem AbIOSystem_instance;

void AbIOSystem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbIOSystem_instance = (AbIOSystem { }).jinit_AbIOSystem_0();
}

AbIOSystem AbIOSystem_getInstance()
{
        return (AbIOSystem_jclinit(), AbIOSystem_instance);
}


